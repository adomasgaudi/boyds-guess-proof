"""Stage kernel-track modules through stage.py, recording Lean peak private commit.

Any Lean process compiling one of the requested modules (or a dependency) that exceeds
the commit limit is killed and the run fails. Results go to logs/kernel-measure.jsonl.
"""

import argparse
from datetime import datetime
import json
import subprocess
import sys
import threading
import time

import psutil

from stage import HERE, current, dependencies, source

LIMIT = 6 * 2**30
LOG = HERE / "logs" / "kernel-measure.jsonl"


def order(module, seen, out):
    if module in seen or source(module) is None:
        return
    seen.add(module)
    for dep in dependencies(module):
        order(dep, seen, out)
    out.append(module)


def headroom():
    sys.path.insert(0, str(HERE.parents[3] / "godel-monodromy/lean/GodelMonodromy/BoydClean/Reciprocal"))
    from windows_guard import memory_available
    return memory_available()[1]


def run_one(module, log, floor):
    while headroom() < floor:
        time.sleep(20)
    peak = {"private": 0, "killed": False}
    stop = threading.Event()

    def sample():
        while not stop.is_set():
            for p in psutil.process_iter(["name", "cmdline"]):
                try:
                    if (p.info["name"] or "").lower().startswith("lean") and any(
                            module + ".lean" in (a or "") for a in p.info["cmdline"] or ()):
                        private = p.memory_info().private
                        peak["private"] = max(peak["private"], private)
                        if private > LIMIT:
                            peak["killed"] = True
                            p.kill()
                except (psutil.Error, TypeError):
                    pass
            stop.wait(0.5)

    thread = threading.Thread(target=sample, daemon=True)
    thread.start()
    start = time.monotonic()
    args = [sys.executable, "-B", str(HERE / "stage.py"), "--one", module, "--retry"]
    compiler = None
    # No console window for the stage process or anything it inherits a console to.
    flags = getattr(subprocess, "CREATE_NO_WINDOW", 0)
    with subprocess.Popen(args, cwd=HERE, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                          text=True, encoding="utf-8", errors="replace",
                          creationflags=flags) as child:
        for line in child.stdout:
            print(line, end="", flush=True)
            log.write(line)
            log.flush()
            if line.startswith("Lean compiler elapsed"):
                compiler = float(line.split()[3])
        code = child.wait()
    stop.set()
    thread.join()
    record = {"time": datetime.now().astimezone().isoformat(timespec="seconds"),
              "module": module, "exit": code, "compiler_s": compiler,
              "wall_s": round(time.monotonic() - start, 2),
              "peak_private_mib": round(peak["private"] / 2**20), "killed": peak["killed"]}
    with LOG.open("a", encoding="utf-8") as out:
        out.write(json.dumps(record) + "\n")
    print(json.dumps(record), flush=True)
    return code


def main():
    sys.stdout.reconfigure(encoding="utf-8")
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("modules", nargs="+")
    parser.add_argument("--log", default="kernel-stage")
    parser.add_argument("--floor", type=float, default=8.0, help="commit headroom GiB before start")
    parser.add_argument("--limit", type=float, default=6.0, help="kill a Lean process above this private commit (GiB)")
    args = parser.parse_args()
    global LIMIT
    LIMIT = int(args.limit * 2**30)
    modules = []
    seen = set()
    for m in args.modules:
        order(m, seen, modules)
    (HERE / "logs").mkdir(exist_ok=True)
    with (HERE / "logs" / f"{args.log}.log").open("a", encoding="utf-8") as log:
        for module in modules:
            if current(module):
                continue
            code = run_one(module, log, args.floor * 2**30)
            if code:
                print(f"{module}: failed with exit {code}", flush=True)
                return code
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
