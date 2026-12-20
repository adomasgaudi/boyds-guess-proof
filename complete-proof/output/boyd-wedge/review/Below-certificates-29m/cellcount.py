"""Count Taylor cells for a cap at an arbitrary target and Taylor order.

Uses the shared fixed-point estimator from taylor_circles.py unchanged except that
ORDER and the matching logarithm remainder may be overridden for experiments.
"""
import sys
from fractions import Fraction as Q
from pathlib import Path

HERE = Path(__file__).resolve().parent
OLD = HERE.parent / "Below-certificates-29"
SHARED = HERE.parent / "Below-certificates"
sys.path[:0] = [str(OLD), str(SHARED)]
sys.dont_write_bytecode = True

import taylor_circles as tc
from emit_taylor import fixed_data, precise_radius
from generate import DEN, SCALE as BOX_SCALE, exp_box
from common import load

ROWS = load(OLD / "columns-29.json")


def set_order(n):
    """Taylor order n; log remainder 2 rho^(n+1) (valid for rho <= 1/4)."""
    tc.ORDER = n

    def point_log(m, tangent_factor=0):
        a = m[0][0]
        if a > 0:
            eta = tc.point_add(tc.point_div(tc.point_scale(m, tc.SCALE), a), tc.point_const(-tc.SCALE))
            rho = sum(map(abs, eta[0])) + eta[1]
            if rho * 4 <= tc.SCALE:
                p = tc.point_add(tc.point_const(tc.log_upper(a)), eta)
                power = eta
                for k in range(2, n + 1):
                    power = tc.point_mul(power, eta)
                    p = tc.point_add(p, tc.point_scale(tc.point_div(power, k), 1 if k % 2 else -1))
                return p[0], p[1] + tc.ceil_div(2 * rho ** (n + 1), tc.SCALE ** n)
        return tc.point_const(tc.log_upper(max(1, tc.point_upper(m))))

    tc.point_log = point_log


def cap_data(row, cap, precise=False):
    depth = Q(row["caps"][cap][0])
    if not precise:
        radius = exp_box(-depth)
        lift = tc.SCALE // (2 * BOX_SCALE)
        ball = (radius.lo + radius.hi) * lift, (radius.hi - radius.lo) * lift
    else:
        ball, _, _ = precise_radius(-depth)
    return fixed_data(row, ball)


def target_of(height, precise=False):
    if precise:
        return (2 * DEN * height * tc.SCALE).__floor__()
    return (2 * DEN * height * BOX_SCALE).__floor__() * (tc.SCALE // BOX_SCALE)


def cells(row, cap, height=None, greedy=False, maxdepth=22):
    """Return the cell list (l, u, bound) or None when unresolved."""
    if height is None:
        height = Q(row["caps"][cap][1])
    for precise in (False, True):
        h, w = cap_data(row, cap, precise)
        t = target_of(height, precise)
        try:
            return (greedy_cells if greedy else dyadic_cells)(h, w, t, maxdepth)
        except ArithmeticError:
            continue
    return None


def dyadic_cells(h, w, t, maxdepth):
    S = tc.SCALE
    stack, out = [(-S, S, 0)], []
    while stack:
        l, u, d = stack.pop()
        c = (l + u) // 2
        b = tc.point_estimate(h, w, c, u - c)
        if b <= t:
            out.append((l, u, b))
        elif d >= maxdepth:
            raise ArithmeticError
        else:
            stack.extend(((c, u, d + 1), (l, c, d + 1)))
    return out


def greedy_cells(h, w, t, maxdepth):
    """Left to right; each cell is the longest dyadic-fraction extension that passes."""
    S = tc.SCALE
    unit = 2 * S >> maxdepth
    l, out = -S, []
    while l < S:
        ok = lambda u: tc.point_estimate(h, w, (l + u) // 2, u - (l + u) // 2) <= t
        if not ok(l + unit):
            raise ArithmeticError
        lo, hi = 1, (S - l) // unit
        if ok(l + hi * unit):
            lo = hi
        else:
            # exponential then binary search on the number of units
            k = 1
            while k * 2 < hi and ok(l + 2 * k * unit):
                k *= 2
            lo, top = k, min(2 * k, hi)
            while top - lo > 1:
                mid = (lo + top) // 2
                if ok(l + mid * unit):
                    lo = mid
                else:
                    top = mid
        u = l + lo * unit
        out.append((l, u, None))
        l = u
    return out
