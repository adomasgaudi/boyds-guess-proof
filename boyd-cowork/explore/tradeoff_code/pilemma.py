# Lemma N for every family of pifamily.py: least N0 such that the lower bound for house^(degree of the factor) is >= B
# for all N in [N0, NMAX].  The degree lost to reciprocal/cyclotomic factors (c0) is measured by exact factorisation at N = 30..40.
# A and K_1 are measured on the arc of the unit circle only (the radial extension of the region is not sampled).
import numpy as np, pickle, glob, sys, math
from flint import fmpz_poly
from pierr import polyN
GMAX = float(sys.argv[1]); NMAX = int(sys.argv[2]); B = 1.3247179572447460**1.5
def branch_data(C, n=20000):
    C = np.array(C, dtype=float); D = C.shape[0]-1
    xi = np.exp(2j*np.pi*(np.arange(n)+0.5)/n); rho = np.zeros(n); mod = np.zeros(n)
    for i, s in enumerate(xi):
        c = [np.polyval(C[q][::-1], s) for q in range(D+1)]; dc = [np.polyval(np.polyder(C[q][::-1]), s) for q in range(D+1)]
        r = np.roots(c[::-1]); w = r[np.argmax(np.abs(r))]
        Pw = sum(q*c[q]*w**(q-1) for q in range(1, D+1)); Pxi = sum(dc[q]*w**q for q in range(D+1))
        rho[i] = abs(w); mod[i] = abs(s*(-Pxi/Pw)/w)
    return rho, mod
def lower(C, N, rho, mod, c0):
    C = np.array(C); D = C.shape[0]-1; a = int(np.nonzero(C[D])[0][0]); n = len(rho); i0 = rho.argmax(); A = mod[i0]
    for _ in range(30):
        if N <= A+1: return 0.0
        h = int(math.ceil(math.pi/(N-A)/(2*math.pi/n)))+2; idx = np.arange(i0-h, i0+h+1) % n
        A2 = mod[idx].max()
        if abs(A2-A) < 1e-9: break
        A = A2
    if N <= A+1: return 0.0
    lr = np.log(rho[idx]); K1 = np.abs(np.diff(lr, 2)).max()/(2*math.pi/n)**2
    v = math.log(rho[i0]) - K1*math.pi**2/(2*(N-A)**2)
    return math.exp((D*N+a-c0)/(N+A)*v) if v > 0 else 0.0
def lost(C):
    worst = 0
    for N in range(30, 41):
        p = [int(v) for v in polyN(C, N)]; d = len(p)-1; best = (0, 0)
        for q, mult in fmpz_poly(p).factor()[1]:
            c = [int(v) for v in q.coeffs()]
            if len(c) < 4 or c[::-1] == c or c[::-1] == [-v for v in c]: continue
            R = np.abs(np.roots(c[::-1])).max()
            if R > best[0]: best = (R, len(c)-1)
        worst = max(worst, d-best[1])
    return worst
allr = {}
for f in sorted(glob.glob('pitable_*_*.pkl')):
    for M, G, t, fl, Gr, xin, C in pickle.load(open(f, 'rb')):
        if G < GMAX and any(any(row[1:]) for row in C): allr.setdefault((round(M, 4), round(G, 3), round(t, 2)), (M, G, t, C))
worstN0 = 0
for key, (M, G, t, C) in sorted(allr.items()):
    rho, mod = branch_data(C); c0 = lost(C)
    b = [lower(C, N, rho, mod, c0) for N in range(3, NMAX+1)]
    bad = [N for N, v in zip(range(3, NMAX+1), b) if v < B]
    N0 = (max(bad)+1) if bad else 3
    worstN0 = max(worstN0, N0)
    print('M=%.5f G_inf=%.4f t=%.3f %s\n    lost degree %d; A at the maximum %.3f; bound >= B for every N in [%d, %d]; bound at N=41: %.4f, at N=%d: %.4f' % (M, G, t, C, c0, mod[rho.argmax()], N0, NMAX, b[41-3], NMAX, b[-1]), flush=True)
print('largest N0 over the %d families: %d' % (len(allr), worstN0))
