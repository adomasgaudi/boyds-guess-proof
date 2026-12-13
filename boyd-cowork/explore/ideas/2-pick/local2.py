# local2.py: second-order test of the pull-back principle in the limit (strip) model.
# Pair (g1,g2): D -> D^2, b = psi1(g1) Schur with b(0)=e^-x, H = psi2(g2) strip-valued (0<Re H<L), H(0)=x.
# u = b e^H, constraint u = 1 + O(z^m); objective [z^m] u.  Pull-back value a+b, a = 2 sinh x, b = (2L/pi) sin(pi x/L).
# Local (order eps^2) condition for pull-back to be a local max:  |beta2 a - q0 b^2 - a b^2/2| <= b (a+b).
import sympy as sp, numpy as np
t, x, L = sp.symbols('t x L', positive=True)
t0 = sp.tan(sp.pi*x/(2*L) - sp.pi/4)
psi2 = L/2 + 2*L/sp.pi*sp.atan((t+t0)/(1+t0*t))
ser = sp.series(psi2, t, 0, 3).removeO()
b1 = sp.simplify(ser.coeff(t, 1)); b2 = sp.simplify(ser.coeff(t, 2))
print('beta1 =', sp.simplify(sp.trigsimp(b1))); print('beta2 =', sp.simplify(sp.trigsimp(b2)))
f1 = sp.lambdify((x, L), b1); f2 = sp.lambdify((x, L), b2)
th = max(np.real(np.roots([1,0,-1,-1]))); LB = 1.5*np.log(th)
print(' x/L    a      b    beta2   lhs     rhs   ratio')
for s in [0.05,0.1,0.2,0.3,0.4,0.5,0.6,0.7,0.8,0.9,0.95,0.99]:
    for Lv in [LB]:
        xv = s*Lv; a = 2*np.sinh(xv); q0 = np.exp(-xv); b = f1(xv, Lv); be2 = f2(xv, Lv)
        lhs = abs(be2*a - q0*b*b - a*b*b/2); rhs = b*(a+b)
        print('%.2f %.4f %.4f %+.4f %.5f %.5f %.4f' % (s, a, b, be2, lhs, rhs, lhs/rhs))
# scan L too
worst = 0
for Lv in np.linspace(0.05, 5, 100):
    for s in np.linspace(0.01, 0.99, 99):
        xv = s*Lv; a = 2*np.sinh(xv); q0 = np.exp(-xv); b = f1(xv, Lv); be2 = f2(xv, Lv)
        r = abs(be2*a - q0*b*b - a*b*b/2)/(b*(a+b)); worst = max(worst, (r, Lv, s))
print('worst ratio over L in [0.05,5], x/L in [.01,.99]:', worst)
