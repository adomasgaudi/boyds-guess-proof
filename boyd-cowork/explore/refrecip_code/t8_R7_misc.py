# Referee test 8: R7 (linear guess) with own code; irreducibility of Lehmer(x^2) (literal R4 statement).
import numpy as np
from scipy.optimize import minimize
from hog import unpack, loglen
def r7(N, tries=12, seed=0):
    rng = np.random.default_rng(seed); best = (np.inf, None)
    obj = lambda v: np.mean(np.exp(loglen(*unpack(v, N))*N/2))
    con = lambda v: loglen(*unpack(v, N))
    for k in range(tries):
        x0 = rng.normal(0, 0.5, 2*N)
        res = minimize(obj, x0, method='SLSQP', constraints=[dict(type='ineq', fun=con)], options=dict(maxiter=400, ftol=1e-14))
        if np.min(con(res.x)) > -1e-9 and res.fun < best[0]: best = (res.fun, res.x)
    return best
for N in (2, 3, 4, 5, 6):
    val, v = r7(N); t, r = unpack(v, N)
    print("N=%d  min mean L^(N/2) = %.6f   lengths %s" % (N, val, np.round(np.exp(loglen(t, r)), 5)))
import cypari2; pari = cypari2.Pari()
print("Lehmer(x^2) irreducible:", pari("polisirreducible(subst(x^10+x^9-x^7-x^6-x^5-x^4-x^3+x+1,x,x^2))"))
tau = 1.1762808182599175
print("literal R4 set for P = Lehmer(x^2) with degenerate (zero-length) arcs: 2cap[1,cosh(2 log tau)] =", (np.cosh(2*np.log(tau))-1)/2)
