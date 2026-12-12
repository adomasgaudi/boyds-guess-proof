# Stage 2: exact factorisation (python-flint) of stage-1 survivors; every irreducible non-reciprocal factor is tested
# against (T) and (T_omega); agreement order N with Boyd's models at l = j is recorded.
import pickle, math, sys, numpy as np
from flint import fmpz_poly
import tlib
from tlib import *
res = pickle.load(open('stress_stage1_six.pkl', 'rb'))
LB = math.log(B)
facs = {}
npoly = 0
for key, out in res.items():
    for M, p in out:
        npoly += 1
        for q, mult in fmpz_poly(list(p)).factor()[1]:
            c = [int(x) for x in q.coeffs()]
            if len(c) < 4: continue
            if c[-1] < 0: c = [-x for x in c]
            r = c[::-1]
            if r == c or r == [-x for x in c]: continue
            if abs(c[0]) != 1: continue
            # canonical orientation: k < n
            facs[tuple(c)] = 1
print('stage-1 survivors', npoly, ' distinct non-reciprocal irreducible unit factors', len(facs), flush=True)
rows = []; seen = set()
for c in facs:
    c = list(c)
    d, k, M, G, marg = stats(c)
    if marg < 1e-7: print('root near circle?', c); continue
    if k > d-k: c = rev(c); c = [x*c[-1] for x in c]; d, k, M, G, marg = stats(c)
    if 2*k == d: continue
    s = series(c, 3*d+6); j, cj = first_index(s)
    Nb = 0
    for nm, sg, q in models(j):
        if c == q or c == [-x for x in q]: Nb = 10**6; continue
        Nb = max(Nb, agreement(c, q, 3*d+6))
    om = (d-2*k-j)/k
    RT = math.log(M)/((d-k)/d*LB)
    Rom = math.log(M)/((d-j)/(d-j+k)*LB) if om >= 0 else float('inf')
    rows.append((Rom, RT, M, d, k, j, cj, om, Nb, G, tuple(c)))
pickle.dump(rows, open('stress_stage2_six.pkl', 'wb'))
big = [r for r in rows if r[3] >= 31]
print('factors total', len(rows), ' of degree >= 31:', len(big))
for name, key in (('(T_omega)', 0), ('(T)', 1)):
    for lab, pool in (('all degrees', rows), ('degree >= 31', big)):
        pool2 = sorted(pool, key=lambda r: r[key])
        print('--- smallest ratios of', name, lab, ' violations:', sum(1 for r in pool2 if r[key] < 1-1e-9 and r[2] > 1.3248))
        shown = set()
        for r in pool2:
            kk = (round(r[2], 7), r[4]*1000//r[3])
            if kk in shown: continue
            shown.add(kk)
            print('  R_om=%.4f R_T=%.4f M=%.6f d=%d k=%d j=%d omega=%.3f N=%s G=%.3f' % (r[0], r[1], r[2], r[3], r[4], r[5], r[7], r[8], r[9]))
            if len(shown) >= 12: break
print('--- min M by agreement depth N/j with Boyd models (non-Boyd)')
byN = {}
for r in rows:
    if r[8] >= 10**6: continue
    key = round(r[8]/r[5], 2)
    if key not in byN or r[2] < byN[key][2]: byN[key] = r
for key in sorted(byN):
    r = byN[key]; print('  N/j=%.2f  min M=%.6f  d=%d k=%d j=%d' % (key, r[2], r[3], r[4], r[5]))
print('--- wedge (k < d/3): smallest M; smallest G')
w = sorted([r for r in rows if 3*r[4] < r[3]], key=lambda r: r[2])
for r in w[:5]: print('  M=%.6f d=%d k=%d j=%d G=%.4f' % (r[2], r[3], r[4], r[5], r[9]))
w = sorted([r for r in rows if 3*r[4] < r[3]], key=lambda r: r[9])
for r in w[:5]: print('  G=%.4f M=%.6f d=%d k=%d j=%d' % (r[9], r[2], r[3], r[4], r[5]))
