# test (T_omega): log M >= ((d-j)/(d-j+k)) log B  for all data with d-2k-j >= 0 (k<=d/2 orientation)
import tlib, math
from tlib import *
polys = {}
for rec in load_exact(): polys[tuple(rec['poly'][::-1])] = 1
for c in load_smallG(): polys[tuple(c)] = 1
rows = []
for p in polys:
    p = list(p)
    d, k, M, G, marg = stats(p)
    if k > d-k: p = rev(p); p = [c*p[-1] for c in p]; d, k, M, G, marg = stats(p)
    if 2*k == d: continue
    s = series(p, 2*d+4); j, cj = first_index(s)
    if d-2*k-j < 0: continue
    R = math.log(M)/((d-j)/(d-j+k)*math.log(B))
    RT = math.log(M)/((d-k)/d*math.log(B))
    rows.append((R, RT, M, d, k, j))
rows.sort()
print(len(rows), 'polys with Delta>=j; smallest ratios of (T_omega):')
seen=set()
for r in rows:
    if round(r[2],8) in seen: continue
    seen.add(round(r[2],8))
    print('R_om=%.4f R_T=%.4f M=%.6f (d,k,j)=(%d,%d,%d) omega=%.3f' % (r[0], r[1], r[2], r[3], r[4], r[5], (r[3]-2*r[4]-r[5])/r[4]))
    if len(seen) > 16: break
