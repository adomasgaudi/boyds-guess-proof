"""Minimal directly certified cap sets under Hadamard interpolation (exact rationals).

A retained cap i is certified at a bound A_i <= c_i (a stronger statement than the
frozen cap).  A cap j strictly between retained caps i < k follows when
linearBetween(-y_k, -y_i, A_k, A_i, -y_j) <= c_j  (circle_interp), or when
A_i <= c_j (disc_cap from the larger circle).  Caps after the last retained cap
follow by disc_cap.  Costs are actual Taylor cell counts at the tightened bound.
"""
import json, sys
from fractions import Fraction as Q
from functools import lru_cache
from concurrent.futures import ProcessPoolExecutor
import cellcount as cc

LEVELS = [Q(0), Q(1, 4), Q(1, 2), Q(7, 10), Q(17, 20), Q(19, 20)]
MAX = json.load(open("maxima.json"))


def bound(c, m, t):
    # rational bound between the numerical max and the frozen cap, rounded down to 1e-12
    a = c - t * (c - m)
    return Q(int(a * 10**12), 10**12) if t else c


def solve(i):
    row = cc.ROWS[i]
    caps = [(Q(y), Q(c)) for y, c in row["caps"]]
    ms = [Q(x) for *_, x in MAX[i]]
    n = len(caps)

    @lru_cache(None)
    def cost(j, li):
        A = bound(caps[j][1], ms[j], LEVELS[li])
        cl = cc.cells(row, j, height=A, maxdepth=26)
        return (10**9 if cl is None else len(cl)), A

    def derivable(i, Ai, k, Ak, j):
        (yi, _), (yj, cj) = caps[i], caps[j]
        if Ai <= cj:
            return True
        if k is None:
            return False
        yk = caps[k][0]
        lin = Ak + (Ai - Ak) * ((-yj) - (-yk)) / ((-yi) - (-yk))
        return lin <= cj

    INF = 10**12
    # best[(k, lk)] = (total cost of retained caps up to k, path)
    best = {(0, l): (cost(0, l)[0], [(0, l)]) for l in range(len(LEVELS))}
    order = sorted(best)
    for k in range(1, n):
        for lk in range(len(LEVELS)):
            ck, Ak = cost(k, lk)
            cand = (INF, None)
            for (i_, li), (tot, path) in list(best.items()):
                if i_ >= k:
                    continue
                Ai = cost(i_, li)[1]
                if all(derivable(i_, Ai, k, Ak, j) for j in range(i_ + 1, k)):
                    if tot + ck < cand[0]:
                        cand = (tot + ck, path + [(k, lk)])
            if lk > 0 and ck >= 10**9:
                continue
            best[(k, lk)] = cand
    final = (INF, None)
    for (i_, li), (tot, path) in best.items():
        if path is None:
            continue
        Ai = cost(i_, li)[1]
        if all(derivable(i_, Ai, None, None, j) for j in range(i_ + 1, n)):
            final = min(final, (tot, path), key=lambda x: x[0])
    tot, path = final
    base = [cost(j, 0)[0] for j in range(n)]
    kept = [j for j, _ in path]
    return {"row": i + 1, "caps": n, "base_cells": sum(base), "kept": kept,
            "levels": [str(LEVELS[l]) for _, l in path],
            "bounds": [str(cost(j, l)[1]) for j, l in path],
            "cells": tot, "derived": [j for j in range(n) if j not in kept]}


if __name__ == "__main__":
    import psutil
    psutil.Process().nice(psutil.BELOW_NORMAL_PRIORITY_CLASS)
    with ProcessPoolExecutor(int(sys.argv[1]) if len(sys.argv) > 1 else 4) as pool:
        out = list(pool.map(solve, range(len(cc.ROWS))))
    for r in out:
        print(r["row"], r["caps"], "->", len(r["kept"]), r["base_cells"], "->", r["cells"], r["derived"])
    print("caps", sum(r["caps"] for r in out), "->", sum(len(r["kept"]) for r in out),
          "cells", sum(r["base_cells"] for r in out), "->", sum(r["cells"] for r in out))
    json.dump(out, open("radial.json", "w"), indent=1)
