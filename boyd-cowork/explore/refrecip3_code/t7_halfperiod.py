"""s -> 1 adversary, half-period family: k tall + k short needles at free angles in (0, pi), the same pattern repeated in
(pi, 2 pi); two switch points (0 and pi).  The two cut systems are rotations of each other, so gamma_1 = gamma_2.
d' = 4k + 1, s = 4k/(4k+1); lifts by z -> z^m to every degree m d'.  Theorem T claims c* >= c_H(s).
usage: python t7_halfperiod.py k starts seed [maxiter]"""
import numpy as np, sys, json, os
from scipy.optimize import minimize
from zsolver import *
from t3_adversary import cH, B0
k, starts, seed = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3]); maxit = int(sys.argv[4]) if len(sys.argv) > 4 else 300*k
d = 4*k + 1; s = 4*k/d; ch = cH(s); rng = np.random.default_rng(seed)
def gam(x, c, N):
    xt, xs = x[:k], x[k:]
    nd = [(a + sh, 4*c/d) for a in xt for sh in (0, np.pi)] + [(a + sh, 2*c/d) for a in xs for sh in (0, np.pi)]
    return two_pole(build_E(clean_needles(nd), [(0.0, np.pi)]), N)
def cst(x, N=10):
    p = np.sort(np.mod(x, np.pi)); sep = min(np.min(np.diff(np.concatenate([[0], p, [np.pi]]))), 9)
    if sep < 0.01*np.pi/k: return 5.0 + (0.01*np.pi/k - sep)
    lo, hi = 0.3, 1.2
    try:
        if gam(x, hi, N) < 0: return 5.0
        if gam(x, lo, N) > 0: return lo
        for _ in range(20):
            mid = (lo + hi)/2
            if gam(x, mid, N) < 0: lo = mid
            else: hi = mid
    except np.linalg.LinAlgError: return 5.0
    return (lo + hi)/2
ck = 'hp_%d_%d.json' % (k, seed); best = (9, None)
if os.path.exists(ck): J = json.load(open(ck)); best = (J['cstar'], np.array(J['x']))
for it in range(starts):
    if it == 0 and best[1] is not None: x0 = best[1]
    elif it % 3 == 0: x0 = np.pi*np.concatenate([(np.arange(k) + 0.5)/k*2/3, 2/3 + (np.arange(k) + 0.5)/k/3])    # segregated
    elif it % 3 == 1: x0 = np.pi*np.concatenate([(np.arange(k) + 0.75)/k, (np.arange(k) + 0.25)/k]) + 0.05*rng.normal(size=2*k)/k
    else: x0 = np.pi*rng.random(2*k)
    r = minimize(cst, x0, method='Nelder-Mead', options=dict(xatol=1e-4, fatol=1e-7, maxiter=maxit))
    if r.fun < best[0]: best = (float(r.fun), r.x); json.dump(dict(x=list(r.x), cstar=float(r.fun)), open(ck, 'w'))
c24 = cst(best[1], 24)
print('k=%d d\'=%d s=%.4f: min c* = %.5f (N=10) %.5f (N=24)  c_H = %.5f  ratio %.4f  c*/Boyd %.4f %s' % (k, d, s, best[0], c24, ch, c24/ch, c24/B0, '*** VIOLATION ***' if c24 < ch else ''))
print('   tall/pi', np.round(np.sort(np.mod(best[1][:k], np.pi))/np.pi, 4).tolist(), 'short/pi', np.round(np.sort(np.mod(best[1][k:], np.pi))/np.pi, 4).tolist(), flush=True)
