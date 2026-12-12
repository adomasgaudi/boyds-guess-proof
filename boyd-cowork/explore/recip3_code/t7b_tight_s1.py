"""Tightness at s = 1 (AI-only, numerical, comb level, free needle positions): d/2 needles of height 4c/d, d/2 of height 2c/d,
pure Neumann base (one cut system).  c*(config) = c with gamma = 0.  Theorem: c* >= c_H1 (root of cos((pi-3c)/2) = exp(-(5/4)c^2)).
Starts: alternating equally spaced; segregated (tall on 2/3 of the circle, first-order value asinh(1)*3/2... printed); random.
usage: python t7b_tight_s1.py d seconds seed"""
import sys, os, time, numpy as np
sys.path.insert(0, os.path.join(os.path.dirname(__file__), '..', 'recip2_code'))
from comb import Comb, gamma_mixed
TP = 2*np.pi; d = int(sys.argv[1]); budget = float(sys.argv[2]); rng = np.random.default_rng(int(sys.argv[3])); h = d//2
def g(xt, xs, c, m=10): return gamma_mixed(Comb(np.concatenate([xt, xs]), [4*c/d]*h + [2*c/d]*h, m=m), [])[0]
def cstar(xt, xs, m=10):
    lo, hi = 0.2, 2.5
    for _ in range(22):
        mid = (lo + hi)/2
        if g(xt, xs, mid, m) < 0: lo = mid
        else: hi = mid
    return (lo + hi)/2
def ok(a, b):
    p = np.sort(np.mod(np.concatenate([a, b]), TP)); return min(np.min(np.diff(p)), p[0] + TP - p[-1]) > 2e-3
alt = (TP*np.arange(h)/h, TP*(np.arange(h) + 0.5)/h)
seg = ((np.arange(h) + 0.5)*(2*TP/3)/h, 2*TP/3 + (np.arange(h) + 0.5)*(TP/3)/h)
print('d=%d  alternating: c* = %.5f ; segregated 2/3-1/3: c* = %.5f (first order (3/2) asinh(1) = %.5f)' % (d, cstar(*alt), cstar(*seg), 1.5*np.arcsinh(1)), flush=True)
xt, xs = seg; cur = cstar(xt, xs); t0 = time.time(); step = 0.3; it = 0
while time.time() - t0 < budget:
    a, b = xt.copy(), xs.copy()
    if rng.random() < 0.5: a[rng.integers(h)] += step*rng.normal()*TP/d
    else: b[rng.integers(h)] += step*rng.normal()*TP/d
    if not ok(a, b): continue
    try:
        if g(a, b, cur) > 0:
            v = cstar(a, b)
            if v < cur: cur, xt, xs = v, a, b
    except Exception: pass
    it += 1
    if it % 300 == 0: step = max(step*0.8, 0.02); print('  it %d c* = %.5f' % (it, cur), flush=True)
print('FINAL d=%d: c* = %.5f (m=10), %.5f (m=20)' % (d, cur, cstar(xt, xs, 20)))
print('tall/2pi', np.round(np.sort(np.mod(xt, TP))/TP, 4).tolist()); print('short/2pi', np.round(np.sort(np.mod(xs, TP))/TP, 4).tolist())
