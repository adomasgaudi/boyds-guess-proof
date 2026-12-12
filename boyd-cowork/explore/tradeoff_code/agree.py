# Agreement Lemma check: N <= min(k + n0, n + k0) for f == f0 mod z^N, on exact_table + small_G
import tlib, math
from tlib import *
polys = {}
for rec in load_exact(): polys[tuple(rec['poly'][::-1])] = 1
for c in load_smallG(): polys[tuple(c)] = 1
rows = []; viol = 0
for p in polys:
    p = list(p)
    d, k, M, G, marg = stats(p)
    if k > d-k: p = rev(p); p = [c*p[-1] for c in p]; d, k, M, G, marg = stats(p)
    n = d-k
    s = series(p, 4*d+8); j, cj = first_index(s)
    best = None
    for nm, sg, q in models(j):
        N = agreement(p, q, 4*d+8)
        k0 = j if nm == 'B' else 2*j; n0 = 3*j-k0
        bound = min(k+n0, n+k0)
        if p == q or p == [-c for c in q]: continue
        if N > bound: viol += 1; print('VIOLATION', p, nm, sg, N, bound)
        if best is None or N > best[0]: best = (N, nm, sg, bound)
    rows.append((M, d, k, j, cj, best, G, p))
rows.sort()
print('polys', len(rows), 'violations of agreement lemma', viol)
print('M        d  k  j cj  t      N/j  N  bound model  T-ratio  G')
for M, d, k, j, cj, best, G, p in rows[:60]:
    t = k/d
    print('%.6f %2d %2d %2d %2d  %.4f %5.2f %3d %3d %s%+d  %.4f  %.4f %s' % (M, d, k, j, cj, t, best[0]/j, best[0], best[3], best[1], best[2], math.log(M)/((1-t)*math.log(B)), G, ''.join('+' if c>0 else '-' if c<0 else '0' for c in p)))
