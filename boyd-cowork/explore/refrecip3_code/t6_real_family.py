"""Exact (hyperelliptic, no boundary elements) real family: per period one tall needle at angle 0 (reduced height 4c/d'),
one short at pi (2c/d'), switch points at +-phi_1..+-phi_u; d' = 2 + u, s = 2/(2+u).  Lifts by z -> z^m to every degree
m d' (same s, same c*).  J(E) is a union of real intervals for both cut systems.  Theorem T claims c* >= c_H(s).
Also the s = 1 alternating comb (exact): J(E) = [-cosh(c),-1] u [1,cosh(2c)] after z -> z^(d/2)."""
import numpy as np, sys
from scipy.optimize import brentq, minimize
from intcap import cap_intervals
from t3_adversary import cH, B0
def gam(c, xs, u):
    dd = 2 + u; Lt, Ls = 4*c/dd, 2*c/dd; x = [1.0] + sorted(xs, reverse=True) + [-1.0]
    out = []
    for par in (0, 1):
        iv = [(x[j+1], x[j]) for j in range(par, u+1, 2)]
        if par == 0: iv.append((1.0, np.cosh(Lt)))
        else: iv.append((1.0, np.cosh(Lt)))
        iv.append((-np.cosh(Ls), -1.0))
        out.append(np.log(2*cap_intervals(iv)))
    return out
def cstar(xs, u):
    xs = np.asarray(xs)
    if np.any(np.abs(xs) >= 0.9999) or (u > 1 and np.min(np.diff(np.sort(xs))) < 1e-4): return 9.0
    f = lambda c: min(gam(c, xs, u))
    return brentq(f, 0.05, 6.0, xtol=1e-10)
# s = 1 alternating comb, exact
c1 = brentq(lambda c: np.log(2*cap_intervals([(-np.cosh(c), -1), (1, np.cosh(2*c))])), 0.1, 2)
print('s=1 alternating comb (exact, every even d): c* = %.6f ; RECIP3 solver 0.57080 ; c_H1 = %.6f ; ratio %.4f' % (c1, cH(1), c1/cH(1)))
c1b = brentq(lambda c: np.log(2*cap_intervals([(1, np.cosh(2*c))])) , 0.1, 2); print('  check Pritsker model (one needle 4c): c* = %.6f, asinh(1)/2 = %.6f' % (c1b, np.arcsinh(1)/2))
rng = np.random.default_rng(0)
for u in (1, 2, 3, 4, 6, 8):
    best = (9, None)
    for k in range(6 if u > 1 else 1):
        x0 = np.sort(rng.uniform(-0.9, 0.9, u)) if u > 1 else np.array([-0.1])
        r = minimize(lambda x: cstar(x, u), x0, method='Nelder-Mead', options=dict(xatol=1e-7, fatol=1e-10, maxiter=400*u))
        if r.fun < best[0]: best = (r.fun, r.x)
    s = 2/(2+u); ch = cH(s)
    print('u=%d d\'=%d s=%.4f: min c* = %.6f  c_H = %.6f  ratio %.4f  (Boyd ratio %.3f)  switch angles/2pi %s %s' % (u, 2+u, s, best[0], ch, best[0]/ch, best[0]/B0, np.round(np.arccos(np.sort(best[1])[::-1])/(2*np.pi), 4).tolist(), '*** VIOLATION ***' if best[0] < ch else ''), flush=True)
