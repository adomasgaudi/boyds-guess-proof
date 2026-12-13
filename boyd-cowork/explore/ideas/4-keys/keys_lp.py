# Idea area 4 (float, NOT rigorous): the certificate LP of BOYD-F Lemma 5 with extra integer keys Q in Z[x].
# Validity of an extra key (BOYD-REFEREE-F sec. (i)-(iii)): log|Q| is subharmonic, so steps (ii), (iii) are unchanged;
# step (i) used monotonicity of W in r >= 1, lost for roots of Q off the closed unit disc, so (C1) is imposed on
# nrad radii in (1, R1] (float discretisation of "every tau in (0, L0/d0]").  Res(P, Q) != 0 needs P not dividing Q:
# automatic for deg Q < d0; otherwise P is one of finitely many irreducible factors of Q (finite direct check).
import sys, numpy as np
sys.path.insert(0, '../../f_code')
from flp import L0, LB, radii, kappa, keyset, logPhi
from scipy.optimize import linprog

def logQ(coeffs, z):
    return np.log(np.maximum(np.abs(np.polyval(np.array(coeffs, dtype=float), z)), 1e-300))

class Setup:
    def __init__(s, n, k, d, sig=-1, xf=1.0, nt=1200, nrad=4, sstar=None, qmax=80):
        s.n, s.k, s.d, s.sig = n, k, d, sig
        s.ss = 1.0 / d if sstar is None else sstar
        s.x0 = xf * LB * (1 - k * s.ss)
        R1, r2, Lam = radii(d); s.R1, s.r2, s.Lam = float(R1), float(r2), float(Lam)
        s.kap = float(kappa(n, d)); s.L = float(L0)
        s.th = (np.arange(nt) + 0.5) * np.pi / nt; s.nt = nt
        c = sig * np.cos(n * s.th); s.t1 = 2 * n * (s.kap * np.maximum(c, 0) + np.minimum(c, 0))
        s.rad1 = list(np.linspace(1.0, s.R1, nrad + 1)[1:])        # (C1) radii, last = R1
        s.cyc = keyset(n, N=qmax)
        # evaluation points per row block: C0 (unit), C1 (each radius), C2 (r2)
        s.blocks = [('C0', 1.0)] + [('C1', r) for r in s.rad1] + [('C2', s.r2)]
    def cyc_col(s, q, r):
        v = logPhi(q, r, s.th)
        return np.maximum(v, -60.0)
    def key_col(s, Q, r):
        return np.maximum(logQ(Q, r * np.exp(1j * s.th)), -60.0)
    def solve(s, extra=(), cyclo=True, gain=None, free=()):
        """extra: list of coefficient lists (highest first).  gain: optional per-column constant g_j >= 0 meaning
        sum over roots log|key_j| >= g_j (only for the branch experiments).  Returns value, weights, duals."""
        cols = []                 # list of per-block column vectors
        names = []
        if cyclo:
            for q in s.cyc:
                # cyclotomic: (C1) monotone in r, value at R1 dominates, use it on every C1 radius (as in flp)
                cols.append([s.cyc_col(q, 1.0)] + [s.cyc_col(q, s.R1) for _ in s.rad1] + [s.cyc_col(q, s.r2)]); names.append(('cyc', q))
        for Q in extra:
            cols.append([s.key_col(Q, 1.0)] + [s.key_col(Q, r) for r in s.rad1] + [s.key_col(Q, s.r2)]); names.append(('key', tuple(Q)))
        nN = len(cols); nt = s.nt; one = np.ones((nt, 1)); zer = np.zeros((nt, 1))
        F = lambda b: np.array([c[b] for c in cols]).T
        rows = [np.hstack([F(0), -one, zer, zer, zer]), np.hstack([F(0), zer, zer, -one, zer])]
        bvec = [np.zeros(nt), np.zeros(nt)]
        for j in range(len(s.rad1)):
            rows.append(np.hstack([F(1 + j), -one, -one, zer, zer])); bvec.append(-s.t1)
        rows.append(np.hstack([F(1 + len(s.rad1)), zer, zer, -one, -s.Lam * one])); bvec.append(np.zeros(nt))
        A = np.vstack(rows); b = np.concatenate(bvec)
        obj = np.r_[np.zeros(nN), s.L * (1 - s.k * s.ss), s.x0, s.L * s.ss * s.k, s.L * s.ss * s.x0]
        if gain is not None:
            obj[:nN] -= (s.L / s.d) * np.asarray(gain)     # tau * sum c_j g_j  (tau <= L0/d0; see report for direction)
        bnds = [(0, None)] * nN + [(0, None), (None, None), (0, None), (None, 0)]
        for i in free: bnds[i] = (None, None)
        res = linprog(obj, A_ub=A, b_ub=b, bounds=bnds, method='highs')
        if res.status != 0: return None
        y = -res.ineqlin.marginals          # >= 0 dual weights per row
        return dict(val=res.fun, w=res.x[:nN], names=names, y=y, A=A, nN=nN)
    def dual_points(s, sol):
        """the dual measure as (points z, weights) over all rows (C0 twice, C1 radii, C2)"""
        y = sol['y']; nt = s.nt; zs = []; ws = []
        zu = np.exp(1j * s.th)
        zs.append(zu); ws.append(y[0:nt] + y[nt:2 * nt])
        for j, r in enumerate(s.rad1):
            zs.append(r * zu); ws.append(y[(2 + j) * nt:(3 + j) * nt])
        zs.append(s.r2 * zu); ws.append(y[(2 + len(s.rad1)) * nt:])
        return np.concatenate(zs), np.concatenate(ws)
    def price_fn(s, sol):
        """returns (z_gram, w_gram, f) with f(Q) = reduced cost where the C1 mass at each angle sits at the radius
        most favourable to the adversary (max over the C1 radii), since cyclotomic columns do not fix it."""
        y = sol['y']; nt = s.nt; zu = np.exp(1j * s.th)
        w0 = y[0:nt] + y[nt:2 * nt]; w2 = y[(2 + len(s.rad1)) * nt:]
        w1 = sum(y[(2 + j) * nt:(3 + j) * nt] for j in range(len(s.rad1)))
        def f(Q):
            v = np.sum(w0 * logQ(Q, zu)) + np.sum(w2 * logQ(Q, s.r2 * zu))
            m1 = w1 > 0
            v1 = np.max([logQ(Q, r * zu[m1]) for r in s.rad1], axis=0)
            return float(v + np.sum(w1[m1] * v1))
        zg = np.concatenate([zu, s.R1 * zu, s.r2 * zu]); wg = np.concatenate([w0, w1, w2])
        m = wg > 1e-12 * wg.max()
        return zg[m], wg[m], f
    def reduced(s, sol, Q):
        """reduced cost of key Q = int log|Q| d(dual) (both theta and -theta: functions even); < 0 means Q helps"""
        z, w = s.dual_points(sol); return float(np.sum(w * logQ(Q, z)))

def g_budget(n, k, d, xf, **kw):
    S = Setup(n, k, d, xf=xf, **kw); sol = S.solve()
    return S, sol, 2 * np.sinh(S.x0) + sol['val'] / n

if __name__ == "__main__":
    n, k, d = map(int, sys.argv[1:4])
    for xf in [float(a) for a in sys.argv[4].split(',')]:
        S, sol, g = g_budget(n, k, d, xf)
        print('n %d k %d d %d xf %.2f x0 %.4f  LP %.5f  B/n %.5f  2sinh x0 %.5f  g %.5f' % (n, k, d, xf, S.x0, sol['val'], sol['val'] / n, 2 * np.sinh(S.x0), g), flush=True)
