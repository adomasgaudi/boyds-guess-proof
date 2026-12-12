# Referee test 7: high-precision values of the two-interval thresholds and attempts to identify them.
from mpmath import mp, mpf, quad, sqrt, log, exp, cosh, acosh, findroot, identify, pslq, inf, pi
mp.dps = 30
def cap2(a1, b1, a2, b2):
    R = lambda x: (x-a1)*(x-b1)*(x-a2)*(x-b2)
    # gap condition: int_{b1}^{a2} (x - xi)/sqrt|R| = 0
    I0 = quad(lambda x: 1/sqrt(abs(R(x))), [b1, (b1+a2)/2, a2]); I1 = quad(lambda x: x/sqrt(abs(R(x))), [b1, (b1+a2)/2, a2])
    xi = I1/I0
    f = lambda u: 2*(b2+u*u-xi)/sqrt((b2+u*u-a1)*(b2+u*u-b1)*(b2+u*u-a2)) - 2*u/(u*u+1)
    return exp(-quad(f, [0, 1, 4, inf]))
print("check cap([-2.3,-0.7]U[0.7,2.3]) =", cap2(-2.3, -0.7, 0.7, 2.3), sqrt(mpf(2.3)**2-mpf(0.7)**2)/2)
import cypari2; pari = cypari2.Pari(); pari.default("realprecision", 30)
# (1) s = 2/3 cow of the note: 2 cap([-C,-1] U [0,C]) = 1, C = cosh(4c/3)
C = findroot(lambda C: 2*cap2(-C, -1, 0, C) - 1, mpf('1.1563'), tol=1e-22)
c = mpf(3)/4*acosh(C); print("C =", C, " c = (3/4) arccosh C =", c)
for name, v in [("C", C), ("exp(4c/3)", exp(4*c/3)), ("exp(c)", exp(c)), ("C^2", C*C)]:
    print("  algdep(%s, 8) = %s" % (name, pari.algdep(pari(str(v)), 8)), "| identify:", identify(v, ['pi', 'log(2)', 'sqrt(2)', 'sqrt(3)', 'sqrt(5)']))
# (2) s = 1 honest alternating needles: 2 cap([-cosh c,-1] U [1,cosh 2c]) = 1
c1 = findroot(lambda c: 2*cap2(-cosh(c), -1, 1, cosh(2*c)) - 1, mpf('0.5708'), tol=1e-22)
print("s=1 alternating honest needles: c =", c1, " pi/2-1 =", pi/2-1, " cosh c =", cosh(c1), " e^c =", exp(c1))
for name, v in [("cosh c", cosh(c1)), ("e^c", exp(c1))]:
    print("  algdep(%s, 8) = %s" % (name, pari.algdep(pari(str(v)), 8)), "| identify:", identify(v, ['pi', 'log(2)', 'sqrt(2)', 'sqrt(3)', 'sqrt(5)']))
# (3) s = 2/3 honest (long at 0, short at pi, points midway): binding system through the long needle
c3 = findroot(lambda c: 2*cap2(-cosh(2*c/3), -1, 0, cosh(4*c/3)) - 1, mpf('0.5693'), tol=1e-22)
print("s=2/3 honest needles, system through long needle: c =", c3, "  e^(2c/3) =", exp(2*c3/3))
print("  algdep(e^(2c/3),8) =", pari.algdep(pari(str(exp(2*c3/3))), 8))
