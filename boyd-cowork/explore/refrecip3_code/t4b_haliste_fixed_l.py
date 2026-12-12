"""Haliste at FIXED total length l: hill-climb maximising cap(F)/sin(l/4)^(1/n) over arc lengths (sum l) and gap lengths
(sum 2pi - l), from random starts.  Expected: sup = 1, only at equal arcs equally spaced.  usage: seconds seed"""
import numpy as np, sys, time
from zsolver import cap_arcs, TP
budget, seed = float(sys.argv[1]), int(sys.argv[2]); rng = np.random.default_rng(seed)
def ratio(a, g, l, n, N=20):
    a = l*np.abs(a)/np.abs(a).sum(); g = (TP - l)*np.abs(g)/np.abs(g).sum(); pos = 0.0; arcs = []
    for k in range(n): arcs.append((pos, pos + a[k])); pos += a[k] + g[k]
    return cap_arcs(arcs, N)/np.sin(l/4)**(1/n)
t0 = time.time(); res = {}
while time.time() - t0 < budget:
    n = int(rng.integers(2, 8)); l = TP*rng.choice([0.1, 0.3, 0.5, 0.7, 0.9]); a = rng.random(n)**2 + 0.02; g = rng.random(n)**2 + 0.02
    r0 = r = ratio(a, g, l, n); step = 0.4
    for it in range(300):
        a2 = np.abs(a*np.exp(step*rng.normal(size=n))); g2 = np.abs(g*np.exp(step*rng.normal(size=n)))
        a2 = np.maximum(a2, 0.01*a2.sum()); g2 = np.maximum(g2, 0.01*g2.sum()); r2 = ratio(a2, g2, l, n)
        if r2 > r: a, g, r = a2, g2, r2
        elif it % 30 == 29: step *= 0.75
    key = (n, round(l/TP, 1)); old = res.get(key, (2.0, 0.0, 0.0, 0)); 
    res[key] = (min(old[0], r0), max(old[1], r), max(old[2], np.std(a/a.sum())*n + np.std(g/g.sum())*n) if r > old[1] else old[2], old[3] + 1)
    if r > 1 + 1e-9: print('*** ratio > 1', n, l, r, a, g)
for k in sorted(res): print('n=%d l/2pi=%.1f: runs %d, smallest start ratio %.6f, max ratio reached %.10f (spread of the maximiser from equal: %.3f)' % (k[0], k[1], res[k][3], res[k][0], res[k][1], res[k][2]))
