"""Task 4 (AI-only): the bounds as functions of s.  Constants are defined structurally:
  B0 = (3/2) log theta, theta = real root of x^3 = x + 1 (Boyd's constant)
  c_R2(s) = pi/(3 s + sqrt(20 s (2 - s)))                         RECIP2 (product bound + Jensen)
  c_H(s)  = root c of cos((pi - 3 s c)/4) = exp(-(5/8) s (2-s) c^2)    s < 1 (Haliste instead of the product bound)
  c_H1    = root c of cos((pi - 3 c)/2) = exp(-(5/4) c^2)              s = 1 (one cut system only)
Finite-d sharpening is not used: the inequalities log cosh x <= x^2/2 and gd(x) <= x are exact for every d."""
import numpy as np
from scipy.optimize import brentq
th = float(np.real([r for r in np.roots([1, 0, -1, -1]) if abs(r.imag) < 1e-12][0])); B0 = 1.5*np.log(th)
cR2 = lambda s: np.pi/(3*s + np.sqrt(20*s*(2-s)))
def cH(s):
    f = lambda c: np.cos((np.pi - 3*s*c)/4) - np.exp(-0.625*s*(2-s)*c*c)
    return brentq(f, 1e-6, np.pi/(3*s) - 1e-9) if f(np.pi/(3*s) - 1e-9) > 0 else np.pi/(3*s)
cH1 = brentq(lambda c: np.cos((np.pi - 3*c)/2) - np.exp(-1.25*c*c), 0.1, 1.0)
print('B0 = %.6f' % B0)
print('  s     c_R2(s)   c_H(s)')
for s in (0.05, 0.1, 0.2, 0.4, 0.6, 0.7036, 0.748, 0.8, 0.9, 0.95, 0.99, 0.995, 0.999, 0.999999):
    print('%.6f  %.5f   %.5f' % (s, cR2(s), cH(s)))
print('s = 1 exactly: c_R2 = pi/(3+sqrt 10) = %.5f ; c_H1 = %.5f ; Pritsker (1/2) log(1+sqrt 2) = %.5f' % (np.pi/(3+np.sqrt(10)), cH1, 0.5*np.log(1+np.sqrt(2))))
s0 = brentq(lambda s: cR2(s) - B0, 0.9, 1.0)
print('RECIP2 alone gives Boyd for s <= s_R2 = %.5f  (root of 3 s + sqrt(20 s (2-s)) = 2 pi/(3 log theta))' % s0)
lim = brentq(lambda c: np.cos((np.pi - 3*c)/4) - np.exp(-0.625*c*c), 0.3, 0.6)
print('inf over s<1 of c_H(s) = limit s->1 = %.5f = root of cos((pi-3c)/4) = exp(-(5/8)c^2); ratio to B0: %.4f' % (lim, lim/B0))
ss = np.linspace(0.001, 0.999999, 4000); v = np.array([cH(s) for s in ss])
print('c_H decreasing in s on the grid:', bool(np.all(np.diff(v) < 0)), ' min over grid %.5f' % v.min())
# margin at the Boyd radius, s -> 1:  cos((pi - 3 B0)/4) vs exp(-(5/8) B0^2)
print('at c = B0, s = 1-: cos((pi-3 B0)/4) = %.6f  <  exp(-(5/8) B0^2) = %.6f  (strict violation => c > B0)' % (np.cos((np.pi-3*B0)/4), np.exp(-0.625*B0*B0)))
# check concavity step numerically: max over J1+J2 = J of arccos(exp(-J1 g/2)) + arccos(exp(-J2 g/2)) is at J1 = J2
g = 0.37; t = np.linspace(0, 1, 2001); val = np.arccos(np.exp(-t*g/2)) + np.arccos(np.exp(-(1-t)*g/2))
print('split check: argmax t = %.3f (expect 0.5)' % t[val.argmax()])
