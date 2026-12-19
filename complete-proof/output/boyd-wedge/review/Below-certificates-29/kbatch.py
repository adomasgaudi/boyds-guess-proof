"""Run the kernel track as a dependency graph with a bounded number of guarded checks.

Each module runs through `stage.py --one` (the compiler guard) via `kstage.run_one`, which
waits for commit headroom, records peak private commit and kills a process over 6 GiB.
Ready modules start largest first. Row closures are reported to logs/kernel-progress.log.
"""

import argparse
from concurrent.futures import FIRST_COMPLETED, ThreadPoolExecutor, wait
from datetime import datetime
import json
import re
import sys
import threading
import time

from common import COUNT, GENERATED, load
from kstage import HERE, headroom, run_one
from stage import current, dependencies, refresh_status, source

PROGRESS = HERE / "logs" / "kernel-progress.log"
lock = threading.Lock()


def report(line):
    stamp = datetime.now().astimezone().isoformat(timespec="seconds")
    with lock:
        print(f"{stamp} {line}", flush=True)
        with PROGRESS.open("a", encoding="utf-8") as out:
            out.write(f"{stamp} {line}\n")


def cost(module):
    """Rough compiler seconds, used only to order ready modules."""
    m = re.fullmatch(r"BelowCert29KR(\d{2})P(\d{3})", module)
    if m:
        manifest = load(GENERATED / f"BelowCert29KR{m[1]}Inward.json")
        return 0.25 * manifest["parts"][module]
    if module.endswith("Arithmetic"):
        return 1.0 * len(re.findall(r"^  \(", source(module).read_text(encoding="utf-8"), re.M))
    return 30


def graph(targets):
    nodes, todo = {}, list(targets)
    while todo:
        module = todo.pop()
        if module in nodes or source(module) is None:
            continue
        deps = [d for d in dependencies(module) if source(d)]
        nodes[module] = deps
        todo += deps
    return nodes


def main():
    sys.stdout.reconfigure(encoding="utf-8")
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("rows", nargs="*", type=int)
    parser.add_argument("--jobs", type=int, default=5, choices=range(1, 6))
    parser.add_argument("--floor", type=float, default=6.0, help="commit headroom GiB to start")
    parser.add_argument("--stagger", type=float, default=20.0, help="seconds between starts")
    parser.add_argument("--final", action="store_true", help="also stage BelowCertificates29Kernel")
    args = parser.parse_args()
    rows = args.rows or list(range(1, COUNT + 1))
    targets = [f"BelowCert29R{i:02}" for i in rows]
    if args.final:
        targets.append("BelowCertificates29Kernel")
    nodes = graph(targets)
    done = {m for m in nodes if current(m)}
    pending = {m for m in nodes if m not in done}
    report(f"kernel batch: {len(pending)} modules pending, {len(done)} current, rows {rows}, "
           f"jobs {args.jobs}")
    failed = set()
    running = {}
    last_start = 0.0
    log = (HERE / "logs" / "kernel-batch.log").open("a", encoding="utf-8")

    def blocked(m):
        return any(d in failed or d in blocked_set for d in nodes[m])

    blocked_set = set()
    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        while pending or running:
            for m in sorted(pending):
                if blocked(m):
                    blocked_set.add(m)
                    pending.discard(m)
            ready = sorted((m for m in pending if all(d in done for d in nodes[m])),
                           key=cost, reverse=True)
            while ready and len(running) < args.jobs:
                if time.monotonic() - last_start < args.stagger or headroom() < args.floor * 2**30:
                    break
                m = ready.pop(0)
                pending.discard(m)
                running[pool.submit(run_one, m, log, args.floor * 2**30)] = m
                last_start = time.monotonic()
            if not running:
                if pending and not ready:
                    break
                time.sleep(5)
                continue
            finished, _ = wait(list(running), timeout=5, return_when=FIRST_COMPLETED)
            for future in finished:
                m = running.pop(future)
                code = future.result()
                if code:
                    failed.add(m)
                    report(f"FAILED {m} (exit {code})")
                    continue
                done.add(m)
                row = re.fullmatch(r"BelowCert29R(\d{2})", m)
                if row:
                    refresh_status()
                    report(f"row {row[1]} closed kernel-only: BelowCert29R{row[1]} staged")
                elif re.fullmatch(r"BelowCert29R\d{2}(Inward|Circles)", m):
                    refresh_status()
                    report(f"{m} staged")
                elif m == "BelowCertificates29Kernel":
                    refresh_status()
                    report("final assembly BelowCertificates29Kernel staged")
    log.close()
    if failed or blocked_set:
        report(f"kernel batch stopped: failed {sorted(failed)}, blocked {len(blocked_set)}")
        return 1
    report("kernel batch complete")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
