# K4-TESTS test 2 (FLOAT, NOT rigorous): split (counted) confinement of the inside roots, CURIOSITY R9.3 (a), (b).
# Certificate LP of f9_tilt.CertLP (untilted, beta = (0,..,0,sig)), with the inside condition (C2') replaced by a
# COUNTED multi-annulus version: groups j = (n_j roots, depths in [u1_j, u2_j]); W <= w0_j + w1_j u on both circles
# of annulus j (maximum principle per annulus); sum_in W <= sum_j n_j w0_j + sum_j w1_j X_j, X_j = depth sum of group j.
# For two groups X_1 + X_2 = x and X_1 in [lo, hi] = [max(n1 u1a, x - n2 u2b), min(n1 u2a, x - n2 u1b)], so the inside
# sum is <= n1 w0a + n2 w0b + w1b x + T with T >= (w1a - w1b) lo, T >= (w1a - w1b) hi.  One group = Lemma B.
# Groups come from SORTING the root depths (deepest n1 in group 1): valid assignment for every root configuration.
import os; os.environ['OMP_NUM_THREADS'] = '1'
import sys, time, itertools, numpy as np, warnings; warnings.filterwarnings('ignore')
sys.path.insert(0, '../f_code')
from flp import L0, radii, kappa, logPhi as _lp
from scipy.optimize import linprog
from schurf import schur_params, I_of_gamma, Im_range
from confine_explore import blaschke
L = float(L0)
logPhi = lambda q, r, th: np.maximum(_lp(q, r, th), -60.0)
class SplitLP:
    def __init__(self, m, k, d, x0, nt=1200, N=80, mult=40):
        self.m, self.k, self.d, self.x0, self.nt = m, k, d, x0, nt
        keys = set(range(1, N + 1))
        for n in range(1, m + 1): keys |= {n * j for j in range(1, mult + 1)}
        self.keys = sorted(keys); R1, r2, Lam = radii(d); self.r2, self.Lam = float(r2), float(Lam)
        self.kap = float(kappa(m, d)); TH = (np.arange(nt) + 0.5) * np.pi / nt; self.TH = TH
        self.F0 = np.array([logPhi(q, 1.0, TH) for q in self.keys]).T
        self.F1 = np.array([logPhi(q, float(R1), TH) for q in self.keys]).T
        self._F = {}
    def Fr(self, u):
        u = round(float(u), 9)
        if u not in self._F: self._F[u] = np.array([logPhi(q, np.exp(-u), self.TH) for q in self.keys]).T
        return self._F[u]
    def __call__(self, sig, groups=None):
        """groups: None = old Lemma (no confinement: C0 with w0, C2 on r2); else list of (n_j, u1_j, u2_j), 1 or 2 groups."""
        nt, nN, k, d, x = self.nt, len(self.keys), self.k, self.d, self.x0; s = 1.0 / d; tau = L * s
        c = sig * np.cos(self.m * self.TH); t1 = 2 * self.m * (self.kap * np.maximum(c, 0) + np.minimum(c, 0))
        one = np.ones((nt, 1)); zer = np.zeros((nt, 1))
        if groups is None:   # variables c, a, lam, w0, w1  (= f9_tilt.CertLP(conf=None))
            A = np.vstack([np.hstack([self.F0, -one, zer, zer, zer]), np.hstack([self.F0, zer, zer, -one, zer]),
                           np.hstack([self.F1, -one, -one, zer, zer]), np.hstack([self.Fr(-np.log(self.r2)), zer, zer, -one, -self.Lam * one])])
            b = np.r_[np.zeros(2 * nt), -t1, np.zeros(nt)]
            obj = np.r_[np.zeros(nN), tau * (d - k), x, tau * k, tau * x]
            bnds = [(0, None)] * nN + [(0, None), (None, None), (0, None), (None, 0)]
        else:
            J = len(groups); nv = nN + 2 + 2 * J + (1 if J == 2 else 0)
            rows = [np.hstack([self.F0, -one, zer] + [zer] * (2 * J) + ([zer] if J == 2 else [])),
                    np.hstack([self.F1, -one, -one] + [zer] * (2 * J) + ([zer] if J == 2 else []))]
            b = [np.zeros(nt), -t1]
            for j, (n, u1, u2) in enumerate(groups):
                for u in sorted({u1, u2}):
                    blk = [zer] * (2 * J); blk[2 * j] = -one; blk[2 * j + 1] = -u * one
                    rows.append(np.hstack([self.Fr(u), zer, zer] + blk + ([zer] if J == 2 else []))); b.append(np.zeros(nt))
            A = np.vstack(rows); b = np.concatenate(b)
            obj = np.zeros(nv); obj[nN] = tau * (d - k); obj[nN + 1] = x
            for j, (n, u1, u2) in enumerate(groups): obj[nN + 2 + 2 * j] = tau * n
            if J == 1: obj[nN + 3] = tau * x
            else:
                (n1, a1, a2), (n2, b1, b2) = groups
                lo = max(n1 * a1, x - n2 * b2); hi = min(n1 * a2, x - n2 * b1)
                if lo > hi + 1e-12: return None          # inconsistent groups (no configuration)
                obj[nN + 5] = tau * x; obj[nN + 6] = tau  # w1b x + T
                extra = []
                for X in (lo, hi):                        # (w1a - w1b) X - T <= 0
                    r = np.zeros(nv); r[nN + 3] = X; r[nN + 5] = -X; r[nN + 6] = -1; extra.append(r)
                A = np.vstack([A] + [e[None] for e in extra]); b = np.r_[b, 0.0, 0.0]
            bnds = [(0, None)] * nN + [(0, None), (None, None)] + [(None, None)] * (2 * J) + ([(None, None)] if J == 2 else [])
        r = linprog(obj, A_ub=A, b_ub=b, bounds=bnds, method='highs')
        return r.fun if r.status == 0 else None
def depth_groups(depths, splits, pad=0.002):
    """depths: array (npts, k) of root depths; returns dict split -> groups (sorted: deepest first)."""
    D = np.sort(depths, axis=1)[:, ::-1]             # deepest first
    k = D.shape[1]; out = {}
    for sp in splits:
        gr = []; i = 0
        for n in sp:
            blk = D[:, i:i + n]; gr.append((n, max(float(blk.min()) - pad, 0.0), float(blk.max()) + pad)); i += n
        out[sp] = gr
    return out
