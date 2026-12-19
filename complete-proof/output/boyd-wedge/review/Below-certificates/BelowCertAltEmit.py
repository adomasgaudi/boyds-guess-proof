"""Emit stationary circle certificates without writing into the frozen data."""

import argparse
from dataclasses import dataclass
from fractions import Fraction
import json
from pathlib import Path
import sys
import time

from data import rat, rdef, row_data
from emit_circle_bundle import emit as emit_bundle
from emit_circles import harmonic_certificate
from emit_taylor import harmonic_module, precise_radius
from generate import OUTPUT, source_rows
from taylor_circles import SCALE, point_estimate

ALT_SOURCE = Path(__file__).resolve().parents[2] / "below-nine" / "alt-circle"
sys.path.insert(0, str(ALT_SOURCE))
import certify as exact


@dataclass(frozen=True)
class Node:
    lo: int
    hi: int
    bracket: tuple[int, int] | None = None
    children: tuple["Node", "Node"] | None = None

    def lean(self):
        if self.children:
            left, right = self.children
            return f"(.split {left.lean()}\n    {right.lean()})"
        if self.bracket is None:
            return "(.leaf none)"
        lo, hi = self.bracket
        return f"(.leaf (some ({lo}, {hi})))"

    def leaf_count(self):
        if self.children is None:
            return 1
        left, right = self.children
        return left.leaf_count() + right.leaf_count()


def fixed(poly, den, degree):
    cs = poly.coeffs()
    cs += [0] * (degree + 1 - len(cs))
    return [(int(a) * SCALE // den, 1) for a in reversed(cs)]


def cap_witness(index, cap, row):
    depth, target, _, _, radius, harmonic, norms = exact.make_data(index, cap)
    numerator = exact.derivative_numerator(harmonic, norms)
    controls, _ = exact.bernstein(numerator)
    leaves, splits, max_depth = exact.leaves(controls)
    h = fixed(*harmonic, len(row["gamma"]) + 1)
    degrees = [len(p) - 1 for p, w in row["weights"] if w]
    qs = [(fixed(q, d, deg), w) for (q, d, w), deg in zip(norms, degrees, strict=True)]
    hprime = exact.derive(exact.as_box(*harmonic))
    exact_qs = [(p, exact.derive(p), w) for q, d, w in norms for p in [exact.as_box(q, d)]]
    bound = int((exact.DEN * target * SCALE).__floor__())
    step = exact.S // SCALE

    def value(lo, hi):
        assert lo % step == hi % step == 0
        l, u = lo // step, hi // step
        c = (l + u) // 2
        assert 2 * c == l + u
        return point_estimate(h, qs, c, u - c)

    checks = [value(-exact.S, -exact.S), value(exact.S, exact.S)]
    brackets = {}
    for a, b, left, right in leaves:
        if (left, right) != (1, -1):
            continue
        lo, hi = a, b
        while (top := value(lo, hi)) > bound:
            if hi - lo <= 8 * step:
                raise ArithmeticError(f"Value enclosure stalled for row {index}, cap {cap}")
            for candidate in ((lo + hi) // 2, (2 * lo + hi) // 3, (lo + 2 * hi) // 3):
                mid = candidate // (2 * step) * (2 * step)
                estimate = exact.slope(hprime, exact_qs, (mid, mid))
                if lo < mid < hi and estimate and (sign := exact.sign(estimate)):
                    if sign > 0:
                        lo = mid
                    else:
                        hi = mid
                    break
            else:
                raise ArithmeticError(f"Could not certify a bracket sign for row {index}, cap {cap}")
        brackets[a, b] = lo // step, hi // step
        checks.append(top)

    if max(checks) > bound:
        raise ArithmeticError(f"Endpoint exceeds the bound for row {index}, cap {cap}")

    partition = iter(leaves)
    next_leaf = next(partition)

    def tree(lo, hi):
        nonlocal next_leaf
        if next_leaf[:2] == (lo, hi):
            next_leaf = next(partition, None)
            return Node(lo // step, hi // step, brackets.get((lo, hi)))
        mid = (lo + hi) // 2
        assert next_leaf is not None and lo <= next_leaf[0] < mid < hi
        return Node(lo // step, hi // step, children=(tree(lo, mid), tree(mid, hi)))

    witness = tree(-exact.S, exact.S)
    assert next_leaf is None
    stats = {
        "row": index, "cap": cap, "derivative_degree": numerator.degree(),
        "splits": splits, "max_depth": max_depth, "value_checks": len(checks),
        "normalized_margin": float(Fraction(bound - max(checks), SCALE * exact.DEN)),
    }
    return depth, target, radius, bound, witness, numerator, h, qs, stats


def module_name(index, cap):
    return f"BelowCertAltR{index:02}C{cap:02}"


def root_checks(tree, numerator, row, chunk_size, packed_roots):
    if not chunk_size and not packed_roots:
        return [f"private def rootTree : Alt.RootTree :=\n  {tree.lean()}", ""], [
            "set_option profiler true in",
            "#time private theorem hRoots :",
            "    rootTree.certifies (Alt.stationaryNumerator capHarmonic capWeights).1 = true := by",
            "  decide +kernel",
        ]

    # Lean keeps the nominal degree, including leading zero coefficients in
    # the harmonic input. Verify the resulting literal before using it.
    degree = len(row["gamma"]) + sum(len(p) - 1 for p, _ in row["weights"])
    coefficients = [int(c) for c in numerator.coeffs()]
    coefficients += [0] * (degree + 1 - len(coefficients))
    literals = ",\n  ".join(f"{c:#x}" for c in coefficients)
    lines = [f"private def capNumerator : Alt.Coeffs := [\n  {literals}]", ""]
    data = []
    if packed_roots:
        lines.extend([
            "set_option profiler true in",
            "#time private theorem hNumeratorCheck :",
            "    Alt.checkNumerator capHarmonic capWeights capNumerator = true := by",
            "  decide +kernel",
            "private theorem hNumerator : (Alt.stationaryNumerator capHarmonic capWeights).1 = capNumerator :=",
            "  Alt.checkNumerator_sound hNumeratorCheck",
            "",
            f"private def rootTree : Alt.RootTree :=\n  {tree.lean()}",
            "",
        ])
        if not chunk_size:
            return lines, [
                "set_option profiler true in",
                "#time private theorem hRoots :",
                "    rootTree.certifies (Alt.stationaryNumerator capHarmonic capWeights).1 = true := by",
                "  rw [hNumerator, ← Alt.RootTree.fastCertifies_eq]",
                "  decide +kernel",
            ]
        data, lines = lines, []
    else:
        lines.extend([
            "set_option profiler true in",
            "#time private theorem hNumerator :",
            "    (Alt.stationaryNumerator capHarmonic capWeights).1 = capNumerator := by",
            "  decide +kernel",
            "",
        ])

    check = "fastCheck" if packed_roots else "check"

    def substitution(matrix, p):
        if packed_roots:
            return f"Alt.packedSubstitute {matrix} ({p})"
        return f"(Alt.substitute {matrix} ({p})).1"

    lines.extend([
        "private theorem splitCheck {p : Alt.Coeffs} {l u : Int} {L R : Alt.RootTree}",
        "    (hm : let m := (l + u) / 2; l < m ∧ m < u ∧ 2 * m = l + u)",
        f"    (hL : L.{check} capNumerator ({substitution('2 1 0 1', 'p')}) l ((l + u) / 2) = true)",
        f"    (hR : R.{check} capNumerator ({substitution('1 0 1 2', 'p')}) ((l + u) / 2) u = true) :",
        f"    (Alt.RootTree.split L R).{check} capNumerator p l u = true := by",
        f"  simp only [Alt.RootTree.{check}, Bool.and_eq_true, decide_eq_true_eq]",
        "  exact ⟨⟨hm, hL⟩, hR⟩",
        "",
    ])

    def emit(node, path, controls):
        name = f"node{path}"
        statement = f"    {name}.{check} capNumerator ({controls}) ({node.lo}) ({node.hi}) = true := by"
        if node.leaf_count() <= chunk_size:
            lines.extend([
                f"private def {name} : Alt.RootTree :=\n  {node.lean()}",
                "set_option profiler true in",
                f"#time private theorem h{name} :",
                statement,
                "  decide +kernel",
                "",
            ])
        else:
            left, right = node.children
            lname = emit(left, path + "L", substitution("2 1 0 1", controls))
            rname = emit(right, path + "R", substitution("1 0 1 2", controls))
            lines.extend([
                f"private def {name} : Alt.RootTree := .split {lname} {rname}",
                f"private theorem h{name} :",
                statement,
                f"  exact splitCheck (by decide +kernel) h{lname} h{rname}",
                "",
            ])
        return name

    start = emit(tree, "Root", substitution("1 1 (-1) 1", "capNumerator"))
    if not packed_roots:
        lines.append(f"private def rootTree := {start}")
    rewrite = "hNumerator, ← Alt.RootTree.fastCertifies_eq" if packed_roots else "hNumerator"
    lines.extend([
        "private theorem hRoots :",
        "    rootTree.certifies (Alt.stationaryNumerator capHarmonic capWeights).1 = true := by",
        f"  rw [{rewrite}]",
        f"  exact h{start}",
    ])
    return data, lines


def write_module(index, cap, witness, row, chunk_size, packed_roots, split_arithmetic):
    depth, target, radius, bound, tree, numerator, h, qs, _ = witness
    rn = rdef(index)
    denominator = 1 << exact.RB
    prefix = f"{rn}_altCircle{cap:02}"
    radius_ball, radius_proof, hr = precise_radius(-depth)
    if Fraction(sum(radius_ball), SCALE) > Fraction(radius, denominator):
        raise ArithmeticError("The Lean radius upper bound exceeds the proposed radius")
    shared = harmonic_module(index)
    if (OUTPUT.parent / "objects" / f"{shared}.olean").is_file():
        harmonic_import = [f"import {shared}"]
        harmonic_proof = []
        scale_proof = f"{rn}_taylorHarmonic"
    else:
        harmonic_import = [f"import {row_data(index)}"]
        harmonic_proof = harmonic_certificate(rn, f"{rn}Harmonics", row)
        scale_proof = "hScale"
    imports = [
        "-- Generated by BelowCertAltEmit.py.",
        "import BelowCertAltCircle",
        *(["import BelowCertAltPackedNumerator"] if packed_roots else []),
        *harmonic_import,
    ]
    options = [
        "",
        "namespace BoydClean.BelowCert",
        "open BoydClean.Below BoydClean.Nine",
        "set_option maxHeartbeats 0",
        "set_option maxRecDepth 16384",
        "set_option Elab.async false",
        "",
    ]
    root_data, roots = root_checks(tree, numerator, row, chunk_size, packed_roots)
    definitions = [
        f"private def capHarmonic := Alt.harmonicExact {radius} {denominator} {rn}Harmonics",
        f"private def capWeights := Alt.exactWeights {radius} {denominator} {rn}Weights",
        f"private def capValue := Alt.valueCheck capHarmonic capWeights {bound}",
        "",
        *root_data,
    ]
    def poly_literal(p):
        return "[" + ", ".join(f"({a}, {e})" for a, e in p) + "]"

    weight_literals = ",\n  ".join(f"({poly_literal(p)}, {w})" for p, w in qs)
    values = [
        f"private def hFixed : Taylor.FixedPoly := {poly_literal(h)}",
        "private def qsFixed : List (Taylor.FixedPoly × Nat) := [",
        f"  {weight_literals}]",
        "",
        "set_option profiler true in",
        "#time private theorem hFixedData :",
        "    capHarmonic.fixed = hFixed ∧ Alt.fixedWeights capWeights = qsFixed := by",
        "  decide +kernel",
        "",
        "private def capFixedValue (lo hi : Int) : Bool :=",
        "  let mid := (lo + hi) / 2",
        "  decide (lo ≤ hi ∧ 2 * mid = lo + hi) &&",
        f"    decide (Taylor.fastEstimate hFixed qsFixed mid (hi - mid) ≤ {bound})",
        "",
        "private theorem hValueEq : capValue = capFixedValue := by",
        "  funext lo hi",
        "  simp only [capValue, Alt.valueCheck, capFixedValue, hFixedData.1, hFixedData.2]",
        "",
        "set_option profiler true in",
        "#time private theorem hValues :",
        "    (capValue (-Alt.grid) (-Alt.grid) && capValue Alt.grid Alt.grid &&",
        "      rootTree.checkValues capValue) = true := by",
        "  rw [hValueEq]",
        "  decide +kernel",
        "",
    ]
    cap_proof = [
        *harmonic_proof,
        *radius_proof,
        "",
        f"theorem {prefix}_arithmetic :",
        f"    Alt.circleCheck {radius} {denominator} {rn}Harmonics {rn}Weights {bound} rootTree = true := by",
        "  have h := hValues",
        "  simp only [Bool.and_eq_true] at h",
        f"  change ({rn}Weights.all (fun p => decide (0 < p.2)) &&",
        "    rootTree.certifies (Alt.stationaryNumerator capHarmonic capWeights).1 &&",
        "    capValue (-Alt.grid) (-Alt.grid) && capValue Alt.grid Alt.grid &&",
        "    rootTree.checkValues capValue) = true",
        "  simp only [Bool.and_eq_true]",
        "  exact ⟨⟨⟨⟨by decide +kernel, hRoots⟩, h.1.1⟩, h.1.2⟩, h.2⟩",
        "",
        f"theorem {prefix} : LogCircleCap {rn} (Real.exp ({rat(-depth)} : ℝ)) ({rat(target)} : ℝ) := by",
        f"  refine Alt.cap_of_stationary {rn} rfl {scale_proof} (by norm_num) (by norm_num) ?_ ?_",
        f"    {prefix}_arithmetic",
        f"  · have h := (abs_le.mp {hr}).2",
        "    norm_num [Taylor.Ball.Holds, Taylor.unit] at h",
        "    linarith only [h]",
        "  · norm_num [Alt.coord, Alt.grid, Taylor.unit]",
        "",
        f"#print axioms {prefix}_arithmetic",
        f"#print axioms {prefix}",
        "",
    ]
    module = module_name(index, cap)
    end = ["end BoydClean.BelowCert", ""]

    def save(name, lines):
        (OUTPUT / f"{name}.lean").write_text("\n".join(lines), encoding="utf-8")

    if not split_arithmetic:
        save(module, imports + ["import BelowCertTaylorRadius"] + options + definitions +
             roots + [""] + values + cap_proof + end)
        return [module]

    section = f"R{index:02}C{cap:02}Arithmetic"
    begin = options + [f"namespace {section}", ""]
    close = ["", f"end {section}", *end]
    data = f"{module}Data"
    root = f"{module}Roots"
    value = f"{module}Values"
    # Export the staged constants within the cap-specific arithmetic namespace.
    save(data, imports + begin + [line.replace("private ", "", 1) for line in definitions] +
         ["#print axioms hNumerator"] + close)
    save(root, [f"import {data}"] + begin + [line.replace("private theorem ", "theorem ", 1) for line in roots] +
         ["#print axioms hRoots"] + close)
    exported_values = [line.replace("private theorem hValues", "theorem hValues", 1) for line in values]
    save(value, [f"import {data}"] + begin + exported_values +
         ["#print axioms hValues"] + close)
    save(module, [f"import {root}", f"import {value}", "import BelowCertTaylorRadius"] +
         options + [f"open {section}", ""] + cap_proof + end)
    return [data, root, value, module]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--row", type=int, default=65)
    parser.add_argument("--cap", type=int, action="append")
    parser.add_argument("--all-caps", action="store_true")
    parser.add_argument("--check-only", action="store_true")
    parser.add_argument("--root-chunk", type=int, default=0,
                        help="bound the number of root leaves per kernel reduction")
    parser.add_argument("--packed-roots", action="store_true",
                       help="compute the exact substitutions using centered integer digits")
    parser.add_argument("--split-arithmetic", action="store_true",
                        help="emit separate packed data, root, and value proof modules")
    args = parser.parse_args()
    if args.root_chunk < 0:
        parser.error("--root-chunk must be nonnegative")
    if args.split_arithmetic and not args.packed_roots:
        parser.error("--split-arithmetic requires --packed-roots")
    row = source_rows()[args.row - 1]
    count = len(row["caps"])
    caps = range(count) if args.all_caps else args.cap or [0]
    for cap in caps:
        start = time.monotonic()
        witness = cap_witness(args.row, cap, row)
        stats = witness[-1]
        if not args.check_only:
            stages = write_module(args.row, cap, witness, row, args.root_chunk, args.packed_roots,
                                  args.split_arithmetic)
            stats["module"] = stages[-1]
            if args.split_arithmetic:
                stats["stages"] = stages
        print(json.dumps({**stats, "emitter_seconds": round(time.monotonic() - start, 3)}), flush=True)
    if args.all_caps and not args.check_only:
        imports = [module_name(args.row, cap) for cap in caps]
        bundle = emit_bundle(args.row, count, imports, taylor=True)
        bundle = bundle.replace("emit_circle_bundle.py", "BelowCertAltEmit.py")
        bundle = bundle.replace("_circles_taylor", "_circles_stationary").replace("_taylorCircle", "_altCircle")
        (OUTPUT / f"BelowCertAltR{args.row:02}Circles.lean").write_text(bundle, encoding="utf-8")


if __name__ == "__main__":
    main()
