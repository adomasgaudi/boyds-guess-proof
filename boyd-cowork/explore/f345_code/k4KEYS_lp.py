# K4 idea agent KEYS (float experiment, NOT rigorous).
# Certificate LP of flp.design for sig O_n (as in nc_lp.py: (C1) on several radii in [1, R1] because extra keys may have
# roots off the unit circle), extended by
#  (a) non-cyclotomic integer keys Q found by COLUMN GENERATION in the style of the trace-problem literature
#      (Smyth; Aguirre-Peral; Flammang; Wu): take the optimal dual measure sigma of the current LP (a measure on the three
#      circles), find integer polynomials with small  int |Q|^2 dsigma  by LLL on the weighted Gram matrix (the integer
#      Chebyshev / weighted transfinite diameter step), factor them, and add every irreducible non-cyclotomic factor F with
#      int log|F| dsigma < 0 (a violated constraint: Res(P, F) is a nonzero integer, so sum over roots log|F| >= 0).
#      Variants: Q(z^j) (pull-back, j | n), fixed families (trace-problem-type reciprocal polys z^D T(z + 1/z)).
#  (b) harmonic terms with known root sums are the tilted certificates of f9_TILT.md (already measured), so they are
#      not repeated here; see K4-KEYS.md for the Beurling-Selberg discussion.
# usage: python k4KEYS_lp.py d [sig] [rounds] [nt]
import sys, time, numpy as np, flint
sys.path.insert(0, '../f_code')
from flp import L0, LB, radii, kappa, keyset, logPhi
from scipy.optimize import linprog

def logQ(roots, r, th):
    out = np.zeros(th.shape)
    for rho in roots:
        out += 0.5 * np.log(np.maximum(r * r - 2 * r * abs(rho) * np.cos(th - np.angle(rho)) + abs(rho) ** 2, 1e-300))
    return out

class LP:
    def __init__(self, n, k, d, sig, nt=1501, nrad=3, xf=1.0):
        self.n, self.k, self.d, self.sig = n, k, d, sig
        self.s = 1.0 / d; self.x0 = xf * LB * (1 - k * self.s)
        R1, r2, Lam = radii(d); self.R1, self.r2, self.Lam = float(R1), float(r2), float(Lam)
        self.kap = float(kappa(n, d)); self.L = float(L0); self.nt = nt
        self.TH = (np.arange(nt) + 0.5) * np.pi / nt
        self.radl = list(np.linspace(1.0, self.R1, nrad + 1)[1:])
        c = sig * np.cos(n * self.TH); self.t1 = 2 * n * (self.kap * np.maximum(c, 0) + np.minimum(c, 0))
        self.cyc = keyset(n)
        # point list (radius per row block): C0a, C0w at 1, C2 at r2, C1 at each radl
        self.blocks = [1.0, 1.0, self.r2] + self.radl
        self.cols = [self.column_cyc(q) for q in self.cyc]; self.names = ['Phi%d' % q for q in self.cyc]
    def column_cyc(self, q):
        return np.concatenate([np.maximum(logPhi(q, r, self.TH), -60) for r in self.blocks])
    def column_roots(self, roots):
        return np.concatenate([np.maximum(logQ(roots, r, self.TH), -60) for r in self.blocks])
    def add(self, name, roots):
        self.cols.append(self.column_roots(roots)); self.names.append(name)
    def column_coeffs(self, co):
        co = np.array(co, dtype=float)
        return np.concatenate([np.maximum(np.log(np.maximum(np.abs(np.polynomial.polynomial.polyval(r * np.exp(1j * self.TH), co)), 1e-300)), -60) for r in self.blocks])
    def addc(self, name, co):
        self.cols.append(self.column_coeffs(co)); self.names.append(name)
    def solve(self):
        nt = self.nt; F = np.array(self.cols).T; nN = F.shape[1]; nb = len(self.blocks)
        one = np.ones((nt, 1)); zer = np.zeros((nt, 1))
        # aux variables a, lam, w0, w1
        aux = [np.hstack([-one, zer, zer, zer]), np.hstack([zer, zer, -one, zer]), np.hstack([zer, zer, -one, -self.Lam * one])]
        aux += [np.hstack([-one, -one, zer, zer])] * len(self.radl)
        A = np.vstack([np.hstack([F[b * nt:(b + 1) * nt], aux[b]]) for b in range(nb)])
        bvec = np.concatenate([np.zeros(3 * nt)] + [-self.t1] * len(self.radl))
        L, s, k, x0 = self.L, self.s, self.k, self.x0
        obj = np.r_[np.zeros(nN), L * (1 - k * s), x0, L * s * k, L * s * x0]
        res = linprog(obj, A_ub=A, b_ub=bvec, bounds=[(0, None)] * nN + [(0, None), (None, None), (0, None), (None, 0)], method='highs')
        assert res.status == 0, res.message
        self.val = res.fun; self.w = res.x[:nN]; self.aux = res.x[nN:]
        m = -res.ineqlin.marginals  # masses >= 0
        self.mass = m
        self.pts = np.concatenate([r * np.exp(1j * self.TH) for r in self.blocks])
        keep = m > 1e-12; self.mpts = self.pts[keep]; self.mm = m[keep]
        return self.val
    def J(self, coeffs):
        """int log|Q| dsigma for integer poly with coefficients (low -> high)"""
        v = np.polynomial.polynomial.polyval(self.mpts, np.array(coeffs, dtype=float))
        return float(np.sum(self.mm * np.log(np.maximum(np.abs(v), 1e-300))))

def lll_candidates(lp, D, j=1, scale=2.0 ** 36):
    """integer polys Q(w), deg <= D, w = z^j, with small int |Q(z^j)|^2 dsigma (LLL on the Gram matrix)."""
    z = lp.mpts ** j; m = lp.mm
    V = np.vander(z, D + 1, increasing=True)  # points x powers
    G = np.real((V.conj().T * m) @ V); G = (G + G.T) / 2
    tot = m.sum(); G = G / tot
    ev, U = np.linalg.eigh(G); ev = np.maximum(ev, 1e-14)
    C = U * np.sqrt(ev)  # G = C C^T
    M = np.hstack([np.eye(D + 1), np.round(scale * C)])
    Mi = flint.fmpz_mat([[int(x) for x in row] for row in M])
    R = Mi.lll()
    out = []
    for i in range(R.nrows()):
        v = [int(R[i, c]) for c in range(D + 1)]
        if any(v): out.append(v)
    return out

def is_cyclo(f):
    # f fmpz_poly irreducible; cyclotomic iff it is cyclotomic poly or of form Phi(-z) ... use flint's test via roots modulus
    try:
        return f.is_cyclotomic() != 0
    except AttributeError:
        r = np.roots([int(c) for c in reversed(f.coeffs())]); return np.allclose(np.abs(r), 1, atol=1e-7) and abs(int(f.coeffs()[0])) == 1

def factors_of(v, j):
    """irreducible factors of Q(z^j) as fmpz_poly (degree >= 1), excluding z"""
    coeffs = [0] * (j * (len(v) - 1) + 1)
    for i, c in enumerate(v): coeffs[i * j] = c
    p = flint.fmpz_poly(coeffs)
    if p.degree() < 1: return []
    out = []
    for f, e in p.factor()[1]:
        if f.degree() >= 1 and not (f.degree() == 1 and int(f[0]) == 0): out.append(f)
    return out

def colgen(lp, rounds=8, Ds=((4, 25), (4, 40), (2, 60), (1, 60)), maxdeg=400, log=print, per_round=40):
    seen = set(); t0 = time.time()
    v = lp.solve(); log('round 0: LP %.5f  B/n %.5f  (%.0fs)' % (v, v / lp.n, time.time() - t0))
    hist = [v]
    for rd in range(1, rounds + 1):
        found = []
        for (j, D) in Ds:
            for vec in lll_candidates(lp, D, j):
                for f in factors_of(vec, j):
                    key = tuple(int(c) for c in f.coeffs())
                    if key in seen or f.degree() > maxdeg or is_cyclo(f): continue
                    if f.degree() == lp.d: continue
                    val = lp.J(list(key))
                    if val < -1e-6: found.append((val, key))
        found.sort(); added = 0
        for val, key in found:
            if key in seen: continue
            seen.add(key)
            lp.addc('Q%d:%s' % (len(key) - 1, key[:4]), key); added += 1
            lp.keys = getattr(lp, 'keys', []) + [key]
            # also add the image under z -> -z (problem invariant for n even)
            k2 = tuple(c * (-1) ** i for i, c in enumerate(key))
            if k2 not in seen: seen.add(k2); lp.addc('Q%d:%s' % (len(k2) - 1, k2[:4]), k2); lp.keys.append(k2)
            if added >= per_round: break
        if added == 0:
            log('round %d: no violated integer key found' % rd); break
        v = lp.solve(); hist.append(v)
        act = [(lp.names[i], lp.w[i]) for i in range(len(lp.cyc), len(lp.names)) if lp.w[i] > 1e-6]
        log('round %d: added %d (most violated J %.4f), LP %.5f  B/n %.5f, active new keys %d  (%.0fs)' % (rd, added, found[0][0], v, v / lp.n, len(act), time.time() - t0))
    return hist

if __name__ == "__main__":
    d = int(sys.argv[1]); sig = int(sys.argv[2]) if len(sys.argv) > 2 else -1
    rounds = int(sys.argv[3]) if len(sys.argv) > 3 else 8; nt = int(sys.argv[4]) if len(sys.argv) > 4 else 1501
    lp = LP(4, 4, d, sig, nt=nt)
    hist = colgen(lp, rounds=rounds, log=lambda s: print(s, flush=True))
    x = float(L0) * (1 - 4 / d)
    for tag, v in (('cyclotomic', hist[0]), ('column generation', hist[-1])):
        print('d %d sig %+d %-18s B_4 %.5f  g_4(rem=0) = 2 sinh x_top + B_4/4 = %.5f' % (d, sig, tag, v, 2 * np.sinh(x) + v / 4))
    act = sorted([(lp.w[i], lp.names[i]) for i in range(len(lp.cyc), len(lp.names)) if lp.w[i] > 1e-6], reverse=True)
    for w, nm in act[:15]: print('  active %.4f %s' % (w, nm))
    import json
    actk = [list(lp.keys[i - len(lp.cyc)]) for i in range(len(lp.cyc), len(lp.names)) if lp.w[i] > 1e-7]
    json.dump(dict(d=d, sig=sig, hist=hist, keys=[list(k) for k in getattr(lp, 'keys', [])], active=actk), open('k4KEYS_keys_d%d_s%+d.json' % (d, sig), 'w'))
