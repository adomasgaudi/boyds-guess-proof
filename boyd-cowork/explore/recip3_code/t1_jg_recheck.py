"""Task 1 (AI-only): independent floating-point recomputation of LOCAL's certificate for s <= 0.748
(explore/BOYD-CONJ-H.md Cor. 3.1, certificate G-k0374.npy).  Not rigorous; a different quadrature
(Gauss-Legendre in s, FFT-padded dense t-grid) from LOCAL's Arb script.  Also tests Theorem J_G itself on
random capacity-1 charts with this G (mean-value identity and the per-arc inequality)."""
import os, numpy as np
ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..', '..', '..'))
arr = np.load(os.path.join(ROOT, 'explore', 'boyd-recip-out', 'G-k0374.npy'))
xc, h2, kap = 5.40432, 2.3248, 0.374
a = arr[0] + 1j*arr[1]; ms = np.arange(1, len(a)+1)
T = 1 << 15; t = 2*np.pi*np.arange(T)/T; E = np.exp(1j*np.outer(ms, t))
def osc(s):
    g = np.imag((a*s**(ms-1)*xc**(-ms)) @ E); return g.max() - g.min()
def M(lo, hi, parts=400):
    x, w = np.polynomial.legendre.leggauss(8); tot = 0
    ed = np.linspace(lo, hi, parts+1)
    for i in range(parts):
        ss = (ed[i]+ed[i+1])/2 + (ed[i+1]-ed[i])/2*x
        tot += (ed[i+1]-ed[i])/2*sum(wi*osc(si) for wi, si in zip(w, ss))
    return tot
M1 = M(0, 1); M2 = M1 + M(1, h2); Mx = M2 + M(h2, xc)
ReG1 = np.real(np.sum(a*xc**(-ms)))
C = kap*(Mx + M2) + 2*(1-2*kap)*M1
print('M_G(1)=%.6f M_G(h2)=%.6f M_G(x_c)=%.6f  Re G(1)=%.9f' % (M1, M2, Mx, ReG1))
print('C(0.374)=%.6f  -2 pi Re G(1)=%.6f  slack=%.5f (LOCAL Arb: 0.00735)  (ii): %.3f' % (C, -2*np.pi*ReG1, -2*np.pi*ReG1 - C, Mx + M2 - 4*M1))
print('theta^6 = %.6f < x_c = %.5f ; h2^2 = %.5f >= x_c' % (np.real(np.roots([1,0,-1,-1])[0])**6, xc, h2*h2))
# largest kappa this G certifies
print('this G certifies kappa up to %.5f' % ((-2*np.pi*ReG1 - 2*M1)/(Mx + M2 - 4*M1)))
# Theorem J_G on random charts: F(w) = prod (1 - w conj z_j)^{q_j}, sum q_j = 2n
rng = np.random.default_rng(0); Gf = lambda z: sum(am*(z/xc)**m for am, m in zip(a, ms))
Ms = lambda h: M(0, h, 60)
worst = 1e9; worst_mv = 0
for trial in range(40):
    N = rng.integers(2, 9); x = np.sort(rng.uniform(0, 2*np.pi, N)); p = rng.dirichlet(np.ones(N))*2
    if np.min(np.diff(np.append(x, x[0]+2*np.pi))) < 0.15: continue
    # choose n so that max H <= x_c
    u = np.linspace(0, 2*np.pi, 20001)[:-1]
    logH1 = sum(pj*np.log(np.abs(2*np.sin((u - xj)/2)) + 1e-300) for pj, xj in zip(p, x))   # log H / n
    n = rng.uniform(0.3, 1.0)*np.log(xc)/logH1.max()
    F = np.prod([(1 - np.exp(1j*(u - xj)))**(n*pj) for pj, xj in zip(p, x)], axis=0)
    mv = np.mean(np.real(Gf(F))); worst_mv = max(worst_mv, abs(mv - ReG1))
    hs = [np.exp(n*logH1[(u > x[k]) & (u < (x[k+1] if k+1 < N else 9))].max()) for k in range(N-1)]
    hs.append(np.exp(n*logH1[(u > x[-1]) | (u < x[0])].max()))
    worst = min(worst, sum(Ms(h) for h in hs)/n + 2*np.pi*ReG1)
print('J_G on random charts: mean-value identity error %.1e ; min slack of (1/n) sum M_G(h_k) + 2 pi Re G(1) = %.3f (must be >= 0)' % (worst_mv, worst))
