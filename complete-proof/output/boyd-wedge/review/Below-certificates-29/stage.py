"""Stage this pipeline through the existing guarded Lean compiler."""

import argparse
from concurrent.futures import ThreadPoolExecutor, as_completed
from contextlib import contextmanager
from datetime import datetime
from functools import cache
import json
import importlib.util
import os
import re
import subprocess
import sys
import time

from common import COUNT, GENERATED, HERE, SHARED, load

OBJECTS = HERE / "objects"
NATIVE_OBJECTS = HERE / "objects-native"
LEAN = HERE.parents[3] / "godel-monodromy" / "lean"
REVIEW = HERE.parent
SHARED_OBJECTS = (
    SHARED / "objects", SHARED / "factors" / "objects",
    REVIEW / "Below-integration" / "objects", REVIEW / "Below-energy" / "objects",
    REVIEW / "Below-coefficients", REVIEW / "Below-radial" / "objects",
    REVIEW / "Below-smyth" / "objects", REVIEW / "Nine-circles-lean" / "objects34",
)


def source(module):
    return next((p for p in (HERE / f"{module}.lean", GENERATED / f"{module}.lean")
                 if p.is_file()), None)


def artifact(module):
    folder = NATIVE_OBJECTS if module.endswith("Native") else OBJECTS
    return folder / f"{module}.olean"


@cache
def dependencies(module):
    return re.findall(r"^import (\w+)$", source(module).read_text(encoding="utf-8"), re.M)


def current(module):
    path = artifact(module)
    if not path.is_file() or path.stat().st_mtime_ns < source(module).stat().st_mtime_ns:
        return False
    if module.endswith("Native"):
        from native_provenance import file_ref, receipt_path, sha256, valid_inputs
        try:
            receipt = load(receipt_path(path))
            fresh = (receipt["columns"] == file_ref(HERE / "columns-29.json")
                     and receipt["object_sha256"] == sha256(path) and valid_inputs(receipt))
        except (OSError, ValueError, KeyError):
            return False
        if not fresh:
            return False
    return all(current(dep) and artifact(dep).stat().st_mtime_ns <= path.stat().st_mtime_ns
               for dep in dependencies(module) if source(dep))


def expected_peak_mib(module):
    """Largest peak private commit measured for this module's family (digits ignored), plus 5%."""
    family = re.sub(r"\d+", "N", module)
    default = 3300 if module.endswith("Arithmetic") else 5700
    peaks = []
    try:
        with (HERE / "logs" / "kernel-measure.jsonl").open(encoding="utf-8") as log:
            for line in log:
                try:
                    record = json.loads(line)
                except ValueError:
                    continue
                if (re.sub(r"\d+", "N", record.get("module", "")) == family and record.get("exit") == 0
                        and record.get("peak_private_mib")):
                    peaks.append(record["peak_private_mib"])
    except OSError:
        pass
    # kstage kills a check above 6 GiB, so no admitted check needs more.
    return min(6144, round(max(peaks) * 1.05) + 64) if len(peaks) >= 3 else default


# Import savings of the light environment (light_env.py): `import Lean` costs this much commit.
LIGHT_SAVING_MIB = 1700


@cache
def light_eligible(module):
    """True when the module's imports reach outside this pipeline only through BelowCertTKCompute."""
    return all(dep == "BelowCertTKCompute" or (source(dep) is not None and light_eligible(dep))
               for dep in dependencies(module))


def guarded_compile(module, retry, light=None):
    spec = importlib.util.spec_from_file_location("boyd_shared_stage", SHARED / "stage.py")
    shared = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(shared)
    shared.HERE = HERE
    shared.OBJECTS = OBJECTS
    shared.NATIVE_OBJECTS = NATIVE_OBJECTS
    shared.NATIVE_KERNEL = NATIVE_OBJECTS / "kernel"
    shared.NATIVE_CODE = HERE / "native-code"
    if os.environ.get("BOYD_LEAN_PRIORITY") == "1" or module in {
                  "BelowCert29AuxData", "BelowCert29Rows", "BelowCert29Primitivity",
                  "BelowCert29FactorIrreducibility"} or module.startswith("BelowCert29ModP"):
        shared.SHARED.add(module)

    sys.path.insert(0, str(LEAN / "GodelMonodromy/BoydClean/Reciprocal"))
    import check

    guard = check.run

    # Memory-aware queueing in the shared guard (see blockers/scheduler.md): declare this
    # module's expected peak and wait in the queue while memory is short.
    if light is None:
        import light_env
        # Switched on by creating objects-light/enabled after a probe passes.
        light = (light_eligible(module) and (HERE / "objects-light" / "enabled").is_file()
                 and light_env.valid())
    peak = expected_peak_mib(module)
    if light:
        # Same declarations, no `import Lean`: see light_env.py and blockers/scheduler.md.
        print(f"Light environment for {module} (objects-light, receipt verified)", flush=True)
        peak = max(900, peak - LIGHT_SAVING_MIB)
    os.environ.setdefault("BOYD_LEAN_PEAK_MIB", str(peak))
    os.environ.setdefault("BOYD_LEAN_WAIT", "7200")

    def run(command, **options):
        inherited = os.environ.get("PYTHONPATH", "")
        os.environ["PYTHONPATH"] = os.pathsep.join(filter(None, (str(SHARED), inherited)))
        # The frozen factor declarations must come from the canonical objects.
        original = os.environ["LEAN_PATH"]
        libraries = original.split(os.pathsep)
        first_shared = libraries.index(str(REVIEW / "Below-integration" / "objects"))
        libraries[first_shared:first_shared] = map(str, SHARED_OBJECTS)
        if light:
            libraries.insert(0, str(HERE / "objects-light"))
        os.environ["LEAN_PATH"] = os.pathsep.join(dict.fromkeys(libraries))
        try:
            return guard(command, **options)
        finally:
            os.environ["LEAN_PATH"] = original
            os.environ["PYTHONPATH"] = inherited

    check.run = run
    return shared.compile_module(module, retry=retry, native=module.endswith("Native"))


@contextmanager
def module_lock(module):
    locks = HERE / "objects" / ".locks"
    locks.mkdir(parents=True, exist_ok=True)
    with (locks / f"{module}.lock").open("a+b") as lock:
        if os.name == "nt":
            import msvcrt
            while True:
                try:
                    msvcrt.locking(lock.fileno(), msvcrt.LK_NBLCK, 1)
                    break
                except OSError:
                    time.sleep(0.5)
        else:
            import fcntl
            fcntl.flock(lock, fcntl.LOCK_EX)
        yield


def build(module, log, retry):
    if source(module) is None:
        raise FileNotFoundError(f"Emit {module} before staging it.")
    if current(module):
        return
    for dep in dependencies(module):
        if source(dep):
            build(dep, log, retry)
    args = [sys.executable, "-B", str(HERE / "stage.py"), "--one", module]
    if retry:
        args.append("--retry")
    with subprocess.Popen(args, cwd=HERE, stdout=subprocess.PIPE,
                          stderr=subprocess.STDOUT, text=True, encoding="utf-8") as child:
        for line in child.stdout:
            print(line, end="", flush=True)
            log.write(line)
            log.flush()
        if child.wait():
            raise SystemExit(child.returncode)


def refresh_status():
    from common import Q, dump

    rows = load(HERE / "columns-29.json")
    report = []
    for i, row in enumerate(rows, 1):
        prefix = f"BelowCert29R{i:02}"

        def accepted(name):
            # The guarded stager publishes objects only after all printed audits pass.
            return source(name) is not None and current(name)

        def circles(suffix):
            path = GENERATED / f"{prefix}Packs{suffix}.json"
            if not path.is_file():
                return 0
            caps = load(path)["caps"]
            verified = {name for name in set(caps.values()) if accepted(name)}
            return sum(name in verified for name in caps.values())

        report.append({
            "row": i,
            "interval": [str(Q(row[k])) for k in ("left", "upper")],
            "circles_done": circles(""),
            "circles_total": len(row["caps"]),
            "scalar": accepted(prefix + "Scalar"),
            "inward": accepted(prefix + "Inward"),
            "factors": accepted(prefix + "Factors"),
            "theorem": accepted(prefix),
            "axioms_clean": accepted(prefix),
            "native_circles_done": circles("Native"),
            "native_inward": accepted(prefix + "InwardNative"),
            "native_theorem": accepted(prefix + "Native"),
        })
    dump(HERE / "status-29.json", report)


def main():
    sys.stdout.reconfigure(encoding="utf-8")
    sys.stderr.reconfigure(encoding="utf-8")
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group(required=True)
    mode.add_argument("--rows", nargs="+", type=int, choices=range(1, COUNT + 1))
    mode.add_argument("--pilot", type=int, choices=range(1, COUNT + 1))
    mode.add_argument("--all", action="store_true")
    mode.add_argument("--shared", action="store_true")
    mode.add_argument("--factors", action="store_true")
    mode.add_argument("--status", action="store_true")
    mode.add_argument("--one", help=argparse.SUPPRESS)
    parser.add_argument("--track", choices=("kernel", "native"), default="native")
    parser.add_argument("--retry", action="store_true")
    parser.add_argument("--jobs", type=int, choices=range(1, 4), default=1)
    args = parser.parse_args()
    if args.one:
        with module_lock(args.one):
            return 0 if current(args.one) else guarded_compile(args.one, args.retry)
    if args.status:
        refresh_status()
        return 0

    log_dir = HERE / "logs"
    log_dir.mkdir(exist_ok=True)
    if args.shared or args.factors:
        name = "shared" if args.shared else "factors"
        with (log_dir / f"{name}.log").open("a", encoding="utf-8") as log:
            build("BelowCert29FactorIrreducibility", log, args.retry)
            if args.shared:
                build("Integrated29", log, args.retry)
        refresh_status()
        return 0

    def run_row(i):
        name = f"{args.track}-row{i:02}"
        suffix = "Native" if args.track == "native" else ""
        start = time.monotonic()
        with (log_dir / f"{name}.log").open("a", encoding="utf-8") as log:
            try:
                build(f"BelowCert29R{i:02}{suffix}", log, args.retry)
            except SystemExit as error:
                print(f"{name}: check failed with exit {error.code}", flush=True)
                return i, error.code
            line = f"{name}: passed in {time.monotonic() - start:.2f} s\n"
            print(line, end="", flush=True)
            log.write(line)
        return i, 0

    if args.pilot:
        start = time.monotonic()
        prefix = f"BelowCert29R{args.pilot:02}"

        def branch(component):
            with (log_dir / f"pilot-{args.pilot:02}-{component}.log").open("a", encoding="utf-8") as log:
                build(prefix + component, log, args.retry)

        suffix = "Native" if args.track == "native" else ""
        with ThreadPoolExecutor(max_workers=args.jobs) as pool:
            tasks = [pool.submit(branch, component) for component in
                     ("Factors", "Inward" + suffix, "Circles" + suffix)]
            for task in as_completed(tasks):
                task.result()
        _, code = run_row(args.pilot)
        refresh_status()
        if not code:
            print(f"Pilot row {args.pilot:02}: passed in {time.monotonic() - start:.2f} s", flush=True)
        return code

    indices = list(args.rows or range(1, COUNT + 1))
    suffix = "Native" if args.track == "native" else ""
    pending = [i for i in indices if not current(f"BelowCert29R{i:02}{suffix}")]
    completed = len(indices) - len(pending)
    start = time.monotonic()
    initial = completed
    failed = []
    progress = log_dir / f"{args.track}-progress.log"

    def report(line):
        print(line, flush=True)
        with progress.open("a", encoding="utf-8") as log:
            log.write(f"{datetime.now().astimezone().isoformat(timespec='seconds')} {line}\n")

    report(f"Starting with {completed}/{len(indices)} {args.track} rows passed, "
           f"up to {args.jobs} guarded checks")
    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        tasks = [pool.submit(run_row, i) for i in pending]
        for task in as_completed(tasks):
            i, code = task.result()
            if code:
                failed.append(i)
                continue
            completed += 1
            refresh_status()
            if completed % 5 == 0 or completed == len(indices):
                rate = 3600 * (completed - initial) / (time.monotonic() - start)
                report(f"{completed}/{len(indices)} {args.track} rows passed, "
                       f"{rate:.1f} rows/hour this run")
    if failed:
        report(f"Failed {args.track} rows: {', '.join(map(str, sorted(failed)))}")
        return 1
    if args.all:
        module = "BelowCertificates29" + args.track.capitalize()
        with (log_dir / f"{module}.log").open("a", encoding="utf-8") as log:
            build(module, log, args.retry)
        if args.track == "native":
            from native_provenance import audited_native, receipt_path
            if not audited_native(module):
                raise SystemExit("The final native dependency audit failed.")
            print(f"Final native dependency audit passed: {receipt_path(artifact(module))}", flush=True)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
