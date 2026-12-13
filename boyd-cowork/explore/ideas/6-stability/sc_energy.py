# sc_energy.py  (idea area 6, FLOAT ONLY).  Schur-Cohn determinant input, with the inner roots treated EXACTLY.
#
# Inequality (valid for every non-reciprocal irreducible unit P, monic, real coefficients) [S]:
#   0 <= log|det SC(P)| = log|Res(P,P*)| = sum_{ordered pairs (i,j) of roots} log|1 - a_i a_j|
#      = E_oo(outer) + E_io(inner, outer) + E_ii(inner),
#   E_ii = sum_{b,b' inner} log|1 - b b'| = -sum_{n>=1} |I_n|^2/n <= 0     (I_n = sum_b b^n; series converges, |b|<1;
#          conj-closedness gives sum_{b'} (b b')^n over b' = sum (b conj(b'))^n, hence |I_n|^2),
#   E_io = 2 sum_{b inner} sum_{a outer} log|1 - b a|          (LINEAR in the outer root measure for fixed inner roots),
#   E_oo <= b0 N^2 + sum_k b_k p_k^2  for every majorant T = b0 + sum b_k cos(k th) >= hres, b_k <= 0 (fp_energy.py lemma),
#   outer roots on |z| = R = e^tau (x = top: all outer roots at the house), p_k = sum_outer cos(k th_j).
# fp_energy.py used the UNPROVED allowance E_io + E_ii <= k^2 log 2 + 2 k N tau.  Here E_ii and E_io are exact for a
# given inner configuration b, and the adversary (the dual measure) also picks b.  Inner roots: conj-closed, |b| < 1,
# sum -log|b| = x0 (product of all roots is +-1).  The coupling of b with the LP's own inner measures is IGNORED
# (relaxation: larger feasible set, so the value found is an over-estimate of what the inequality certifies only if
# b-search is global; a local b-search UNDER-estimates sup_b V(b) -> the reported gain is an UPPER bound on the gain).
import sys, os, numpy as np, time
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, '..', '..', 'f345_code')); sys.path.insert(0, os.path.join(HERE, '..', '..', 'f_code'))
from flp import LB
from fp_energy import majorant
from fp_fw import build
from scipy.optimize import linprog, minimize

def inner_roots(v, npairs, nreal, signs, x0):
    """v -> conj-closed list of inner roots.  v = [w_1..w_m (radius weights), phi_1..phi_npairs]."""
    m = npairs + nreal
    w = np.exp(v[:m] - np.max(v[:m])); mult = np.r_[2 * np.ones(npairs), np.ones(nreal)]
    u = x0 * w / np.sum(w * mult)                       # sum over all k roots of -log|b| = x0
    phi = np.pi / (1 + np.exp(-v[m:m + npairs]))        # in (0, pi)
    b = []
    for j in range(npairs): r = np.exp(-u[j]); b += [r * np.exp(1j * phi[j]), r * np.exp(-1j * phi[j])]
    for j in range(nreal): b.append(signs[j] * np.exp(-u[npairs + j]))
    return np.array(b)
def Eii(b):
    return float(np.sum(np.log(np.abs(1 - np.outer(b, b)))))
def lio(b, th, R, tau):
    """coefficient vector: E_io = lio . mu1   (mu1 = tau * count measure on half-angles th, symmetric split)."""
    a = R * np.exp(1j * th)
    return (2.0 / tau) * np.sum(np.log(np.abs(1 - np.outer(b, a))), axis=0)

class Problem:
    def __init__(s, n, k, d, sig=-1, K=None, nt=400):
        s.n, s.k, s.d, s.sig = n, k, d, sig
        s.obj, s.A_ub, s.b_ub, s.A_eq, s.b_eq, s.th, s.x0 = build(n, k, d, sig, nt)
        s.nt = len(s.th); s.N = d - k; s.tau = s.x0 / s.N; s.R = np.exp(s.tau); s.K = K or 3 * d
        s.Ck = np.cos(np.outer(np.arange(1, s.K + 1), s.th)) / s.tau
        R = s.R; s.hfun = lambda t: 0.5 * np.log(4 * R ** 2 * np.sin(t / 2) ** 2 + (R * R - 1) ** 2)
        s.N2 = s.N * s.N
    def lp(s, Au, bu):
        r = linprog(s.obj, A_ub=np.array(Au), b_ub=np.array(bu), A_eq=np.array(s.A_eq), b_eq=np.array(s.b_eq),
                    bounds=[(0, None)] * (4 * s.nt), method='highs')
        return r
    def F(s, X, b):
        mu1 = X[2 * s.nt:3 * s.nt]; p = s.Ck @ mu1
        mj = majorant(s.hfun, s.K, p ** 2, s.N2)
        return mj[0] + Eii(b) + lio(b, s.th, s.R, s.tau) @ mu1, mj, p
    def value(s, b, iters=80, verbose=False):
        """max LP value subject to the Res(P,P*) constraint for inner roots b (cutting planes on a concave constraint)."""
        Au = list(s.A_ub); bu = list(s.b_ub); l = lio(b, s.th, s.R, s.tau); e = Eii(b); z = np.zeros(s.nt)
        X = None
        for it in range(iters):
            r = s.lp(Au, bu)
            if r.status != 0: return None, None
            X = r.x; val = -r.fun
            Fv, mj, p = s.F(X, b)
            if verbose: print('    it %2d value %.5f F %.3f' % (it, val, Fv), flush=True)
            if Fv >= -1e-4: return val, X
            _, b0, bk = mj
            # F(mu) = b0 N2 + sum bk p_k(mu)^2 + e + l.mu1  is concave in mu1; tangent at mu1(X) is an upper bound -> valid cut
            mu1 = X[2 * s.nt:3 * s.nt]
            grad = (2 * bk * p) @ s.Ck + l
            # F(X) + grad.(mu - mu1) >= 0   <=>   -grad.mu <= F(X) - grad.mu1
            Au.append(np.r_[z, z, -grad, z]); bu.append(Fv - grad @ mu1)
        return val, X
    def best_b(s, X, npairs, nreal, signs, starts=12, rng=None):
        """adversary: inner configuration maximising E_ii + E_io at the outer measure of X."""
        rng = rng or np.random.default_rng(0); mu1 = X[2 * s.nt:3 * s.nt]; best = (-1e9, None)
        m = npairs + nreal
        f = lambda v: -(Eii(b := inner_roots(v, npairs, nreal, signs, s.x0)) + lio(b, s.th, s.R, s.tau) @ mu1)
        for _ in range(starts):
            v0 = rng.normal(size=m + npairs)
            r = minimize(f, v0, method='Nelder-Mead', options={'maxiter': 3000, 'xatol': 1e-6, 'fatol': 1e-8})
            if -r.fun > best[0]: best = (-r.fun, r.x)
        return best[0], inner_roots(best[1], npairs, nreal, signs, s.x0)

def shapes(k):
    out = []
    for npairs in range(k // 2, -1, -1):
        nreal = k - 2 * npairs
        for npos in range(nreal + 1):
            out.append((npairs, nreal, [1] * npos + [-1] * (nreal - npos)))
    return out
if __name__ == "__main__":
    n, k, d = map(int, sys.argv[1:4]); sig = int(sys.argv[4]) if len(sys.argv) > 4 else -1
    rounds = int(sys.argv[5]) if len(sys.argv) > 5 else 4
    t0 = time.time(); P = Problem(n, k, d, sig)
    r = P.lp(P.A_ub, P.b_ub); v0 = -r.fun; X0 = r.x
    x0 = P.x0; base = 2 * np.sinh(x0)
    print('n %d k %d d %d sig %+d: x0 = top = %.5f, 2 sinh x0 = %.5f, LP value B = %.5f, zero-remainder budget %.5f' % (n, k, d, sig, x0, base, v0, base + v0 / n), flush=True)
    best = (-1, None, None)
    for (npairs, nreal, signs) in shapes(k):
        X = X0; vals = []
        for rd in range(rounds):
            g, b = P.best_b(X, npairs, nreal, signs)
            v, Xn = P.value(b)
            if v is None: break
            vals.append(v)
            print('  shape pairs %d reals %s  round %d: adversary E_ii+E_io at current mu = %.3f (E_ii %.3f, |b| %s)  -> value with energy %.5f   [%.0fs]'
                  % (npairs, signs, rd, g, Eii(b), np.round(np.sort(np.abs(b)), 3), v, time.time() - t0), flush=True)
            if v > best[0]: best = (v, b, (npairs, signs))
            X = Xn
    v = best[0]
    print('RESULT n %d k %d d %d sig %+d: B %.5f -> best adversarial value with Res(P,P*) %.5f ; gain in g = dB/n = %.5f ; zero-remainder budget %.5f -> %.5f'
          % (n, k, d, sig, v0, v, (v0 - v) / n, base + v0 / n, base + v / n), flush=True)
