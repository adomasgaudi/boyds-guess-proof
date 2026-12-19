"""Run individual Lean modules through the existing Windows compiler guard."""

import argparse
from contextlib import redirect_stderr
import io
import json
import os
from pathlib import Path
import re
import sys
import time

from native_provenance import audited_native, file_ref, linked_inputs, pin_library, receipt_path, write_json

HERE = Path(__file__).resolve().parent
REVIEW = HERE.parent
LEAN = HERE.parents[3] / "godel-monodromy" / "lean"
OBJECTS = HERE / "objects"
NATIVE_OBJECTS = HERE / "objects-native"
NATIVE_KERNEL = NATIVE_OBJECTS / "kernel"
NATIVE_CODE = HERE / "native-code"
THROUGHPUT = HERE / "generated-throughput"
LIGHT_MODULE = re.compile(r"BelowCertTaylorThroughput(?:R\d{2}C\d{2}N\d{2}(?:V2)?|Probe\w*)Native")
TAYLOR_PLUGIN = NATIVE_CODE / "BelowCertTaylorThroughputLinked.dll"
SHARED = {
    "BelowCertArithmetic", "BelowCertBridge", "BelowCertCircle", "BelowCertFormula",
    "BelowCertScalar", "BelowCertInward", "BelowCertInwardCheck", "BelowCertSchur", "BelowCertExclusions",
    "BelowCertPrimitivity", "BelowCertAuxData", "BelowCertModular", "BelowCertFastLog",
    "BelowCertTaylor", "BelowCertTaylorCompute", "BelowCertTaylorLog", "BelowCertTaylorCap",
    "BelowCertTaylorDataCompute", "BelowCertTaylorData",
    "BelowCertCircleTreeNative", "BelowCertNativeRuntime", "BelowCertNativeRuntimeSoundNative",
    "BelowCertNativeRuntimeLiftNative",
    "BelowCertTaylorThroughputCompute", "BelowCertTaylorThroughputSound",
    "BelowCertTaylorThroughputLinked",
    "BelowCertTaylorThroughputHarmonic",
}


def compile_module(module, retry=False, native=False, kernel_dep=False, emit_c=False, dynlibs=(),plugins=(),
                   light_arithmetic=False, row_wrapper=False, row_data_profile=False):
    sys.dont_write_bytecode = True
    sys.path.insert(0, str(LEAN / "GodelMonodromy/BoydClean/Reciprocal"))
    from check import run

    scratch_source = HERE / "generated-native-kernel" / f"{module}.lean"
    candidates = (((scratch_source,) if kernel_dep else ()) + (
                               HERE / f"{module}.lean", HERE / "factors" / f"{module}.lean",
                               HERE / "generated" / f"{module}.lean",
                               REVIEW / "Below-integration" / f"{module}.lean",
                               REVIEW / "Nine-circles-lean" / f"{module}.lean"))
    if light_arithmetic or row_wrapper:
        candidates = (THROUGHPUT / f"{module}.lean",)
    source = next((p for p in candidates if p.is_file()), None)
    if source is None:
        raise FileNotFoundError(f"No source for {module}")
    folder = NATIVE_CODE/"oleans" if emit_c else NATIVE_OBJECTS if native else NATIVE_KERNEL if kernel_dep else OBJECTS
    folder.mkdir(parents=True, exist_ok=True)
    target = folder / (module + ".olean")
    if row_data_profile and target.is_file():
        return 0
    canonical_circle = native and re.fullmatch(r"BelowCertR\d{2}CirclesNative", module)
    canonical_assembly = native and re.fullmatch(r"BelowCertR\d{2}Native", module)
    pending = folder / f"{module}.{os.getpid()}.pending.olean"
    libraries = [
        OBJECTS, HERE / "factors" / "objects", REVIEW / "Below-integration" / "objects",
        REVIEW / "Nine-integration" / "objects",
        REVIEW / "Nine-circles-lean" / "objects-rows12",
        REVIEW / "Nine-factors-lean" / "objects",
        LEAN / ".lake/build/lib/lean",
        *LEAN.glob(".lake/packages/*/.lake/build/lib/lean"),
    ]
    if module in {"Integrated", "BelowCertAssemblyPlan", "BelowCertificatesNative"}:
        # Match the checked ProofChain's worker caches before the project libraries.
        index = libraries.index(REVIEW / "Nine-integration" / "objects")
        libraries[index:index] = [
            REVIEW / "Below-energy" / "objects",
            REVIEW / "Below-coefficients",
            REVIEW / "Below-radial" / "objects",
            REVIEW / "Below-smyth" / "objects",
            REVIEW / "Nine-circles-lean" / "objects34",
        ]
    if native or kernel_dep:
        libraries.insert(1, NATIVE_KERNEL)
    if native:
        libraries.insert(0, NATIVE_OBJECTS)
        libraries.append(NATIVE_CODE/"oleans")
    if light_arithmetic:
        libraries = [NATIVE_OBJECTS, NATIVE_KERNEL, OBJECTS, NATIVE_CODE/"oleans"]
    os.chdir(LEAN)
    os.environ["LEAN_PATH"] = os.pathsep.join(map(str, libraries))
    os.environ["PATH"] = os.pathsep.join((str(Path.home() / ".elan/bin"), os.environ["PATH"]))
    kernel_queue = os.environ.get("BOYD_KERNEL_QUEUE", "0")
    normal_native_queue = os.environ.get("BOYD_NORMAL_NATIVE_QUEUE") == "1"
    priority = kernel_queue != "1" and not normal_native_queue and (
        row_wrapper or row_data_profile or canonical_assembly or module in SHARED or source.parent == HERE / "factors"
    )
    transition = None
    if native and re.fullmatch(r"BelowCert(?:R\d{2}(?:Pack\d+|C\d{2}[NP]?\d*|Circles)|"
                              r"Taylor(?:R\d{2}Pack\d+(?:Arithmetic)?|ThroughputR\d{2}C\d{2}N\d{2}(?:V2)?))Native",module):
        transition = NATIVE_CODE/f"hold-circle-dispatch-{os.getppid()}"
    elif os.environ.get("BOYD_STAGE_MEASURE") == "1" and re.fullmatch(
            r"BelowCertR\d{2}(?:Scalar|Factors|InwardNative|Native)", module):
        transition = NATIVE_CODE/f"hold-component-dispatch-{os.getppid()}"
    if transition is not None:
        if transition.is_file():
            print(f"Waiting to admit {module} during its batch handoff.",flush=True)
        while transition.is_file():
            time.sleep(2)
    if native and not priority and not plugins and "Pilot" not in module and not module.endswith("InwardNative"):
        hold = NATIVE_CODE/"hold-row-admission"
        if hold.is_file():
            print(f"Waiting to admit {module} during the shared native compiler benchmark.",flush=True)
        while hold.is_file():
            time.sleep(2)
    if priority:
        os.environ["BOYD_LEAN_PRIORITY"] = "1"
    else:
        os.environ.pop("BOYD_LEAN_PRIORITY", None)
    code = ["-c", str(NATIVE_CODE/f"{module}.c")] if emit_c else []
    records = [pin_library(dll) for dll in (*dynlibs, *plugins)]
    libraries_flags = [
        f"--{option}={record['loaded']['path']}"
        for option, record in zip(["load-dynlib"] * len(dynlibs) + ["plugin"] * len(plugins), records, strict=True)
    ]
    audit_flags = ["-Dpp.fullNames=true", "-Dpp.privateNames=true"] if module == "BelowCertificatesNative" else []
    command = ["lean", "-j1" if light_arithmetic else "-j2", *libraries_flags, *audit_flags,
               "--root=" + str(source.parent), str(source),
               "-o", str(pending), *code]
    start = time.monotonic()
    print(f"Guarded {'priority ' if priority else ''}check of {module}", flush=True)
    source_text = source.read_text(encoding="utf-8-sig")
    c_source = file_ref(source) if emit_c else None
    if light_arithmetic:
        imports = re.findall(r"^\s*import\s+([^\n]+)", source_text, re.M)
        expected = ["BelowCertTaylorThroughputLinked" if plugins else "BelowCertTaylorThroughputCompute"]
        if imports != expected or (plugins and plugins != (TAYLOR_PLUGIN.resolve(),)) or dynlibs:
            raise ValueError(f"{module} does not match the light arithmetic import profile")
    if canonical_circle and audited_native(module):
        return 0
    if light_arithmetic and audited_native(module):
        if audited_native(module, source=source, libraries=[str(path) for path in plugins]):
            return 0
        raise ValueError(f"{module} already has a passing audit for different build inputs.")
    required = sum(line.startswith("#print axioms ") for line in source_text.splitlines())
    timed = """
import os
import subprocess
import sys
import threading
import time
import json
from pathlib import Path
sys.stdout.reconfigure(encoding="utf-8", errors="replace")
sys.path.insert(0, sys.argv[1])
from axiom_audit import allowed, records
from native_provenance import audit_matches, pass_line, receipt_path, sha256, snapshot, valid_inputs, write_json
native = sys.argv[2] == '1'
measure = native or os.environ.get("BOYD_STAGE_MEASURE") == "1"
required = int(sys.argv[3])
if sys.argv[5] == '1':
    sys.path.insert(0, sys.argv[4])
    from windows_guard import GIB, memory_available
    try:
        _, commit = memory_available()
    except OSError as error:
        print(f"Lean not started: commit headroom unavailable ({error})", flush=True)
        raise SystemExit(75)
    if commit < 6 * GIB:
        print(f"Lean not started: kernel queue needs 6 GiB of commit headroom ({commit/GIB:.1f} GiB available)", flush=True)
        raise SystemExit(75)
source, pending_artifact = map(Path, sys.argv[6:8])
libraries = json.loads(sys.argv[8])
transition = os.environ.get("BOYD_CIRCLE_TRANSITION")
if transition and Path(transition).is_file():
    raise SystemExit(75)
audit = snapshot(source, libraries) if native else None
if native:
    if not valid_inputs(audit):
        raise SystemExit("Native build inputs changed before Lean started.")
    for lib in libraries:
        print("Native library " + json.dumps(lib), flush=True)
start = time.monotonic()
process = subprocess.Popen(sys.argv[9:], stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                           text=True, encoding="utf-8", errors="replace")
peak = [0, 0]
finished = threading.Event()
def sample_memory():
    try:
        import psutil
        root = psutil.Process(process.pid)
        while not finished.is_set():
            try:
                usage = [p.memory_info() for p in [root, *root.children(recursive=True)]]
                peak[0] = max(peak[0], sum(m.rss for m in usage))
                peak[1] = max(peak[1], sum(getattr(m, 'private', 0) for m in usage))
            except psutil.Error:
                pass
            finished.wait(0.10)
    except (ImportError, OSError):
        pass
if measure:
    memory = threading.Thread(target=sample_memory, daemon=True)
    memory.start()
results = []
for line in process.stdout:
    print(line, end="", flush=True)
    results.append(line)
status = process.wait()
finished.set()
if measure:
    memory.join()
    if peak[0]:
        print(f"Lean peak sampled working set {peak[0]/1024**2:.0f} MiB", flush=True)
    if peak[1]:
        print(f"Lean peak sampled private commit {peak[1]/1024**2:.0f} MiB", flush=True)
audits = list(records(''.join(results)))
unexpected = sorted({a for _, xs in audits for a in xs if not allowed(a, native)})
incorrect_names = native and not audit_matches(audit["expected"], [name for name, _ in audits])
if status == 0 and (unexpected or len(audits) < required or incorrect_names):
    if unexpected:
        print(f"Unexpected axioms in a certificate audit: {unexpected}", flush=True)
    if len(audits) < required:
        print(f"Missing axiom audit: expected {required}, received {len(audits)}", flush=True)
    if incorrect_names:
        print(f"Audit declarations do not match {audit['expected']}", flush=True)
    status = 1
if native and status == 0 and audits:
    if not valid_inputs(audit):
        raise SystemExit("Native build inputs changed while Lean was running.")
    object_hash = sha256(pending_artifact)
    audit.update(exit=0, object_sha256=object_hash, axioms=dict(audits),
                 **{"pass": pass_line(source.stem, object_hash)})
    write_json(receipt_path(pending_artifact), audit)
print(f"Lean compiler elapsed {time.monotonic() - start:.2f} s", flush=True)
raise SystemExit(status)
"""
    if transition is None:
        os.environ.pop("BOYD_CIRCLE_TRANSITION", None)
    else:
        os.environ["BOYD_CIRCLE_TRANSITION"] = str(transition)
    last_notice = float("-inf")
    while True:
        while transition is not None and transition.is_file():
            time.sleep(2)
        diagnostics = io.StringIO()
        with redirect_stderr(diagnostics):
            result = run([sys.executable, "-B", "-c", timed, str(HERE), str(int(native)), str(required),
                          sys.path[0], kernel_queue, str(source), str(pending), json.dumps(records),
                          *command], light=light_arithmetic and not normal_native_queue)
        now = time.monotonic()
        if result != 75 or not retry or now-last_notice >= 60:
            print(diagnostics.getvalue(), end="", file=sys.stderr, flush=True)
            last_notice = now
        if result != 75 or not retry:
            break
        time.sleep(2 if light_arithmetic else 5 if priority else 15 if native or kernel_dep else 60)
    if result == 0 and emit_c and file_ref(source) != c_source:
        print(f"{module}: source changed while emitting C", flush=True)
        result = 1
    if result == 0:
        if ((canonical_circle or light_arithmetic) and audited_native(module)
                or row_data_profile and target.is_file()):
            print(f"{module}: retaining the previously audited object", flush=True)
            receipt_path(pending).unlink(missing_ok=True)
        else:
            pending.replace(target)
            evidence = receipt_path(pending)
            if native and evidence.is_file():
                evidence.replace(receipt_path(target))
                receipt = json.loads(receipt_path(target).read_text(encoding="utf-8"))
                for lib in linked_inputs(receipt):
                    print("Published native library " + json.dumps(lib), flush=True)
                print(receipt["pass"], flush=True)
            if emit_c:
                write_json((NATIVE_CODE/f"{module}.c.build.json"),
                           {"source":c_source, "generated":file_ref(NATIVE_CODE/f"{module}.c")})
        pending.unlink(missing_ok=True)
    else:
        pending.unlink(missing_ok=True)
    receipt_path(pending).unlink(missing_ok=True)
    print(f"{module}: exit {result}, elapsed {time.monotonic() - start:.2f} s", flush=True)
    if module.startswith("BelowCertR") and module[10:11].isdigit():
        from status import refresh
        try:
            refresh()
        except OSError as error:
            print(f"Status refresh deferred: {error}",flush=True)
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("modules", nargs="+")
    parser.add_argument("--retry", action="store_true", help="wait on guard exit 75")
    track = parser.add_mutually_exclusive_group()
    track.add_argument("--native", action="store_true", help="compile Native modules into objects-native")
    track.add_argument("--kernel-dep", action="store_true", help="stage a missing kernel dependency separately")
    parser.add_argument("--emit-c",action="store_true",help="publish compiler C output in native-code")
    parser.add_argument("--load-dynlib",type=Path,action="append",default=[])
    parser.add_argument("--plugin",type=Path,action="append",default=[])
    profile = parser.add_mutually_exclusive_group()
    profile.add_argument("--light-arithmetic", action="store_true", help="use extra slots for core-only Taylor packs")
    profile.add_argument("--row-wrapper", action="store_true", help="stage the throughput row with the normal guard")
    profile.add_argument("--row-data", action="store_true", help="prioritize the throughput row's shared data dependency")
    args = parser.parse_args()
    dynlibs = tuple(path.resolve(strict=True) for path in args.load_dynlib)
    plugins = tuple(path.resolve(strict=True) for path in args.plugin)
    if (dynlibs or plugins) and not args.native:
        parser.error("precompiled code is loaded only for native checks")
    for module in args.modules:
        if module.endswith("Native") != args.native:
            parser.error("Native-suffixed modules must use --native, and --native requires that suffix")
        if args.light_arithmetic and (not args.native or not LIGHT_MODULE.fullmatch(module)):
            parser.error("--light-arithmetic is reserved for the generated Taylor arithmetic packs")
        if args.row_wrapper and (not args.native or not re.fullmatch(r"BelowCertR\d{2}CirclesNative", module)):
            parser.error("--row-wrapper requires a canonical native circle module")
        if args.row_data and (not args.kernel_dep or not re.fullmatch(r"BelowCertRowData\d{2}", module)):
            parser.error("--row-data requires a frozen row-data kernel dependency")
        if result := compile_module(module, args.retry, args.native, args.kernel_dep, args.emit_c,dynlibs,plugins,
                                    args.light_arithmetic,args.row_wrapper,args.row_data):
            return result
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
