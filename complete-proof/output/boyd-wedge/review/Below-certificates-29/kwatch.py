"""Keep the kernel batch for the given rows running; stage the final kernel theorem when all 29 rows close.

Starts `kbatch.py <rows>` without a console window whenever no driver for these rows is alive
and one of the rows is still open. When status-29.json shows all 29 row theorems, it stages
`BelowCertificates29Kernel` (whose audit `stage.py` enforces) and exits.
"""

import argparse
import json
import subprocess
import sys
import time
from datetime import datetime

import psutil
from pathlib import Path

from kstage import HERE

# Detached, new process group, no window; try breakaway from any job object first.
FLAGS = 0x00000008 | 0x00000200 | 0x08000000
BREAKAWAY = 0x01000000
PYTHON = str(Path(sys.executable).with_name("python.exe"))
LOG = HERE / "logs" / "kernel-watch.log"


def note(line):
    stamp = datetime.now().astimezone().isoformat(timespec="seconds")
    with LOG.open("a", encoding="utf-8") as out:
        out.write(f"{stamp} {line}\n")


def driver_alive(tag):
    for p in psutil.process_iter(["cmdline", "name"]):
        try:
            c = " ".join(p.info["cmdline"] or [])
            if "kbatch.py" in c and tag in c and (p.info["name"] or "").lower().startswith("python"):
                return True
        except psutil.Error:
            pass
    return False


def status():
    subprocess.run([PYTHON, "-B", "stage.py", "--status"], cwd=HERE, creationflags=0x08000000,
                   stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    return {r["row"]: r["theorem"] for r in json.loads((HERE / "status-29.json").read_text(encoding="utf-8"))}


def launch(args, extra, out_name):
    out = open(HERE / "logs" / out_name, "a", encoding="utf-8")
    for flags in (FLAGS | BREAKAWAY, FLAGS):
        try:
            proc = subprocess.Popen([PYTHON, "-B", "kbatch.py", *args, *extra], cwd=HERE, stdout=out,
                                    stderr=subprocess.STDOUT, stdin=subprocess.DEVNULL, creationflags=flags)
            break
        except OSError:
            continue
    note(f"started {' '.join(args + extra)} as pid {proc.pid}")
    return proc


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("rows", nargs="+", type=int)
    parser.add_argument("--jobs-file", default="kernel-jobs-e")
    parser.add_argument("--jobs", default="5")
    args = parser.parse_args()
    rows = [str(r) for r in args.rows]
    extra = ["--jobs-file", args.jobs_file, "--jobs", args.jobs, "--floor", "1", "--stagger", "2"]
    note(f"watching rows {rows}")
    while True:
        done = status()
        if all(done.values()):
            note("all 29 rows closed; staging BelowCertificates29Kernel")
            final = launch(["--target", "BelowCertificates29Kernel"], extra, "kernel-final.out")
            final.wait()
            note(f"final assembly exit {final.returncode}")
            if final.returncode == 0:
                return 0
            time.sleep(60)
            continue
        mine_open = [r for r in args.rows if not done[r]]
        if mine_open and not driver_alive(args.jobs_file):
            launch(rows, extra, "kernel-batch-e.out")
        time.sleep(60)


if __name__ == "__main__":
    raise SystemExit(main())
