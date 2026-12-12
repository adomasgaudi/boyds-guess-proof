# Float experiment (NOT rigorous): does the certificate LP improve when NON-cyclotomic integer polynomials Q are allowed
# as keys (Res(P,Q) is still a nonzero integer)?  Candidates: irreducible factors of small-height polynomials with small
# Mahler measure, and their images under z -> z^j, z -> -z.  (C1) is imposed on several radii in [1, R1] because
# |r e^{it} - rho| is not monotone in r when |rho| > 1.
# usage: python nc_lp.py n k d
import sys, itertools, numpy as np, sympy as sp
sys.path.insert(0, '../f_code')
from flp import L0, LB, radii, kappa, keyset, logPhi
from scipy.optimize import linprog
def candidates(maxdeg=10, H=1, Mmax=1.45):
    z = sp.symbols('z'); seen = {}
    for dg in range(2, maxdeg + 1):
        half = dg // 2
        # reciprocal polynomials (even degree) and all height-1 polynomials of degree <= 6
        if dg % 2 == 0:
            for co in itertools.product(range(-H, H + 1), repeat=half):
                c = [1] + list(co); full = c + c[-2::-1]
                r = np.roots(full); M = np.prod(np.maximum(1, abs(r)))
                if 1.0001 < M < Mmax: seen[tuple(full)] = M
        if dg <= 7:
            for co in itertools.product(range(-H, H + 1), repeat=dg - 1):
                for e in (1, -1):
                    full = [1] + list(co) + [e]; r = np.roots(full); M = np.prod(np.maximum(1, abs(r)))
                    if 1.0001 < M < Mmax: seen[tuple(full)] = M
    # keep irreducible noncyclotomic factors
    out = {}
    for full, M in seen.items():
        for f, mult in sp.factor_list(sp.Poly(list(full), z).as_expr())[1]:
            p = sp.Poly(f, z); cs = [int(c) for c in p.all_coeffs()]
            r = np.roots(cs); Mf = np.prod(np.maximum(1, abs(r)))
            if Mf > 1.0001: out[tuple(cs)] = (Mf, r)
    return out
def logQ(roots, r, th):
    out = np.zeros(th.shape)
    for rho in roots: out += 0.5 * np.log(np.maximum(r * r - 2 * r * abs(rho) * np.cos(th - np.angle(rho)) + abs(rho) ** 2, 1e-300))
    return out
if __name__ == "__main__":
    n = int(sys.argv[1]); k = int(sys.argv[2]); d = int(sys.argv[3]); sig = -1
    s = 1.0 / d; x0 = LB * (1 - k * s); R1, r2, Lam = radii(d); kap = float(kappa(n, d)); L = float(L0); nt = 3001
    TH = (np.arange(nt) + 0.5) * np.pi / nt
    cand = candidates(); print('non-cyclotomic irreducible candidates:', len(cand), 'smallest M:', sorted(round(v[0], 4) for v in cand.values())[:6])
    rootsets = []
    for cs, (M, r) in cand.items():
        for j in (1, 2, 3, 4, 5, 6, 8):
            if len(r) * j > 60: continue
            rj = np.concatenate([np.abs(r) ** (1 / j) * np.exp(1j * (np.angle(r) + 2 * np.pi * t) / j) for t in range(j)])
            rootsets.append(rj); rootsets.append(-rj)
    print('extra keys:', len(rootsets))
    radl = np.linspace(1.0, float(R1), 4)[1:]
    def solve(extra):
        keys = keyset(n)
        cols0 = [np.maximum(logPhi(q, 1.0, TH), -60) for q in keys] + [np.maximum(logQ(r, 1.0, TH), -60) for r in extra]
        cols2 = [logPhi(q, float(r2), TH) for q in keys] + [logQ(r, float(r2), TH) for r in extra]
        F0 = np.array(cols0).T; F2 = np.array(cols2).T; nN = F0.shape[1]
        c = sig * np.cos(n * TH); t1 = 2 * n * (kap * np.maximum(c, 0) + np.minimum(c, 0))
        one = np.ones((nt, 1)); zer = np.zeros((nt, 1))
        rows = [np.hstack([F0, -one, zer, zer, zer]), np.hstack([F0, zer, zer, -one, zer]), np.hstack([F2, zer, zer, -one, -float(Lam) * one])]
        b = [np.zeros(nt)] * 3
        for rr in radl:
            F1 = np.array([logPhi(q, rr, TH) for q in keys] + [np.maximum(logQ(r, rr, TH), -60) for r in extra]).T
            rows.append(np.hstack([F1, -one, -one, zer, zer])); b.append(-t1)
        obj = np.r_[np.zeros(nN), L * (1 - k * s), x0, L * s * k, L * s * x0]
        res = linprog(obj, A_ub=np.vstack(rows), b_ub=np.concatenate(b), bounds=[(0, None)] * nN + [(0, None), (None, None), (0, None), (None, 0)], method='highs')
        return res.fun, res.x[:nN]
    v0, _ = solve([]); print('cyclotomic keys only      : LP value %.5f  (B_n/n = %.5f)' % (v0, v0 / n), flush=True)
    v1, w = solve(rootsets); nz = int(np.sum(w[len(keyset(n)):] > 1e-7))
    print('with non-cyclotomic keys  : LP value %.5f  (B_n/n = %.5f), active non-cyclotomic keys: %d' % (v1, v1 / n, nz), flush=True)
