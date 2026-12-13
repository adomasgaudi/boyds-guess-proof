# For every table row Pi with M <= B and G_inf < GMAX: factor P_N = Pi(x^N, x) for N = N0..N1 exactly and record, over all
# irreducible non-reciprocal factors, the least house^degree, the largest flatness in the wedge, and the least M.
import numpy as np, pickle, glob, sys, math
from flint import fmpz_poly
from pierr import polyN, top_branch
GMAX = float(sys.argv[1]); N0, N1 = int(sys.argv[2]), int(sys.argv[3]); B = 1.3247179572447460**1.5
allr = {}
for f in sorted(glob.glob('pitable_*_*.pkl')):
    for M, G, t, fl, Gr, xin, C in pickle.load(open(f, 'rb')):
        if G < GMAX and any(any(row[1:]) for row in C): allr.setdefault((round(M, 4), round(G, 3), round(t, 2)), (M, G, t, fl, C))
print('%d distinct genuinely two-variable rows with G_inf < %.2f' % (len(allr), GMAX), flush=True)
tot = (9, None); totf = (0, None)
for key, (M, G, t, fl, C) in sorted(allr.items()):
    gmin = (9, None); fmax = (0, None); nfac = 0
    for N in range(N0, N1+1):
        p = [int(v) for v in polyN(C, N)]
        for q, mult in fmpz_poly(p).factor()[1]:
            c = [int(v) for v in q.coeffs()]; d = len(c)-1
            if d < 3 or c[::-1] == c or c[::-1] == [-v for v in c] or abs(c[0]) != 1: continue
            r = np.abs(np.roots(c[::-1])); k = int((r < 1).sum())
            if k > d-k: r = 1/r; k = d-k
            x = np.log(r[r > 1]).sum(); L = d*math.log(r.max()); nfac += 1
            if math.exp(L) < gmin[0]: gmin = (math.exp(L), N, d, k, math.exp(x))
            if 3*k < d and x < math.log(B) and x/((1-k/d)*L) > fmax[0]: fmax = (x/((1-k/d)*L), N, d, k, math.exp(x), math.exp(L))
    print('M_inf=%.5f G_inf=%.4f t=%.3f flat_inf=%.4f %s\n   %d factors; least G %.4f at N=%s (d=%s, k=%s, M=%.5f); largest wedge flatness (M<B) %s' % (M, G, t, fl, C, nfac, gmin[0], gmin[1], gmin[2], gmin[3], gmin[4], ('%.4f at N=%d (d=%d k=%d M=%.5f G=%.4f)' % fmax) if fmax[1] else '-'), flush=True)
    if gmin[0] < tot[0]: tot = (gmin[0], C, gmin[1])
    if fmax[0] > totf[0]: totf = (fmax[0], C, fmax[1])
print('over all families: least G %.4f (%s, N=%s); largest wedge flatness with M < B: %.4f (%s, N=%s)' % (tot[0], tot[1], tot[2], totf[0], totf[1], totf[2]))
