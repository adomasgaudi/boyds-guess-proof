# Fork 9 (AI-only, FLOAT, NOT rigorous): tilted certificates.  See f9_TILT.md.
# sig S_m = [sig I_m + sum_{n<m} mu_n I_n] + [sig O_m + sum_{n<m} mu_n O_n]   (I_n + O_n = 0 for n < m)
#        <= sup_box [F_sig + sum mu_n I_n] + cert(beta),  beta = (mu_1..mu_{m-1}, sig).
# cert(beta): LP of the tilted certificate lemma (f9_TILT.md, Lemma T):
#  (C0) W <= min(a, w0) on |z|=1;  (C1) sum_n 2n [b_n cos(n th) + (kap_n - 1)(b_n cos(n th))^+] + W(R1 e^{ith}) <= a + lam;
#  (C2) W(r2 e^{ith}) <= w0 + w1 Lam      =>  sum_n b_n O_n <= lam x + (L0/d) max(0, a(d-k) + k w0 + w1 x).
# Confinement variant (inside roots in e^-u2 <= |z| <= e^-u1): (C0) W <= a only; (C2') W(e^{-u} e^{ith}) <= w0 + w1 u, u = u1, u2.
import sys, time, itertools, numpy as np
sys.path.insert(0, '../f_code')
from flp import L0, LB, radii, kappa, logPhi
from scipy.optimize import linprog, minimize
from schurf import Im_range, schur_params
from confine_explore import blaschke
L = float(L0)
class CertLP:
    def __init__(self, m, k, d, x0, conf=None, nt=None, N=80, mult=40):
        self.m, self.k, self.d, self.x0 = m, k, d, x0
        nt = nt or max(2400, 601 * m); self.nt = nt
        keys = set(range(1, N + 1))
        for n in range(1, m + 1): keys |= {n * j for j in range(1, mult + 1)}
        self.keys = sorted(keys)
        R1, r2, Lam = radii(d); self.kap = [float(kappa(n, d)) for n in range(1, m + 1)]
        TH = (np.arange(nt) + 0.5) * np.pi / nt; self.TH = TH
        F0 = np.maximum(np.array([logPhi(q, 1.0, TH) for q in self.keys]).T, -60.0)
        F1 = np.array([logPhi(q, float(R1), TH) for q in self.keys]).T
        nN = len(self.keys); one = np.ones((nt, 1)); zer = np.zeros((nt, 1)); s = 1.0 / d
        if conf is None:
            F2 = np.array([logPhi(q, float(r2), TH) for q in self.keys]).T
            self.A = np.vstack([np.hstack([F0, -one, zer, zer, zer]), np.hstack([F0, zer, zer, -one, zer]),
                                np.hstack([F1, -one, -one, zer, zer]), np.hstack([F2, zer, zer, -one, -float(Lam) * one])])
            self.c1 = slice(2 * nt, 3 * nt); self.bnds = [(0, None)] * nN + [(0, None), (None, None), (0, None), (None, 0)]
        else:
            u1, u2 = conf
            Fa = np.array([logPhi(q, np.exp(-u1), TH) for q in self.keys]).T; Fb = np.array([logPhi(q, np.exp(-u2), TH) for q in self.keys]).T
            self.A = np.vstack([np.hstack([F0, -one, zer, zer, zer]), np.hstack([F1, -one, -one, zer, zer]),
                                np.hstack([Fa, zer, zer, -one, -u1 * one]), np.hstack([Fb, zer, zer, -one, -u2 * one])])
            self.c1 = slice(nt, 2 * nt); self.bnds = [(0, None)] * nN + [(0, None), (None, None), (None, None), (None, None)]
        self.obj = np.r_[np.zeros(nN), L * (1 - k * s), x0, L * s * k, L * s * x0]
        self.cos = [np.cos(n * TH) for n in range(1, m + 1)]
    def __call__(self, beta):
        t1 = np.zeros(self.nt)
        for n in range(1, self.m + 1):
            v = beta[n - 1] * self.cos[n - 1]; t1 += 2 * n * (v + (self.kap[n - 1] - 1) * np.maximum(v, 0))
        b = np.zeros(self.A.shape[0]); b[self.c1] = -t1
        r = linprog(self.obj, A_ub=self.A, b_ub=b, bounds=self.bnds, method='highs')
        return r.fun if r.status == 0 else np.inf
def supbox(m, sig, x, Bp, Bm, mu, ng=None):
    """float sup over the box -Bp_n <= I_n <= Bm_n (n<m) of F_sig(x; I) + sum mu_n I_n"""
    if m == 1: return 2 * np.sinh(x)
    def val(I):
        r = Im_range(list(I), x)
        if r is None: return None
        return (r[1] if sig > 0 else -r[0]) + float(np.dot(mu, I))
    ng = ng or (7 if m <= 3 else (5 if m == 4 else 4))
    cand = []
    for pt in itertools.product(*[np.linspace(-Bp[n], Bm[n], ng) for n in range(m - 1)]):
        v = val(pt)
        if v is not None: cand.append((v, pt))
    cand.sort(reverse=True); best = cand[0][0]
    bnds = [(-Bp[n], Bm[n]) for n in range(m - 1)]
    for v0, pt in cand[:3]:
        r = minimize(lambda I: -(val(I) if val(I) is not None else -1e3), pt, bounds=bnds, method='L-BFGS-B')
        best = max(best, -r.fun)
    return best
def confinement(k, x, Bp, Bm, nsamp=3000, rng=np.random.default_rng(0)):
    """float estimate of the annulus containing the k inside roots when m = k: I_n in box (n<k) -> gammas -> degree-k
    Blaschke product with gamma_k = +-1.  Returns (u1, u2) with e^-u2 <= |root| <= e^-u1."""
    lo, hi = 9.0, 0.0
    pts = list(itertools.product(*[(-Bp[n], 0.0, Bm[n]) for n in range(k - 1)]))
    pts += [tuple(rng.uniform(-Bp[n], Bm[n]) for n in range(k - 1)) for _ in range(nsamp)]
    for I in pts:
        gs = schur_params(list(I), x)
        if gs is None or any(abs(g) >= 1 for g in gs[1:]): continue
        for s in (1, -1):
            p, q = blaschke(gs, s); r = abs(np.roots(p[::-1])); lo = min(lo, r.min()); hi = max(hi, r.max())
    return max(-np.log(hi) - 0.005, 1e-4), min(-np.log(lo) + 0.005, x)
def run(k, d, xfacs=(1.0, 0.97, 0.93), out=print):
    s = 1.0 / d; top = L * (1 - k * s)
    res = {}
    for xf in xfacs:
        x = xf * top; t0 = time.time()
        base = {}
        for n in range(1, k + 1):
            lp = CertLP(n, k, d, x)
            for sig in (1, -1):
                beta = [0.0] * (n - 1) + [float(sig)]; base[(n, sig)] = lp(beta)
        for m in range(2, k + 1):
            Bp = [base[(n, 1)] for n in range(1, m)]; Bm = [base[(n, -1)] for n in range(1, m)]
            lp = CertLP(m, k, d, x)
            conf = confinement(k, x, Bp, Bm) if m == k else None
            lpc = CertLP(m, k, d, x, conf=conf) if conf else None
            for sig in (1, -1):
                G = lambda mu, lpx: supbox(m, sig, x, Bp, Bm, np.array(mu)) + lpx(list(mu) + [float(sig)])
                g0 = G([0.0] * (m - 1), lp)
                r = minimize(lambda mu: G(mu, lp), np.zeros(m - 1), method='Nelder-Mead', options={'xatol': 1e-3, 'fatol': 1e-5, 'maxfev': 15 * m, 'initial_simplex': np.vstack([np.zeros(m - 1), 0.3 * np.eye(m - 1)])})
                gt = r.fun; mu = r.x
                gc = gtc = None
                if lpc:
                    gc = G([0.0] * (m - 1), lpc)
                    rc = minimize(lambda mu: G(mu, lpc), mu, method='Nelder-Mead', options={'xatol': 1e-3, 'fatol': 1e-5, 'maxfev': 15 * m, 'initial_simplex': np.vstack([mu, mu + 0.3 * np.eye(m - 1)])})
                    gtc = rc.fun
                res[(xf, m, sig)] = (g0 / m, gt / m, None if gc is None else gc / m, None if gtc is None else gtc / m, mu, conf)
                out('k %d d %d x=%.2f top m %d sig %+d | g_m base %.4f  tilt %.4f (mu %s)%s  [%.0fs]' % (k, d, xf, m, sig, g0 / m, gt / m, np.round(mu, 3),
                    '' if gc is None else ' | confine u in [%.3f,%.3f]: base %.4f tilt %.4f' % (conf[0], conf[1], gc / m, gtc / m), time.time() - t0))
    return res
if __name__ == "__main__":
    k = int(sys.argv[1]); d = int(sys.argv[2]); xf = tuple(float(v) for v in sys.argv[3:]) or (1.0, 0.97, 0.93)
    run(k, d, xf, out=lambda *a: print(*a, flush=True))
