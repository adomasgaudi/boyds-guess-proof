# excess winding omega = (d-2k-j)/k ; sigma = (d-2k)/j. min M per value, all data (orientation k<=d/2)
import tlib, math
from tlib import *
from fractions import Fraction as Fr
polys = {}
for rec in load_exact(): polys[tuple(rec['poly'][::-1])] = 1
for c in load_smallG(): polys[tuple(c)] = 1
best = {}; bests = {}
allr = []
for p in polys:
    p = list(p)
    d, k, M, G, marg = stats(p)
    if k > d-k: p = rev(p); p = [c*p[-1] for c in p]; d, k, M, G, marg = stats(p)
    if 2*k == d: continue
    s = series(p, 2*d+4); j, cj = first_index(s)
    om = Fr(d-2*k-j, k); sg = Fr(d-2*k, j)
    allr.append((M, d, k, j, om, sg))
    if om not in best or M < best[om][0]: best[om] = (M, d, k, j)
    if sg not in bests or M < bests[sg][0]: bests[sg] = (M, d, k, j)
print('min M with Delta>j (omega>0):', sorted([r for r in allr if r[4] > 0])[:6])
print('min M with Delta>k (wedge):', sorted([r for r in allr if r[1] > 3*r[2]])[:4])
print('min M with Delta<j:', sorted([r for r in allr if r[4] < 0])[:4])
print('min M with Delta==j, not Boyd:', sorted([r for r in allr if r[4] == 0 and r[0] > 1.3248])[:4])
print('omega: running min of M for omega>=x')
run = None
for om in sorted(best, reverse=True):
    M = best[om][0]
    if run is None or M < run:
        run = M; print('  omega>=%s (%.3f): %.6f  (d,k,j)=%s' % (om, float(om), M, best[om][1:]))
