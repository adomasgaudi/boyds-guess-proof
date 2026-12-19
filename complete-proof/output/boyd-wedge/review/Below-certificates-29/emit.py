"""Use the frozen Python emitters to write isolated 29-row Lean modules."""

import argparse
from math import gcd
from pathlib import Path
import re
import sys
from tempfile import TemporaryDirectory

from common import COUNT, GENERATED, HERE, SHARED, below_normal, dump, isolated, load, witness_manifest, write

import emit_taylor as taylor
import emit_taylor_native as native
from data import bounds_tree, row_module
from emit_circle_bundle import emit as circle_bundle
from emit_factors import emit as row_factors
from emit_inward import emit as inward
from emit_primitivity import bezout
from emit_row import emit as row_proof
from emit_scalar import emit as scalar

sys.path.append(str(SHARED / "factors"))
import emit_irreducibility as irreducibility

SCOPE = ["", "namespace BoydClean.BelowCert", "open BoydClean.Below BoydClean.Nine",
         "noncomputable section", "set_option maxHeartbeats 0", "set_option maxRecDepth 8192", ""]
END = ["", "end", "end BoydClean.BelowCert", ""]


def save(name, value):
    write(GENERATED / (isolated(name) + ".lean"), isolated(value))


def source(name, lines):
    save(name, "\n".join(lines))


def table(rows, evidence):
    polys = evidence["polynomials"]
    ids = {tuple(p["coeffs"]): f"aux{i:03}" for i, p in enumerate(polys)}
    new = range(evidence["first_new"], len(polys))
    source("BelowCert29AuxData", ["import BelowCertAuxData", *SCOPE,
                                *(f"def aux{i:03} : List ℤ := {polys[i]['coeffs']}" for i in new),
                                *END])
    source("BelowCert29Rows", [
        "import BelowCertBridge", "import BelowCert29AuxData", *SCOPE,
        *(line for i, row in enumerate(rows, 1) for line in row_module(i, row, ids)),
        "def rows29 (i : Fin 29) : Row := match i.val with",
        *(f"  | {i - 1} => row{i:02}" for i in range(1, COUNT)),
        "  | _ => row29", *END,
    ])
    source("BelowCert29Coverage", [
        "import BelowCert29Rows", *SCOPE,
        "theorem rows_cover29 (u : ℝ) (hl : 1/9 ≤ u) (hupper : u < 1/3) :",
        "    ∃ i, (rows29 i).Admits u := by",
        "  have hl : ((1/9 : ℚ) : ℝ) ≤ u := by push_cast; exact hl",
        "  have hupper : u < ((1/3 : ℚ) : ℝ) := by push_cast; exact hupper",
        "  have hu := hupper.le", *bounds_tree(rows, 0, COUNT - 1, "  "), *END,
        "#print axioms BoydClean.BelowCert.rows_cover29", "",
    ])


def new_factors(evidence):
    new = list(enumerate(evidence["polynomials"][evidence["first_new"]:], evidence["first_new"]))
    scope = ["import BelowCertPrimitivity", "import BelowCert29AuxData", *SCOPE]
    for i, p in new:
        coeffs = p["coeffs"]
        a, b = next((a, b) for a, x in enumerate(coeffs) for b, y in enumerate(coeffs)
                    if gcd(x, y) == 1)
        s, t = bezout(coeffs[a], coeffs[b])
        assert s * coeffs[a] + t * coeffs[b] == 1
        scope += [f"theorem aux{i:03}_primitive_coeffs : (Schur.poly aux{i:03}).IsPrimitive :=",
                  f"  primitive_of_coeff_pair (i := {a}) (j := {b}) (a := {s}) (b := {t})"
                  " (by decide +kernel)", ""]
    source("BelowCert29Primitivity", [*scope, *END])

    def modular_source(name, lines):
        source(name.replace("BelowCertModP", "BelowCert29ModP"),
               [re.sub(r"\bmodP(?=\d)", "mod29P", line) for line in lines])

    irreducibility.write = modular_source
    names, modules = irreducibility.modular_sources([p["factors"][0] for _, p in new])
    names = {key: name.replace("modP", "mod29P") for key, name in names.items()}
    lines = irreducibility.begin(["BelowCertFactorIrreducibility", "BelowCert29Primitivity",
                                  "Mathlib.RingTheory.Polynomial.Cyclotomic.Roots",
                                  *(m.replace("BelowCertModP", "BelowCert29ModP") for m in modules)])
    for i, polynomial in new:
        factor = polynomial["factors"][0]
        if factor.get("cyclotomic") == 8:
            aux = f"aux{i:03}"
            lines += [
                "", f"theorem {aux}_irreducible : Irreducible ((Schur.poly {aux}).map (algebraMap ℤ ℚ)) := by",
                f"  have h : (Schur.poly {aux}).map (algebraMap ℤ ℚ) = cyclotomic (2 ^ (2 + 1)) ℚ := by",
                "    rw [cyclotomic_prime_pow_eq_geom_sum (by decide : Nat.Prime 2)]",
                f"    norm_num [Schur.poly, {aux}, Finset.sum_range_succ] <;> ring",
                "  rw [h]",
                "  exact cyclotomic.irreducible_rat (by decide)", "",
                f"theorem {aux}_certificate : (Schur.poly {aux}).IsPrimitive ∧",
                f"    Irreducible ((Schur.poly {aux}).map (algebraMap ℤ ℚ)) :=",
                f"  ⟨{aux}_primitive_coeffs, {aux}_irreducible⟩",
            ]
        else:
            lines += irreducibility.integer_proof(i, factor, names)
    lines += ["", "end BoydClean.BelowCert", "",
              *(f"#print axioms BoydClean.BelowCert.aux{i:03}_certificate" for i, _ in new), ""]
    source("BelowCert29FactorIrreducibility", lines)


def prepared_taylor(index, row, witnesses):
    results = {}
    original = taylor.partition_fixed
    try:
        for cap, witness in enumerate(witnesses):
            use_precise = witness["precise"]

            def reuse(_harmonic, _weights, _target, _cap):
                nonlocal use_precise
                if use_precise:
                    use_precise = False
                    raise ArithmeticError("use the saved precise-radius certificate")
                return witness["cells"]

            taylor.partition_fixed = reuse
            results[cap] = taylor.emit(index, cap, row)
    finally:
        taylor.partition_fixed = original
    return results


def taylor_modules(i, row, prepared, scratch):
    """Write bounded packs, preserving the cap-to-module map for status."""
    taylor.OUTPUT = native.OUTPUT = scratch
    taylor.write_harmonic(i, row)
    caps_kernel, caps_native = {}, {}

    native_budget = 384 if i == 14 else 1000
    for budget, is_native, manifest in ((128, False, caps_kernel), (native_budget, True, caps_native)):
        pack, cells = [], 0

        def finish():
            if not pack:
                return
            name = f"BelowCertTaylorR{i:02}Pack{pack[0]:02}" + ("Native" if is_native else "")
            if is_native:
                compatible = {}
                for cap in pack:
                    checker, numeric, proof, count = prepared[cap]
                    # The kernel emitter can expose fastCellsOK directly. The shared
                    # native pack adapter expects the public cellsOK statement.
                    numeric = [line.replace("Taylor.fastCellsOK tHarm", "Taylor.cellsOK tHarm")
                               for line in numeric]
                    proof = ["    exact tArithmetic" if "congrArg (· = true)" in line
                             and "Taylor.fastCellsOK_eq" in line else line for line in proof]
                    compatible[cap] = checker, numeric, proof, count
                native.write_pack(i, row, pack, name=name, prepared=compatible)
                if i != 14:
                    manifest.update(split_native_wrappers(name, pack, scratch))
                    return
            else:
                taylor.write_pack(i, name, [prepared[j] for j in pack])
            for j in pack:
                manifest[str(j)] = name

        for cap, item in prepared.items():
            if pack and cells + item[3] > budget:
                finish()
                pack, cells = [], 0
            pack.append(cap)
            cells += item[3]
        finish()

    for path in scratch.glob("*.lean"):
        save(path.stem, path.read_text(encoding="utf-8"))
    count = len(prepared)
    save(f"BelowCertR{i:02}Circles",
         circle_bundle(i, count, caps_kernel.values(), taylor=True).replace("_circles_taylor", "_circles"))
    save(f"BelowCertR{i:02}CirclesNative",
         circle_bundle(i, count, caps_native.values(), native=True))
    for suffix, manifest in (("", caps_kernel), ("Native", caps_native)):
        dump(GENERATED / f"BelowCert29R{i:02}Packs{suffix}.json",
             {"caps": {k: isolated(v) for k, v in manifest.items()}})


def split_native_wrappers(name, caps, scratch):
    wrapper = scratch / f"{name}.lean"
    text = wrapper.read_text(encoding="utf-8")
    head, *blocks = re.split(r"(?m)(?=^namespace TaylorR\d{2}C\d{2}Native$)", text)
    blocks[-1], end = blocks[-1].rsplit("end BoydClean.BelowCert", 1)
    assert len(blocks) == len(caps)
    wrapper.unlink()
    limit = min(8, (len(caps) + 1) // 2)
    manifest = {}
    for start in range(0, len(caps), limit):
        part = f"{name.removesuffix('Native')}Part{start // limit + 1:02}Native"
        body = "".join(blocks[start:start + limit])
        write(scratch / f"{part}.lean", head + body + "end BoydClean.BelowCert" + end)
        manifest.update((str(cap), part) for cap in caps[start:start + limit])
    return manifest


def emit_row(i, row, selected, scratch):
    row_result = load(GENERATED / f"row{i:02}_scalar.json")
    taylor_result = load(GENERATED / f"row{i:02}_taylor.json")
    assert len(taylor_result) == len(row["caps"])
    taylor_modules(i, row, prepared_taylor(i, row, taylor_result), scratch)
    prefix = f"BelowCertR{i:02}"
    save(prefix + "Scalar", scalar(i, row_result))
    for suffix, is_native in (("", False), ("Native", True)):
        save(prefix + "Inward" + suffix, inward(i, row, row_result, is_native))
        proof = row_proof(i, [idx for idx, _, _ in selected], is_native)
        save(prefix + suffix, proof.replace("import BelowCertFactorIrreducibility",
                                           "import BelowCert29FactorIrreducibility"))
    save(prefix + "Factors", row_factors(i, row, selected).replace(
        "import BelowCertFactorIrreducibility", "import BelowCert29FactorIrreducibility"))


def assemblies():
    for track in ("Kernel", "Native"):
        suffix = "Native" if track == "Native" else ""
        proof = f"verifiedRows29{track}"
        theorem = f"boyd_nonreciprocal_units_29_{track.lower()}"
        source(f"BelowCertificates29{track}", [
            "import Integrated29", *(f"import BelowCertR{i:02}{suffix}" for i in range(1, COUNT + 1)),
            "", "namespace BoydClean", "open scoped Polynomial", "set_option maxHeartbeats 0",
            "set_option maxRecDepth 8192", "",
            f"theorem Below.{proof} : Below.FrozenRowProofs29 where",
            "  row := by", "    intro i", "    fin_cases i",
            *(f"    · exact BelowCert.row{i:02}_certificate{('_native' if suffix else '')}"
              for i in range(1, COUNT + 1)),
            "", f"theorem {theorem} (P : ℤ[X]) (hP : NonReciprocalUnit P) : BoydIneq plastic P :=",
            f"  boyd_nonreciprocal_units_29 Below.{proof} P hP",
            "", "end BoydClean", "", f"#print axioms BoydClean.Below.{proof}",
            f"#print axioms BoydClean.{theorem}", "",
        ])


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--rows", nargs="+", type=int, choices=range(1, COUNT + 1))
    parser.add_argument("--shared-only", action="store_true")
    args = parser.parse_args()
    below_normal()
    if load(GENERATED / "witness-manifest.json") != witness_manifest():
        parser.exit(1, "Witnesses differ from the last completed preparation. Run prepare.py first.\n")
    rows = load(HERE / "columns-29.json")
    evidence = load(GENERATED / "factors.json")
    table(rows, evidence)
    new_factors(evidence)
    assemblies()
    if not args.shared_only:
        for i in args.rows or range(1, COUNT + 1):
            with TemporaryDirectory(dir=HERE) as scratch:
                emit_row(i, rows[i - 1], evidence["rows"][i - 1], Path(scratch))
            print(f"Emitted both tracks for row {i:02}", flush=True)


if __name__ == "__main__":
    main()
