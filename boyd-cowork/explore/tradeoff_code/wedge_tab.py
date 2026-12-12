import tlib, math, sympy as sp
from tlib import *
polys = {}
for rec in load_exact(): polys[tuple(rec['poly'][::-1])] = 1
for c in load_smallG(): polys[tuple(c)] = 1
rows = []
for p in polys:
    p = list(p)
    d, k, M, G, marg = stats(p)
    if k > d-k: p = rev(p); p = [c*p[-1] for c in p]; d, k, M, G, marg = stats(p)
    if 3*k >= d: continue
    n = d-k
    s = series(p, 4*d+8); j, cj = first_index(s)
    reg = all(s[i] == 0 for i in range(j+1, 2*j))
    best = None
    for nm, sg, q in models(j):
        N = agreement(p, q, 4*d+8)
        k0 = j if nm == 'B' else 2*j; n0 = 3*j-k0
        bound = min(k+n0, n+k0)
        if best is None or N > best[0]: best = (N, nm, sg, bound)
    t = k/d
    rows.append((math.log(M)/((1-t)*math.log(B)), M, d, k, j, cj, reg, best, G, p, s[:3*j+1]))
rows.sort()
print('wedge polys', len(rows))
seen = set()
for R, M, d, k, j, cj, reg, best, G, p, s in rows:
    key = round(M, 9)
    if key in seen: continue
    seen.add(key)
    if len(seen) > 45: break
    print('%.4f M=%.6f d=%2d k=%2d j=%2d c=%2d reg=%d N=%2d bd=%2d %s%+d G=%.4f f=%s' % (R, M, d, k, j, cj, reg, best[0], best[3], best[1], best[2], G, s))
