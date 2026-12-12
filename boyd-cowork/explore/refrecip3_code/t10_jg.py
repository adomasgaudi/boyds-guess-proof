"""Independent floating-point recomputation of LOCAL's J_G certificate for kappa <= 0.374 (s <= 0.748). Referee's own code."""
import numpy as np
A = np.load('../../../explore/boyd-recip-out/G-k0374.npy'); a = A[0]; b = A[1]; xc, h2, k0 = 5.40432, 2.3248, 0.374
print('coefficients:', len(a), 'sum|a| = %.3f' % np.abs(a + 1j*b).sum(), ' all multiples of 2^-40:', bool(np.all(A*2**40 == np.round(A*2**40))))
m = np.arange(1, len(a) + 1); t = 2*np.pi*np.arange(16384)/16384; E = np.sin(np.outer(m, t)); Ec = np.cos(np.outer(m, t))
def osc(s):
    v = (a*(s/xc)**m)@E + (b*(s/xc)**m)@Ec; return v.max() - v.min()
def M(lo, hi, n=400):
    x, w = np.polynomial.legendre.leggauss(n); s = (lo + hi)/2 + (hi - lo)/2*x
    return (hi - lo)/2*sum(wi*osc(si)/si for wi, si in zip(w, s))
M1 = M(0, 1); Mh = M1 + M(1, h2); Mx = Mh + M(h2, xc); ReG1 = float(np.sum(a*xc**(-m)))
C = k0*(Mx + Mh) + 2*(1 - 2*k0)*M1
print('M_G(1) = %.6f  M_G(h2) = %.6f  M_G(xc) = %.6f  Re G(1) = %.10f' % (M1, Mh, Mx, ReG1))
print('C(0.374) = %.6f  -2 pi Re G(1) = %.6f  slack = %.5f ; (ii) = %.3f ; h2^2 - xc = %.5f ; xc - theta^6 = %.2e' % (C, -2*np.pi*ReG1, -2*np.pi*ReG1 - C, Mx + Mh - 4*M1, h2*h2 - xc, xc - 1.3247179572447460**6))
