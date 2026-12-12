"""Tightness of the two-cut-system criterion near s = 1 (AI-only, numerical, comb level: needle positions are FREE,
the arithmetic coupling 'alpha^4 needle at twice the angle of the alpha^2 needle' is ignored, exactly as in the proof).
d roots, u = 2 on the circle (4 switch points), (d-2)/2 needles of height 4c/d and (d-2)/2 of height 2c/d.
For a configuration, c*(config) = the c at which min(gamma_short, gamma_long) = 0.  The theorem says c* >= c_H(s) for every
configuration; any configuration gives an upper bound for what the criterion can ever prove.
Start: 'segregated' design (tall needles on 2/3 of the circle, short on 1/3, each system Dirichlet on half of each region),
whose first-order threshold is log(phi) = asinh(2)/3, phi = golden ratio.  Then hill-climb to lower c*.
usage: python t7_tightness.py d seconds seed"""
import sys, os, time, numpy as np
sys.path.insert(0, os.path.join(os.path.dirname(__file__), '..', 'recip2_code'))
from comb import Comb, gamma_mixed
TP = 2*np.pi
d = int(sys.argv[1]); budget = float(sys.argv[2]); rng = np.random.default_rng(int(sys.argv[3]))
nt = ns = (d - 2)//2
def gam(xt, xs, sw, c, m=10):
    C = Comb(np.concatenate([xt, xs]), [4*c/d]*len(xt) + [2*c/d]*len(xs), m=m)
    sw = np.sort(np.mod(sw, TP))
    s1 = [(sw[0], sw[1]), (sw[2], sw[3])]; s2 = [(sw[1], sw[2]), (sw[3], sw[0] + TP)]
    return gamma_mixed(C, s1)[0], gamma_mixed(C, s2)[0]
def ok(xt, xs, sw):
    p = np.sort(np.mod(np.concatenate([xt, xs, sw]), TP)); return min(np.min(np.diff(p)), p[0] + TP - p[-1]) > 2e-3
def cstar(xt, xs, sw, m=10):
    lo, hi = 0.2, 1.5
    for _ in range(22):
        mid = (lo + hi)/2
        if min(gam(xt, xs, sw, mid, m)) < 0: lo = mid
        else: hi = mid
    return (lo + hi)/2
xt = (np.arange(nt) + 0.5)*(2*TP/3)/nt; xs = 2*TP/3 + (np.arange(ns) + 0.5)*(TP/3)/ns
sw = np.array([0.003, TP/3 + 0.004, 2*TP/3 + 0.003, 5*TP/6 + 0.004])
cur = cstar(xt, xs, sw); print('d=%d s=%.4f  segregated design: c* = %.5f  (first order log phi = %.5f)' % (d, 1 - 2/d, cur, np.log((1+np.sqrt(5))/2)), flush=True)
t0 = time.time(); step = 0.1; it = 0
while time.time() - t0 < budget:
    a, b, w = xt.copy(), xs.copy(), sw.copy(); r = rng.random()
    if r < 0.4: i = rng.integers(nt); a[i] += step*rng.normal()*TP/d
    elif r < 0.8: i = rng.integers(ns); b[i] += step*rng.normal()*TP/d
    else: i = rng.integers(4); w[i] += step*rng.normal()
    if not ok(a, b, w): continue
    try:
        if min(gam(a, b, w, cur)) > 0:            # still feasible at the current c* => threshold dropped
            v = cstar(a, b, w)
            if v < cur: cur, xt, xs, sw = v, a, b, w
    except Exception: pass
    it += 1
    if it % 200 == 0: step = max(step*0.8, 0.01); print('  it %d  c* = %.5f' % (it, cur), flush=True)
print('FINAL d=%d: c* = %.5f at m=10; recheck m=20: %.5f' % (d, cur, cstar(xt, xs, sw, 20)))
print('tall x/2pi =', np.round(np.sort(np.mod(xt, TP))/TP, 4).tolist()); print('short x/2pi =', np.round(np.sort(np.mod(xs, TP))/TP, 4).tolist()); print('switch/2pi =', np.round(np.sort(np.mod(sw, TP))/TP, 4).tolist())
