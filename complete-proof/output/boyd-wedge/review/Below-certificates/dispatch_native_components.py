"""Schedule the existing native-certificate component sources through stage.py."""

import argparse
from concurrent.futures import FIRST_COMPLETED, ThreadPoolExecutor, wait
from dataclasses import dataclass
from functools import cache
import json
import os
from pathlib import Path
import sys
import time

import psutil

from generate import OUTPUT
from native_batch import CheckFailed, LOGS, SCRATCH, ThroughputMemory, check, existing_kernel, log
from native_provenance import IMPORT, audited_native
from stage import HERE, LEAN


MIB = 1024**2
GIB = 1024 * MIB
SUFFIXES = {"assembly": "Native", "factors": "Factors", "scalar": "Scalar", "inward": "InwardNative"}
COMMIT_MIB = {"assembly": 5200, "factors": 5000, "scalar": 6800, "inward": 4700}


@dataclass(frozen=True)
class Component:
    row: int
    kind: str
    module: str
    deps: tuple[str, ...]

    @property
    def native(self):
        return self.module.endswith("Native")


def load_manifest():
    raw = json.loads((OUTPUT / "components-manifest.json").read_text(encoding="utf-8-sig"))
    tasks = {}
    for record in raw:
        row, kind, module = record["row"], record["type"], record["module"]
        if not 1 <= row <= 65 or module != f"BelowCertR{row:02}{SUFFIXES[kind]}" or module in tasks:
            raise ValueError(f"Invalid manifest component {record}")
        tasks[module] = Component(row, kind, module, tuple(record["deps"]))
    if len(tasks) != 65 * len(SUFFIXES):
        raise ValueError("The manifest must cover all four components for each frozen row")
    return tasks


def validate_source(task):
    roots = (HERE, HERE / "factors", OUTPUT) if task.native else (SCRATCH, HERE, HERE / "factors", OUTPUT)
    source = next((base / f"{task.module}.lean" for base in roots if (base / f"{task.module}.lean").is_file()), None)
    if source is None:
        raise FileNotFoundError(f"No emitted source for {task.module}")
    imports = tuple(IMPORT.findall(source.read_text(encoding="utf-8-sig")))
    if imports != task.deps:
        raise ValueError(f"Manifest imports have changed for {task.module}")


def serial_owners(reserved):
    active = []
    for process in psutil.process_iter(["cmdline"], ad_value=[]):
        cmd = process.info["cmdline"] or []
        script = next((i for i, arg in enumerate(cmd) if Path(arg).name == "native_components.py"), None)
        if script is None or len(cmd) <= script + 1:
            continue
        mode = cmd[script + 1]
        rows = {int(arg) for arg in cmd[script + 2:] if arg.isdecimal()}
        if mode in {"kernel", "inward", "assembly", "native"}:
            if mode in {"native", "inward", "assembly"} and rows and rows <= reserved:
                continue
            active.append(process.pid)
    return sorted(active)


def build(task, monitor):
    path = LOGS / f"{task.row:02}-throughput-{task.kind}.log"
    with path.open("a", encoding="utf-8") as output:
        log(f"Dispatch {task.module}", output)
        validate_source(task)
        seconds = check(task.module, output, native=task.native, monitor=monitor, row=task)
        peak = monitor.peaks.get(task, 0)
        log(f"Passed {task.module}, {seconds:.2f} s compiler, {peak / MIB:.0f} MiB sampled Lean private commit", output)
    return seconds, peak


def fits(task, active, monitor, budgets):
    if not active or os.name != "nt":
        return True
    from windows_guard import memory_available

    try:
        ram, commit = memory_available()
    except (AttributeError, OSError):
        return False
    current = monitor.current
    additional = sum(max(0, budgets[job.kind] - current.get(job, 0)) for job in active.values())
    required_commit = max(3 * GIB, additional + budgets[task.kind] + GIB)
    return ram >= 4 * GIB and commit >= required_commit


def dispatch(tasks, jobs, reserved):
    sys.path.insert(0, str(LEAN / "GodelMonodromy/BoydClean/Reciprocal"))
    os.environ.setdefault("BOYD_LEAN_SLOTS", str(jobs))
    LOGS.mkdir(exist_ok=True)
    budgets = {kind: value * MIB for kind, value in COMMIT_MIB.items()}
    start = time.monotonic()
    last_owners = None
    while owners := serial_owners(reserved):
        if owners != last_owners:
            log(f"Waiting for overlapping serial component batches {owners} to release their rows")
            last_owners = owners
        time.sleep(10)

    failed = {}
    active = {}
    launched = set()
    before = None
    previous_report = None
    next_report = 0
    with ThroughputMemory() as monitor, ThreadPoolExecutor(max_workers=jobs) as pool:
        while True:
            receipts = {}

            @cache
            def available(name):
                return audited_native(name, verified=receipts) if name.endswith("Native") else existing_kernel(name)

            missing = [task for task in tasks.values() if not available(task.module)]
            if before is None:
                before = {kind: sum(task.kind == kind for task in missing) for kind in SUFFIXES}
                log(f"Starting component dispatch with {jobs} normal compiler slots; missing {before}")
            if not missing:
                break

            blocked = set(failed)
            while True:
                extra = {task.module for task in missing if any(dep in blocked for dep in task.deps)}
                if extra <= blocked:
                    break
                blocked.update(extra)
            counts = {kind: 65 - sum(task.kind == kind for task in missing) for kind in SUFFIXES}
            now = time.monotonic()
            if counts != previous_report and now >= next_report:
                log(f"Audited components {counts}; {len(active)} checks submitted")
                previous_report, next_report = counts, now + 30

            for kind in SUFFIXES:
                for task in missing:
                    if len(active) >= jobs:
                        break
                    if (task.kind != kind or task.module in blocked or task.module in launched
                            or task.kind == "inward" and task.row in reserved):
                        continue
                    if all(available(dep) for dep in task.deps) and fits(task, active, monitor, budgets):
                        launched.add(task.module)
                        active[pool.submit(build, task, monitor)] = task
            if active:
                completed, _ = wait(active, timeout=5, return_when=FIRST_COMPLETED)
                for future in completed:
                    task = active.pop(future)
                    try:
                        _, peak = future.result()
                    except (CheckFailed, OSError, ValueError) as error:
                        failed[task.module] = str(error)
                        log(f"{task.module} failed ({error}). See {task.row:02}-throughput-{task.kind}.log.")
                    else:
                        if peak:
                            budgets[task.kind] = max(budgets[task.kind], peak + 256 * MIB)
                continue
            if all(task.module in blocked for task in missing):
                break
            time.sleep(5)

    for kind in SUFFIXES:
        count = 65 - sum(task.kind == kind for task in missing)
        peak = max((value for task, value in monitor.peaks.items() if task.kind == kind), default=0)
        log(f"{kind}: {count}/65 audited or staged; {peak / MIB:.0f} MiB highest sampled private commit")
    log(f"Component batch elapsed {time.monotonic() - start:.2f} s; "
        f"{monitor.batch_peak / MIB:.0f} MiB peak concurrent Lean private commit")
    if missing:
        log(f"Outstanding components: {[task.module for task in missing]}")
    return int(bool(missing))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--jobs", type=int, default=5, choices=range(1, 9))
    parser.add_argument("--skip-inward", type=int, nargs="*", default=[])
    parser.add_argument("--inventory", action="store_true", help="verify the pending source paths and list component counts")
    args = parser.parse_args()
    if any(not 1 <= row <= 65 for row in args.skip_inward):
        parser.error("reserved row indices must be between 1 and 65")
    tasks = load_manifest()
    if args.inventory:
        receipts = {}
        for kind in SUFFIXES:
            missing = [t for t in tasks.values() if t.kind == kind
                       and not (audited_native(t.module, verified=receipts) if t.native else existing_kernel(t.module))]
            for task in missing:
                validate_source(task)
            print(f"{kind}: {len(missing)} pending with verified source paths and imports")
        return 0
    return dispatch(tasks, args.jobs, set(args.skip_inward))


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8", errors="replace")
    raise SystemExit(main())
