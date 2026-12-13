# Column generation for integer keys (Wu / Flammang style), float, NOT rigorous.
# Loop: solve the key LP -> dual measure nu on the row points -> look for Q in Z[x] with  int log|Q| dnu < 0
# (negative reduced cost) by LLL on the Gram matrix of nu (Jensen: int log|Q|^2 dnu/|nu| <= log int |Q|^2 dnu/|nu|),
# plus factors of the short vectors, plus IRLS reweighting -> add the best keys -> repeat.
# usage: python colgen.py n k d xf D iters [nt]
import sys, numpy as np, sympy as sp, flint
from keys_lp import Setup, logQ

def is_cyclo(cs):
    r = np.roots(cs)
    return len(r) > 0 and np.all(np.abs(np.abs(r) - 1) < 1e-7) and abs(abs(cs[0]) - 1) < 1e-12

def lll_candidates(z, w, D, scale=1e9, wre=None):
    W = w if wre is None else w * wre
    W = W / W.sum()
    V = np.vander(z, D + 1, increasing=True)                  # z^a
    G = np.real((V.conj().T * W) @ V)                          # symmetric part (measure symmetric under conjugation)
    G = 0.5 * (G + G.T) + 1e-12 * np.eye(D + 1)
    U = np.linalg.cholesky(G)                                  # G = U U^T
    B = np.hstack([np.round(U * scale).astype(object), np.eye(D + 1, dtype=object)])
    M = flint.fmpz_mat([[int(x) for x in row] for row in B]).lll()
    out = []
    for i in range(M.nrows()):
        q = [int(M[i, D + 1 + a]) for a in range(D + 1)]
        while q and q[-1] == 0: q.pop()
        if len(q) >= 2: out.append(q[::-1])                    # highest first
    return out

def factors(cs):
    x = sp.symbols('x')
    p = sp.Poly(cs, x)
    res = []
    for f, _ in sp.factor_list(p.as_expr())[1]:
        c = [int(v) for v in sp.Poly(f, x).all_coeffs()]
        if len(c) >= 2 and not is_cyclo(c): res.append(c)
    return res

SMOOTH = (0, 0.0)   # (half-width in grid steps, unused)
def smooth(S, z, w, J):
    """spread every point over +-J angular grid steps and over all radii of its annulus (robust Gram)"""
    if J == 0: return z, w
    h = np.pi / S.nt; zz = []; ww = []
    for a, b in zip(z, w):
        r = abs(a); th = np.angle(a)
        rs = [1.0] + S.rad1 if r > 1 + 1e-9 else ([S.r2, 1.0] if r < 1 - 1e-9 else [1.0])
        for j in range(-J, J + 1):
            for rr in rs:
                zz.append(rr * np.exp(1j * (th + j * h))); ww.append(b / ((2 * J + 1) * len(rs)))
    return np.array(zz), np.array(ww)
def price(S, sol, D, n_irls=3, maxdeg=10**9, J=0):
    z, w, fprice = S.price_fn(sol)
    z, w = smooth(S, z, w, J)
    cands = {}
    wre = None
    for it in range(n_irls + 1):
        for q in lll_candidates(z, w, D, wre=wre):
            for g in factors(q):
                if is_cyclo(g) or len(g) - 1 > maxdeg or g in ([1, 0], [-1, 0]): continue
                g = g if g[0] > 0 else [-c for c in g]
                cands[tuple(g)] = fprice(g)
        best = min(cands, key=cands.get) if cands else None
        if best is None: break
        wre = 1.0 / np.maximum(np.abs(np.polyval(np.array(best, float), z)) ** 2, 1e-6)
    return sorted(cands.items(), key=lambda t: t[1])

if __name__ == "__main__":
    n, k, d = map(int, sys.argv[1:4]); xf = float(sys.argv[4]); D = int(sys.argv[5]); iters = int(sys.argv[6])
    nt = int(sys.argv[7]) if len(sys.argv) > 7 else 600
    J = int(sys.argv[8]) if len(sys.argv) > 8 else 0
    S = Setup(n, k, d, xf=xf, nt=nt)
    keys = []
    sol = S.solve(keys); v0 = sol['val']
    print('n %d k %d d %d xf %.2f  cyclotomic LP %.5f  g %.5f' % (n, k, d, xf, v0, 2 * np.sinh(S.x0) + v0 / n), flush=True)
    for it in range(iters):
        pr = price(S, sol, D, J=J)
        neg = [(q, r) for q, r in pr if r < -1e-9 and list(q) not in keys]
        print(' it %d: %d candidates, %d with negative reduced cost; best %s' % (it, len(pr), len(neg),
              [(q, round(r, 5)) for q, r in neg[:3]]), flush=True)
        if not neg: break
        keys += [list(q) for q, r in neg[:8]]
        sol = S.solve(keys)
        act = [(nm[1], round(wt, 4)) for nm, wt in zip(sol['names'], sol['w']) if nm[0] == 'key' and wt > 1e-6]
        print('   LP %.5f (gain %.2f%%)  g %.5f  active new keys %s' % (sol['val'], 100 * (1 - sol['val'] / v0), 2 * np.sinh(S.x0) + sol['val'] / n, act), flush=True)
