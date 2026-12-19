"""Prepare and guard-check the two endpoint rows, then the interior rows."""

import argparse
from concurrent.futures import ThreadPoolExecutor, as_completed
from datetime import datetime
import json
import re
import subprocess
import sys
import time

from data import main as emit_rows, row_data
from emit_circles import module, write_module
from emit_circle_bundle import emit as emit_bundle
from emit_factors import emit as emit_factor_proofs
from emit_inward import emit as emit_inward_proofs
from emit_row import emit as emit_complete
from emit_scalar import emit as emit_scalar_proofs
from generate import OUTPUT, circle_witness, source_rows
from pack_circles import plan as pack_plan
from scalars import row_witness
from stage import HERE, OBJECTS

FIRST = (1,65)
REST = tuple(range(2,65))
PYTHON = sys.executable


def stamp():
    return datetime.now().astimezone().isoformat(timespec="seconds")


def log(message):
    print(f"{stamp()} {message}",flush=True)


def call(*args):
    return subprocess.run([PYTHON,"-B",*map(str,args)], cwd=HERE, check=True)


def prepare(index,row,caps,factors):
    start = time.monotonic()
    target = OUTPUT/f"row{index:02}_scalar.json"
    if not target.exists():
        target.write_text(json.dumps(row_witness(row),separators=(",",":"))+"\n",encoding="utf-8")
    scalar = json.loads(target.read_text(encoding="utf-8"))
    candidates = [
        ("Scalar", lambda: emit_scalar_proofs(index,scalar)),
        ("Inward", lambda: emit_inward_proofs(index,row,scalar)),
        ("Factors", lambda: emit_factor_proofs(index,row,factors)),
        ("", lambda: emit_complete(index,[idx for idx,_,_ in factors])),
    ]
    for component, generate in candidates:
        source = OUTPUT/f"BelowCertR{index:02}{component}.lean"
        if not source.exists():
            source.write_text(generate(),encoding="utf-8")
    for j in caps:
        witness_path = OUTPUT/f"row{index:02}_circle{j:02}.json"
        source_path = OUTPUT/(module(index,j)+".lean")
        deps = OUTPUT/(module(index,j)+".deps.json")
        if source_path.is_file() and witness_path.is_file() and deps.is_file():
            continue
        circle_start = time.monotonic()
        if source_path.is_file() and witness_path.is_file():
            witness = json.loads(witness_path.read_text(encoding="utf-8"))
        else:
            witness = circle_witness(row,j)
            temporary = witness_path.with_suffix(".tmp")
            temporary.write_text(json.dumps(witness,separators=(",",":"))+"\n",encoding="utf-8")
            temporary.replace(witness_path)
        write_module(index,j,row,witness)
        log(f"row {index:02} cap {j:02}: {sum(map(len,witness))} exact candidate cells "
            f"in {time.monotonic()-circle_start:.2f} s")
    log(f"row {index:02} preparation elapsed {time.monotonic()-start:.2f} s")


def check(module_name):
    sources = (HERE/f"{module_name}.lean",OUTPUT/f"{module_name}.lean",
               HERE/"factors"/f"{module_name}.lean",
               HERE.parent/"Below-integration"/f"{module_name}.lean")
    src = next(p for p in sources if p.is_file())
    obj = OBJECTS/f"{module_name}.olean"
    if obj.is_file():
        built = obj.stat().st_mtime_ns
        declared_imports = re.findall(r"^import ([\w.]+)$",src.read_text(encoding="utf-8-sig"),re.M)
        local_imports = [OBJECTS/(name+".olean") for name in declared_imports]
        if built >= src.stat().st_mtime_ns and all(
            not path.is_file() or built >= path.stat().st_mtime_ns for path in local_imports
        ):
            return
    call(HERE/"stage.py","--retry",module_name)


def check_circle(i,j):
    root = module(i,j)
    deps_path = OUTPUT/(root+".deps.json")
    for dep in json.loads(deps_path.read_text(encoding="utf-8")):
        check(dep)
    check(root)


def run_row(index,row,args,factors):
    start = time.monotonic()
    right = ")" if row.get("open_upper",False) else "]"
    span = f"[{row['left']}, {row['upper']}{right}"
    log(f"row {index:02} m/d in {span}")
    caps = [len(row["caps"])-1] if args.sample else range(len(row["caps"]))
    caps = list(reversed(list(caps)))
    if not args.prepare_only:
        check(row_data(index))

    def failed_cap(j,error):
        y,bound = row["caps"][j]
        message = (f"FAILED row {index:02}, m/d in {span}, cap {j:02}, "
                   f"powered depth {y}, cap bound {bound}: {error}")
        log(message)
        path = HERE/"blockers"
        path.mkdir(exist_ok=True)
        (path/f"row{index:02}.md").write_text(message+"\n",encoding="utf-8")
        return 1

    for cap_index in caps:
        try:
            prepare(index,row,[cap_index],factors)
            if not args.prepare_only and args.sample:
                check_circle(index,cap_index)
        except (ArithmeticError,ValueError,subprocess.CalledProcessError) as error:
            return failed_cap(cap_index,error)
    if not args.sample:
        layout = pack_plan(index,row,caps)
        if not args.prepare_only:
            done = 0
            for step in layout["steps"]:
                name, indices = step["module"],step["caps"]
                log(f"row {index:02} checking {name} for caps {indices} ({step['cells']} cells)")
                try:
                    if step["packed"]:
                        check(name)
                    else:
                        check_circle(index,indices[0])
                except subprocess.CalledProcessError as error:
                    if len(indices) == 1:
                        return failed_cap(indices[0],error)
                    logfile = HERE/"rows"/f"{index}.log"
                    if logfile.is_file():
                        chars = logfile.read_text(encoding="utf-8",errors="replace")
                        locations = re.findall(rf"{name}\.lean:(\d+):\d+: error:",chars)
                        if locations:
                            prefix = (OUTPUT/(name+".lean")).read_text(encoding="utf-8").splitlines()
                            markers = [line for line in prefix[:int(locations[-1])]
                                       if line.startswith("-- Cap ")]
                            if markers:
                                return failed_cap(int(markers[-1].split()[-1]),error)
                    log(f"FAILED row {index:02}, m/d in {span}, pack {name}, caps {indices}: {error}")
                    return 1
                done += len(indices)
                log(f"row {index:02}: {done}/{len(caps)} caps accepted")
    if not args.prepare_only:
        log(f"row {index:02}: {len(caps)} individual circle modules accepted")
        if not args.sample:
            root = f"BelowCertR{index:02}Circles"
            target = OUTPUT/(root+".lean")
            sources = [layout["caps"][str(j)] for j in range(len(caps))]
            source = emit_bundle(index,len(caps),sources)
            if not target.is_file() or target.read_text(encoding="utf-8") != source:
                target.write_text(source,encoding="utf-8")
            check(root)
            if args.components:
                for component in ("Scalar","Inward"):
                    check(f"BelowCertR{index:02}{component}")
                proof = OBJECTS/"BelowCertFactorIrreducibility.olean"
                if not proof.is_file():
                    log(f"row {index:02}: waiting for the shared factor irreducibility audit")
                while not proof.is_file():
                    time.sleep(60)
                check(f"BelowCertR{index:02}Factors")
                check(f"BelowCertR{index:02}")
    log(f"row {index:02} elapsed {time.monotonic()-start:.2f} s")
    return 0


def dispatch(indices,args):
    if not indices:
        return 0
    started = time.monotonic()
    directory = HERE/"rows"
    directory.mkdir(exist_ok=True)

    def worker(i):
        argv = [PYTHON,"-B",str(HERE/"batch.py"),"--worker",str(i)]
        if args.sample:
            argv.append("--sample")
        if args.prepare_only:
            argv.append("--prepare-only")
        if args.components:
            argv.append("--components")
        path = directory/f"{i}.log"
        with path.open("a",encoding="utf-8") as output:
            status = subprocess.run(argv,cwd=HERE,stdout=output,stderr=subprocess.STDOUT).returncode
        return i,status,path

    completed = 0
    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        tasks = [pool.submit(worker,i) for i in indices]
        for task in as_completed(tasks):
            i,status,path = task.result()
            if status:
                for other in tasks:
                    other.cancel()
                lines = path.read_text(encoding="utf-8",errors="replace").splitlines()
                detail = next((line for line in reversed(lines) if "FAILED row" in line),None)
                log(detail or f"FAILED row {i:02} during staging. See {path.name}.")
                return status
            completed += 1
            if completed % 10 == 0 or completed == len(indices):
                elapsed = time.monotonic()-started
                eta = elapsed*(len(indices)-completed)/completed
                log(f"{completed}/{len(indices)} rows finished this phase, "
                    f"elapsed {elapsed/60:.1f} min, ETA {eta/60:.1f} min")
    return 0


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--rows",nargs="+",type=int,default=list(FIRST+REST))
    parser.add_argument("--prepare-only",action="store_true")
    parser.add_argument("--sample",action="store_true",help="only the innermost circles")
    parser.add_argument("--jobs",type=int,choices=(1,2),default=2)
    parser.add_argument("--components",action="store_true",help="also compile scalar, inward and factor components")
    parser.add_argument("--worker",type=int,help=argparse.SUPPRESS)
    parser.add_argument("--keep-order",action="store_true",help="process all selected rows in one phase")
    args = parser.parse_args()
    rows = source_rows()
    if any(not 1 <= i <= len(rows) for i in args.rows):
        parser.error("row indices run from 1 to 65")
    if not (OUTPUT/"BelowCertAuxData.lean").exists():
        emit_rows()
    if not (OUTPUT/"factors.json").exists():
        call(HERE/"factors.py")
    factors = json.loads((OUTPUT/"factors.json").read_text(encoding="utf-8"))["rows"]
    if args.worker is not None:
        i = args.worker
        sys.stdout.reconfigure(encoding="utf-8",errors="replace")
        return run_row(i,rows[i-1],args,factors[i-1])
    if not args.prepare_only:
        common = ["BelowCertArithmetic","BelowCertCircle","INTERFACES","BelowCertBridge","BelowCertAuxData"]
        if args.components:
            common += ["BelowCertFormula","BelowCertScalar","BelowCertInward","BelowCertSchur",
                       "BelowCertExclusions","BelowCertPrimitivity"]
        for name in common:
            external_interface = HERE.parent/"Below-integration"/"objects"/"INTERFACES.olean"
            if name == "INTERFACES" and external_interface.is_file():
                continue
            check(name)
    if args.keep_order:
        return dispatch(args.rows,args)
    endpoints = [i for i in FIRST if i in args.rows]
    interior = [i for i in args.rows if i not in FIRST]
    return dispatch(endpoints,args) or dispatch(interior,args)


if __name__ == "__main__":
    raise SystemExit(main())
