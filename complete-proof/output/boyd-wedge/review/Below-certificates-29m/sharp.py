"""Leaf cells and estimator evaluations of the compact dyadic checker, per range test.

k = 1 is the existing test (coefficient-sum bound of the degree-5 model on [-1, 1]).
k > 1 bounds the same model on k equal sub-intervals after an exact Taylor shift
(polynomial work only; the logarithms are evaluated once per cell).
"""
import json, sys
from fractions import Fraction as Q
from math import comb
from concurrent.futures import ProcessPoolExecutor
import cellcount as cc, taylor_circles as tc

KS = [1, 2, 4, 8, 32]


def model(h, w, c, hh):
    r = tc.point_translate(h, c, hh)
    for p, wt in w:
        r = tc.point_add(r, tc.point_scale(tc.point_log(tc.point_translate(p, c, hh)), wt))
    return r


def coeff_upper(b):
    return b[0] + sum(abs(x) if k % 2 else max(0, x) for k, x in enumerate(b[1:], 1))


def sharp_upper(m, k):
    cs, e = m
    if k == 1:
        return tc.point_upper(m)
    best = None
    s = Q(1, k)
    for i in range(k):
        mid = Q(2 * i + 1, k) - 1
        b = [sum(cs[i_] * comb(i_, j) * mid ** (i_ - j) for i_ in range(j, len(cs))) * s ** j
             for j in range(len(cs))]
        v = coeff_upper(b)
        best = v if best is None or v > best else best
    return -((-best).__floor__()) + e  # ceil


def count(h, w, t, k, maxdepth=22):
    S = tc.SCALE
    stack, leaves, evals = [(-S, S, 0)], 0, 0
    while stack:
        l, u, d = stack.pop()
        c = (l + u) // 2
        evals += 1
        if sharp_upper(model(h, w, c, u - c), k) <= t:
            leaves += 1
        elif d >= maxdepth:
            return None
        else:
            stack.extend(((c, u, d + 1), (l, c, d + 1)))
    return leaves, evals


def row_task(i):
    row = cc.ROWS[i]
    out = {}
    for k in KS:
        per = []
        for j in range(len(row["caps"])):
            res = None
            for precise in (False, True):
                h, w = cc.cap_data(row, j, precise)
                res = count(h, w, cc.target_of(Q(row["caps"][j][1]), precise), k)
                if res:
                    break
            per.append(res)
        out[k] = per
    return i, out


if __name__ == "__main__":
    import psutil
    psutil.Process().nice(psutil.BELOW_NORMAL_PRIORITY_CLASS)
    res = {}
    with ProcessPoolExecutor(6) as pool:
        for i, out in pool.map(row_task, range(len(cc.ROWS))):
            res[i + 1] = out
            print(i + 1, {k: (sum(x[0] for x in v), sum(x[1] for x in v)) for k, v in out.items()}, flush=True)
            json.dump(res, open("sharp.json", "w"))
