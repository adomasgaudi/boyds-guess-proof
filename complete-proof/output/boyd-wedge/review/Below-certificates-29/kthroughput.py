"""Kernel-track throughput: check-seconds completed per wall-minute (from logs/kernel-measure.jsonl).

  python -B kthroughput.py            # per-30-minute windows over the last 6 hours
  python -B kthroughput.py --since 00:20
  python -B kthroughput.py --sample   # append one machine sample to logs/throughput-samples.jsonl every 30 s
"""
import argparse
from datetime import datetime, timedelta
import json
from pathlib import Path
import re
import sys
import tempfile
import time

HERE = Path(__file__).resolve().parent
MEASURE = HERE / "logs" / "kernel-measure.jsonl"
SAMPLES = HERE / "logs" / "throughput-samples.jsonl"
GUARD = HERE.parents[3] / "godel-monodromy/lean/GodelMonodromy/BoydClean/Reciprocal"


def kind(module):
    if module.endswith("Arithmetic"):
        return "arithmetic"
    if re.search(r"KR\d\dP\d{3}$", module):
        return "inward-part"
    return "wrapper"


def records():
    out = []
    for line in MEASURE.read_text(encoding="utf-8").splitlines():
        try:
            r = json.loads(line)
            r["t"] = datetime.fromisoformat(r["time"])
            out.append(r)
        except (ValueError, KeyError):
            pass
    return out


def report(start, end, step):
    rs = records()
    t = start
    while t < end:
        u = min(end, t + step)
        ok = [r for r in rs if t < r["t"] <= u and r["exit"] == 0 and r["compiler_s"]]
        cs = sum(r["compiler_s"] for r in ok)
        ws = sum(r["wall_s"] for r in ok)
        minutes = (u - t).total_seconds() / 60
        print(f"{t:%H:%M}-{u:%H:%M} done={len(ok):3} check-s={cs:7.0f} per-min={cs / minutes:6.1f} "
              f"(~{cs / minutes / 60:.1f} busy checks) wait={100 * (1 - cs / ws) if ws else 0:3.0f}%")
        t = u


def sample():
    sys.path.insert(0, str(GUARD))
    import psutil
    from windows_guard import memory_available, reserved_growth
    while True:
        lean = []
        for p in psutil.process_iter(["name", "cmdline"]):
            try:
                if (p.info["name"] or "").lower() == "lean.exe" and len(p.info["cmdline"] or ()) > 3 \
                        and "elan" in (p.info["cmdline"][0] or ""):
                    src = next((a for a in p.info["cmdline"] if a.endswith(".lean")), "")
                    lean.append({"module": Path(src).stem, "private_mib": p.memory_info().private >> 20,
                                 "cpu": p.cpu_percent(0.0)})
            except psutil.Error:
                pass
        ram, commit = memory_available()
        tmp = Path(tempfile.gettempdir())
        row = {"time": datetime.now().astimezone().isoformat(timespec="seconds"),
               "lean": len(lean), "ram_gib": round(ram / 2**30, 2), "commit_gib": round(commit / 2**30, 2),
               "reserved_gib": round(reserved_growth() / 2**30, 2),
               "queued": len(list(tmp.glob("boyd-wait-*.ticket"))),
               "kinds": {k: sum(kind(x["module"]) == k for x in lean)
                         for k in ("arithmetic", "inward-part", "wrapper")}}
        with SAMPLES.open("a", encoding="utf-8") as out:
            out.write(json.dumps(row) + "\n")
        time.sleep(30)


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--since", help="HH:MM today (local)")
    parser.add_argument("--hours", type=float, default=6)
    parser.add_argument("--step", type=float, default=30, help="window minutes")
    parser.add_argument("--sample", action="store_true")
    args = parser.parse_args()
    if args.sample:
        return sample()
    end = datetime.now().astimezone()
    start = end - timedelta(hours=args.hours)
    if args.since:
        h, m = map(int, args.since.split(":"))
        start = end.replace(hour=h, minute=m, second=0, microsecond=0)
        if start > end:
            start -= timedelta(days=1)
    report(start, end, timedelta(minutes=args.step))


if __name__ == "__main__":
    main()
