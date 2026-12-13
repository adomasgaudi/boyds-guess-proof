# K4 KEYS (float, NOT rigorous). Column generation v2: LLL on a REGULARISED weighted Gram matrix
#   G = G_sigma / |sigma| + eps * (uniform measure on the circles |z| = R1 and |z| = r2)
# (the weighted integer-Chebyshev step of Aguirre-Peral / Flammang / Wu: small on the extremal measure, moderate on the
# whole support), and pricing by efficiency J(F) / max(1, sup_blocks log|F|) instead of raw J.
# usage: python k4KEYS_cg2.py d sig rounds nt [per_round]
import sys, time, json, numpy as np, flint
from k4KEYS_lp import LP
def n_inside(f):
    # a key of degree d can equal P only if it has exactly k = 4 roots inside the unit circle
    import numpy as np
    return int(np.sum(np.abs(np.roots([int(c) for c in reversed(f.coeffs())])) < 1)), factors_of
from flp import L0

def lll_reg(lp, D, j, eps, scale=2.0 ** 44):
    z = lp.mpts ** j; m = lp.mm
    V = np.vander(z, D + 1, increasing=True)
    G = np.real((V.conj().T * m) @ V) / m.sum()
    for r in (lp.R1 ** j, lp.r2 ** j):
        G += eps * np.diag(r ** (2 * np.arange(D + 1)))
    G = (G + G.T) / 2
    ev, U = np.linalg.eigh(G); C = U * np.sqrt(np.maximum(ev, 1e-15))
    M = np.hstack([np.eye(D + 1), np.round(scale * C)])
    R = flint.fmpz_mat([[int(x) for x in row] for row in M]).lll()
    return [[int(R[i, c]) for c in range(D + 1)] for i in range(R.nrows())]

def run(d, sig, rounds, nt, per_round=30, log=print, xf=1.0, tag=''):
    lp = LP(4, 4, d, sig, nt=nt, xf=xf); lp.keys = []
    t0 = time.time(); v = lp.solve(); hist = [v]; seen = set()
    log('d %d sig %+d round 0: LP %.5f' % (d, sig, v))
    grid = [(4, D) for D in (6, 8, 10, 12, 15, 18, 20, 25, 32, 40)] + [(2, D) for D in (12, 20, 30, 45, 60)] + [(1, D) for D in (20, 30, 45, 60, 80)]
    for rd in range(1, rounds + 1):
        cand = {}
        for eps in (1e-4, 1e-3, 1e-2, 3e-2, 0.1, 1.0):
            for (j, D) in grid:
                for vec in lll_reg(lp, D, j, eps):
                    if not any(vec): continue
                    for f in factors_of(vec, j):
                        key = tuple(int(c) for c in f.coeffs())
                        if key in seen or key in cand or (f.degree() == d and n_inside(f) == 4) or f.is_cyclotomic(): continue
                        J = lp.J(list(key))
                        if J >= -1e-7: continue
                        col = lp.column_coeffs(key)
                        cand[key] = J / max(1.0, float(np.max(col)))
        if not cand: log('round %d: nothing violated' % rd); break
        best = sorted(cand.items(), key=lambda t: t[1])[:per_round]
        for key, eff in best:
            for kk in (key, tuple(c * (-1) ** i for i, c in enumerate(key))):
                if kk not in seen: seen.add(kk); lp.keys.append(kk); lp.addc('Q', kk)
        v = lp.solve(); hist.append(v)
        nc = len(lp.cyc); act = [(lp.w[nc + i], len(k) - 1, max(abs(c) for c in k)) for i, k in enumerate(lp.keys) if lp.w[nc + i] > 1e-7]
        log('round %d: cand %d best eff %.4f, LP %.5f  g4 %.5f  active %d  degs %s  (%.0fs)' % (rd, len(cand), best[0][1], v,
            2 * np.sinh(float(L0) * (1 - 4 / d)) + v / 4, len(act), sorted(a[1] for a in act)[:12], time.time() - t0))
        # drop inactive extra keys occasionally to keep the LP small
        if rd % 5 == 0:
            keep = [i for i, k in enumerate(lp.keys) if lp.w[nc + i] > 1e-9]
            lp.keys = [lp.keys[i] for i in keep]; lp.cols = lp.cols[:nc] + [lp.cols[nc + i] for i in keep]; lp.names = lp.names[:nc] + ['Q'] * len(keep)
    nc = len(lp.cyc)
    act = [list(k) for i, k in enumerate(lp.keys) if lp.w[nc + i] > 1e-7]
    json.dump(dict(d=d, sig=sig, hist=hist, keys=[list(k) for k in lp.keys], active=act), open('k4KEYS_cg2_d%d_s%+d%s.json' % (d, sig, tag), 'w'))
    return hist

if __name__ == "__main__":
    d, sig, rounds, nt = (int(a) for a in sys.argv[1:5]); pr = int(sys.argv[5]) if len(sys.argv) > 5 else 30
    xf = float(sys.argv[6]) if len(sys.argv) > 6 else 1.0; tag = sys.argv[7] if len(sys.argv) > 7 else ''
    run(d, sig, rounds, nt, pr, log=lambda s: print(s, flush=True), xf=xf, tag=tag)
