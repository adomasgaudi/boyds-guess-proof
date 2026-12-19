"""Check each ready frozen row in the isolated native track."""

import argparse
import ast
from concurrent.futures import FIRST_COMPLETED, ThreadPoolExecutor, wait
from datetime import datetime
import io
import json
import os
import re
import subprocess
import sys
import threading
import time

from data import row_data
from emit_circle_bundle import emit as emit_bundle
from emit_circles import module
from emit_factors import emit as emit_factors
from emit_inward import emit as emit_inward
from emit_row import emit as emit_row, emit_assembly, emit_assembly_plan, emit_native_block, native_block_names
from emit_scalar import emit as emit_scalar
from generate import Box, DEN, OUTPUT, Q, SCALE, estimate, exp_box, source_rows
from native_provenance import audited_native, linked_inputs
from pack_circles import NATIVE_MAX_CELLS, plan, write_changed
from scalars import row_witness
from stage import HERE, NATIVE_CODE, NATIVE_KERNEL, OBJECTS, REVIEW, THROUGHPUT


LOGS = HERE/"rows-native"
SCRATCH = HERE/"generated-native-kernel"
FIRST = (65,1,2,3,11,12,19,20,21,22,23,29,30,*range(38,46),*range(47,53),*range(56,60))


def log(message, output=None):
    print(f"{datetime.now().astimezone().isoformat(timespec='seconds')} {message}",
          file=output or sys.stdout, flush=True)


def witness_path(index,cap):
    return OUTPUT/f"row{index:02}_circle{cap:02}.json"


def ready(index,row):
    return all(witness_path(index,j).is_file() for j in range(len(row["caps"])))


def existing_kernel(name):
    return any((base/f"{name}.olean").is_file() for base in (
        OBJECTS, NATIVE_KERNEL, HERE/"factors"/"objects", REVIEW/"Below-integration"/"objects"
    ))


class CheckFailed(RuntimeError):
    def __init__(self, module_name, lines, status):
        super().__init__(f"{module_name} exited {status}")
        self.module_name = module_name
        self.lines = lines


def check(name, output, native=True, force=False, profile=None, monitor=None, row=None):
    if not native and not force and existing_kernel(name):
        return 0.0
    try:
        import psutil
    except ImportError:
        psutil = None
    if psutil is not None:
        for worker in psutil.process_iter(["cmdline"],ad_value=[]):
            argv = worker.info["cmdline"] or []
            if argv and argv[-1] == name and any(os.path.basename(arg) == "stage.py" for arg in argv):
                log(f"Waiting for the existing guarded check of {name}",output)
                while True:
                    try:
                        worker.wait(timeout=15)
                        break
                    except psutil.TimeoutExpired:
                        if not native and not force and existing_kernel(name):
                            return 0.0
                        continue
                    except psutil.NoSuchProcess:
                        break
    if not native and not force and existing_kernel(name):
        return 0.0
    roots = (THROUGHPUT,) if profile in ("--light-arithmetic", "--row-wrapper") else (OUTPUT, HERE)
    source = next((base/f"{name}.lean" for base in roots if (base/f"{name}.lean").is_file()),None)
    track = "--native" if native else "--kernel-dep"
    flags = []
    if native and source is not None:
        code = source.read_text(encoding="utf-8")
        if "import BelowCertNativeRuntimeSoundNative" in code or ".checkLinked " in code:
            flags = ["--plugin",str(NATIVE_CODE/"BelowCertNativeRuntime.dll")]
    if native and not force and source is not None and audited_native(name, source=source, libraries=flags[1::2]):
        return 0.0
    if profile:
        flags.append(profile)
    command = [sys.executable,"-B",str(HERE/"stage.py"),track,"--retry",*flags,name]
    lines = []
    env = {**os.environ, "BOYD_STAGE_MEASURE": "1"} if monitor is not None else None
    with subprocess.Popen(command, cwd=HERE, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                          encoding="utf-8", errors="replace", env=env) as process:
        if monitor is not None:
            monitor.register(process.pid, row)
        try:
            for line in process.stdout:
                output.write(line)
                output.flush()
                lines.append(line)
            status = process.wait()
        finally:
            if monitor is not None:
                monitor.unregister(process.pid)
    if status:
        raise CheckFailed(name,lines,status)
    if native and not audited_native(name):
        raise CheckFailed(name, lines + ["Native object has no complete passing build audit.\n"], 1)
    return next((float(line.split()[3]) for line in lines if line.startswith("Lean compiler elapsed ")),0.0)


def cells_failure(index,row,caps,error,output):
    name = error.module_name
    src = OUTPUT/f"{name}.lean"
    if not src.is_file():
        return
    diagnostics = "".join(error.lines)
    cap = None
    source = src.read_text(encoding="utf-8")
    if loc := re.search(rf"{re.escape(name)}\.lean:(\d+):\d+: error:", diagnostics):
        prefix = source.splitlines()[:int(loc[1])]
        cap = next((int(line.split()[-1]) for line in reversed(prefix) if line.startswith("-- Cap ")),None)
        if cap is None:
            cap = next((int(m[1]) for line in reversed(prefix)
                        if (m := re.fullmatch(r"namespace TaylorR\d{2}C(\d{2})Native",line))),None)
    if cap is None and (match := re.search(r"C(\d{2})", name[12:])):
        cap = int(match[1])
    attempted = [cap] if cap is not None else caps
    if "Tactic `native_decide` evaluated that the proposition" not in diagnostics or not attempted:
        return
    failure = {"row":index,"caps":attempted,"module":name,"interval":[row["left"],row["upper"]]}
    write_changed(LOGS/f"{index:02}.cell-failure.json",json.dumps(failure,indent=2)+"\n")
    if "Taylor" in name:
        from taylor_circles import point_estimate

        for j in attempted:
            scope = f"TaylorR{index:02}C{j:02}Native"
            if f"namespace {scope}\n" not in source:
                continue
            data = source.split(f"namespace {scope}\n",1)[1].split(f"\nend {scope}",1)[0]
            estimates = []
            for symbol in ("tHarm","tWeights","tCells"):
                pattern = rf"def {symbol} : [^\n]+ := (\[[^\]]*\])" if symbol!="tWeights" else (
                    rf"def {symbol} : [^\n]+ := (\[[\s\S]*?\])(?=\s+def tCells)")
                match = re.search(pattern,data)
                if match is None:
                    break
                estimates.append(ast.literal_eval(match[1]))
            target = re.search(r"Taylor\.(?:cellsOK|fastCellsOK) tHarm tWeights \((-?\d+)\)",data)
            if len(estimates)!=3 or target is None:
                continue
            harmonic,weights,partition = estimates
            target = int(target[1])
            for l,u in partition:
                c = (l+u)//2
                bound = point_estimate(harmonic,weights,c,u-c)
                if bound>target:
                    failure.update(cap=j,cell=[l,u],scale=2**112,bound=bound,target=target)
                    write_changed(LOGS/f"{index:02}.cell-failure.json",json.dumps(failure,indent=2)+"\n")
                    log(f"FAILED row {index:02} cap {j:02}, cosine cell [{l},{u}]/2^112, "
                        f"computed bound {bound}, target {target}",output)
                    return
        log(f"Native Taylor evaluation failed in row {index:02}, caps {attempted}, module {name}. "
            "The exact replay did not reproduce a failed cell. See the Lean diagnostic above.",output)
        return
    harmonic = [0,2*DEN,*(2*c for c in row["gamma"])]
    weights = [(p[::-1],w) for p,w in row["weights"]]
    for j in attempted:
        y,b = map(Q,row["caps"][j])
        radius = exp_box(-y)
        target = (2*DEN*b*SCALE).__floor__()
        groups = json.loads(witness_path(index,j).read_text(encoding="utf-8"))
        for sign,group in zip((-1,1),groups,strict=True):
            for l,u,centered in group:
                bound = estimate(radius,Box(l,u),sign,weights,harmonic)[int(centered)]
                if bound>target:
                    failure.update(cap=j,sign=sign,cell=[l,u],scale=SCALE,centered=centered,bound=bound,target=target)
                    write_changed(LOGS/f"{index:02}.cell-failure.json",json.dumps(failure,indent=2)+"\n")
                    log(f"FAILED row {index:02} cap {j:02}, chart {sign}, cell [{l},{u}]/2^48, "
                        f"centered {centered}, computed bound {bound}, target {target}",output)
                    return
    log(f"Native decision failed in row {index:02}, caps {attempted}, module {name}. "
        "The Python replay accepted each frozen bound. See the Lean diagnostic above.",output)


def run_row(index,row,factors,max_cells,max_caps,only_packs,compiled,split,circle_only,taylor):
    prefix = f"BelowCertR{index:02}"
    start = time.monotonic()
    compiler = 0.0
    caps = []
    with (LOGS/f"{index:02}.log").open("a",encoding="utf-8") as output:
        upper_end = ")" if row.get("open_upper",False) else "]"
        log(f"row {index:02} m/d in [{row['left']}, {row['upper']}{upper_end}",output)
        try:
            compiler += check(row_data(index),output,native=False)
            done = 0
            if taylor:
                from emit_taylor import harmonic_module
                from emit_taylor_native import harmonic_source, plan as taylor_plan

                manifest = OUTPUT/f"{prefix}PacksNative.json"
                old = json.loads(manifest.read_text(encoding="utf-8"))["caps"] if manifest.is_file() else {}
                prior = {}
                verified = {}
                for cap,dep in old.items():
                    if audited_native(dep, verified=verified):
                        prior[cap] = dep
                packs,coverage = taylor_plan(index,row,prior,max_cells)
                write_changed(manifest,json.dumps({"caps":coverage},indent=2)+"\n")
                if packs:
                    harmonic = harmonic_module(index)
                    if not existing_kernel(harmonic):
                        write_changed(SCRATCH/f"{harmonic}.lean",harmonic_source(index,row))
                        compiler += check(harmonic,output,native=False)
                done = len(prior)
                for arithmetic,cap_proof,details in packs:
                    caps = [j for j,_ in details]
                    log(f"row {index:02} checking Taylor caps {caps}, {sum(n for _,n in details)} cells",output)
                    compiler += check(arithmetic,output)
                    compiler += check(cap_proof,output)
                    done += len(caps)
                    log(f"row {index:02}: {done}/{len(row['caps'])} native caps accepted",output)
                caps = []
                name = prefix+"CirclesNative"
                imports = [coverage[str(j)] for j in range(len(row["caps"]))]
                write_changed(OUTPUT/f"{name}.lean",emit_bundle(index,len(row["caps"]),imports,native=True))
            elif split:
                from emit_split_native import plan as split_plan
                modules,name = split_plan(index,row,max_cells)
                for calculation,cells in modules:
                    log(f"row {index:02} checking {calculation}, {cells} cell decisions",output)
                    compiler += check(calculation,output)
            else:
                layout = plan(index,row,reversed(range(len(row["caps"]))),max_caps,max_cells,
                              native=True,compiled=compiled)
                for step in layout["steps"]:
                    name,caps = step["module"],step["caps"]
                    log(f"row {index:02} checking {name}, cap indices {caps}, {step['cells']} cells",output)
                    if not step["packed"]:
                        deps = json.loads((OUTPUT/f"{name}.deps.json").read_text(encoding="utf-8"))
                        for dep in deps:
                            compiler += check(dep,output)
                    compiler += check(name,output)
                    done += len(caps)
                    log(f"row {index:02}: {done}/{len(row['caps'])} native caps accepted",output)
                    if only_packs and done >= only_packs:
                        return True,time.monotonic()-start,compiler
                caps = []
                name = prefix+"CirclesNative"
                imports = [layout["caps"][str(j)] for j in range(len(row["caps"]))]
                write_changed(OUTPUT/f"{name}.lean",emit_bundle(index,len(row["caps"]),imports,native=True))
            compiler += check(name,output)
            if circle_only:
                elapsed = time.monotonic()-start
                log(f"row {index:02} native circle bundle published: {elapsed:.2f} s wall, {compiler:.2f} s compiler",output)
                return True,elapsed,compiler
            witness = OUTPUT/f"row{index:02}_scalar.json"
            scalar = json.loads(witness.read_text(encoding="utf-8")) if witness.is_file() else row_witness(row)
            for component,emit in (("Scalar",lambda: emit_scalar(index,scalar)),
                                   ("Factors",lambda: emit_factors(index,row,factors))):
                name = prefix+component
                if not existing_kernel(name):
                    write_changed(SCRATCH/f"{name}.lean",emit())
                    compiler += check(name,output,native=False)
            name = prefix+"InwardNative"
            write_changed(OUTPUT/f"{name}.lean",emit_inward(index,row,scalar,native=True))
            compiler += check(name,output)
            name = prefix+"Native"
            write_changed(OUTPUT/f"{name}.lean",emit_row(index,[],native=True))
            compiler += check(name,output,force=True)
        except (CheckFailed, ArithmeticError, ValueError, OSError) as error:
            log(f"FAILED row {index:02}, cap indices {caps}: {error}",output)
            if isinstance(error,CheckFailed):
                cells_failure(index,row,caps,error,output)
            return False,time.monotonic()-start,compiler
        elapsed = time.monotonic()-start
        log(f"row {index:02} native closed: {elapsed:.2f} s wall, {compiler:.2f} s compiler",output)
        return True,elapsed,compiler


def publication(index,circle_only):
    suffix = "CirclesNative" if circle_only else "Native"
    return audited_native(f"BelowCertR{index:02}{suffix}")


class ThroughputMemory:
    """Sample concurrent Lean private bytes across all checks belonging to each row."""

    def __init__(self):
        self.active = {}
        self.current = {}
        self.peaks = {}
        self.batch_peak = 0
        self.lock = threading.Lock()
        self.stop = threading.Event()
        self.thread = threading.Thread(target=self.sample, daemon=True)

    def __enter__(self):
        self.thread.start()
        return self

    def __exit__(self, *_):
        self.stop.set()
        self.thread.join()

    def register(self, pid, row):
        with self.lock:
            self.active[pid] = row

    def unregister(self, pid):
        with self.lock:
            self.active.pop(pid, None)

    def sample(self):
        import psutil

        while not self.stop.wait(0.20):
            with self.lock:
                active = self.active.copy()
            totals = {}
            for pid, row in active.items():
                try:
                    children = psutil.Process(pid).children(recursive=True)
                except psutil.Error:
                    continue
                for child in children:
                    try:
                        if child.name().lower() in {"lean.exe", "lean"}:
                            totals[row] = totals.get(row, 0) + child.memory_info().private
                    except (psutil.Error, AttributeError):
                        continue
            for row, total in totals.items():
                self.peaks[row] = max(self.peaks.get(row, 0), total)
            self.current = totals
            self.batch_peak = max(self.batch_peak, sum(totals.values()))


def record_throughput_failure(index, row, caps, error, output):
    from emit_taylor import fixed_data
    from taylor_circles import SCALE, point_estimate

    if "Tactic `native_decide` evaluated that the proposition" not in "".join(error.lines):
        return False
    failure = {
        "row": index, "interval": [row["left"], row["upper"]],
        "module": error.module_name, "caps": [cap.index for cap in caps],
    }
    for cap in caps:
        harmonic, weights = fixed_data(row, cap.ball)
        for l, u in cap.cells:
            c = (l + u) // 2
            bound = point_estimate(harmonic, weights, c, u - c)
            if bound > cap.target:
                failure.update(cap=cap.index, cell=[l, u], scale=SCALE, bound=bound,
                               target=cap.target)
                log(f"FAILED row {index:02} cap {cap.index:02}, cosine cell [{l},{u}]/{SCALE}, "
                    f"computed bound {bound}, target {cap.target}", output)
                break
        if "cell" in failure:
            break
    if "cell" not in failure:
        log(f"Native Taylor evaluation failed in row {index:02}, caps {failure['caps']}. "
            "The exact replay did not reproduce a failed bound. See the Lean diagnostic above.",
            output)
    write_changed(LOGS/f"{index:02}.cell-failure.json", json.dumps(failure, indent=2)+"\n")
    return True


def throughput_row(index, row, max_caps, max_cells, arithmetic, monitor):
    from emit_taylor_throughput import plan as throughput_plan

    def check_pack(name):
        transcript = io.StringIO()
        try:
            seconds = check(name, transcript, profile="--light-arithmetic", monitor=monitor, row=index)
            return name, seconds, transcript.getvalue(), None
        except CheckFailed as error:
            return name, 0, transcript.getvalue(), error

    start = time.monotonic()
    with (LOGS/f"{index:02}.log").open("a", encoding="utf-8") as output:
        log(f"row {index:02} Taylor throughput", output)
        try:
            packs, wrapper = throughput_plan(index, row, max_caps, max_cells)
            log(f"Prepared {len(packs)} packs and {sum(len(c.cells) for _, caps in packs for c in caps)} cells "
                f"in {time.monotonic()-start:.2f} s", output)
            futures = {arithmetic.submit(check_pack, name): caps for name, caps in packs}
            compiler = check(row_data(index), output, native=False, profile="--row-data", monitor=monitor, row=index)
            errors = []
            while futures:
                completed, _ = wait(futures, return_when=FIRST_COMPLETED)
                for task in completed:
                    caps = futures.pop(task)
                    if task.cancelled():
                        continue
                    name, seconds, transcript, error = task.result()
                    log(f"{name}, caps {[cap.index for cap in caps]}, {sum(len(cap.cells) for cap in caps)} cells", output)
                    output.write(transcript)
                    output.flush()
                    compiler += seconds
                    if error:
                        errors.append(error)
                        if record_throughput_failure(index, row, caps, error, output):
                            for pending in futures:
                                pending.cancel()
            if errors:
                raise errors[0]
            compiler += check(wrapper, output, profile="--row-wrapper", monitor=monitor, row=index)
        except (CheckFailed, ArithmeticError, ValueError, OSError) as error:
            log(f"FAILED row {index:02}: {error}", output)
            return False, 0, 0
        elapsed = time.monotonic() - start
        peak = monitor.peaks.get(index, 0) / 1024**2
        log(f"row {index:02} native circle bundle published: {elapsed:.2f} s wall, {compiler:.2f} s compiler, "
            f"{peak:.0f} MiB concurrent Lean private commit", output)
        return True, elapsed, peak


def throughput_batch(rows, input_rows, args):
    for dependency in ("BelowCertTaylorCell", "BelowCertTaylorRadius", "BelowCertTaylorFastCompute",
                       "BelowCertTaylorThroughputCompute", "BelowCertTaylorThroughputSound",
                       "BelowCertTaylorThroughputHarmonic"):
        check(dependency, sys.stdout, native=False)
    stopped = [i for i in rows if (LOGS/f"{i:02}.cell-failure.json").is_file()]
    pending = [i for i in rows if i not in stopped and not publication(i, True)]
    if not args.preserve_row_order:
        pending.sort(key=lambda i: not existing_kernel(row_data(i)))
    start = time.monotonic()
    failures = stopped.copy()
    caps = 0
    log(f"Taylor throughput batch: {len(pending)} rows, {args.row_jobs} row workers, {args.jobs} arithmetic workers")
    with ThroughputMemory() as monitor, ThreadPoolExecutor(max_workers=args.jobs) as arithmetic, \
            ThreadPoolExecutor(max_workers=args.row_jobs) as wrappers:
        active = {wrappers.submit(throughput_row, i, input_rows[i-1], args.max_caps,
                                  args.max_cells, arithmetic, monitor): i for i in pending}
        while active:
            completed, _ = wait(active, return_when=FIRST_COMPLETED)
            for task in completed:
                i = active.pop(task)
                passed, elapsed, peak = task.result()
                if passed:
                    caps += len(input_rows[i-1]["caps"])
                    log(f"Row {i:02} native circle bundle published in {elapsed:.2f} s, "
                        f"{peak:.0f} MiB concurrent Lean private commit. Audit in rows-native/{i:02}.log.")
                else:
                    failures.append(i)
                    log(f"Row {i:02} failed. See rows-native/{i:02}.log.")
    elapsed = time.monotonic() - start
    rate = caps * 3600 / elapsed if elapsed else 0
    log(f"{caps} native caps in {elapsed:.2f} s, {rate:.0f} caps/hour, "
        f"{monitor.batch_peak / 1024**2:.0f} MiB concurrent Lean private commit across the batch")
    if failures:
        log(f"Native rows stopped on failures: {failures}")
    return int(bool(failures))


def prepare_native_assembly(output):
    log("Preparing the canonical frozen table and integration chain.", output)
    for dependency in ("BelowCertRows", "BelowCertCoverage"):
        check(dependency, output, native=False)
    table = SCRATCH/"BelowIntegrationRowData.lean"
    write_changed(table, "import BelowCertCoverage\n")
    plan = SCRATCH/"BelowCertAssemblyPlan.lean"
    write_changed(plan, emit_assembly_plan())
    integration = REVIEW/"Below-integration"
    coverage = next(path for root in (OBJECTS, NATIVE_KERNEL)
                    if (path := root/"BelowCertCoverage.olean").is_file())
    predecessors = (coverage,)
    for dependency, source in (
        ("BelowIntegrationRowData", table),
        ("RowRegistry", integration/"RowRegistry.lean"),
        ("Integrated", integration/"Integrated.lean"),
        ("BelowCertAssemblyPlan", plan),
    ):
        target = NATIVE_KERNEL/f"{dependency}.olean"
        inputs = (*predecessors, source)
        if dependency == "Integrated":
            inputs += (integration/"objects"/"ProofChain.olean",)
        if not target.is_file() or target.stat().st_mtime_ns < max(p.stat().st_mtime_ns for p in inputs):
            check(dependency, output, native=False, force=True)
        predecessors = (target,)
    log("Canonical frozen table and integration chain passed.", output)


def assemble(output, blocks):
    name = "BelowCertificatesNative"
    write_changed(OUTPUT/f"{name}.lean", emit_assembly(native=True, native_blocks=blocks))
    check(name, output, force=True)
    verified = {}
    if not audited_native(name, verified=verified):
        raise RuntimeError("The final native theorem has no matching build receipt.")
    receipt = verified[name]
    log("Native source and object fingerprints for the final theorem.", output)
    for module, record in sorted(verified.items()):
        print("Native source " + json.dumps({
            "module": module, **record["source"], "object_sha256": record["object_sha256"],
        }), file=output)
    print("Frozen columns " + json.dumps(receipt["columns"]), file=output)
    print("Lean toolchain " + json.dumps(receipt["toolchain"]), file=output)
    print("Native library closure " + json.dumps(linked_inputs(receipt)), file=output, flush=True)
    log("BoydClean.boyd_nonreciprocal_units_native passed. Audit in rows-native/assembly.log.")


def watch_assembly(row_count):
    intervals = [tuple(range(start, start + 8)) for start in range(1, row_count - 6, 8)]
    last_reported = 0
    prepared = False
    last_missing = None
    with (LOGS/"assembly.log").open("a", encoding="utf-8") as output:
        while True:
            if not prepared:
                missing = [i for i in range(1, row_count + 1) if not existing_kernel(row_data(i))]
                if not missing:
                    prepare_native_assembly(output)
                    prepared = True
                elif missing != last_missing:
                    log(f"Waiting for row-data shards {missing} from the component and circle queues.", output)
                    last_missing = missing
            verified = {}
            closed = {i for i in range(1, row_count + 1)
                      if audited_native(f"BelowCertR{i:02}Native", verified=verified)}
            blocks = []
            for indices in intervals:
                module, declaration = native_block_names(indices)
                if audited_native(module, f"BoydClean.BelowCert.{declaration}", verified=verified):
                    blocks.append(indices)
            if prepared and len(closed) == row_count:
                assemble(output, blocks)
                return
            if closed and (not last_reported or len(closed)//10 > last_reported//10):
                log(f"Native row proofs published: {len(closed)}/{row_count}")
                last_reported = len(closed)
            pending = next((indices for indices in intervals if indices not in blocks and
                            closed.issuperset(indices)), None)
            if pending is None:
                time.sleep(12)
                continue
            module, _ = native_block_names(pending)
            write_changed(OUTPUT/f"{module}.lean", emit_native_block(pending))
            check(module, output)
            log(f"Native assembly block for rows {pending[0]:02}–{pending[-1]:02} passed.", output)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--rows",type=int,nargs="+")
    parser.add_argument("--jobs",type=int)
    parser.add_argument("--row-jobs",type=int,default=3,help="parallel rows in Taylor throughput mode")
    parser.add_argument("--preserve-row-order", action="store_true", help="dispatch throughput rows in the supplied order")
    parser.add_argument("--max-cells",type=int)
    parser.add_argument("--max-caps",type=int)
    parser.add_argument("--only-packs",type=int,default=0,help="pilot: stop after this many checked caps")
    parser.add_argument("--ready-only",action="store_true",help="process only witnesses currently present")
    parser.add_argument("--compiled",action="store_true",help="use the linked evaluator for new circle packs")
    parser.add_argument("--split",action="store_true",help="build linked arithmetic separately from the analytic row proof")
    parser.add_argument("--circle-only",action="store_true",help="hand off each completed circle bundle for row assembly")
    parser.add_argument("--assembly-only",action="store_true",help="wait for row objects, then assemble the global theorem")
    parser.add_argument("--taylor",action="store_true",help="generate native Taylor certificates for the frozen caps")
    parser.add_argument("--throughput",action="store_true",help="use core-only Taylor packs and one analytic wrapper per row")
    args = parser.parse_args()
    if args.jobs is None:
        args.jobs = 8 if args.throughput else 4
    if not 1 <= args.jobs <= (16 if args.throughput else 8) or not 1 <= args.row_jobs <= 8:
        parser.error("invalid worker count")
    if args.max_caps is None:
        args.max_caps = 16 if args.throughput else 64
    if args.max_cells is None:
        args.max_cells = 768 if args.throughput else 624 if args.taylor else NATIVE_MAX_CELLS
    input_rows = source_rows()
    rows = list(dict.fromkeys(args.rows or (*FIRST,*range(1,len(input_rows)+1))))
    if any(not 1 <= i <= len(input_rows) for i in rows) or min(args.max_cells,args.max_caps)<1:
        parser.error("row indices and pack limits must be valid")
    if args.split and (not args.compiled or args.only_packs):
        parser.error("--split requires --compiled and checks a full row")
    if args.taylor and (args.split or args.only_packs):
        parser.error("--taylor checks a full row using its own arithmetic modules")
    is_ready = lambda i: args.taylor or ready(i,input_rows[i-1])
    if args.ready_only:
        rows = [i for i in rows if is_ready(i)]
    LOGS.mkdir(exist_ok=True)
    SCRATCH.mkdir(exist_ok=True)
    os.environ.setdefault("BOYD_LEAN_SLOTS",str(5 if args.throughput else max(5,args.jobs)))
    if args.throughput:
        if not (args.taylor and args.circle_only) or args.compiled or args.assembly_only:
            parser.error("--throughput requires --taylor --circle-only")
        return throughput_batch(rows, input_rows, args)
    if args.assembly_only:
        watch_assembly(len(input_rows))
        return 0
    evidence = json.loads((OUTPUT/"factors.json").read_text(encoding="utf-8"))["rows"]
    if args.taylor:
        for dependency in ("BelowCertTaylorCell","BelowCertTaylorRadius","BelowCertTaylorFastCompute"):
            check(dependency,sys.stdout,native=False)
    elif args.compiled:
        check("BelowCertNativeRuntimeSoundNative",sys.stdout)
        if args.split:
            check("BelowCertNativeRuntimeLiftNative",sys.stdout)
    else:
        check("BelowCertCircleTreeNative",sys.stdout)
    start = time.monotonic()
    closed = sum(publication(i,args.circle_only) for i in rows)
    failures = [i for i in rows if (LOGS/f"{i:02}.cell-failure.json").is_file()]
    pending = [i for i in rows if i not in failures and not publication(i,args.circle_only)]
    log(f"Native batch: {len(rows)} selected, {sum(is_ready(i) for i in pending)} ready, "
        f"{args.jobs} parallel rows, up to {args.max_cells} cells per pack or shard")
    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        active = {}
        while pending or active:
            for i in [i for i in pending if is_ready(i)][:args.jobs-len(active)]:
                pending.remove(i)
                task = pool.submit(run_row,i,input_rows[i-1],evidence[i-1],args.max_cells,args.max_caps,
                                   args.only_packs,args.compiled,args.split,args.circle_only,args.taylor)
                active[task] = i
            if not active:
                log(f"Waiting for complete frozen witnesses for rows {pending}")
                time.sleep(60)
                continue
            completed,_ = wait(active,timeout=30,return_when=FIRST_COMPLETED)
            for task in completed:
                i = active.pop(task)
                passed,elapsed,compiler = task.result()
                if not passed:
                    failures.append(i)
                    log(f"Row {i:02} stopped on its first check failure. See rows-native/{i:02}.log.")
                    continue
                closed += 1
                outcome = "pilot passed" if args.only_packs else "circle bundle published" if args.circle_only else "closed"
                log(f"Row {i:02} {outcome} in {elapsed:.2f} s "
                    f"({compiler:.2f} s compiler). Audit in rows-native/{i:02}.log.")
                if closed % 10 == 0 or closed == len(rows):
                    log(f"{closed}/{len(rows)} selected rows passed, elapsed {(time.monotonic()-start)/60:.1f} min")
    if failures:
        log(f"Native rows stopped on failures: {failures}")
        return 1
    if not args.only_packs and not args.circle_only and all(publication(i,False) for i in range(1,len(input_rows)+1)):
        assemble()
    return 0


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8",errors="replace")
    raise SystemExit(main())
