"""Wide inward strips: mean-value leaves in the depth coordinate.

Python mirror of `BelowCert29WCheck`. A leaf over the box [uL, uR] x [yL, yR] with
y0 = (yL + yR) / 2 accepts when

    lo(f(U, y0)) - max(0, -lo(f'(U, Y))) * (yR - y0) - max(0, hi(f'(U, Y))) * (y0 - yL) > 0,

where f is `stripGapWF` (the strip gap with the exact log cosh y), f' is its symbolic
depth derivative, and lo/hi are the fixed-point interval bounds of `Formula.bounds`.
The partitioner bisects the ratio when the leaf passes with the ratio collapsed to its
midpoint, and otherwise the depth.
"""

import argparse
from concurrent.futures import ProcessPoolExecutor
from fractions import Fraction as Q
from functools import lru_cache
import json
import re
import sys
import time
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "Below-certificates"))
from generate import Box, SCALE, exp_box, log_upper  # noqa: E402
from generate_rows12 import reciprocal  # noqa: E402

GENERATED = HERE / "generated"
C = Q(421807, 1000000)

# ---------------------------------------------------------------- formulas (Lean mirror)
U, Y = ("u",), ("y",)


def const(a):
    return ("const", Q(a))


def add(a, b):
    return ("add", a, b)


def neg(a):
    return ("neg", a)


def sub(a, b):
    return add(a, neg(b))


def mul(a, b):
    return ("mul", a, b)


def inv(a):
    return ("inv", a)


def div(a, b):
    return mul(a, inv(b))


def exp(a):
    return ("exp", a)


def log(a):
    return ("log", a)


def sinhc(a):
    return ("sinhc", a)


def pos(a):
    return ("pos", a)


def sq(a):
    return mul(a, a)


def cosh(a):
    return div(add(exp(a), exp(neg(a))), const(2))


cF = const(C)
uF = U
vF = mul(cF, uF)
kF = mul(mul(const(2), cF), sinhc(vF))


def weightF(L, h, t):
    return sub(const(1), mul(mul(const(h), t), pos(sub(const(1), div(t, const(L))))))


def jF(L, x):
    t = mul(const(2 * L), x)
    return div(mul(const(2 * L), add(sub(t, const(1)), exp(neg(t)))), sq(t))


def pF(r):
    return div(mul(const(r["head"]), exp(cF)), const(2))


def ellF(r):
    return sub(const(1), mul(mul(mul(const(2), pF(r)), kF), const(r["anchor"])))


def dF(r):
    return div(mul(mul(mul(pF(r), uF), exp(mul(const(4), vF))), sq(kF)),
               weightF(r["width"], r["tilt"], uF))


def kappaF(r):
    return div(dF(r), mul(kF, ellF(r)))


def aF(r):
    return add(const(r["a"]), mul(const(r["aSlope"]), sub(const(r["upper"]), uF)))


def fejerF(L, X):
    t = mul(const(L), X)
    return sub(const(1), div(add(const(1), exp(neg(t))), t))


def gammaF(r, w):
    t = div(mul(const(2), cF), add(w, cF))
    X = add(w, mul(const(3), cF))
    return add(const(1), div(add(log(add(const(1), t)), div(mul(const(r["tilt"]), fejerF(r["width"], X)), X)),
                             neg(log(sub(const(1), t)))))


wF = div(Y, uF)


def diagonalF(r, w):
    return add(log(add(const(1), div(mul(const(2), cF), w))),
               mul(div(const(r["tilt"]), const(2)), jF(r["width"], add(mul(const(2), cF), w))))


def stripCapF(a, b):
    return add(const(a[1]), div(mul(sub(const(b[1]), const(a[1])), sub(Y, const(a[0]))),
                                sub(const(b[0]), const(a[0]))))


def stripGapWF(r, a, b, wUpper, strong):
    """`stripGapF` with log cosh of the depth itself instead of its lower endpoint."""
    D = diagonalF(r, wF) if wUpper is None else log(add(const(1), div(mul(const(2), cF), const(wUpper))))
    G = gammaF(r, wF) if strong else const(1)
    return sub(add(add(aF(r), mul(const(r["b"]), wF)),
                   mul(kappaF(r), add(D, mul(mul(const(2), G), log(cosh(Y)))))),
               stripCapF(a, b))


def has_y(f):
    if f[0] == "y":
        return True
    if f[0] in ("u", "const"):
        return False
    return any(has_y(x) for x in f[1:])


def derivY(f):
    """Symbolic depth derivative; None for the zero derivative; raises where undefined."""
    k = f[0]
    if k == "y":
        return const(1)
    if not has_y(f):
        return None
    if k == "add":
        da, db = derivY(f[1]), derivY(f[2])
        return da if db is None else db if da is None else add(da, db)
    if k == "neg":
        return neg(derivY(f[1]))
    if k == "mul":
        da, db = derivY(f[1]), derivY(f[2])
        left = None if da is None else mul(da, f[2])
        right = None if db is None else mul(f[1], db)
        return right if left is None else left if right is None else add(left, right)
    if k == "inv":
        return neg(mul(derivY(f[1]), inv(mul(f[1], f[1]))))
    if k == "exp":
        return mul(derivY(f[1]), f)
    if k == "log":
        return mul(derivY(f[1]), inv(f[1]))
    raise ValueError(f"no depth derivative for {k}")


# ---------------------------------------------------------------- interval evaluation
def qbox(a):
    a = Q(a)
    return Box((a * SCALE).__floor__(), -((-a * SCALE).__floor__()))


def qspan(l, r):
    return Box(qbox(l).lo, qbox(r).hi)


def box_inv(b):
    return Box(reciprocal(b.hi).lo, reciprocal(b.lo).hi)


@lru_cache(maxsize=1 << 20)
def exp_end(i):
    return exp_box(Q(i, SCALE))


def box_exp(a):
    return Box(exp_end(a.lo).lo, exp_end(a.hi).hi)


def box_log(a):
    if a.lo <= 0:
        raise ArithmeticError("log")
    return Box(-log_upper(box_inv(a).hi), log_upper(a.hi))


@lru_cache(maxsize=1 << 16)
def sinhc_point(i):
    a = Box(i, i)
    s = (box_exp(a) - box_exp(-a)) * qbox(Q(1, 2))
    return s * reciprocal(i)


def bounds(f, Ub, Yb, memo):
    key = id(f)
    if key in memo:
        return memo[key]
    k = f[0]
    if k == "u":
        out = Ub
    elif k == "y":
        out = Yb
    elif k == "const":
        out = qbox(f[1])
    elif k == "add":
        out = bounds(f[1], Ub, Yb, memo) + bounds(f[2], Ub, Yb, memo)
    elif k == "neg":
        out = -bounds(f[1], Ub, Yb, memo)
    elif k == "mul":
        out = bounds(f[1], Ub, Yb, memo) * bounds(f[2], Ub, Yb, memo)
    elif k == "inv":
        a = bounds(f[1], Ub, Yb, memo)
        if a.lo > 0:
            out = box_inv(a)
        elif a.hi < 0:
            out = -box_inv(-a)
        else:
            raise ArithmeticError("inv")
    elif k == "exp":
        out = box_exp(bounds(f[1], Ub, Yb, memo))
    elif k == "log":
        out = box_log(bounds(f[1], Ub, Yb, memo))
    elif k == "sinhc":
        a = bounds(f[1], Ub, Yb, memo)
        if a.lo <= 0:
            raise ArithmeticError("sinhc")
        out = Box(sinhc_point(a.lo).lo, sinhc_point(a.hi).hi)
    elif k == "pos":
        a = bounds(f[1], Ub, Yb, memo)
        out = Box(max(0, a.lo), max(0, a.hi))
    else:
        raise ValueError(k)
    memo[key] = out
    return out


# ---------------------------------------------------------------- rows
def lean_rat(text):
    text = text.strip()
    while text.startswith("(") and text.endswith(")"):
        text = text[1:-1].strip()
    return Q(text.replace(" ", ""))


def rows():
    text = (GENERATED / "BelowCert29Rows.lean").read_text(encoding="utf-8")
    out = {}
    for m in re.finditer(r"def row29_(\d\d) : Row where\n((?:  .*\n)+)", text):
        fields = dict(re.findall(r"^  (\w+) := (.*)$", m.group(2), re.M))
        r = {k: lean_rat(fields[k]) for k in
             ("left", "upper", "tilt", "head", "anchor", "a", "aSlope", "b", "F")}
        r["width"] = int(fields["width"])
        caps = re.findall(r"\(\(([-\d /]+)\), \(([-\d /]+)\)\)", fields["inwardCaps"])
        r["grid"] = [(Q(0), r["F"]), *((Q(x.replace(" ", "")), Q(y.replace(" ", ""))) for x, y in caps)]
        out[int(m.group(1))] = r
    return out


# ---------------------------------------------------------------- leaves and partition
class Strip:
    def __init__(self, r, a, b):
        self.r, self.a, self.b = r, a, b
        self.cache = {}

    def formulas(self, uL, uR, yL, yR):
        wUpper = yR / uL if yL == 0 else None
        strong = C < yL / uR
        key = (wUpper, strong)
        if key not in self.cache:
            f = stripGapWF(self.r, self.a, self.b, wUpper, strong)
            self.cache[key] = (f, derivY(f))
        return self.cache[key]

    def margin(self, uL, uR, yL, yR):
        """Exact rational lower bound of the leaf test; None when evaluation fails."""
        f, df = self.formulas(uL, uR, yL, yR)
        y0 = (yL + yR) / 2
        Ub = qspan(uL, uR)
        try:
            g = bounds(f, Ub, qspan(y0, y0), {})
            d = bounds(df, Ub, qspan(yL, yR), {})
        except (ArithmeticError, ZeroDivisionError):
            return None
        return Q(g.lo, SCALE) - Q(max(0, -d.lo), SCALE) * (yR - y0) - Q(max(0, d.hi), SCALE) * (y0 - yL)

    def ok(self, uL, uR, yL, yR):
        m = self.margin(uL, uR, yL, yR)
        return m is not None and m > 0

    def tree(self, uL, uR, yL, yR, depth=0):
        """Postorder tree string and leaf count."""
        if self.ok(uL, uR, yL, yR):
            return ".", 1
        if depth > 40:
            raise ArithmeticError(("unresolved", self.a, self.b, uL, uR, yL, yR))
        um, ym = (uL + uR) / 2, (yL + yR) / 2
        if self.ok(um, um, yL, yR):
            l, nl = self.tree(uL, um, yL, yR, depth + 1)
            r, nr = self.tree(um, uR, yL, yR, depth + 1)
            return l + r + "u", nl + nr
        l, nl = self.tree(uL, uR, yL, ym, depth + 1)
        r, nr = self.tree(uL, uR, ym, yR, depth + 1)
        return l + r + "y", nl + nr


def row_trees(index):
    r = rows()[index]
    start = time.monotonic()
    trees = []
    for a, b in zip(r["grid"], r["grid"][1:]):
        trees.append(Strip(r, a, b).tree(r["left"], r["upper"], a[0], b[0]))
    return index, [t for t, _ in trees], [n for _, n in trees], time.monotonic() - start


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("rows", nargs="*", type=int)
    parser.add_argument("--jobs", type=int, default=4)
    parser.add_argument("--out", default=str(GENERATED / "wide-trees.json"))
    args = parser.parse_args()
    wanted = args.rows or list(range(1, 30))
    old = {i: json.loads((GENERATED / f"BelowCert29KR{i:02}Inward.json").read_text())["cells"]
           for i in wanted}
    out = {}
    path = Path(args.out)
    if path.exists():
        out = json.loads(path.read_text())
    with ProcessPoolExecutor(args.jobs) as pool:
        for index, trees, counts, seconds in pool.map(row_trees, wanted):
            out[f"{index:02}"] = {"strips": trees, "cells": counts}
            total = sum(counts)
            print(f"row {index:02}: {total:6d} wide cells vs {old[index]:6d} ({100 * total / old[index]:5.1f}%), "
                  f"strips {counts}, {seconds:.0f} s", flush=True)
            path.write_text(json.dumps(out, indent=1), encoding="utf-8")


if __name__ == "__main__":
    sys.exit(main())
