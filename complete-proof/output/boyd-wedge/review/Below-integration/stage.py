"""Stage the below-nine interfaces and assembly using the project's Lean guard."""

import argparse
import os
from pathlib import Path
import sys
import time

HERE = Path(__file__).resolve().parent
REVIEW = HERE.parent
LEAN = HERE.parents[3] / "godel-monodromy" / "lean"
OBJECTS = HERE / "objects"
CERTIFICATES = REVIEW / "Below-certificates"
SOURCES = {
    name: HERE / (name + ".lean")
    for name in ("INTERFACES", "Assembly", "Verify", "ProofChain", "RowRegistry",
                 "Integrated", "VerifyIntegrated")
}
SOURCES.update({
    "Proximity": REVIEW / "Below-proximity" / "Proximity.lean",
})
GENERATED = CERTIFICATES / "generated"
STAGED_TABLE = "BelowIntegrationRowData"
ROW_PROOFS = "BelowIntegrationRowProofs"
ROW_DATA = ("BelowCertAuxData", "BelowCertRowData01", "BelowCertRowData65", STAGED_TABLE)
SOURCES.update({name: GENERATED / (name + ".lean") for name in ROW_DATA[:-1]})
SOURCES[STAGED_TABLE] = OBJECTS / "sources" / (STAGED_TABLE + ".lean")
SOURCES[ROW_PROOFS] = OBJECTS / "sources" / (ROW_PROOFS + ".lean")


def current_object(module, source):
    for path in (OBJECTS, CERTIFICATES / "objects"):
        candidate = path / (module + ".olean")
        if candidate.is_file() and candidate.stat().st_mtime_ns >= source.stat().st_mtime_ns:
            return candidate
    return None


def snapshot_rows(target):
    coverage = GENERATED / "BelowCertCoverage.lean"
    target.parent.mkdir(parents=True, exist_ok=True)
    if current_object("BelowCertCoverage", coverage):
        target.write_text("import BelowCertCoverage\n", encoding="utf-8")
        return

    def body(source):
        return "\n".join(line for line in source.read_text(encoding="utf-8").splitlines()
                         if not line.startswith("import "))

    imports, shards = [], []
    for i in range(1, 66):
        module = f"BelowCertRowData{i:02}"
        source = GENERATED / (module + ".lean")
        if current_object(module, source):
            imports.append(f"import {module}")
        else:
            shards.append(source)
    sources = (*shards, GENERATED / "BelowCertRows.lean", coverage)
    target.write_text("\n\n".join(("\n".join(imports), *(body(source) for source in sources))) + "\n",
                      encoding="utf-8")


def assemble_row_proofs(target):
    modules = [f"BelowCertR{i:02}Complete" for i in range(1, 66)]
    absent = [i for i, module in enumerate(modules, 1)
              if not (CERTIFICATES / "objects" / (module + ".olean")).is_file()]
    if absent:
        raise SystemExit("Full row proofs still outstanding: " + ", ".join(map(str, absent)))
    table = SOURCES[STAGED_TABLE]
    if not table.is_file() or table.read_text(encoding="utf-8").strip() != "import BelowCertCoverage":
        raise SystemExit("Stage the canonical BelowCertCoverage before linking the completed rows.")
    lines = ["import ProofChain", "import RowRegistry", *("import " + module for module in modules), "",
             "namespace BoydClean.Below", "", "theorem verifiedRows : FrozenRowProofs := by",
             "  intro i", "  fin_cases i",
             *(f"  · exact BelowCert.row{i:02}_certificate" for i in range(1, 66))]
    lines.append("""
open scoped Polynomial

theorem house_pow_gt_unconditional {P : ℤ[X]} (hP : NonReciprocalUnit P)
    (hlo : 3 * kIn P < P.natDegree) (hhi : P.natDegree < 9 * kIn P) :
    Real.exp (421807 / 1000000) < house P ^ P.natDegree :=
  house_pow_gt_of_certificates (frozenCertificates verifiedRows) hP hlo hhi

theorem house_pow_gt_unconditional_of_index {P : ℤ[X]} (hP : NonReciprocalUnit P)
    (h₃ : 3 * firstIndex P < P.natDegree) :
    plastic ^ ((3 : ℝ) / 2) < Real.exp (421807 / 1000000) ∧
      Real.exp (421807 / 1000000) < house P ^ P.natDegree :=
  house_pow_gt_of_index_certificates (frozenCertificates verifiedRows) hP h₃

theorem house_pow_gt_unconditional_of_k {P : ℤ[X]} (hP : NonReciprocalUnit P)
    (h₃ : 3 * kIn P < P.natDegree) :
    Real.exp (421807 / 1000000) < house P ^ P.natDegree :=
  (house_pow_gt_unconditional_of_index hP
    ((Nat.mul_le_mul_left 3 (index_bound hP).1).trans_lt h₃)).2

end BoydClean.Below

namespace BoydClean

open scoped Polynomial

theorem boyd_nonreciprocal_units (P : ℤ[X]) (hP : NonReciprocalUnit P) : BoydIneq plastic P :=
  boyd_nonreciprocal_units_of_certificates (Below.frozenCertificates Below.verifiedRows) P hP

#print axioms Below.verifiedRows
#print axioms Below.house_pow_gt_unconditional
#print axioms Below.house_pow_gt_unconditional_of_index
#print axioms Below.house_pow_gt_unconditional_of_k
#print axioms boyd_nonreciprocal_units

open Lean in
run_cmd do
  let allowed := [``propext, ``Classical.choice, ``Quot.sound]
  for decl in [``Below.verifiedRows, ``Below.house_pow_gt_unconditional,
      ``Below.house_pow_gt_unconditional_of_index, ``Below.house_pow_gt_unconditional_of_k,
      ``boyd_nonreciprocal_units] do
    for dependency in ← collectAxioms decl do
      unless allowed.contains dependency do
        throwError "{decl} depends on the unexpected axiom {dependency}"

end BoydClean
""")
    target.write_text("\n".join(lines) + "\n", encoding="utf-8")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("modules", nargs="+", choices=(*SOURCES, "row-data"))
    parser.add_argument("--check", action="store_true", help="omit olean output")
    parser.add_argument("--retry-guard", action="store_true", help="retry compiler admission on exit 75")
    args = parser.parse_args()

    sys.path.insert(0, str(LEAN / "GodelMonodromy/BoydClean/Reciprocal"))
    from check import run

    circles = REVIEW / "Nine-circles-lean"
    libs = [
        OBJECTS,
        CERTIFICATES / "objects",
        REVIEW / "Below-energy" / "objects",
        REVIEW / "Below-coefficients",
        REVIEW / "Below-radial" / "objects",
        REVIEW / "Below-smyth" / "objects",
        REVIEW / "Nine-integration" / "objects",
        REVIEW / "Nine-factors-lean" / "objects",
        circles / "objects-rows12",
        circles / "objects34",
        LEAN / ".lake/build/lib/lean",
        *LEAN.glob(".lake/packages/*/.lake/build/lib/lean"),
    ]
    os.chdir(LEAN)
    os.environ["LEAN_PATH"] = os.pathsep.join(map(str, libs))
    os.environ["PATH"] = os.pathsep.join(
        (str(Path.home() / ".elan/bin"), os.environ["PATH"])
    )
    if not args.check:
        OBJECTS.mkdir(exist_ok=True)
    for module in (name for arg in args.modules for name in (ROW_DATA if arg == "row-data" else (arg,))):
        source = SOURCES[module]
        if module == STAGED_TABLE:
            snapshot_rows(source)
        if module == ROW_PROOFS:
            assemble_row_proofs(source)
        if not args.check and module in ROW_DATA[:-1]:
            if cached := current_object(module, source):
                print(f"Using existing guarded object {cached}", flush=True)
                continue
        command = ["lean", "-j2", "--root=" + str(source.parent), str(source)]
        if not args.check:
            command.extend(["-o", str(OBJECTS / (module + ".olean"))])
        print(f"Guarded Lean check of {source}", flush=True)
        result = run(command)
        while result == 75 and args.retry_guard:
            time.sleep(5 if os.environ.get("BOYD_LEAN_PRIORITY") == "1" else 20)
            result = run(command)
        if result:
            return result
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

