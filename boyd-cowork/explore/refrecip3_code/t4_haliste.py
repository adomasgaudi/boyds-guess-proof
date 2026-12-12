"""Adversarial test of Haliste's inequality  cap(F) <= sin(l/4)^(1/n)  (F = n closed arcs on the unit circle, total length l).
Hill-climb MAXIMISING the ratio cap(F)/sin(l/4)^(1/n) over the 2n lengths (arcs and gaps), from random and from
degenerate starts.  Solver: zsolver.cap_arcs (validated to 1e-12 on exact cases).  usage: python t4_haliste.py seconds seed"""
import numpy as np, sys, time
from zsolver import cap_arcs, TP
budget, seed = float(sys.argv[1]), int(sys.argv[2]); rng = np.random.default_rng(seed)
def ratio(w, n, N=20):
    w = np.abs(w); w = TP*w/w.sum(); e = np.concatenate([[0], np.cumsum(w)])
    arcs = [(e[2*k], e[2*k+1]) for k in range(n)]; l = sum(b - a for a, b in arcs)
    return cap_arcs(arcs, N)/np.sin(l/4)**(1/n)
t0 = time.time(); best = {}
while time.time() - t0 < budget:
    n = int(rng.integers(2, 9)); kind = rng.integers(3)
    w = rng.random(2*n) if kind == 0 else rng.random(2*n)**4 + 1e-3 if kind == 1 else np.ones(2*n) + 0.2*rng.normal(size=2*n)
    if kind == 2: w[0::2] *= rng.random()*3 + 0.05
    w = np.abs(w) + 2e-3
    r = ratio(w, n); step = 0.3; rmax_seen = r
    for it in range(250):
        v = np.abs(w*np.exp(step*rng.normal(size=2*n)*(rng.random(2*n) < 0.4))) ; v = np.maximum(v, 2e-3*v.sum())
        rv = ratio(v, n)
        if rv > r: w, r = v, rv
        elif it % 40 == 39: step *= 0.7
    b = best.get(n, (0, None))
    if r > b[0]: best[n] = (r, (TP*w/w.sum()).round(4).tolist())
    if r > 1 + 1e-9: print('*** ratio > 1:', n, r, w.tolist(), ratio(w, n, 40))
for n in sorted(best): print('n=%d  max ratio found %.10f  at lengths (arc,gap,...) %s' % (n, best[n][0], best[n][1]))
