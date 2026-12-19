"""Generate exact fixed-point witnesses for the frozen circles."""

import argparse
from fractions import Fraction as Q
from functools import cache, lru_cache
import json
from pathlib import Path
import sys
import time

HERE = Path(__file__).resolve().parent
sys.dont_write_bytecode = True
sys.path.insert(0, str(HERE.parent / "Nine-circles-lean"))
from generate_rows12 import Box, Jet, SCALE, ceil, reciprocal

SOURCE = HERE.parents[1] / "below-nine" / "proximity" / "columns.json"
OUTPUT = HERE / "generated"
C = Q(421807, 10**6)
DEN = 10**8
ONE = Box.integer(1)
ZERO = Box.integer(0)
JONE = Jet.integer(1)
JZERO = Jet.integer(0)
EXP_TERMS = 12


@lru_cache(maxsize=131072)
def log_upper(endpoint):
    """The Nine checker formula, evaluated over a common integer denominator."""
    bit = endpoint.bit_length()-1
    exponent = bit-48
    a,b = endpoint-(1 << bit),endpoint+(1 << bit)
    aa,bb = a*a,b*b
    common = 45045
    ap,bp = a,b**14
    series = 0
    for odd in range(1,14,2):
        series += (common//odd)*ap*bp
        ap *= aa
        bp //= bb
    gap = bb-aa
    numerator = 2*(series*gap+common*ap*bb)
    denominator = common*b**15*gap
    log2 = 6931471808 if exponent >= 0 else 6931471803
    numerator = 10**10*numerator+exponent*log2*denominator
    return -((-numerator*SCALE)//(10**10*denominator))


def box(lo, hi):
    return Box((lo * SCALE).__floor__(), ceil(hi * SCALE))


def exp_parts(x):
    """Enclose exp(x / 2^k) by Mathlib's Taylor bound for |x| <= 1."""
    k = 0
    while abs(x) > 1:
        x /= 2
        k += 1
    term = total = Q(1)
    for n in range(1, EXP_TERMS):
        term *= x / n
        total += term
    tail = abs(term * x) * Q(EXP_TERMS + 1, EXP_TERMS**2)
    start = box(total - tail, total + tail)
    return x, k, start


@cache
def exp_box(x):
    _, k, result = exp_parts(x)
    for _ in range(k):
        result = result * result
    return result


def inv(b):
    if b.lo <= 0:
        raise ValueError(f"nonpositive reciprocal box {b}")
    return Box(reciprocal(b.hi).lo, reciprocal(b.lo).hi)


def jinv(a):
    base, current = inv(a.base), inv(a.current)
    return Jet(base, current, -a.slope * base * current)


def jsub(a, b):
    return a + (-b)


def jscale(a, k):
    return Jet(a.base * Box.integer(k), a.current * Box.integer(k), a.slope * Box.integer(k))


def cmul(a, b):
    ar, ai = a
    br, bi = b
    return jsub(ar * br, ai * bi), ar * bi + ai * br


def csquare(a):
    re, im = a
    return jsub(re * re, im * im), jscale(re * im, 2)


def powers(z, n):
    result = [(JONE, JZERO), z]
    for j in range(2, n):
        even = csquare(result[j // 2])
        result.append(cmul(even, z) if j % 2 else even)
    return result


def cayley(sign, radius, x):
    m = (x.lo + x.hi) // 2
    t = Jet(Box.at(m), x, ONE)
    r = Jet(radius, radius, ZERO)
    t2 = t * t
    common = r * jinv(JONE + t2)
    return jscale(jsub(JONE, t2) * common, sign), jscale(t * common, 2)


def estimate(radius, x, sign, weights, gamma):
    n = max(len(gamma), *(len(p) for p, _ in weights))
    pw = powers(cayley(sign, radius, x), n)
    harmonics = JZERO
    for (real, _), k in zip(pw, gamma):
        if k:
            harmonics += jscale(real, k)
    intercept = harmonics.base.hi
    slope = harmonics.slope
    d = x - Box.at((x.lo + x.hi) // 2)
    direct = intercept + (harmonics.slope * d).hi
    for coeffs, w in weights:
        r = i = JZERO
        for (pr, pi), k in zip(pw, coeffs):
            if k:
                r += jscale(pr, k)
                i += jscale(pi, k)
        sq = r * r + i * i
        a = max(1, sq.base.hi)
        direct += w * log_upper(max(1, sq.current.hi))
        intercept += w * log_upper(a)
        slope += Box.integer(w) * (sq.slope * reciprocal(a))
    return direct, intercept + (slope * d).hi


def partition(radius, target, weights, gamma, sign):
    todo = [(0, SCALE, 0)]
    leaves = []
    while todo:
        lo, hi, depth = todo.pop()
        x = Box(lo, hi)
        values = estimate(radius, x, sign, weights, gamma)
        if min(values) <= target:
            leaves.append((lo, hi, values[1] < values[0]))
            continue
        if depth == 24:
            raise ArithmeticError(f"unresolved Cayley cell {sign=} {x=} {values=} {target=}")
        mid = (lo + hi) // 2
        todo.extend(((mid, hi, depth + 1), (lo, mid, depth + 1)))
    return leaves


def source_rows():
    return json.loads(SOURCE.read_text(encoding="utf-8"))


def circle_witness(row, j):
    y, cap = map(Q, row["caps"][j])
    weights = [(list(reversed(p)), w) for p, w in row["weights"]]
    gamma = [0, 2 * DEN, *(2 * g for g in row["gamma"])]
    radius = exp_box(-y)
    target = (2 * DEN * cap * SCALE).__floor__()
    return [partition(radius, target, weights, gamma, sign) for sign in (-1, 1)]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("rows", type=int, nargs="+")
    parser.add_argument("--circle", type=int, action="append", help="0-based cap index")
    args = parser.parse_args()
    OUTPUT.mkdir(exist_ok=True)
    rows = source_rows()
    for i in args.rows:
        row = rows[i-1]
        for j in args.circle if args.circle is not None else range(len(row["caps"])):
            start = time.monotonic()
            witness = circle_witness(row, j)
            name = OUTPUT / f"row{i:02}_circle{j:02}.json"
            name.write_text(json.dumps(witness, separators=(",", ":")) + "\n", encoding="utf-8")
            print(f"row {i}, circle {j}: {sum(map(len,witness))} leaves in "
                  f"{time.monotonic() - start:.2f} s", flush=True)


if __name__ == "__main__":
    main()



