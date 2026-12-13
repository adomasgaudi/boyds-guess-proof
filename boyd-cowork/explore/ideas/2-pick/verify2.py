# verify2.py: direct check (FFT Taylor coefficients, no expansion) of the m=2 perturbation of the pull-back
# in the limit model.  g1 = z (p + s1 z)/(1 + p s1 z), g2 = z (r + s2 z)/(1 + r s2 z)  (exact Schur, Blaschke of deg 2)
# b = psi1(g1) Schur, b(0)=e^-x ; H = psi2(g2), 0 < Re H < L, H(0)=x ; u = b e^H.
# Feasible iff [z^1]u = 0 (solved for r given p). Objective |[z^2]u| vs pull-back value a + b.
import numpy as np
from scipy.optimize import brentq
th = max(np.real(np.roots([1,0,-1,-1]))); LB = 1.5*np.log(th)
N = 256; Z = 0.5*np.exp(2j*np.pi*np.arange(N)/N)
def coef(vals, n): return (np.fft.fft(vals)/N)[n] / 0.5**n
def run(xr, L, p, s1, s2):
    x = xr*L; q0 = np.exp(-x); t0 = np.tan(np.pi*x/(2*L) - np.pi/4)
    psi1 = lambda s: (q0 + s)/(1 + q0*s)
    psi2 = lambda t: L/2 + 2*L/np.pi*np.arctan((t + t0)/(1 + t0*t))
    def u(r):
        g1 = Z*(p + s1*Z)/(1 + p*s1*Z); g2 = Z*(r + s2*Z)/(1 + r*s2*Z)
        return psi1(g1)*np.exp(psi2(g2))
    a = 2*np.sinh(x); b = 2*L/np.pi*np.sin(np.pi*x/L)
    r = brentq(lambda r: coef(u(r), 1).real, -0.999, 0.999) if p != 0 else 0.0
    uu = u(r); return abs(coef(uu, 2)), a + b, abs(coef(uu, 1)), r
for xr in [0.9, 0.95, 0.97, 0.98, 0.99, 0.995]:
    best = None
    for p in [0, 0.02, 0.05, 0.1, -0.02, -0.05, -0.1]:
        for s1 in (1, -1):
            for s2 in (1, -1):
                try: v, pb, c1, r = run(xr, LB, p, s1, s2)
                except ValueError: continue
                if best is None or v > best[0]: best = (v, pb, p, s1, s2, r, c1)
    v, pb, p, s1, s2, r, c1 = best
    print('x/L=%.3f  best |[z^2]u| = %.7f  pull-back a+b = %.7f  excess %+.2e  (p=%g r=%.4f s=%d,%d |[z]u|=%.1e)  2sinhL=%.5f' % (xr, v, pb, v - pb, p, r, s1, s2, c1, 2*np.sinh(LB)))
