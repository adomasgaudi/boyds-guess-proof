"""Multi-start Nelder-Mead minimisation of c*(config) = smallest c with min(gamma_1, gamma_2) >= 0 over free configurations
with nt tall needles (4c/d), ns short (2c/d), 2u switch points.  d = nt + ns + u (so s = (nt+ns)/d).  A configuration with
u = 1 lifts by z -> z^m to degree m d with the same s and the same c*.  Theorem T claims c* >= c_H(s).
usage: python t5_nm.py nt ns u starts seed"""
import numpy as np, sys, json
from scipy.optimize import minimize
from zsolver import *
from t3_adversary import cH, B0
nt, ns, u, starts, seed = [int(x) for x in sys.argv[1:6]]; d = nt + ns + u; s = (nt + ns)/d; ch = cH(s); rng = np.random.default_rng(seed)
def split(x): 
    x = np.concatenate([[0.0], x]); return x[:nt], x[nt:nt+ns], x[nt+ns:]
def cst(x, N=12):
    xt, xs, sw = split(x)
    p = np.sort(np.mod(np.concatenate([xt, xs, sw]), TP)); sep = min(np.min(np.diff(p)), p[0] + TP - p[-1])
    if sep < 0.004*TP: return 5.0 + (0.004*TP - sep)
    lo, hi = 0.15, 4.0
    def F(c): return min(gammas([(a, 4*c/d) for a in xt] + [(a, 2*c/d) for a in xs], list(sw), N))
    try:
        if F(hi) < 0: return 5.0
        for _ in range(22):
            mid = (lo + hi)/2
            if F(mid) < 0: lo = mid
            else: hi = mid
    except np.linalg.LinAlgError: return 5.0
    return (lo + hi)/2
best = (9, None)
for k in range(starts):
    x0 = TP*rng.random(nt + ns + 2*u - 1)
    r = minimize(cst, x0, method='Nelder-Mead', options=dict(xatol=1e-5, fatol=1e-8, maxiter=1500, initial_simplex=None))
    if r.fun < best[0]: best = (r.fun, r.x)
c24 = cst(best[1], 28); xt, xs, sw = split(best[1])
print('nt=%d ns=%d u=%d d=%d s=%.4f: min c* = %.6f (N=12) %.6f (N=28)  c_H = %.6f  ratio %.4f  c*/Boyd %.4f %s' % (nt, ns, u, d, s, best[0], c24, ch, c24/ch, c24/B0, '*** VIOLATION ***' if c24 < ch else ''))
print('   tall/2pi', np.round(np.sort(np.mod(xt, TP))/TP, 4).tolist(), 'short/2pi', np.round(np.sort(np.mod(xs, TP))/TP, 4).tolist(), 'switch/2pi', np.round(np.sort(np.mod(sw, TP))/TP, 4).tolist(), flush=True)
json.dump(dict(x=list(best[1]), cstar=c24), open('nm_%d_%d_%d_%d.json' % (nt, ns, u, seed), 'w'))
