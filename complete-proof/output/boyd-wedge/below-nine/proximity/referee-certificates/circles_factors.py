"""Verify exact factors and circle caps independently of the submitted checker."""

import argparse
from collections import Counter
from concurrent.futures import ProcessPoolExecutor
from fractions import Fraction
from functools import lru_cache
from math import comb
import os

from flint import acb, acb_poly, arb, ctx, fmpz_poly

from intervals import C_EXACT, COEFF_DEN, Row, ball, exact, interval, load

os.environ["SYMPY_GROUND_TYPES"] = "python"
from sympy import Poly, Symbol

Z = Symbol("z")


@lru_cache(maxsize=None)
def factorize(coeffs):
    p = Poly.from_list(coeffs, Z, domain="ZZ")
    content, factors = p.factor_list()
    product = Poly(content, Z, domain="ZZ")
    result = []
    for f, m in factors:
        assert f.is_irreducible and m > 0
        product *= f**m
        result.append((tuple(map(int, f.all_coeffs())), m))
    assert product == p and content != 0
    return int(content), tuple(result)


@lru_cache(maxsize=None)
def root_discs(coeffs):
    """Revalidate root centers by a fixed-radius Taylor/Rouche calculation."""
    roots = fmpz_poly(list(reversed(coeffs))).complex_roots()
    degree = len(coeffs) - 1
    assert len(roots) == degree and all(m == 1 for _, m in roots)
    radius = exact(Fraction(1, 2**65))
    centers = [z.mid() for z, _ in roots]
    asc = coeffs[::-1]
    for i, z in enumerate(centers):
        powers = [z**j for j in range(degree + 1)]
        taylor = [sum(asc[k] * comb(k, j) * powers[k - j]
                      for k in range(j, degree + 1)) for j in range(degree + 1)]
        error = abs(taylor[0]) + sum(abs(taylor[j]) * radius**j
                                     for j in range(2, degree + 1))
        assert abs(taylor[1]) * radius > error, (coeffs, i, error)
        assert all(abs(z - prior) > 2 * radius for prior in centers[:i])
    return tuple(acb(arb(z.real, radius), arb(z.imag, radius)) for z in centers)


@lru_cache(maxsize=None)
def cyclotomic(coeffs):
    return Poly.from_list(coeffs, Z, domain="ZZ").is_cyclotomic


def exclusion(f, U, final):
    degree = len(f) - 1
    root_balls = root_discs(f)
    modulus = max((abs(z).lower() for z in root_balls))
    reasons = []
    if degree * U < 1 or (final and degree * U == 1):
        reasons.append("degree")
    if modulus > exact(C_EXACT * U).exp():
        reasons.append("house")
    if cyclotomic(f):
        reasons.append("unit-circle")
    if f[-1] and f[1] * f[-1] == f[-2] * f[0]:
        reasons.append("equal-traces")
    if not reasons:
        # Record the discrepancy with the four-test brief before applying the
        # proof's algebraic-unit requirement to the irreducible factor.
        assert f[0] != 1 or abs(f[-1]) != 1, (f, U, modulus)
        assert all(abs(z) < exact(C_EXACT * U).exp() for z in root_balls)
        assert all(abs(z) < 1 or abs(z) > 1 for z in root_balls)
        reasons.append("nonunit-only")
    return reasons, modulus


def check_factors(rows):
    reasons = Counter()
    factor_set = set()
    uses = 0
    low_degrees = {}
    nonunits = {}
    for i, r in enumerate(rows, 1):
        U = Fraction(r["upper"])
        for p, w in r["weights"]:
            if w <= 0:
                continue
            _, fs = factorize(tuple(p))
            for f, _ in fs:
                why, modulus = exclusion(f, U, r.get("open_upper", False))
                reasons["+".join(why)] += 1
                uses += 1
                factor_set.add(f)
                if why == ["nonunit-only"]:
                    nonunits.setdefault(f, []).append((i, str(U)))
                if U >= Fraction(1, 6) and 4 <= len(f) - 1 <= 6:
                    low_degrees[f] = U, why, modulus
                if i == len(rows) and f == (1, -1, 0, 1):
                    print(f"Final cubic, row {i}, poly {p}, weight numerator {w}, "
                          f"reasons {why}, house lower {modulus}", flush=True)
    print(f"Factor occurrences={uses}, distinct factors={len(factor_set)}, "
          f"reason combinations={dict(reasons)}", flush=True)
    for f, used in sorted(nonunits.items()):
        upper = max(abs(z).upper() for z in root_discs(f))
        print(f"Four-test exception {f}, house upper={upper}, rows={used}", flush=True)
    print("Degree 4..6 factors in rows with U>=1/6, at their largest U:",
          flush=True)
    for f, (U, why, modulus) in sorted(low_degrees.items(), key=lambda p: (len(p[0]), p[0])):
        print(f"  {f} U={U} reasons={why} house lower={modulus}", flush=True)


def weighted_logs(row):
    constant = arb(0)
    active = {}
    ulp = Fraction(1, COEFF_DEN) if row.perturb else 0
    for coeffs, weight in row.data["weights"]:
        assert weight > 0
        w = ball(Fraction(weight, COEFF_DEN), ulp)
        content, factors = factorize(tuple(coeffs))
        constant += w * arb(abs(content)).log()
        for f, m in factors:
            constant += m * w * arb(abs(f[0])).log()
            active[f] = active.get(f, arb(0)) + m * w
    return constant, [(w, root, abs(root)) for f, w in active.items()
                      for root in root_discs(f)]


def circle(row, radius, cap, raw_angle):
    constant, logs = weighted_logs(row)
    coeffs = [arb(0), arb(1)] + row.harmonics
    radial = [g * radius**j for j, g in enumerate(coeffs)]
    poly = acb_poly(radial)
    derivative = acb_poly([acb(0, j * g) for j, g in enumerate(radial)])
    curvature = sum(j**2 * abs(g) for j, g in enumerate(radial))
    pi = arb.pi()
    stack = [(Fraction(0), Fraction(1), 0)]
    count = 0
    floor = None
    while stack:
        left, right, n = stack.pop()
        if raw_angle:
            angle = pi * interval(left, right)
            unit = acb(0, angle).exp()
            z = radius * unit
            # Upper bounds even when a rectangle intersects a log singularity.
            value = constant + sum(g * (j * angle).cos() for j, g in enumerate(radial) if j)
            for w, root, _ in logs:
                value += w * abs(z - root).upper().log()
        else:
            angle = pi * exact((left + right) / 2)
            half = pi * exact((right - left) / 2)
            unit = acb(0, angle).exp()
            z = radius * unit
            motion = radius * half
            if row.perturb:
                trig = [(j, g, (j * angle).sin_cos()) for j, g in enumerate(radial) if j]
                value = constant + sum(g * cs for _, g, (_, cs) in trig)
                slope = -sum(j * g * sn for j, g, (sn, _) in trig)
            else:
                value = constant + poly(unit).real
                slope = derivative(unit).real
            second = curvature
            for w, root, modulus in logs:
                delta = z - root
                r0 = abs(delta)
                least = r0 - motion
                if least > 0:
                    value += w * r0.log()
                    slope -= w * (z / delta).imag
                    second += w * radius * modulus / least**2
                else:
                    # This term gets a direct upper bound for the entire arc.
                    value += w * (r0 + motion).log()
            value += abs(slope) * half + second * half**2 / 2
        gap = cap - value
        if gap > 0:
            count += 1
            lower = gap.lower()
            if floor is None or lower < floor:
                floor = lower
            continue
        assert n < 28, (row.left, str(radius), str(cap), left, right, str(gap))
        m = (left + right) / 2
        stack.extend(((left, m, n + 1), (m, right, n + 1)))
    return count, floor


def verify_row(task):
    i, data, precision, perturb, raw_outer = task
    ctx.prec = precision
    row = Row(data, perturb)
    results = []
    for j, (y, cap) in enumerate(row.caps):
        try:
            results.append(circle(row, (-exact(y)).exp(), cap, raw_outer and j < 2))
        except AssertionError as exc:
            raise AssertionError(f"Row {i}, depth {y}: {exc}") from None
    return (i, str(row.left), str(row.right), sum(n for n, _ in results),
            str(min(v for _, v in results)), results[0][0], results[1][0])


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--jobs", type=int, default=1)
    parser.add_argument("--bits", type=int, default=128)
    parser.add_argument("--row", type=int)
    parser.add_argument("--factors-only", action="store_true")
    parser.add_argument("--circles-only", action="store_true")
    parser.add_argument("--perturb", action="store_true")
    parser.add_argument("--taylor-outer", action="store_true")
    args = parser.parse_args()
    ctx.prec = args.bits
    rows = load()
    if not args.circles_only:
        check_factors(rows)
    if not args.factors_only:
        work = [(i, r, args.bits, args.perturb, not args.taylor_outer)
                for i, r in enumerate(rows, 1) if args.row in (None, i)]
        with ProcessPoolExecutor(max_workers=args.jobs) as pool:
            total = 0
            for i, l, U, n, floor, nB, nF in pool.map(verify_row, work):
                print(f"{i:02} [{l},{U}] 64 circles, {n} closed arcs "
                      f"(B {nB}, F {nF}), min floor {floor}", flush=True)
                total += n
            print(f"All circles passed on {total} closed arcs", flush=True)


if __name__ == "__main__":
    main()
