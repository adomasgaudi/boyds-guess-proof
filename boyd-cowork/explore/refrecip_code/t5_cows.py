# Referee test 5: try to reproduce R6 ("perturbed Pritsker cows") from the one-line descriptions, own capacity code.
import numpy as np
from scipy.optimize import brentq
from capint import cap
logB = 1.5*np.log(1.3247179572447460)
ch = np.cosh
print("Boyd log B =", logB, " Pritsker asinh(1)/2 =", np.arcsinh(1)/2)
# s = 1, Pritsker's relaxed set (all needles long, d rays): 2cap[1,cosh 2c]... t_w(I): sinh(2c) = 1
print("s=1, all needles long:  sinh(2c)=1 ->", np.arcsinh(1)/2)
# s = 1, true alternating long/short needles (period 2 rays, fold m = d/2): J(E) = [-cosh c,-1] U [1,cosh 2c]
f = lambda c: 2*cap([(-ch(c), -1), (1, ch(2*c))]) - 1
c1 = brentq(f, 0.2, 1.5); print("s=1, alternating long/short needles: 2cap([-cosh c,-1]U[1,cosh 2c]) = 1 at c =", c1)
# s = 1/2, fold m = d/2: one needle (extended to long, half-height 2c) + two circle points at +-2pi/3
print("s=1/2 model: arc through the needle: 2cap[-1/2,cosh 2c] = (cosh 2c + 1/2)/2 = 1 -> c = arccosh(3/2)/2 =", np.arccosh(1.5)/2,
      " = log((3+sqrt5)/2)/2 = log(phi) =", np.log((1+5**.5)/2))
c = np.arccosh(1.5)/2
print("   complementary system at that c: 2cap([-1,-1/2]U[1,cosh 2c]) =", 2*cap([(-1, -0.5), (1, 1.5)]), "(must be >= 1 too)")
for t in [np.pi/2, 2*np.pi/3, 3*np.pi/4, 0.9*np.pi]:
    x = np.cos(t)
    cA = np.arccosh(2+x)/2
    fB = lambda c: 2*cap([(-1, x), (1, ch(2*c))]) - 1
    cB = brentq(fB, 1e-6, 3)
    print("   s=1/2, circle points at +-%.4f pi: system A needs c>=%.5f, system B needs c>=%.5f -> model c = %.5f" % (t/np.pi, cA, cB, max(cA, cB)))
# s = 2/3, fold m = d/3: needles at angle 0 and pi, circle points at +-pi/2
# (a) both needles extended to long (half-height 4c/3)
fa = lambda c: 2*cap([(-ch(4*c/3), -1), (0, ch(4*c/3))]) - 1
ca = brentq(fa, 0.05, 2); print("s=2/3 (a) both needles long, points midway: c =", ca, " cosh(4c/3) =", ch(4*ca/3))
# (b) long at 0, short at pi (half-heights 4c/3, 2c/3): two systems
fb1 = lambda c: 2*cap([(-ch(2*c/3), -1), (0, ch(4*c/3))]) - 1
fb2 = lambda c: 2*cap([(-ch(2*c/3), 0), (1, ch(4*c/3))]) - 1
cb1, cb2 = brentq(fb1, 0.05, 2), brentq(fb2, 0.05, 2)
print("s=2/3 (b) long/short, points midway: system through long needle c>=", cb1, " through short c>=", cb2, " -> model c =", max(cb1, cb2))
# (c) fold m = 2d/3 is impossible for arcs (one point per period), (d) one needle long per period m=d/3 with both needles on the same ray
fd = lambda c: 2*cap([(-1, 0), (1, ch(4*c/3))]) - 1
print("s=2/3 (d) needles on one ray, points at +-pi/2: A: cosh(4c/3)=2 -> c =", 0.75*np.arccosh(2.0), " B: c =", brentq(fd, 0.01, 3))
