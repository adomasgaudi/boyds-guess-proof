# Referee test 9: the R6 models again, but with the needle lengths that R4's set E really has
# (a^2-needles of half-height 2 log H, a^4-needles of half-height 4 log H), circle points free.
import numpy as np, warnings
from scipy.optimize import brentq, minimize_scalar, minimize
from capint import cap
warnings.filterwarnings("ignore")
ch = np.cosh; logB = 1.5*np.log(1.3247179572447460)
def need(f, lo=1e-4, hi=4.0):
    return brentq(f, lo, hi) if f(lo) < 0 else lo
# s = 2/3, fold m = d/3: long needle at 0 (4c/3), short at pi (2c/3), circle points at +-t
def c23(t, long_both=False):
    x = np.cos(t); S = (lambda c: ch(4*c/3)) if long_both else (lambda c: ch(2*c/3))
    A = need(lambda c: 2*cap([(-S(c), -1), (x, ch(4*c/3))]) - 1)
    B = need(lambda c: 2*cap([(-S(c), x), (1, ch(4*c/3))]) - 1)
    return max(A, B), A, B
print("s=2/3, honest needles (long at 0, short at pi), circle points at +-t:")
for t in np.linspace(0.3, 0.8, 11)*np.pi: print("   t=%.3f pi  c>=%.5f (A %.5f, B %.5f)" % ((t/np.pi,)+c23(t)))
r = minimize_scalar(lambda t: c23(t)[0], bounds=(0.2*np.pi, 0.9*np.pi), method='bounded', options=dict(xatol=1e-10))
print("   min over t: c = %.8f at t = %.6f pi   (Boyd %.6f)" % (r.fun, r.x/np.pi, logB))
r2 = minimize_scalar(lambda t: c23(t, True)[0], bounds=(0.2*np.pi, 0.8*np.pi), method='bounded', options=dict(xatol=1e-10))
print("s=2/3, ALL needles lengthened to 4 log H (the note's model): min over t: c = %.8f at t = %.6f pi" % (r2.fun, r2.x/np.pi))
# s = 1/2, fold m = d/4: long needle at 0 (half-height c), short at pi (c/2), four circle points +-t1, +-t2 (t1<t2)
def c12(tt):
    t1, t2 = sorted(tt)
    if not (0.02 < t1 < t2 - 0.02 < np.pi - 0.04): return 9, 9, 9
    x1, x2 = np.cos(t1), np.cos(t2)
    A = need(lambda c: 2*cap([(-ch(c/2), -1), (x2, x1), (1, ch(c))]) - 1)        # arcs (t1,t2) and mirror
    B = need(lambda c: 2*cap([(-ch(c/2), x2), (x1, ch(c))]) - 1)                 # arcs through 0 and through pi
    return max(A, B), A, B
best = (9, None)
for t1 in np.linspace(0.15, 0.75, 7)*np.pi:
    for t2 in np.linspace(0.25, 0.9, 7)*np.pi:
        if t2 > t1 + 0.1:
            v = c12((t1, t2))
            if v[0] < best[0]: best = (v[0], (t1, t2), v)
r = minimize(lambda tt: c12(tt)[0], best[1], method='Nelder-Mead', options=dict(xatol=1e-9, fatol=1e-11))
print("s=1/2, honest needles, four circle points +-t1, +-t2: min c = %.8f at t/pi = %s  (A,B) = %s" % (r.fun, np.round(np.sort(r.x)/np.pi, 6), c12(r.x)[1:]))
