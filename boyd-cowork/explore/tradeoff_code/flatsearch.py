# Exhaustive small-degree search for the joint flatness statement: monic integer polynomials, constant term +-1,
# coefficients in [-H, H], k < d/3 roots inside (or outside: both orientations are covered by the enumeration),
# M < B.  flatness = log M / ((1 - k/d) log G), G = house^d.  Irreducibility is checked only for the top candidates.
import numpy as np, itertools, sys, math
from flint import fmpz_poly
B = 1.3247179572447460**1.5
def run(d, H):
    best = []; nw = 0
    mids = list(itertools.product(range(-H, H+1), repeat=d-1))
    for c0 in (1, -1):
        for s in range(0, len(mids), 20000):
            blk = np.array(mids[s:s+20000], dtype=float)
            m = len(blk)
            comp = np.zeros((m, d, d)); comp[:, np.arange(1, d), np.arange(d-1)] = 1
            comp[:, 0, -1] = -c0; comp[:, 1:, -1] = -blk          # x^d + blk[d-2] x^(d-1) + .. + blk[0] x + c0
            r = np.abs(np.linalg.eigvals(comp))
            out = r > 1; k = d - out.sum(axis=1)
            x = np.where(out, np.log(np.maximum(r, 1)), 0).sum(axis=1); L = d*np.log(r.max(axis=1))
            ok = (3*k < d) & (k >= 1) & (x < math.log(B)) & (x > 0.28) & (np.abs(r-1).min(axis=1) > 1e-6)
            fl = x/np.maximum((1-k/d)*L, 1e-9); nw += int(ok.sum())
            for i in np.nonzero(ok & (fl > 0.70))[0]:
                best.append((float(fl[i]), float(np.exp(x[i])), float(np.exp(L[i])), int(k[i]), [c0]+[int(v) for v in blk[i]]+[1]))
    res = []
    for fl, M, G, k, p in sorted(best, reverse=True):
        fac = fmpz_poly(p).factor()[1]
        if len(fac) == 1 and fac[0][1] == 1 and p[::-1] != p and p[::-1] != [-v for v in p]: res.append((fl, M, G, k, p))
        if len(res) >= 6: break
    print('d=%d H=%d: %d wedge-side polynomials with M < B (reducible ones included); irreducible with largest flatness:' % (d, H, nw), flush=True)
    for fl, M, G, k, p in res: print('   %.4f  M=%.5f G=%.4f k=%d  %s' % (fl, M, G, k, p), flush=True)
if __name__ == '__main__':
    H = int(sys.argv[1])
    for d in range(int(sys.argv[2]), int(sys.argv[3])+1): run(d, H)
