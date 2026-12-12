# W7 part 5: test of the candidate sharp Mahler-measure curve suggested by Proposition 4 of BOYD-JK:
#   (C*)  M - 1/M >= 1/(1 + M^(-r)),  r = (d-2k)/k   (equivalently M >= 1/u*(r)),  for non-reciprocal units with k < d/2.
# and of the trade-off form (T)  M >= B^(1-k/d).   Needs `rows` from c4_tradeoff.py in the same kernel.
import csv, numpy as np
from mpmath import mp, mpf, log, findroot, sqrt
mp.dps = 25
theta = findroot(lambda t: t**3 - t - 1, 1.3); B = theta**1.5
def Mstar(r): return 1/findroot(lambda u: (1 + u**r)*(1 - u*u) - u, mpf('0.7'))
print("height-1 minima per (d,k), d<=11 (irreducible):  M_min, M*(r), log M_min/log M*, and T-ratio")
worst = (9, None)
for key, ratio, M, G, co in rows:
    d, k = key; r = mpf(d - 2*k)/k; ms = Mstar(r); q = log(mpf(M))/log(ms)
    flag = "  <-- EQUALITY" if abs(q - 1) < 1e-9 else ""
    print("  d=%2d k=%d r=%-6s M_min=%.9f  M*(r)=%s  ratio C*=%s  ratio T=%.5f%s" % (d, k, mp.nstr(r, 4), M, mp.nstr(ms, 10), mp.nstr(q, 7), ratio, flag))
print("small_G.csv (W1: all irreducible units with G <= 2.1 per degree):")
cnt = 0; minC = (9, None); minT = (9, None); eqC = []
for row in csv.DictReader(open('/home/claude/boyd/search/small_G.csv')):
    d = int(row['d']); k = int(row['k_inside']); on = int(row['k_on'])
    if on or int(row['reciprocal']) or k == 0: continue
    co = [int(c) for c in row['coefficients_leading_first'].split()]
    ev = np.abs(np.roots(co)); M = float(np.prod(ev[ev > 1]))
    kk = min(k, d - k)                      # by reversal M is unchanged; use the smaller side
    if 2*kk == d: continue
    r = mpf(d - 2*kk)/kk; ms = Mstar(r); q = float(log(mpf(M))/log(ms)); tq = float(log(mpf(M))/((1 - mpf(k)/d)*log(B)))
    cnt += 1
    if q < minC[0]: minC = (q, d, k, M, row['coefficients_leading_first'])
    if abs(q - 1) < 1e-7: eqC.append((d, k))
    if k < d/2 and tq < minT[0] and 3*k != d: minT = (tq, d, k, M, row['coefficients_leading_first'])
print("  rows tested:", cnt, " max degree in file:", d)
print("  smallest C* ratio:", minC)
print("  C* equality cases (d,k):", sorted(set(eqC)))
print("  smallest T ratio off the edge k = d/3:", minT)
