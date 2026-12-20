"""Stage the compact 29-row pipeline through the existing guarded Lean compiler.

Modules in generated/ are checked on the native track (objects-native, native audit).
Hand-written modules in this folder are kernel-checked (objects, standard axioms only).
Exit code 75 from the guard means "retry later"; --retry keeps waiting.
"""

import argparse
from concurrent.futures import ThreadPoolExecutor, as_completed
from contextlib import contextmanager
from functools import cache
import importlib.util
import os
import re
import subprocess
import sys
import time

from common import COUNT, GENERATED, HERE, OLD, REVIEW, SHARED, load

OBJECTS = HERE / "objects"
NATIVE_OBJECTS = HERE / "objects-native"
LEAN = HERE.parents[3] / "godel-monodromy" / "lean"
LOGS = HERE / "logs"
EXTRA_OBJECTS = (
    OBJECTS, NATIVE_OBJECTS, OLD / "objects", OLD / "objects-native",
    SHARED / "objects", SHARED / "factors" / "objects",
    REVIEW / "Below-integration" / "objects", REVIEW / "Below-energy" / "objects",
    REVIEW / "Below-coefficients", REVIEW / "Below-radial" / "objects",
    REVIEW / "Below-smyth" / "objects", REVIEW / "Nine-circles-lean" / "objects34",
)


def source(module):
    return next((p for p in (HERE / f"{module}.lean", GENERATED / f"{module}.lean")
                 if p.is_file()), None)


def native(module):
    path = source(module)
    return path is not None and path.parent == GENERATED


def artifact(module):
    return (NATIVE_OBJECTS if native(module) else OBJECTS) / f"{module}.olean"


@cache
def dependencies(module):
    return re.findall(r"^import (\w+)", source(module).read_text(encoding="utf-8"), re.M)


def current(module):
    path = artifact(module)
    if not path.is_file() or path.stat().st_mtime_ns < source(module).stat().st_mtime_ns:
        return False
    if native(module):
        from native_provenance import receipt_path, sha256, valid_inputs
        try:
            receipt = load(receipt_path(path))
            if receipt["object_sha256"] != sha256(path) or not valid_inputs(receipt):
                return False
        except (OSError, ValueError, KeyError):
            return False
    return all(current(dep) and artifact(dep).stat().st_mtime_ns <= path.stat().st_mtime_ns
               for dep in dependencies(module) if source(dep))


def guarded_compile(module, retry):
    spec = importlib.util.spec_from_file_location("boyd_shared_stage", SHARED / "stage.py")
    shared = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(shared)
    shared.HERE = HERE
    shared.OBJECTS = OBJECTS
    shared.NATIVE_OBJECTS = NATIVE_OBJECTS
    shared.NATIVE_KERNEL = NATIVE_OBJECTS / "kernel"
    shared.NATIVE_CODE = HERE / "native-code"
    if os.environ.get("BOYD_LEAN_PRIORITY") == "1":
        shared.SHARED.add(module)

    sys.path.insert(0, str(LEAN / "GodelMonodromy/BoydClean/Reciprocal"))
    import check

    guard = check.run

    def run(command, **options):
        inherited = os.environ.get("PYTHONPATH", "")
        os.environ["PYTHONPATH"] = os.pathsep.join(filter(None, (str(SHARED), inherited)))
        original = os.environ["LEAN_PATH"]
        libraries = original.split(os.pathsep)
        first = libraries.index(str(REVIEW / "Below-integration" / "objects"))
        libraries[first:first] = map(str, EXTRA_OBJECTS)
        os.environ["LEAN_PATH"] = os.pathsep.join(dict.fromkeys(libraries))
        try:
            return guard(command, **options)
        finally:
            os.environ["LEAN_PATH"] = original
            os.environ["PYTHONPATH"] = inherited

    check.run = run
    return shared.compile_module(module, retry=retry, native=native(module))


@contextmanager
def module_lock(module):
    locks = OBJECTS / ".locks"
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
    start = time.monotonic()
    with subprocess.Popen(args, cwd=HERE, stdout=subprocess.PIPE,
                          stderr=subprocess.STDOUT, text=True, encoding="utf-8") as child:
        for line in child.stdout:
            print(line, end="", flush=True)
            log.write(line)
            log.flush()
        if child.wait():
            raise SystemExit(child.returncode)
    line = f"{module}: staged in {time.monotonic() - start:.2f} s\n"
    print(line, end="", flush=True)
    log.write(line)


def main():
    sys.stdout.reconfigure(encoding="utf-8")
    sys.stderr.reconfigure(encoding="utf-8")
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("modules", nargs="*", help="modules to stage with their dependencies")
    parser.add_argument("--rows", nargs="+", type=int, choices=range(1, COUNT + 1),
                        help="stage BC29cRNN for these rows")
    parser.add_argument("--all", action="store_true", help="all rows, then the final theorem")
    parser.add_argument("--one", help=argparse.SUPPRESS)
    parser.add_argument("--retry", action="store_true")
    parser.add_argument("--jobs", type=int, choices=range(1, 4), default=1)
    args = parser.parse_args()
    if args.one:
        with module_lock(args.one):
            return 0 if current(args.one) else guarded_compile(args.one, args.retry)
    LOGS.mkdir(exist_ok=True)
    targets = list(args.modules)
    rows = list(range(1, COUNT + 1)) if args.all else (args.rows or [])
    targets += [f"BC29cR{i:02}" for i in rows]
    failed = []

    def stage(module):
        with (LOGS / f"{module}.log").open("a", encoding="utf-8") as log:
            try:
                build(module, log, args.retry)
                return module, 0
            except SystemExit as error:
                return module, error.code or 1

    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        for task in as_completed([pool.submit(stage, m) for m in targets]):
            module, code = task.result()
            print(f"{module}: {'passed' if not code else f'failed ({code})'}", flush=True)
            if code:
                failed.append(module)
    if failed:
        return 1
    if args.all:
        _, code = stage("BelowCertificates29c")
        return code
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
