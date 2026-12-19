"""Refresh the site-facing progress table from guarded row logs and objects."""

import argparse
from datetime import datetime
from fractions import Fraction
import json
import os
from pathlib import Path
import re
import time

from axiom_audit import AUDIT, allowed
from native_provenance import audited_native

HERE = Path(__file__).resolve().parent
COLUMNS = HERE.parents[1] / "below-nine" / "proximity" / "columns.json"
LOGS = HERE / "rows"
OBJECTS = HERE / "objects"
GENERATED = HERE / "generated"
NATIVE_LOGS = HERE / "rows-native"
NATIVE_KERNEL = HERE / "objects-native" / "kernel"
NATIVE_KERNEL_SOURCES = HERE / "generated-native-kernel"
EXIT = re.compile(r"^(BelowCert(?:TK)?R\d{2}[A-Za-z0-9]*): exit (\d+),",re.M)
START = re.compile(r"^Guarded (?:priority )?check of ([\w.]+)",re.M)


def read_evidence(path,native=False):
    exits, audits, active = {}, {}, None
    if path.is_file():
        text = path.read_text(encoding="utf-8-sig",errors="replace")
        events = sorted((m.start(),kind,m) for kind,pattern in (('start',START),('exit',EXIT),('audit',AUDIT))
                        for m in pattern.finditer(text))
        for _,kind,m in events:
            if kind == 'start':
                active = m[1]
            elif kind == 'exit':
                exits[m[1]] = int(m[2])
            else:
                actual = [name.strip() for name in (m[2] or "").split(",") if name.strip()]
                audits[m[1].rsplit(".",1)[-1]] = (all(allowed(a,native) for a in actual),active)
    return exits,audits


def packed_modules(index,native=False):
    """Keep both shared and row-owned maps, including root-pack lists."""
    modules = {}
    paths = (GENERATED/f"BelowCertR{index:02}PacksNative.json",) if native else (
        GENERATED/f"BelowCertR{index:02}Packs.json",GENERATED/f"row{index:02}_packs.json")
    for path in paths:
        try:
            data = json.loads(path.read_text(encoding="utf-8-sig"))
        except (OSError,json.JSONDecodeError):
            continue
        if isinstance(data,dict):
            entries = data.get("caps",{}).items()
        else:
            entries = ((str(j),pack["module"]) for pack in data for j in pack["caps"])
        for cap,module in entries:
            modules.setdefault(cap,set()).add(module)
    return modules


def checked_component(index, kind, suffix):
    module = f"BelowCertR{index:02}{suffix}"
    artifact = NATIVE_KERNEL / f"{module}.olean"
    if not artifact.is_file():
        return False
    sources = (NATIVE_KERNEL_SOURCES / f"{module}.lean", GENERATED / f"{module}.lean")
    source = next((p for p in sources if p.is_file()), None)
    if source is not None and source.stat().st_mtime_ns > artifact.stat().st_mtime_ns:
        return False
    declaration = f"row{index:02}_{kind}"
    for path in (NATIVE_LOGS / f"{index:02}-throughput-{kind}.log",
                 NATIVE_LOGS / f"{index:02}-kernel.log", NATIVE_LOGS / f"{index:02}.log"):
        exits, audits = read_evidence(path)
        if exits.get(module) == 0 and audits.get(declaration) == (True, module):
            return True
    return False


def refresh():
    rows = json.loads(COLUMNS.read_text(encoding="utf-8"))
    status = []
    verified = {}
    for i, row in enumerate(rows,1):
        prefix = f"BelowCertR{i:02}"
        theorem_prefix = f"row{i:02}"
        exits,audits = read_evidence(LOGS/f"{i}.log")
        for path in (HERE/f"tk-row{i:02}.log", LOGS/f"{i:02}-kernel-taylor.log"):
            tk_exits,tk_audits = read_evidence(path)
            exits.update(tk_exits)
            audits.update(tk_audits)

        def accepted_module(module):
            # stage.py publishes the object only after the compiler and axiom checks pass.
            artifact = OBJECTS/f"{module}.olean"
            source = GENERATED/f"{module}.lean"
            return artifact.is_file() and exits.get(module,0) == 0 and (
                not source.is_file() or artifact.stat().st_mtime_ns >= source.stat().st_mtime_ns
            )

        def accepted(suffix):
            return accepted_module(prefix+suffix)

        def clean_audit(name, need_module=False):
            clean,module = audits.get(name,(False,None))
            if module is None:
                return clean and not need_module
            return clean and accepted_module(module)

        packed_caps = packed_modules(i)

        def has_cap(j):
            groups = packed_caps.get(str(j),())
            return (accepted(f"C{j:02}") or
                    any(accepted(group.removeprefix(prefix)) for group in groups) or
                    clean_audit(f"{theorem_prefix}_circle{j:02}",need_module=True) or
                    clean_audit(f"{theorem_prefix}_tkCircle{j:02}",need_module=True))

        count = len(row["caps"])
        native_closed = audited_native(prefix+"Native", verified=verified)
        factors = native_closed or accepted("FactorCertificate") or (
            accepted("Factors") and clean_audit(theorem_prefix+"_factors")
        ) or checked_component(i, "factors", "Factors") or checked_component(i, "factors", "FactorCertificate")
        theorem = any(accepted(suffix) for suffix in ("","Complete","Certificate","RowCertificate","Row","Kernel"))
        axioms_clean = theorem and clean_audit(theorem_prefix+"_certificate")
        native_packs = packed_modules(i,native=True)

        bundled = audited_native(prefix+"CirclesNative", verified=verified)

        def native_cap(j):
            declaration = f"BoydClean.BelowCert.{theorem_prefix}_circle{j:02}_native"
            candidates = {f"{prefix}C{j:02}Native"} | native_packs.get(str(j), set())
            return bundled or any(audited_native(name, declaration, verified=verified) for name in candidates)

        status.append({
            "row":i,
            "interval":[str(Fraction(row[key])) for key in ("left","upper")],
            "circles_done":sum(has_cap(j) for j in range(count)),
            "circles_total":count,
            "scalar":native_closed or accepted("Scalar") or checked_component(i, "scalar", "Scalar"),
            "inward":accepted("Inward") or clean_audit(theorem_prefix+"_inward_kernel", need_module=True),
            "factors":factors,
            "theorem":theorem,
            "axioms_clean":axioms_clean,
            "native_circles_done":sum(native_cap(j) for j in range(count)),
            "native_inward":audited_native(prefix+"InwardNative", verified=verified),
            "native_theorem":native_closed,
        })
    temp = HERE/f"status.{os.getpid()}.tmp"
    try:
        temp.write_text(json.dumps(status,indent=2)+"\n",encoding="utf-8")
        temp.replace(HERE/"status.json")
    finally:
        temp.unlink(missing_ok=True)
    return status


def endpoint_timing(index):
    kernel_log = LOGS/f"{index:02}-kernel-taylor.log"
    if kernel_log.is_file():
        timing = re.findall(r"Kernel compiler time ([\d.]+) s, production wall time ([\d.]+) s",
                            kernel_log.read_text(encoding="utf-8", errors="replace"))
        if timing:
            return f"{timing[-1][0]} s compiler, {timing[-1][1]} s production wall time"
    path = LOGS/f"{index}.log"
    if not path.is_file():
        return "see the guarded row log"
    log = path.read_text(encoding="utf-8-sig",errors="replace")
    row_time = re.findall(rf"row {index:02} elapsed (\d+\.\d+) s",log)
    module_time = re.findall(
        rf"Lean compiler elapsed (\d+\.\d+) s\s+BelowCertR{index:02}(?:Complete|Certificate)?"
        r": exit 0, elapsed (\d+\.\d+) s",log
    )
    details = []
    if module_time:
        compiler,wall = module_time[-1]
        details.append(f"final theorem {compiler} s compiler, {wall} s guarded wall time")
    if row_time:
        details.append(f"row batch {row_time[-1]} s wall time")
    return ", ".join(details) or "see the guarded row log"


def wait_for_refresh(interval, rows):
    """Refresh early if an older writer publishes a regressed component count."""
    deadline = time.monotonic() + interval
    fields = ("scalar", "factors")
    counts = tuple(sum(row[field] for row in rows) for field in fields)
    while (remaining := deadline - time.monotonic()) > 0:
        time.sleep(min(2, remaining))
        try:
            published = json.loads((HERE/"status.json").read_text(encoding="utf-8"))
            current = tuple(sum(row[field] for row in published) for field in fields)
        except (OSError, ValueError, KeyError):
            continue
        if any(new < old for new, old in zip(current, counts, strict=True)):
            return
        counts = current


def watch(interval,report_every):
    next_report = 0.0
    endpoints = set()
    while True:
        now = time.monotonic()
        stamp = datetime.now().astimezone().isoformat(timespec="seconds")
        try:
            rows = refresh()
        except OSError as error:
            print(f"{stamp} Status refresh deferred: {error}",flush=True)
            time.sleep(interval)
            continue
        closed = {r["row"] for r in rows if r["theorem"] and r["axioms_clean"]}
        for i in sorted((closed & {1,65})-endpoints):
            print(f"{stamp} Row {i:02} closed with a clean axiom audit ({endpoint_timing(i)}).",flush=True)
            endpoints.add(i)
        if now >= next_report or len(closed) == len(rows):
            verified_caps = sum(r["circles_done"] for r in rows)
            total_caps = sum(r["circles_total"] for r in rows)
            print(f"{stamp} {len(closed)}/{len(rows)} rows closed, "
                  f"{verified_caps}/{total_caps} caps accepted. Native: "
                  f"{sum(r['native_theorem'] for r in rows)}/{len(rows)} rows, "
                  f"{sum(r['native_circles_done'] for r in rows)}/{total_caps} caps.",flush=True)
            next_report = now+report_every
        if len(closed) == len(rows):
            return
        wait_for_refresh(interval, rows)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--watch",action="store_true",help="refresh until all rows pass their audits")
    parser.add_argument("--interval",type=float,default=120,help="status refresh interval in seconds")
    parser.add_argument("--report-every",type=float,default=1800,help="progress log interval in seconds")
    args = parser.parse_args()
    if args.interval <= 0 or args.report_every <= 0:
        parser.error("intervals must be positive")
    if args.watch:
        watch(args.interval,args.report_every)
    else:
        refresh()
