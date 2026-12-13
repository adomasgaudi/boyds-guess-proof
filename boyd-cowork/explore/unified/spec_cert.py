# Spec: a certificate (n, sig, d0; c_q >= 0, a, lam, w0, w1 <= 0) satisfies (C0)-(C2) of BOYD-F.md 10.1 step 3 for all theta.
from math import gcd
from fractions import Fraction as Fr
from engine import arb, Q, ball, prove
import sys, os; sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'f_code'))
from flp import L0, radii, kappa                       # float-chosen rationals; every property used is re-proved below
def constants_ok(n, d0):
    R1, r2, Lam = radii(d0); kap = kappa(n, d0); t = arb(Q(L0)) / d0; p2 = Fr(13247180, 10**7)
    return bool(arb(Q(R1)).log() > t and (1 / arb(Q(r2))).log() > arb(Q(L0)) and arb(Q(Lam)) > (1 / arb(Q(r2))).log()
                and arb(Q(kap)) > (n * t).sinh() / (n * t) and p2**3 - p2 - 1 > 0 and (2 * arb(Q(L0))).exp() > arb(Q(p2**3)))
def check(c, stats=None):
    n, sig, d0 = c['n'], c['sig'], c['d0']; R1, r2, Lam = radii(d0); kap = arb(Q(kappa(n, d0)))
    if not constants_ok(n, d0) or c['w1'] > 0 or any(v < 0 for v in c['c'].values()): return False
    roots = [(arb(Q(cq)) / 2, Fr(2 * j, q)) for q, cq in c['c'].items() for j in range(1, q + 1) if gcd(j, q) == 1]
    def W(r, u):                                         # upper bound of W(r e^{i pi u}) over the ball u
        rr = arb(Q(r)); base = rr * rr + 1; out = arb(0)
        for wt, al in roots:
            v = arb((base - 2 * rr * (u - Q(al)).cos_pi()).upper())
            out += wt * (v if v > 0 else arb(2) ** -200).log()      # v <= 0 on the cell: the true term is -infinity
        return arb(out.upper())
    T0, T1, T2 = arb(Q(min(c['a'], c['w0']))), arb(Q(c['a'] + c['lam'])), arb(Q(c['w0'] + c['w1'] * Lam))
    def enc(lo, hi):
        u = ball(lo[0], hi[0]); cu = arb(((n * u).cos_pi() * sig).upper())
        t1 = 2 * n * kap * cu if cu > 0 else (2 * n * cu if cu < 0 else 2 * n * kap * abs(cu))   # c -> 2n(kap c+ - c-) increasing
        return bool(W(1, u) < T0 and W(R1, u) + t1 < T1 and W(r2, u) < T2)
    return prove(enc, [Fr(0)], [Fr(1)], minw=Fr(1, 2**26), stats=stats)           # u = theta/pi; everything is even in theta
