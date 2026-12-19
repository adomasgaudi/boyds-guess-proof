"""Drain the previous circle checks and restart without the component phase."""

import argparse
import os
from pathlib import Path
import subprocess
import sys
import time

import psutil

from stage import HERE, NATIVE_CODE


def is_compiling(process):
    try:
        if not process.is_running():
            return False
        if process.name().lower() == "lean.exe":
            return True
        argv = process.cmdline()
        return "-c" in argv and "lean" in argv and any(a.endswith(".pending.olean") for a in argv)
    except psutil.NoSuchProcess:
        return False


def drain(pid):
    try:
        run = psutil.Process(pid)
        if not any(Path(arg).name == "native_batch.py" for arg in run.cmdline()):
            raise SystemExit(f"Process {pid} is not the previous native batch.")
        stable = 0
        while run.is_running() and stable<2:
            active = any(is_compiling(p) for p in run.children(recursive=True))
            stable = 0 if active else stable+1
            time.sleep(2)
        waiting = run.children()
        run.terminate()
        for stage in waiting:
            try:
                if any(Path(arg).name=="stage.py" for arg in stage.cmdline()):
                    stage.terminate()
            except psutil.NoSuchProcess:
                pass
        run.wait(timeout=15)
    except psutil.NoSuchProcess:
        pass


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("pid",type=int)
    parser.add_argument("--jobs",type=int,default=5)
    parser.add_argument("--taylor",action="store_true")
    parser.add_argument("--throughput",action="store_true")
    parser.add_argument("--row-jobs",type=int)
    parser.add_argument("--max-cells",type=int)
    parser.add_argument("--rows",type=int,nargs="+")
    parser.add_argument("--stop-only",action="store_true",help="drain the previous batch without starting a replacement")
    args = parser.parse_args()
    if args.throughput and (not args.taylor or not args.rows):
        parser.error("--throughput requires --taylor and an explicit row list")
    marker = NATIVE_CODE/f"hold-circle-dispatch-{args.pid}"
    NATIVE_CODE.mkdir(exist_ok=True)
    marker.touch()
    print(f"Draining native circle checks from process {args.pid}.",flush=True)
    try:
        drain(args.pid)
    finally:
        marker.unlink(missing_ok=True)
    if args.stop_only:
        print(f"Circle-only batch {args.pid} drained and stopped.",flush=True)
        return
    env = dict(os.environ)
    env.setdefault("BOYD_LEAN_SLOTS","8")
    flags = ["--taylor"] if args.taylor else ["--compiled"]
    if args.throughput:
        flags.append("--throughput")
    if args.row_jobs is not None:
        flags.extend(["--row-jobs",str(args.row_jobs)])
    if args.max_cells is not None:
        flags.extend(["--max-cells",str(args.max_cells)])
    if args.rows:
        flags.extend(["--rows",*map(str,args.rows)])
    with (HERE/"native-circle-batch.log").open("a",encoding="utf-8") as out:
        run = subprocess.Popen([sys.executable,"-B",str(HERE/"native_batch.py"),"--circle-only",
                                *flags,"--jobs",str(args.jobs)],cwd=HERE,env=env,stdout=out,
                               stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
    print(f"Circle-only batch process {run.pid}.",flush=True)


if __name__ == "__main__":
    main()
