# k4OPUC (float, NOT rigorous).  Measure (dual) form of the certificate LP for sig*O_m, with optional couplings:
#  - inside roots: 'relaxed' (as in flp: swept to |z|=1 and |z|=r2) or 'exact' (the k zeros of the degree-k Blaschke
#    product c_in with Schur parameters e^-x, g1..g_{k-1}, sig  -- valid when m = k);
#  - low frequencies: O_n = -I_n(c_in) for n < m  (common Verblunsky parameters);
#  - high frequencies: O_n = S_n - I_n(c_in) with S_n an INTEGER, for m < n <= K (u = c_in/c_out = eps P/P* in Z[[z]]).
# Outer roots at the top x = L0(1-k/d) all lie on |z| = e^tau, tau = L0/d; below the top they are swept to |z|=1, e^tau.
import numpy as np, itertools, sys, time
from math import gcd
from scipy.optimize import linprog
L0 = 0.4218070
_PA = {}
def angles(n):
    if n not in _PA: _PA[n] = np.array([2*np.pi*a/n for a in range(1, n+1) if gcd(a, n) == 1])
    return _PA[n]
def logPhi(n, r, th):
    out = np.zeros(np.shape(th), dtype=float) if np.ndim(th) else 0.0
    for a in angles(n): out = out + 0.5*np.log(r*r - 2*r*np.cos(th - a) + 1)
    return out
def logPhi_c(n, z):
    return float(np.sum(np.log(np.abs(z - np.exp(1j*angles(n))))))
def keyset(n, N=80, mult=60):
    return sorted(set(range(1, N+1)) | {n*j for j in range(1, mult+1)})
def blaschke(gam, s):
    p = np.array([float(s)]); q = np.array([1.0])
    for g in reversed(gam):
        zp = np.r_[0.0, p]; qq = np.r_[q, np.zeros(len(zp) - len(q))]
        p, q = g*qq + zp, qq + g*zp
    return p, q
def cin_data(x, gs, s, K):
    """inside roots and I_1..I_K of the degree-k Blaschke product with parameters e^-x, gs, s."""
    p, q = blaschke([np.exp(-x)] + list(gs), s)
    roots = np.roots(p[::-1])
    I = [float(np.sum(roots**n - roots**(-n)).real) for n in range(1, K+1)]
    return roots, I
class Prob:
    def __init__(self, k, d, xf=1.0, m=None, sig=-1, nt=1200, keys=None, inside='relaxed', gs=None, K=None):
        self.k, self.d, self.sig = k, d, sig; self.m = m or k
        self.tau = L0/d; self.xtop = L0*(1 - k/d); self.x = xf*self.xtop
        self.N = d - k
        self.TH = (np.arange(nt) + 0.5)*np.pi/nt
        self.keys = keys or keyset(self.m)
        R = np.exp(self.tau); r2 = np.exp(-L0)
        self.F0 = np.maximum(np.array([logPhi(q, 1.0, self.TH) for q in self.keys]), -60.0)   # (nkeys, nt)
        self.F1 = np.array([logPhi(q, R, self.TH) for q in self.keys])
        self.F2 = np.array([logPhi(q, r2, self.TH) for q in self.keys])
        self.Lam = L0
        if inside == 'radius':      # inside roots on the single circle |z| = e^{-x/k}, angles free (radial info only)
            self.F2 = np.array([logPhi(q, np.exp(-self.x/k), self.TH) for q in self.keys])
        self.inside = inside; self.gs = gs; self.K = K or self.m
        if inside == 'exact':
            self.roots, self.I = cin_data(self.x, gs, sig, max(self.K, self.m))
            self.inc = np.array([sum(logPhi_c(q, a) for a in self.roots) for q in self.keys])
    def h(self, n):  # O_n contribution per unit mass on the outer circle
        return 2*np.sinh(n*self.tau)*np.cos(n*self.TH)
    def solve(self, eq=None, ret=False):
        """max sig*O_m.  eq: dict n -> value of O_n (equality constraints)."""
        nt = len(self.TH); nk = len(self.keys)
        rel = self.inside == 'relaxed'; rad = self.inside == 'radius'
        nv = 2*nt + (2*nt if rel else 0) + (nt if rad else 0)
        c = np.zeros(nv); c[nt:2*nt] = -self.sig*self.h(self.m)
        # key constraints: -(F0 mu0 + F1 mu1 [+ F0 nu0 + F2 nu2]) <= [inc]
        A = [np.hstack([-self.F0, -self.F1] + ([-self.F0, -self.F2] if rel else []) + ([-self.F2] if rad else []))]
        b = [self.inc.copy() if self.inside == 'exact' else np.zeros(nk)]
        if rad:
            Aeq_r = np.zeros(nv); Aeq_r[2*nt:] = 1
        Aeq = []; beq = []
        if rad: Aeq.append(Aeq_r); beq.append(self.k)
        row = np.zeros(nv); row[nt:2*nt] = 1; Aeq.append(row); beq.append(self.x/self.tau)          # outer mass on R
        row = np.zeros(nv); row[:2*nt] = 1; A.append(row[None]); b.append([self.N])               # outer count
        if rel:
            row = np.zeros(nv); row[2*nt:] = 1; A.append(row[None]); b.append([self.k])
            row = np.zeros(nv); row[3*nt:] = -self.Lam; A.append(row[None]); b.append([-self.x])   # Lam |nu2| >= x
        for n, v in (eq or {}).items():
            row = np.zeros(nv); row[nt:2*nt] = self.h(n); Aeq.append(row); beq.append(v)
        res = linprog(c, A_ub=np.vstack(A), b_ub=np.concatenate([np.atleast_1d(t) for t in b]),
                      A_eq=np.array(Aeq), b_eq=np.array(beq), bounds=(0, None), method='highs')
        if res.status != 0: return (None, None) if ret else None
        val = -res.fun
        if ret:
            mu1 = res.x[nt:2*nt]
            return val, mu1
        return val
    def On(self, mu1, n): return float(mu1 @ self.h(n))
def g_of(P, val):
    """g_m = (sig I_m + max sig O_m)/m.  For relaxed inside: sig I_m <= 2 m sinh x (zero remainder);
    for exact: sig I_m from c_in."""
    if P.inside == 'exact': return (P.sig*P.I[P.m - 1] + val)/P.m
    return (2*P.m*np.sinh(P.x) + val)/P.m
