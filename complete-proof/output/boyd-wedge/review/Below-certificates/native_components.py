"""Stage the non-circle row certificates using the guarded compiler."""

import argparse
import json
import os
import sys
import time

from data import row_data
from emit_factors import emit as emit_factors
from emit_inward import emit_native as emit_inward
from emit_row import emit as emit_row
from emit_scalar import emit as emit_scalar
from generate import OUTPUT, source_rows
from native_batch import CheckFailed, LOGS, SCRATCH, check, existing_kernel, log
from native_provenance import IMPORT, PRINT, audited_native, write_json
from pack_circles import write_changed


def kernel(index, row, factors, output):
    check(row_data(index), output, native=False)
    prefix = f"BelowCertR{index:02}"
    if not existing_kernel(prefix+"Scalar"):
        witness = json.loads((OUTPUT/f"row{index:02}_scalar.json").read_text(encoding="utf-8"))
        write_changed(SCRATCH/f"{prefix}Scalar.lean", emit_scalar(index, witness))
        check(prefix+"Scalar", output, native=False)
    if not existing_kernel(prefix+"Factors"):
        write_changed(SCRATCH/f"{prefix}Factors.lean", emit_factors(index, row, factors))
        check(prefix+"Factors", output, native=False)


def ready(component, i):
    prefix = f"BelowCertR{i:02}"
    if component == "inward":
        return existing_kernel(prefix+"Scalar")
    if component == "assembly":
        return (existing_kernel(prefix+"Scalar") and existing_kernel(prefix+"Factors") and
                all(audited_native(prefix+suffix)
                    for suffix in ("CirclesNative", "InwardNative")))
    return True


def build(component, i, row, factors, output):
    prefix = f"BelowCertR{i:02}"
    if component == "kernel":
        kernel(i, row, factors, output)
    elif component == "inward":
        witness = json.loads((OUTPUT/f"row{i:02}_scalar.json").read_text(encoding="utf-8"))
        name = prefix+"InwardNative"
        log(f"{sum(len(s) for u in witness['u_cells'] for s in u[2]['strips'])} inward strip cells", output)
        write_changed(OUTPUT/f"{name}.lean", emit_inward(i, row, witness))
        check(name, output)
    else:
        name = prefix+"Native"
        write_changed(OUTPUT/f"{name}.lean", emit_row(i, [], native=True))
        check(name, output)


def emit_manifest(rows, factors):
    """Prepare every component and record its direct Lean imports."""
    manifest = []
    for i, row in enumerate(rows, 1):
        prefix = f"BelowCertR{i:02}"
        witness = json.loads((OUTPUT/f"row{i:02}_scalar.json").read_text(encoding="utf-8"))
        for component, suffix, theorem, code in (
            ("scalar", "Scalar", "scalar", emit_scalar(i, witness)),
            ("factors", "Factors", "factors", emit_factors(i, row, factors[i-1])),
            ("inward", "InwardNative", "inward_native", emit_inward(i, row, witness)),
            ("assembly", "Native", "certificate_native", emit_row(i, [], native=True)),
        ):
            name = prefix+suffix
            path = OUTPUT/f"{name}.lean"
            if component in ("scalar", "factors") and existing_kernel(name) and path.is_file():
                published_source = path.read_text(encoding="utf-8-sig")
                if f"BoydClean.BelowCert.row{i:02}_{theorem}" in PRINT.findall(published_source):
                    code = published_source
            write_changed(path, code)
            manifest.append(dict(module=name, type=component, row=i, deps=IMPORT.findall(code)))
    path = OUTPUT/"components-manifest.json"
    write_json(path, manifest)
    log(f"Prepared {len(manifest)} components for {len(rows)} rows in {path.name}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("component", choices=("kernel", "inward", "assembly", "native", "manifest"),
                        help="native checks inward and assembly in one compiler slot")
    parser.add_argument("rows", type=int, nargs="*")
    parser.add_argument("--ready-only", action="store_true", help="skip rows whose dependencies are pending")
    args = parser.parse_args()
    rows = source_rows()
    indices = list(dict.fromkeys(args.rows or range(1, len(rows)+1)))
    if any(not 1 <= i <= len(rows) for i in indices):
        parser.error("row index out of range")
    factors = (json.loads((OUTPUT/"factors.json").read_text(encoding="utf-8"))["rows"]
               if args.component in ("kernel", "manifest") else [None] * len(rows))
    if args.component == "manifest":
        emit_manifest(rows, factors)
        return 0
    if args.component == "kernel":
        os.environ.setdefault("BOYD_STAGE_MEASURE", "1")
    LOGS.mkdir(exist_ok=True)
    SCRATCH.mkdir(exist_ok=True)
    start = time.monotonic()
    components = ("assembly", "inward") if args.component == "native" else (args.component,)
    failures = []
    passed = dict.fromkeys(components, 0)
    pending = [(component, i) for i in indices for component in components
               if not args.ready_only or ready(component, i)]
    totals = {component: sum(selected == component for selected,_ in pending) for component in components}
    last_wait = None
    while pending:
        task = next((task for task in pending if ready(*task)), None)
        if task is None:
            if pending != last_wait:
                for component in components:
                    waiting = [i for selected,i in pending if selected == component]
                    if waiting:
                        log(f"Waiting for {component} dependencies for rows {waiting}")
                last_wait = pending.copy()
            time.sleep(20)
            continue
        component,i = task
        pending.remove(task)
        path = LOGS/f"{i:02}-{component}.log"
        with path.open("a", encoding="utf-8") as output:
            log(f"row {i:02} {component}", output)
            try:
                build(component, i, rows[i-1], factors[i-1], output)
            except (CheckFailed, OSError, ValueError) as error:
                failures.append(task)
                if isinstance(error, CheckFailed):
                    for line in error.lines:
                        if "computed lower bound" in line or "target [" in line:
                            log(f"Row {i:02} {line.strip()}")
                log(f"FAILED row {i:02} {component} ({error})", output)
                log(f"FAILED row {i:02} {component} ({error}). See {path.name}.")
                if component == "inward" and ("assembly", i) in pending:
                    pending.remove(("assembly", i))
                continue
        passed[component] += 1
        count = passed[component]
        if count == 1 or count % 10 == 0 or count == totals[component]:
            log(f"{count}/{totals[component]} rows passed {component} in {time.monotonic()-start:.2f} s")
    if failures:
        log(f"{args.component} failures: {failures}")
    return bool(failures)


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8", errors="replace")
    raise SystemExit(main())
