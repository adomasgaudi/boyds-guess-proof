# K4-PICK (AI-only, FLOAT, NOT rigorous). The COUPLED relaxation of the m = k = 4 condition (two-sided Pick problem).
# For given common Schur parameters g = (gamma_1, gamma_2, gamma_3) and x:
#   c_in = degree-4 Blaschke product with parameters (e^-x, g, sig)  -> inside roots a_i(g) EXACTLY, I_1..I_4 exactly;
#   outer side: tilted certificate (Lemma T of f9_TILT.md) with the inside sum taken at the exact roots:
#     sig O_4 + mu.O_low <= lam x + (L0/d) (a (d - 4) + sum_i W(a_i)),   O_low = -I_low(g)  (agreement to order 3)
#   so  sig S_4 <= sig I_4(g) + min_{W, mu} [ lam x + (L0/d)(a(d-4) + sum_i W(a_i)) + mu.I_low(g) ].
# V(g) := that bound / 4.  V(0) is the pull-back point (inside roots = 4th roots of -sig e^-x).
# PB "in the relaxation" <=> max_g V(g) = V(0).  Constraints (C0) W <= a on |z|=1, (C1T) on |z| = R1; the
# (kap_n - 1)(beta_n cos)^+ term for n < 4 is bounded by (kap_n - 1)|mu_n||cos| (valid, tiny loss).
import sys, time, itertools, numpy as np
sys.path.insert(0, '../f_code')
from flp import L0, radii, kappa, logPhi
from confine_explore import blaschke
from scipy.optimize import linprog, minimize
L = float(L0)
def keys_for(m, N=80, mult=40):
    ks = set(range(1, N + 1))
    for n in range(1, m + 1): ks |= {n * j for j in range(1, mult + 1)}
    return sorted(ks)
def logPhi_pts(q, z):
    from flp import angles
    return sum(np.log(np.abs(z - np.exp(1j * a))) for a in angles(q))
class Coupled:
    def __init__(self, d, x, sig, k=4, nt=2404):
        self.d, self.x, self.sig, self.k = d, x, sig, k
        self.keys = keys_for(k); nN = len(self.keys); self.nN = nN
        R1, r2, Lam = radii(d); kap = [float(kappa(n, d)) for n in range(1, k + 1)]
        TH = (np.arange(nt) + 0.5) * np.pi / nt
        F0 = np.maximum(np.array([logPhi(q, 1.0, TH) for q in self.keys]).T, -60.0)
        F1 = np.array([logPhi(q, float(R1), TH) for q in self.keys]).T
        one = np.ones((nt, 1)); zer = np.zeros((nt, 1))
        # variables: c_q (nN) >= 0, a >= 0, lam free, mp_1..mp_{k-1} >= 0, mm_1..mm_{k-1} >= 0
        cp = []; cm = []
        for n in range(1, k):
            cs = np.cos(n * TH); e = 2 * n * (kap[n - 1] - 1) * np.abs(cs)
            cp.append((2 * n * cs + e)[:, None]); cm.append((-2 * n * cs + e)[:, None])
        Z = np.zeros((nt, k - 1))
        self.A = np.vstack([np.hstack([F0, -one, zer, Z, Z]), np.hstack([F1, -one, -one, np.hstack(cp), np.hstack(cm)])])
        c4 = sig * np.cos(k * TH); t4 = 2 * k * (kap[k - 1] * np.maximum(c4, 0) + np.minimum(c4, 0))
        self.b = np.r_[np.zeros(nt), -t4]
        self.bnds = [(0, None)] * nN + [(0, None), (None, None)] + [(0, None)] * (2 * (k - 1))
    def roots_I(self, g):
        p, q = blaschke([np.exp(-self.x)] + list(g), self.sig); a = np.roots(p[::-1])
        I = [float(np.real(np.sum(a ** n - a ** (-n)))) for n in range(1, self.k + 1)]
        return a, I
    def V(self, g, ret=False):
        k, d = self.k, self.d; a, I = self.roots_I(g)
        if np.max(np.abs(a)) >= 1: return None
        Win = np.array([np.sum(logPhi_pts(q, a)) for q in self.keys])
        s = L / d
        obj = np.r_[s * Win, s * (d - k), self.x, np.array(I[:k - 1]), -np.array(I[:k - 1])]
        # bracket a(d-k) + sum_i W(a_i) >= 0 is imposed, so that tau*max(0, bracket) = tau*bracket and tau = L0/d is the worst tau
        row = np.r_[-Win, -(d - k), 0.0, np.zeros(2 * (k - 1))][None, :]
        r = linprog(obj, A_ub=np.vstack([self.A, row]), b_ub=np.r_[self.b, 0.0], bounds=self.bnds, method='highs')
        if r.status != 0: return -np.inf if r.status == 3 else None
        val = (self.sig * I[k - 1] + r.fun) / k
        if ret:
            xs = r.x; nN = self.nN
            inner = xs[nN] * (d - k) + Win @ xs[:nN]
            return val, dict(I=I, roots=a, mu=xs[nN + 2:nN + 2 + k - 1] - xs[nN + 2 + k - 1:], bracket=inner, Ipart=self.sig * I[k - 1] / k)
        return val
def axes(d, xf, sig, gs=(0.05, 0.1, 0.2), nt=1200):
    """V along each coordinate axis and a few diagonals; one line per point (fast mode)."""
    x = xf * L * (1 - 4 / d); t = time.time(); C = Coupled(d, x, sig, nt=nt)
    v0 = C.V([0.0, 0.0, 0.0]); print('d %d x %.4f sig %+d nt %d | V(0) %.5f' % (d, x, sig, nt, v0), flush=True)
    pts = []
    for j in range(3):
        for g in gs:
            for s in (1, -1):
                e = [0.0, 0.0, 0.0]; e[j] = s * g; pts.append(e)
    for s in itertools.product((1, -1), repeat=3): pts.append([0.1 * v for v in s])
    for p in pts:
        v = C.V(p); print('  g %s  V %s  V-V(0) %s' % (p, 'None' if v is None else '%.5f' % v, 'None' if v is None else '%+.5f' % (v - v0)), flush=True)
    print('  [%.0fs]' % (time.time() - t), flush=True)
def rand(d, xf, sig, G, N, nt=1200, seed=0):
    """N random g in [-G, G]^3 plus N/4 tiny ones in [-G/5, G/5]^3; reports the largest V - V(0) and local NM refinement."""
    x = xf * L * (1 - 4 / d); t = time.time(); C = Coupled(d, x, sig, nt=nt); rng = np.random.default_rng(seed)
    v0 = C.V([0.0, 0.0, 0.0]); res = []; ninf = 0
    pts = [rng.uniform(-G, G, 3) for _ in range(N)] + [rng.uniform(-G / 5, G / 5, 3) for _ in range(N // 4)]
    for p in pts:
        v = C.V(list(p))
        if v is None or not np.isfinite(v): ninf += 1; continue
        res.append((v - v0, tuple(np.round(p, 4))))
    res.sort(reverse=True)
    print('d %d x %.4f sig %+d G %.3f | V(0) %.5f | %d finite, %d infeasible | top: %s [%.0fs]' % (d, x, sig, G, v0, len(res), ninf,
          [(round(a, 5), b) for a, b in res[:4]], time.time() - t), flush=True)
    if res:
        def f(gg):
            v = C.V(list(gg)); return 9.0 if (v is None or not np.isfinite(v)) else -(v - v0)
        g = np.array(res[0][1]); r = minimize(f, g, method='Nelder-Mead',
                                          options={'maxfev': 60, 'initial_simplex': np.vstack([g, g + 0.01 * np.eye(3)])})
        print('  NM from best: max V - V(0) = %+.5f at %s [%.0fs]' % (-r.fun, np.round(r.x, 4), time.time() - t), flush=True)
if __name__ == "__main__" and sys.argv[1] == 'rand':
    rand(int(sys.argv[2]), float(sys.argv[3]), int(sys.argv[4]), float(sys.argv[5]), int(sys.argv[6])); sys.exit()
if __name__ == "__main__" and sys.argv[1] == 'axes':
    axes(int(sys.argv[2]), float(sys.argv[3]), int(sys.argv[4])); sys.exit()
if __name__ == "__main__":
    d = int(sys.argv[1]); xf = float(sys.argv[2]); G = float(sys.argv[3]) if len(sys.argv) > 3 else 0.2
    x = xf * L * (1 - 4 / d)
    for sig in (1, -1):
        t = time.time(); C = Coupled(d, x, sig)
        v0, info = C.V([0.0, 0.0, 0.0], ret=True)
        print('d %d x %.4f sig %+d | V(0) %.5f (2sinh x %.5f, bracket %.3f)  [setup %.0fs]' % (d, x, sig, v0, 2 * np.sinh(x), info['bracket'], time.time() - t), flush=True)
        best = (v0, (0, 0, 0)); grid = np.linspace(-G, G, 5)
        vals = []
        for g in itertools.product(grid, grid, grid):
            v = C.V(list(g))
            if v is None: continue
            vals.append((v, g))
            if v > best[0]: best = (v, g)
        vals.sort(reverse=True)
        print('  grid %s: top 5 %s' % (np.round(grid, 3), [(round(v, 5), tuple(np.round(g, 3))) for v, g in vals[:5]]), flush=True)
        # local maximisation from the best few points
        for v, g in vals[:3]:
            r = minimize(lambda gg: -(C.V(list(gg)) or -9), np.array(g, float), method='Nelder-Mead',
                         options={'xatol': 1e-3, 'fatol': 1e-6, 'maxfev': 120, 'initial_simplex': np.vstack([g, np.array(g) + 0.05 * np.eye(3)])})
            if -r.fun > best[0]: best = (-r.fun, tuple(r.x))
        v, info = C.V(list(best[1]), ret=True)
        print('  max V %.5f at g %s; I %s; |roots| %s; mu %s; bracket %.3f  [%.0fs]' % (v, np.round(best[1], 4), np.round(info['I'], 4),
              np.round(np.sort(np.abs(info['roots'])), 4), np.round(info['mu'], 4), info['bracket'], time.time() - t), flush=True)
