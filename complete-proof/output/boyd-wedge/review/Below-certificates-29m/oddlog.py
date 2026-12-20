"""Cells when the log model uses the odd-degree partial sum, an upper bound for all eta > -1.

log(1+eta) <= sum_{k<=n} (-1)^(k+1) eta^k / k for odd n and every eta > -1, so no radius
condition and no remainder term are needed.  variant n=None is the existing model.
"""
import json, sys
from fractions import Fraction as Q
from concurrent.futures import ProcessPoolExecutor
import cellcount as cc, taylor_circles as tc

ORIG = tc.point_log


def odd_log(n):
    def point_log(m, tangent_factor=0):
        a = m[0][0]
        if a > 0:
            eta = tc.point_add(tc.point_div(tc.point_scale(m, tc.SCALE), a), tc.point_const(-tc.SCALE))
            rho = sum(map(abs, eta[0])) + eta[1]
            if rho * 4 <= tc.SCALE:           # keep the existing model where it applies
                return ORIG(m)
            p = tc.point_add(tc.point_const(tc.log_upper(a)), eta)
            power = eta
            for k in range(2, n + 1):
                power = tc.point_mul(power, eta)
                p = tc.point_add(p, tc.point_scale(tc.point_div(power, k), 1 if k % 2 else -1))
            alt = tc.point_upper(p)
            const = tc.log_upper(max(1, tc.point_upper(m)))
            return p if alt < const else tc.point_const(const)
        return tc.point_const(tc.log_upper(max(1, tc.point_upper(m))))
    return point_log


def count(h, w, t, maxdepth=22):
    S = tc.SCALE
    stack, leaves, evals = [(-S, S, 0)], 0, 0
    while stack:
        l, u, d = stack.pop()
        c = (l + u) // 2
        evals += 1
        if tc.point_estimate(h, w, c, u - c) <= t:
            leaves += 1
        elif d >= maxdepth:
            return None
        else:
            stack.extend(((c, u, d + 1), (l, c, d + 1)))
    return leaves, evals


VARIANTS = {"base": None, "odd1": 1, "odd3": 3, "odd5": 5}


def row_task(i):
    row = cc.ROWS[i]
    out = {}
    for name, n in VARIANTS.items():
        tc.point_log = ORIG if n is None else odd_log(n)
        per = []
        for j in range(len(row["caps"])):
            res = None
            for precise in (False, True):
                h, w = cc.cap_data(row, j, precise)
                res = count(h, w, cc.target_of(Q(row["caps"][j][1]), precise))
                if res:
                    break
            per.append(res)
        out[name] = per
    return i, out


if __name__ == "__main__":
    import psutil
    psutil.Process().nice(psutil.BELOW_NORMAL_PRIORITY_CLASS)
    res = {}
    with ProcessPoolExecutor(6) as pool:
        for i, out in pool.map(row_task, range(len(cc.ROWS))):
            res[i + 1] = out
            print(i + 1, {k: tuple(map(sum, zip(*v))) for k, v in out.items()}, flush=True)
            json.dump(res, open("oddlog.json", "w"))
