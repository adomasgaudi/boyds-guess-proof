# W9 solver.  Periodic comb in the w-plane (period 2 pi, y > 0 = outside of the unit circle, z = e^{-iw}).
# Needles: w = x_k + i t, 0 <= t <= L_k (Dirichlet).  Real line: Dirichlet on a set A, Neumann on the rest.
# u = y - gamma + o(1).  gamma = log(2 cap J(E)).  R4:  gamma >= 0.
#   step 1 (all-Dirichlet problem): u_D = y - sum_k int G(w, x_k + it) sigma_k(t) dt,
#           G(w,w') = log|sin((w - conj w')/2) / sin((w - w')/2)|,  sigma_k(t) = odd g_k(t/L_k)/sqrt(1 - (t/L_k)^2) / L_k ... (see code)
#           gamma_D = sum_k int t sigma_k dt ; harmonic measure of needle k = int sigma_k dt
#   step 2: zeta(x) = x - 2 sum_k int sigma_k(t) A(x - x_k, t) dt  maps the base to the circle of the uniformised picture
#   step 3: gamma = gamma_D + 2 log cap(arcs on the circle)  (arcs = images of needles and of Dirichlet base pieces)
import numpy as np
def cheb(m):
    th = (np.arange(m) + 0.5)*np.pi/m
    return np.cos(th)
def logmat(m):
    """matrix of f -> int_{-1}^{1} log|t_i - t'| f(t')/sqrt(1-t'^2) dt' on Chebyshev nodes (f = polynomial of degree < m)."""
    t = cheb(m); th = np.arccos(t)
    M = np.full((m, m), -np.pi*np.log(2)/m)
    for k in range(1, m):
        Tk = np.cos(k*th)
        M += (2.0/m)*(-np.pi/k)*np.outer(Tk, Tk)
    return M
class Comb:
    def __init__(self, xs, Ls, m=24):
        o = np.argsort(np.mod(xs, 2*np.pi)); self.x = np.mod(np.asarray(xs, float), 2*np.pi)[o]; self.L = np.asarray(Ls, float)[o]
        self.n = len(self.x); self.m = m
        t = cheb(2*m)[:m]                       # positive Chebyshev nodes of the doubled needle [-L, L]; odd symmetry
        self.t = t; n = self.n
        N = n*m; A = np.zeros((N, N)); rhs = np.zeros(N)
        LM = logmat(2*m)
        # odd reduction: unknown f(t_j), j < m (t_j > 0); f(-t) = -f(t).  node index 2m-1-j is -t_j
        for a in range(n):
            wa = self.x[a] + 1j*self.L[a]*t
            for b in range(n):
                # sources on needle b at +-L_b t_j with strengths +-f_b(t_j) * (pi/(2m)) weights
                sp = self.x[b] + 1j*self.L[b]*t; sm = self.x[b] - 1j*self.L[b]*t
                if a == b:
                    # log|sin((w-w')/2)| = log|w-w'| + log|sin((w-w')/2)/(w-w')| ; scale: log|L(t-t')| = log L + log|t-t'|
                    D = wa[:, None] - sp[None, :]; Dm = wa[:, None] - sm[None, :]
                    with np.errstate(divide='ignore', invalid='ignore'):
                        Sp = np.where(np.abs(D) < 1e-14, np.log(0.5), np.log(np.abs(np.sin(D/2)/np.where(np.abs(D) < 1e-14, 1, D))))
                    Sm = np.log(np.abs(np.sin(Dm/2)/Dm))
                    w8 = np.pi/(2*m)
                    # kernel of  -log|sin| (source +) : contributes  -(LM_pp - LM_pm) - w8*(Sp - Sm) - (log L terms cancel by oddness)
                    Lpp = LM[:m, :m]; Lpm = LM[:m, ::-1][:, :m]      # column of node -t_j is index 2m-1-j
                    blk = -(Lpp - Lpm) - w8*(Sp - Sm)
                else:
                    w8 = np.pi/(2*m)
                    blk = -w8*(np.log(np.abs(np.sin((wa[:, None] - sp[None, :])/2))) - np.log(np.abs(np.sin((wa[:, None] - sm[None, :])/2))))
                A[a*m:(a+1)*m, b*m:(b+1)*m] = blk
            rhs[a*m:(a+1)*m] = self.L[a]*t
        f = np.linalg.solve(A, rhs).reshape(n, m)
        self.f = f; w8 = np.pi/(2*m)
        # harmonic measure of needle k = int_0^{pi/2} f(cos th) dth, done exactly through odd Chebyshev coefficients
        th = (np.arange(2*m) + 0.5)*np.pi/(2*m); ffull = np.concatenate((f, -f[:, ::-1]), axis=1)
        self.om = np.zeros(n)
        for k in range(m):
            ck = (2.0/(2*m))*ffull@np.cos((2*k+1)*th)
            self.om += ck*(-1)**k/(2*k+1)
        self.gammaD = float(np.sum(w8*f*(self.L[:, None]*t[None, :])))
    def zeta(self, x):
        """image of base point(s) x (not a needle foot) on the uniformised circle; increasing, zeta(x+2pi) = zeta(x)+2pi."""
        x = np.atleast_1d(np.asarray(x, float)); out = x.copy(); w8 = np.pi/(2*self.m)
        for k in range(self.n):
            xi = np.mod(x - self.x[k], 2*np.pi)[:, None]
            Ak = -np.arctan(np.tanh(self.L[k]*self.t[None, :]/2)/np.tan(xi/2))
            out = out - 2*w8*np.sum(self.f[k][None, :]*Ak, axis=1)
        return out
    def needle_image(self, k):
        """arc [alpha, beta] of needle k on the uniformised circle."""
        w8 = np.pi/(2*self.m); zc = self.x[k]
        for j in range(self.n):
            if j == k: continue
            xi = np.mod(self.x[k] - self.x[j], 2*np.pi)
            if xi < 1e-12 or xi > 2*np.pi - 1e-12: raise ValueError("coincident needles")
            zc -= 2*w8*np.sum(self.f[j]*(-np.arctan(np.tanh(self.L[j]*self.t/2)/np.tan(xi/2))))
        return zc - np.pi*self.om[k], zc + np.pi*self.om[k]
def cap_arcs(arcs, m=24):
    """logarithmic capacity of a union of disjoint closed arcs [a_j, b_j] (angles) of the unit circle."""
    arcs = [(a, b) for a, b in arcs if b - a > 1e-13]
    n = len(arcs); t = cheb(m); LM = logmat(m); N = n*m
    A = np.zeros((N+1, N+1)); th = [((a+b)/2 + (b-a)/2*t, (b-a)/2) for a, b in arcs]
    w8 = np.pi/m
    for i in range(n):
        for j in range(n):
            D = th[i][0][:, None] - th[j][0][None, :]
            if i == j:
                h = th[i][1]; dt = t[:, None] - t[None, :]
                with np.errstate(divide='ignore', invalid='ignore'):
                    S = np.where(np.abs(dt) < 1e-14, np.log(h), np.log(np.abs(2*np.sin(D/2)/np.where(np.abs(dt) < 1e-14, 1, dt))))
                blk = LM + w8*S
            else:
                blk = w8*np.log(np.abs(2*np.sin(D/2)))
            A[i*m:(i+1)*m, j*m:(j+1)*m] = blk
    A[:N, N] = -1; A[N, :N] = w8
    rhs = np.zeros(N+1); rhs[N] = 1
    sol = np.linalg.solve(A, rhs)
    return float(np.exp(sol[N]))
def merge(arcs, tol=1e-10):
    """union of arcs modulo 2 pi; returns disjoint arcs with start in [0, 2 pi), or None if the whole circle."""
    tp = 2*np.pi; base = []
    for a, b in arcs:
        k = np.floor(a/tp); base.append((a - k*tp, b - k*tp))
    ext = sorted([(a + j*tp, b + j*tp) for a, b in base for j in (-1, 0, 1)])
    out = [list(ext[0])]
    for a, b in ext[1:]:
        if a <= out[-1][1] + tol: out[-1][1] = max(out[-1][1], b)
        else: out.append([a, b])
    if any(b - a >= tp - 1e-9 for a, b in out): return None
    return [(a, b) for a, b in out if 0 <= a < tp]
def gamma_mixed(comb, dir_base):
    """dir_base: list of intervals (a,b) of the base (angles, a<b, inside [x0, x0+2pi)) carrying the Dirichlet condition.
    Returns gamma, gamma_D, list of gap harmonic measures."""
    arcs = [comb.needle_image(k) for k in range(comb.n)]
    for a, b in dir_base:
        # split at needle feet: zeta jumps there; the image of [a,b] together with needle arcs is [zeta(a), zeta(b)]
        za, zb = float(comb.zeta(a)[0]), float(comb.zeta(b)[0])
        arcs.append((za, zb))
    arcs = merge(arcs)
    if arcs is None: return comb.gammaD, comb.gammaD, []
    gaps = [arcs[(i+1) % len(arcs)][0] - arcs[i][1] + (2*np.pi if i == len(arcs)-1 else 0) for i in range(len(arcs))]
    c = cap_arcs(arcs)
    return comb.gammaD + 2*np.log(c), comb.gammaD, [g/(2*np.pi) for g in gaps]
if __name__ == "__main__":
    gd = lambda x: 2*np.arctan(np.tanh(x/2))
    print("arc of angle 2: cap", cap_arcs([(0, 2.0)]), "exact", np.sin(0.5))
    print("3 equal arcs of angle 1 each:", cap_arcs([(2*np.pi*k/3, 2*np.pi*k/3 + 1) for k in range(3)]), "exact", np.sin(0.75)**(1/3))
    # single needle
    for L in (0.3, 1.0):
        C = Comb([1.0], [L]); print("single needle L=%.1f: gammaD %.12f exact %.12f ; omega %.12f exact %.12f" % (L, C.gammaD, 2*np.log(np.cosh(L/2)), C.om[0], 2/np.pi*gd(L/2)))
    # uniform comb n needles
    n, L = 6, 0.25
    C = Comb(2*np.pi*np.arange(n)/n + 0.3, [L]*n)
    print("uniform n=6 L=.25: gammaD %.12f exact %.12f; omega_N %.12f exact %.12f" % (C.gammaD, 2/n*np.log(np.cosh(n*L/2)), C.om.sum(), 2/np.pi*np.arccos(1/np.cosh(n*L/2))))
    g, gD, gaps = gamma_mixed(C, [])
    print("   pure Neumann gamma %.12f exact %.12f" % (g, 2/n*np.log(np.sinh(n*L/2))))
    # alternating heights, pure Neumann, compare with interval formula: fold n/2: [-cosh(h1'),-1] U [1,cosh(h2')]
    import sys; sys.path.insert(0, '../refrecip_code'); from capint import cap
    n = 8; h1, h2 = 0.2, 0.4
    C = Comb(2*np.pi*np.arange(n)/n, [h2 if k % 2 == 0 else h1 for k in range(n)])
    g, gD, gaps = gamma_mixed(C, [])
    N2 = n//2; ex = (1/N2)*np.log(2*cap([(-np.cosh(N2*h1), -1), (1, np.cosh(N2*h2))]))
    exD = (1/N2)*np.log(2*(np.cosh(N2*h1) + np.cosh(N2*h2))/4)
    print("alternating n=8: Neumann gamma %.12f exact %.12f ; gammaD %.12f exact %.12f" % (g, ex, gD, exD))
