# k4OPUC finite box version (float, NOT rigorous).  m = k = 4.
# For a box Bx of (g1, g2, g3) at fixed x: annulus [u1, u2] for the inside-root depths over the box (Lemma A, here by
# sampling), and ONE primal LP = Lemma T (tilt beta_1..beta_3) + Lemma B (inside roots on two circles), with the
# extra variable t >= sig I_4(g) + sum beta_n I_n(g) at sample points g of the box.  Box bound = (t + Cert)/4.
# Primal (dual of k4OPUC_lp measure LP):  min A x/tau + Bn N + C k + D x + t   over c_q >= 0, Bn >= 0, A, C, D, beta free
#   mu0(th): W(e^{i th}) - Bn <= 0
#   mu1(th): sig h_4 + sum beta_n h_n + W(e^{tau} e^{i th}) - A - Bn <= 0        (h_n = 2 sinh(n tau) cos(n th))
#   nu(th) at depth u in {u1, u2}: W(e^{-u} e^{i th}) - C - D u <= 0
#   t >= sig I_4(g_s) + sum beta_n I_n(g_s)   for every sample g_s
import os; os.environ.setdefault('OMP_NUM_THREADS', '1')
import sys; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np, itertools, time, warnings; warnings.filterwarnings('ignore')
from scipy.optimize import linprog
from k4OPUC_lp import logPhi, keyset, cin_data, L0
BMAX = float(os.environ.get('K4OPUC_BMAX', '60'))  # 0 = no tilt (annulus only)
class BoxLP:
    def __init__(self, d, sig=-1, xf=1.0, nt=400, k=4):
        self.d, self.sig, self.k = d, sig, k
        self.tau = L0/d; self.x = xf*L0*(1 - k/d); self.N = d - k
        self.TH = (np.arange(nt) + 0.5)*np.pi/nt; self.keys = keyset(4)
        self.F0 = np.maximum(np.array([logPhi(q, 1.0, self.TH) for q in self.keys]).T, -60.0)  # (nt, nk)
        self.F1 = np.array([logPhi(q, np.exp(self.tau), self.TH) for q in self.keys]).T
        self.h = {n: 2*np.sinh(n*self.tau)*np.cos(n*self.TH) for n in range(1, 5)}
        self._Fu = {}
        # optional extra integer keys (ascending coefficient lists), e.g. the KEYS agent's R(z^4) pool
        kf = os.environ.get('K4OPUC_KEYS'); self.extra = []
        for f in (kf.split(',') if kf else []):
            import json; self.extra += json.load(open(f))['keys']
        if self.extra:
            self.F0 = np.hstack([self.F0, self._ext(1.0)]); self.F1 = np.hstack([self.F1, self._ext(np.exp(self.tau))])
            self.keys = list(self.keys) + ['x%d' % i for i in range(len(self.extra))]
    def _ext(self, r):
        z = r*np.exp(1j*self.TH)
        return np.maximum(np.array([np.log(np.maximum(np.abs(np.polynomial.polynomial.polyval(z, np.array(c, float))), 1e-300))
                                    for c in self.extra]).T, -60.0)
    def Fu(self, u):
        u = round(u, 6)
        if u not in self._Fu:
            F = np.array([logPhi(q, np.exp(-u), self.TH) for q in self.keys if not isinstance(q, str)]).T
            self._Fu[u] = np.hstack([F, self._ext(np.exp(-u))]) if self.extra else F
        return self._Fu[u]
    def samples(self, lo, hi, ns=60, rng=None):
        rng = rng or np.random.default_rng(0)
        pts = [np.array(c) for c in itertools.product(*zip(lo, hi))]
        pts += [0.5*(np.array(lo) + np.array(hi))]
        pts += list(rng.uniform(lo, hi, (ns, 3)))
        return pts
    def maxbox(self, f, lo, hi, ngrid=4, nrand=150):
        from scipy.optimize import minimize
        axes = [np.linspace(l, h, ngrid) for l, h in zip(lo, hi)]
        pts = [np.array(p) for p in itertools.product(*axes)] + list(np.random.default_rng(1).uniform(lo, hi, (nrand, 3)))
        vals = [f(p) for p in pts]; order = np.argsort(vals)[::-1][:3]
        best, arg = vals[order[0]], pts[order[0]]
        for i in order:
            r = minimize(lambda g: -f(g), pts[i], bounds=list(zip(lo, hi)), method='L-BFGS-B')
            if -r.fun > best: best, arg = -r.fun, r.x
        return best, arg
    def box(self, lo, hi, ns=60, pad=0.002, iters=8):
        """cutting-plane loop: LP on samples, then float sup over the box of the tilted inside term and of the root
        depths; add the maximisers and re-solve until the sampled and the optimised sups agree (float only)."""
        sig = self.sig; x = self.x
        pts = self.samples(lo, hi, ns)
        depth = lambda g: -np.log(np.abs(cin_data(x, g, sig, 4)[0]))
        dmin, gmin = self.maxbox(lambda g: -depth(g).min(), lo, hi); dmax, gmax = self.maxbox(lambda g: depth(g).max(), lo, hi)
        u1 = max(1e-4, -dmin - pad); u2 = dmax + pad
        for it_ in range(iters):
            v, uu, beta, cert = self._box(pts, u1, u2)
            if v is None: return None, (u1, u2), None
            f = lambda g: float(sig*cin_data(x, g, sig, 4)[1][3] + np.dot(beta, cin_data(x, g, sig, 4)[1][:3]))
            smax, arg = self.maxbox(f, lo, hi)
            vt = (smax + cert)/4
            if vt <= v + 1e-6: return vt, (u1, u2), beta
            pts.append(arg)
        return vt, (u1, u2), beta
    def _box(self, pts, u1, u2):
        sig = self.sig; x = self.x
        Is = [cin_data(x, g, sig, 4)[1] for g in pts]
        if u2 - u1 < 1e-4: u2 = u1 + 1e-4
        nt = len(self.TH); nk = len(self.keys); ns_ = len(pts)
        # variables: c (nk), Bn, A, C, D, beta1..3, t
        iB, iA, iC, iD, ib, it = nk, nk+1, nk+2, nk+3, nk+4, nk+7
        nv = nk + 8
        rows = []; rhs = []
        Z = lambda: np.zeros((nt, nv))
        M = Z(); M[:, :nk] = self.F0; M[:, iB] = -1; rows.append(M); rhs.append(np.zeros(nt))
        M = Z(); M[:, :nk] = self.F1; M[:, iA] = -1; M[:, iB] = -1
        for j in range(3): M[:, ib+j] = self.h[j+1]
        rows.append(M); rhs.append(-sig*self.h[4])
        for u in (u1, u2):
            M = Z(); M[:, :nk] = self.Fu(u); M[:, iC] = -1; M[:, iD] = -u; rows.append(M); rhs.append(np.zeros(nt))
        M = np.zeros((ns_, nv)); M[:, it] = -1
        Iarr = np.array(Is)
        for j in range(3): M[:, ib+j] = Iarr[:, j]
        rows.append(M); rhs.append(-sig*Iarr[:, 3])
        obj = np.zeros(nv); obj[iA] = x/self.tau; obj[iB] = self.N; obj[iC] = self.k; obj[iD] = x; obj[it] = 1
        bnds = [(0, None)]*nk + [(0, None), (None, None), (None, None), (None, None)] + [(-BMAX, BMAX)]*3 + [(None, None)]
        res = linprog(obj, A_ub=np.vstack(rows), b_ub=np.concatenate(rhs), bounds=bnds, method='highs')
        if res.status != 0: return None, (u1, u2), None, None
        self._last_c = res.x[:nk]
        return res.fun/4, (u1, u2), res.x[ib:ib+3], res.fun - res.x[it]
