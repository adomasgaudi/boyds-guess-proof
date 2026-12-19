"""Independent Arb audit of the closed scalar, head and radial inequalities."""

import argparse
from dataclasses import dataclass
from fractions import Fraction
import json
from pathlib import Path

from flint import arb, ctx, fmpq

SOURCE = Path(__file__).resolve().parents[1] / "columns.json"
C_EXACT = Fraction(421807, 1000000)
COEFF_DEN = 10**8
REPORTED_ROW = 31


def exact(x):
    q = Fraction(x)
    return arb(fmpq(q.numerator, q.denominator))


def interval(left, right):
    assert left <= right
    return exact(left).union(exact(right))


def ball(x, ulp=0):
    q = Fraction(x)
    return interval(q - ulp, q + ulp)


def J(X, L):
    z = 2 * L * X
    return 2 * L * (z - 1 + (-z).exp()) / z**2


def gamma_at_lower_depth(w, c, h, L):
    if not w > c:
        return arb(1)
    t = 2 * c / (w + c)
    X = w + 3 * c
    return 1 + (t.log1p() + h * fejer_ratio(X, L) / X) / (-(-t).log1p())


def fejer_ratio(X, L):
    return 1 - (1 + (-L * X).exp()) / (L * X)


def log_cosh_lower(x):
    return x + (-2 * x).exp().log1p() - arb(2).log()


@dataclass
class Row:
    data: dict
    perturb: bool = False

    def __post_init__(self):
        d = self.data
        self.left = Fraction(d["left"])
        self.right = Fraction(d["upper"])
        self.c = exact(C_EXACT)
        self.L = d["width"]
        design_ulp = Fraction(1, 2**53) if self.perturb else 0
        fit_ulp = Fraction(1, 10**12) if self.perturb else 0
        cap_ulp = Fraction(1, 10**10) if self.perturb else 0
        self.h = ball(d["tilt"], design_ulp)
        self.sigma = ball(d["carlson"], design_ulp)
        self.anchor = ball(d["anchor"], design_ulp)
        self.q = ball(d["head"], Fraction(1, 10**6) if self.perturb else 0)
        self.intercept = ball(d["a"], fit_ulp)
        self.slope = ball(d["aSlope"], fit_ulp)
        self.b = ball(d["b"], fit_ulp)
        self.harmonics = [ball(Fraction(g, COEFF_DEN), Fraction(1, COEFF_DEN)
                               if self.perturb else 0) for g in d["gamma"]]
        self.caps = [(Fraction(y), ball(cap, cap_ulp)) for y, cap in d["caps"]]
        self.B, self.F = self.caps[0][1], self.caps[1][1]
        self.fo = self.h * J(self.c, self.L) / 2
        U, l = exact(self.right), exact(self.left)
        self.tilt = l * (4 * self.c + self.h * (1 - 2 * U / self.L))
        self.tilt += (self.c * l)**2 / (3 * ((self.c * U).sinh() / (self.c * U)))
        assert 0 < self.left < self.right <= Fraction(1, 3)
        assert type(self.L) is int and self.L > 0
        assert 0 < self.h < exact(Fraction(4, self.L)) and self.h < 4 * self.c
        assert 0 <= self.sigma < 1 and self.q > exact(Fraction(1, 8))
        assert 2 * self.right < self.L and self.tilt > 0
        assert fejer_ratio(3 * self.c, self.L) > 0
        assert self.caps[0][0] == -C_EXACT * self.right and self.caps[1][0] == 0
        assert all(y0 < y1 for (y0, _), (y1, _) in zip(self.caps, self.caps[1:]))
        assert all(type(g) is int for g in d["gamma"])
        assert all(w > 0 and type(w) is int for _, w in d["weights"])

    def W(self, t):
        return 1 - self.h * t * (1 - t / self.L).max(0)

    def A(self, u):
        return self.intercept + self.slope * (exact(self.right) - u)

    def parameters(self, u):
        v = self.c * u
        K = 2 * v.sinh() / u
        p = self.q * self.c.exp() / 2
        D = p * u * (4 * v).exp() * K**2 / self.W(u)
        ell = 1 - 2 * p * K * self.anchor
        return v, K, D, ell, D / (K * ell), p * K

    def scalar(self, u, s):
        v, K, D, ell, kappa, pK = self.parameters(u)
        g0 = pK / ell
        gap_x = self.b + (self.B - self.F) * u / (self.c * exact(self.right))
        gap_x += kappa * (2 / self.c - self.h / (2 * self.c**2))
        outer = self.F + (self.B - self.F) * u / exact(self.right)
        outer += self.b * self.c - kappa * self.fo
        # 1/a_j, using a structurally positive W on the full domain.
        cost = sum(g**2 * j * self.W(u) * (4 * v * (j - 1)).exp() /
                   (4 * g0 * self.W(j * u)) for j, g in enumerate(self.harmonics, 2))
        return (v.exp() - 2 * self.c.sinh() - D * (2 * self.c + self.h / 2)
                - K * ell * (s * self.A(u) + (1 - s) * outer
                             + g0 * self.anchor**2 + cost)), gap_x, ell


def bisect_1d(left, right, enclose, goal=0, limit=30):
    todo = [(left, right, 0)]
    floor = None
    count = 0
    while todo:
        a, b, depth = todo.pop()
        gap = enclose(interval(a, b))
        if gap > goal:
            count += 1
            lower = gap.lower()
            if floor is None or lower < floor[0]:
                floor = lower, a, b
            continue
        if depth == limit:
            raise AssertionError((a, b, gap, goal))
        m = (a + b) / 2
        todo.extend(((a, m, depth + 1), (m, b, depth + 1)))
    return count, floor


def scalar_checks(row, goal=0):
    records = []
    for inside_high in (False, True):
        def check(u):
            s = 1 - u if inside_high else u
            gap, x_slope, ell = row.scalar(u, s)
            if not (ell > 0 and x_slope > 0):
                return arb.nan()
            return gap
        records.append(bisect_1d(row.left, row.right, check, goal))
    return records


def head_check(row):
    def gap(x):
        t = x * (((1 - x)**3 * (-row.tilt * x).exp() / row.q
                  - 1 - row.sigma).max(0))
        return row.q * (row.tilt * (1 - x)).exp() - t - x**3 / (1 - row.sigma)
    return bisect_1d(Fraction(0), Fraction(1, 2), gap)


def inward_checks(row):
    """Cover every interpolation cell, including y=0 by its analytic limit."""
    yl, _ = row.caps[-1]
    u = interval(row.left, row.right)
    kappa = row.parameters(u)[4]
    deepest_gamma = gamma_at_lower_depth((exact(yl) / u).lower(), row.c, row.h, row.L)
    tail_slope = row.b + 2 * kappa * deepest_gamma * u
    tail_gap = (row.A(u) + row.b * exact(yl) / u
                + 2 * kappa * deepest_gamma * (exact(yl) - arb(2).log())
                - row.caps[-1][1])
    # Subdivide u independently for the tail if the whole-row box is too wide.
    def tail(u):
        k = row.parameters(u)[4]
        w = exact(yl) / u
        g = gamma_at_lower_depth(w.lower(), row.c, row.h, row.L)
        return (row.b + 2 * k * g * u).min(
            row.A(u) + row.b * w + 2 * k * g * (exact(yl) - arb(2).log())
            - row.caps[-1][1])
    assert exact(yl) > arb(2).log() and kappa > 0
    if not (tail_slope > 0 and tail_gap > 0):
        bisect_1d(row.left, row.right, tail)

    depth_stats = []
    for (a, V0), (b, V1) in zip(row.caps[1:], row.caps[2:]):
        assert V0 > V1
        queue = [(row.left, row.right, a, b, 0)]
        floor = None
        count = 0
        while queue:
            ul, ur, yl, yr, n = queue.pop()
            U = interval(ul, ur)
            Y = interval(yl, yr)
            wl, wr = exact(yl / ur), exact(yr / ul)
            G = gamma_at_lower_depth(wl.lower(), row.c, row.h, row.L)
            # Monotone first two costs at w_max, proximity at (w_min,y_min).
            fi = (2 * row.c / wr).log1p() + row.h * J(2 * row.c + wr, row.L) / 2
            fi += 2 * G * log_cosh_lower(exact(yl)).max(0)
            k = row.parameters(U)[4]
            cap = V0 + (V1 - V0) * (exact(yl - a) / exact(b - a))
            gap = row.A(U) + row.b * (Y / U) + k * fi - cap
            if gap > 0 and k > 0:
                count += 1
                if floor is None or gap.lower() < floor:
                    floor = gap.lower()
                continue
            if n == 32:
                raise AssertionError((row.left, yl, yr, ul, ur, gap))
            # Relative normalization balances the two axes without floating-point branches.
            if (ur - ul) * 2 / (row.right - row.left) >= (yr - yl) / (b - a):
                m = (ul + ur) / 2
                queue.extend(((ul, m, yl, yr, n + 1), (m, ur, yl, yr, n + 1)))
            else:
                m = (yl + yr) / 2
                queue.extend(((ul, ur, yl, m, n + 1), (ul, ur, m, yr, n + 1)))
        depth_stats.append((count, floor))
    return sum(count for count, _ in depth_stats), min(floor for _, floor in depth_stats)


def load():
    rows = json.loads(SOURCE.read_text(encoding="utf-8"))
    assert len(rows) == 65 and sum(len(r["caps"]) for r in rows) == 4160
    assert len({tuple(p) for r in rows for p, w in r["weights"] if w > 0}) == 114
    r = exact(2 * C_EXACT / 3).exp()
    assert r > 1 and r**3 - r - 1 > 0
    frontier = Fraction(1, 9)
    for i, d in enumerate(rows):
        l, U = Fraction(d["left"]), Fraction(d["upper"])
        assert l <= frontier < U
        assert d.get("open_upper", False) == (i == len(rows) - 1)
        frontier = U
    assert frontier == Fraction(1, 3)
    print("Exact interval coverage [1/9,1/3]; last row uses open applicability",
          flush=True)
    return rows


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--row", type=int)
    parser.add_argument("--bits", type=int, default=128)
    parser.add_argument("--goal", default="0")
    parser.add_argument("--scalar-only", action="store_true")
    parser.add_argument("--perturb", action="store_true")
    args = parser.parse_args()
    ctx.prec = args.bits
    rows = load()
    choices = [args.row] if args.row else range(1, len(rows) + 1)
    for i in choices:
        row = Row(rows[i - 1], args.perturb)
        stats = scalar_checks(row, exact(args.goal))
        print(f"{i:02} [{row.left},{row.right}] scalar {stats}", flush=True)
        if not args.scalar_only:
            try:
                print(f"{i:02} head {head_check(row)}, radial {inward_checks(row)}",
                      flush=True)
            except AssertionError as exc:
                if not args.perturb:
                    raise
                print(f"{i:02} perturbation failed an enclosure: {exc}", flush=True)


if __name__ == "__main__":
    main()
