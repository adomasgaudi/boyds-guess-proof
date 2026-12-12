r"""[CORRECTED in BOYD-N2.md section 3: Q violates the window |beta1 beta2| > e^{-B0}, so Part 1 is NOT a floor.]
BOYD-N2 floor [Computed, heuristic]: the limit polynomial Q = 1 - z^2 - z^4 (zeros +-0.786, product 0.618 <= 1/theta0,
exactly two zeros in the disc) satisfies every constraint used by any lower-bound lemma at radius r < 1.
So no such lemma can beat L(r) = 1 + r^4 + r^8. Even with the ideal energy W = 2c (no cross-term loss),
the analytic bound exp(Lambda_N(r)) < 1 + r^4 + r^8 needs N >= N_floor. Run with the math venv."""
import importlib.util, math
from fractions import Fraction as Fr
spec = importlib.util.spec_from_file_location("n2", "boyd-n2-bound.py")
n2 = importlib.util.module_from_spec(spec); spec.loader.exec_module(n2)
arb, B0 = n2.arb, n2.B0
c = B0

def lam(N, r, W):
    rr = n2.A(r); d = c / N
    E1 = ((1 - rr * (-d).exp()) / (1 - rr * d.exp())).log() - 2 * d * rr / (1 - rr)
    mu, _ = n2.eff.mu(rr)
    eps = rr * (1 - (-d).exp()) / (1 - rr); q = (1 + eps) ** 2
    return 2 * c * q + 2 * N * E1 + 4 * c * c * q * q * mu * W / N

for Wname, W in (("ideal W = 2c", 2 * c), ("W = 0.94 (case A now)", arb("0.94"))):
    best = None
    for i in range(1, 400):
        r = Fr(9000 + i * 2, 10000)
        LQ = 1 + n2.A(r) ** 4 + n2.A(r) ** 8
        lo, hi = 10, 10
        ok = lambda N: n2.A(r) * (c / N).exp() < 1 and lam(N, r, W).exp() < LQ
        while not ok(hi):
            hi *= 2
            if hi > 10 ** 8: break
        if hi > 10 ** 8: continue
        lo = hi // 2
        while hi - lo > 1:
            m = (lo + hi) // 2
            if ok(m): hi = m
            else: lo = m
        if best is None or hi < best[0]:
            best = (hi, float(r), float(LQ.mid()))
    print(f"{Wname}: N_floor = {best[0]} at r = {best[1]} (1 + r^4 + r^8 = {best[2]:.4f})")


# Part 2 (BOYD-N2 section 6): budget-only thresholds for the Boyd cores (case A, t = 0.92)
from fractions import Fraction as Fr2
tt = Fr2(23, 25); rho0 = n2.rho_case(2, 0, tt)
for core, ex in (("1-z^4-z^6", (8, 12)), ("1-z^2-z^10", (4, 20))):
    best = None
    for i in range(300):
        r = Fr2(9300 + 2 * i, 10000); cst = 1 + sum(float(r) ** e for e in ex)
        def ok(N):
            v = n2.logS_case(N, r, 2, 0, rho0, tt)
            return v is not None and float(v[0].exp().upper()) < cst
        hi = 50
        while not ok(hi):
            hi *= 2
            if hi > 10 ** 6: break
        if hi > 10 ** 6: continue
        lo = hi // 2
        while hi - lo > 1:
            mid = (lo + hi) // 2
            if ok(mid): hi = mid
            else: lo = mid
        if best is None or hi < best[0]: best = (hi, float(r))
    print(f"Boyd core {core}: excluded by budgets alone for n >= {best[0]} (r = {best[1]})")
