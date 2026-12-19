"""Generate Lean subdivisions for the first two Boyd circle rows."""
import argparse
import ast
from collections import defaultdict
from dataclasses import dataclass
from fractions import Fraction
from functools import cache
from pathlib import Path
import runpy

HERE = Path(__file__).resolve().parent
SCALE = 1 << 48
EXP_TERMS = 10
MAX_DEPTH = 24


def ceil(q):
    return -((-q.numerator) // q.denominator)


@dataclass(frozen=True)
class Box:
    lo: int
    hi: int

    @staticmethod
    def at(endpoint):
        return Box(endpoint, endpoint)

    @staticmethod
    def integer(value):
        return Box.at(value * SCALE)

    def __add__(a, b):
        return Box(a.lo + b.lo, a.hi + b.hi)

    def __neg__(a):
        return Box(-a.hi, -a.lo)

    def __sub__(a, b):
        return a + (-b)

    def __mul__(a, b):
        corners = [a.lo * b.lo, a.lo * b.hi, a.hi * b.lo, a.hi * b.hi]
        return Box(min(corners) // SCALE, -((-max(corners)) // SCALE))


def reciprocal(endpoint):
    return Box(SCALE**2 // endpoint, -((-SCALE**2) // endpoint))


@dataclass(frozen=True)
class Jet:
    base: Box
    current: Box
    slope: Box

    @staticmethod
    def integer(value):
        box = Box.integer(value)
        return Jet(box, box, Box.integer(0))

    def __add__(a, b):
        return Jet(a.base + b.base, a.current + b.current, a.slope + b.slope)

    def __neg__(a):
        return Jet(-a.base, -a.current, -a.slope)

    def __mul__(a, b):
        return Jet(a.base * b.base, a.current * b.current,
                   a.slope * b.current + a.base * b.slope)


def sq_eval(s, x, coeffs):
    xx = Jet.integer(2) * x
    a = b = Jet.integer(0)
    for k in coeffs:
        a, b = Jet.integer(k) + (-(s * b)), a + xx * b
    return (a * a + xx * (a * b)) + s * (b * b)


@cache
def log_upper(endpoint):
    exponent = endpoint.bit_length() - 1 - 48
    y = Fraction(endpoint, SCALE) / Fraction(2)**exponent
    assert 1 <= y < 2
    t = (y - 1) / (y + 1)
    log_y = 2 * (sum(t**(2*i+1) / (2*i+1) for i in range(7)) + t**15 / (1 - t*t))
    log_two = Fraction(6931471808 if exponent >= 0 else 6931471803, 10**10)
    return ceil((log_y + exponent * log_two) * SCALE)


def squared_coefficients(coefficients):
    """Expand a² + 2xab + sb² after Horner reduction modulo z² - 2xz + s."""
    def add(*polynomials):
        result = defaultdict(int)
        for polynomial in polynomials:
            for powers, value in polynomial.items():
                result[powers] += value
        return {powers: value for powers, value in result.items() if value}

    def mul(a, b):
        result = defaultdict(int)
        for (i, j), c in a.items():
            for (k, m), d in b.items():
                result[i + k, j + m] += c * d
        return {powers: value for powers, value in result.items() if value}

    a, b = {}, {}
    for value in coefficients:
        a, b = add({(0, 0): value}, mul({(0, 1): -1}, b)), add(a, mul({(1, 0): 2}, b))
    p = add(mul(a, a), mul({(1, 0): 2}, mul(a, b)), mul({(0, 1): 1}, mul(b, b)))
    rows = []
    for i in range(max(i for i, _ in p), -1, -1):
        highest = max((j for k, j in p if i == k), default=-1)
        rows.append([p.get((i, j), 0) for j in range(highest, -1, -1)])
    return rows


def sq_expanded(s, x, coeffs):
    total = Jet.integer(0)
    for ks in coeffs:
        v = Box.integer(0)
        for k in ks:
            v = v * s.base + Box.integer(k)
        total = total * x + Jet(v, v, Box.integer(0))
    return total


def expanded_declarations(polynomials, row, active):
    yield "private def expandedCoeffs : ℕ → List (List ℤ)"
    for index, coeffs in polynomials:
        yield f"  | {index} => {coeffs}"
    yield "  | _ => []"
    yield ""
    yield f"private theorem expanded_eq (z : ℂ) (p : ℕ × ℕ) (hp : p ∈ rowWeights .{row}) :"
    yield "    expandedReal (‖z‖ ^ 2) z.re (expandedCoeffs p.1) ="
    yield "      ‖NineTrace.evalAux (auxiliary p.1) z‖ ^ 2 := by"
    yield "  simp only [rowWeights, List.mem_cons, List.not_mem_nil, or_false] at hp"
    yield "  rcases hp with " + " | ".join("rfl" for _ in active)
    yield "  all_goals"
    yield "    rw [← sqEval_eq]"
    yield "    norm_num [expandedReal, evalCoeffs, realOps, sqEval, horner, hornerStep,"
    yield "      expandedCoeffs, auxiliaryCoeffs, List.foldl_cons, List.foldl_nil]"
    yield "    ring"
    yield ""



def cell_bounds(s_box, x_box, coeff_weights, evaluator):
    c = (x_box.lo + x_box.hi) // 2
    center = Box.at(c)
    s = Jet(s_box, s_box, Box.integer(0))
    x = Jet(center, x_box, Box.integer(1))
    direct = x_box.hi * 2000000
    intercept = c * 2000000
    slope = Box.integer(2000000)
    for coeffs, weight in coeff_weights:
        q = evaluator(s, x, coeffs)
        direct += weight * log_upper(max(1, q.current.hi))
        tangent = max(1, q.base.hi)
        intercept += weight * log_upper(tangent)
        slope += Box.integer(weight) * (q.slope * reciprocal(tangent))
    return direct, intercept + (slope * (x_box - center)).hi


def exp_enclosure(x):
    term = total = Fraction(1)
    for n in range(1, EXP_TERMS):
        term *= x / n
        total += term
    tail = term * x * Fraction(EXP_TERMS + 1, EXP_TERMS**2)
    return total, total + tail


def rows():
    checker = runpy.run_path(str(HERE.parent / "Nine-circles" / "verify_circles.py"))
    constant, columns = checker["source_columns"](HERE.parents[3])
    return constant, columns[:2]


def partition(radius, s_box, target, weights, prefix, row, expanded):
    lines = []
    cells = []

    def visit(l, u, depth):
        box = Box(l, u)
        direct, centered = cell_bounds(s_box, box, weights, sq_expanded if expanded else sq_eval)
        if min(direct, centered) <= target:
            witness = "true" if centered < direct else "false"
            if expanded:
                proof = f"certifyExpanded expandedCoeffs _ _ _ _ {witness} expanded_eq (by decide +kernel)"
            else:
                proof = f"certify _ _ _ _ {witness} (by decide +kernel)"
            cells.append((depth, target - min(direct, centered)))
        else:
            if depth >= MAX_DEPTH:
                raise ValueError(f"{prefix}: unresolved interval {box}")
            m = (l + u) // 2
            left = visit(l, m, depth + 1)
            right = visit(m, u, depth + 1)
            proof = f"splitCell {left} {right}"
        name = f"{prefix}{len(lines)}"
        lines.append(
            f"private theorem {name} : CellCap .{row} ⟨{s_box.lo}, {s_box.hi}⟩ "
            f"⟨{l}, {u}⟩ {target} :=\n  {proof}\n"
        )
        return name

    root = visit(-radius, radius, 0)
    print(f"{row} {prefix}: {len(cells)} cells, depth {max(d for d, _ in cells)}, "
          f"minimum gap {min(g for _, g in cells) * 10**12 // (2000000 * SCALE)}/10^12.",
          flush=True)
    return root, lines


def emit_row(index, constant, column, polynomial_ids):
    row = ("one", "two")[index - 1]
    row_id = f"row{index}"
    weights = [(coeffs, int(weight * 10**6)) for coeffs, weight in column.weights.items()]
    header = ["-- Generated by generate_rows12.py.", "import CircleCommon", "",
              "namespace BoydClean.Nine", "open CircleGrid", "",
              "set_option maxHeartbeats 0", "set_option maxRecDepth 8192", ""]
    expanded = index == 2
    if expanded:
        header[1] = "import CircleExpanded"
        header.insert(-1, "set_option maxErrors 1")
        polys = [(polynomial_ids[q], squared_coefficients(q)) for q, _ in weights]
        header.extend(expanded_declarations(polys, row, weights))
        weights = [(poly, w) for (_, poly), (_, w) in zip(polys, weights, strict=True)]
    body = []
    foot = [f"""private theorem rowNodup : ((rowWeights .{row}).map Prod.fst).Nodup := by decide

private theorem rowWeight (p : ℕ × ℕ) (hp : p ∈ rowWeights .{row}) :
    p.2 = weight .{row} p.1 := by
  have h : ((rowWeights .{row}).all fun q => decide (q.2 = weight .{row} q.1)) = true := by decide
  exact of_decide_eq_true ((List.all_eq_true.mp h) p hp)
"""]
    for prefix, cap in [("unit", column.f), ("outer", column.b1)]:
        is_unit = prefix == "unit"
        x = constant * column.u
        if is_unit:
            radius = SCALE
            s_box = Box.at(SCALE)
        else:
            radius = ceil(exp_enclosure(x)[1] * SCALE)
            low, high = exp_enclosure(2*x)
            s_box = Box((low * SCALE).__floor__(), ceil(high * SCALE))
        target = (cap * 2000000 * SCALE).__floor__()
        root, proofs = partition(radius, s_box, target, weights, prefix, row, expanded)
        body += proofs
        bound = "discBound" if is_unit else "circleBound"
        radius_expr = "1" if is_unit else f"(Real.exp (BoydNine.C * BoydNine.ScalarRow.{row}.radius))"
        if is_unit:
            hs = "norm_num [Box.Holds, point, scale]"
            hr = "norm_num [point, scale]"
        else:
            hs = f"""rw [← Real.exp_nat_mul]
    change point {s_box.lo} ≤ Real.exp _ ∧ Real.exp _ ≤ point {s_box.hi}
    constructor
    · refine le_trans ?_ (Real.sum_le_exp_of_nonneg (by norm_num [BoydNine.C, BoydNine.ScalarRow.radius]) {EXP_TERMS})
      norm_num [point, scale, BoydNine.C, BoydNine.ScalarRow.radius, Finset.sum_range_succ, Nat.factorial]
    · refine (Real.exp_bound' (by norm_num [BoydNine.C, BoydNine.ScalarRow.radius])
        (by norm_num [BoydNine.C, BoydNine.ScalarRow.radius]) (n := {EXP_TERMS}) (by decide)).trans ?_
      norm_num [point, scale, BoydNine.C, BoydNine.ScalarRow.radius, Finset.sum_range_succ, Nat.factorial]"""
            hr = f"""refine (Real.exp_bound' (by norm_num [BoydNine.C, BoydNine.ScalarRow.radius])
      (by norm_num [BoydNine.C, BoydNine.ScalarRow.radius]) (n := {EXP_TERMS}) (by decide)).trans ?_
    norm_num [point, scale, BoydNine.C, BoydNine.ScalarRow.radius, Finset.sum_range_succ, Nat.factorial]"""
        foot.append(f"""/-- The table's {prefix}-circle bound for row {index}. -/
theorem {row_id}_{prefix} :
    LogCircleCap .{row} {radius_expr} BoydNine.ScalarRow.{row}.{bound} := by
  apply rowCap {root} ?_ ?_ ?_ rowNodup rowWeight
  · {hs}
  · {hr}
  · norm_num [point, scale, BoydNine.ScalarRow.{bound}]
""")
    foot.append(f"""theorem {row_id}_log_caps :
    LogCircleCap .{row} 1 BoydNine.ScalarRow.{row}.discBound ∧
      LogCircleCap .{row} (Real.exp (BoydNine.C * BoydNine.ScalarRow.{row}.radius))
        BoydNine.ScalarRow.{row}.circleBound :=
  ⟨{row_id}_unit, {row_id}_outer⟩

end BoydClean.Nine

#print axioms BoydClean.Nine.{row_id}_unit
#print axioms BoydClean.Nine.{row_id}_outer
#print axioms BoydClean.Nine.{row_id}_log_caps
""")
    return "\n".join(header + body + foot)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true", help="compare regenerated source")
    args = parser.parse_args()
    constant, columns = rows()
    data = ast.parse((HERE.parents[1] / "trace.py").read_text(encoding="utf-8"))
    polys = next(ast.literal_eval(node.value) for node in data.body if isinstance(node, ast.Assign)
                 and any(isinstance(t, ast.Name) and t.id == "POLYNOMIALS" for t in node.targets))
    polynomial_ids = {tuple(q): i for i, q in enumerate(polys, 1)}
    for i, column in enumerate(columns, 1):
        output = HERE / f"CircleRow{i}.lean"
        content = emit_row(i, constant, column, polynomial_ids)
        if args.check:
            if output.read_text(encoding="utf-8") != content:
                raise SystemExit(f"{output.name} differs from regenerated source")
        else:
            output.write_text(content, encoding="utf-8")


if __name__ == "__main__":
    main()
