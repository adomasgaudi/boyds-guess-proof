# Referee: own hedgehog code.  Capacity-1 hedgehog <-> atoms at angles t_k (weights r_k, sum 1) on the unit circle,
# F(z) = z prod (1 - z_k/z)^(2 r_k);  arg F is constant on each arc between atoms (d/dth = 1 - sum r_k = 0),
# so arc j maps to a radial slit of length L_j = max_arc |F| = exp(2 max_arc U), U = sum r_k log|e^{i th} - z_k|.
import numpy as np
from scipy.optimize import minimize
def loglen(t, r, iters=60):
    """log L_j for arcs (t_j, t_{j+1}); U concave on each arc -> bisection on U' (vectorised)."""
    p = len(t); a = t.copy(); b = np.roll(t, -1).copy(); b[-1] += 2*np.pi
    lo = a.copy(); hi = b.copy()
    for _ in range(iters):
        mid = (lo+hi)/2
        dU = 0.5*np.sum(r[None, :]/np.tan((mid[:, None]-t[None, :])/2), axis=1)
        up = dU > 0; lo = np.where(up, mid, lo); hi = np.where(up, hi, mid)
    x = (lo+hi)/2
    return 2*np.sum(r[None, :]*np.log(np.abs(2*np.sin((x[:, None]-t[None, :])/2))), axis=1)
def unpack(v, p):
    g = np.exp(v[:p]-v[:p].max()); g = g/g.sum()*2*np.pi
    t = np.concatenate(([0.0], np.cumsum(g)[:-1]))
    w = np.exp(v[p:2*p]-v[p:2*p].max()); return t, w/w.sum()
def ceiling(e, nu, tries=8, seed=1):
    """least c such that a capacity-1 hedgehog with p spikes of log-length <= e_j*c*nu/p exists (local optimiser)."""
    e = np.asarray(e, float); p = len(e); rng = np.random.default_rng(seed); best = (np.inf, None)
    def cons(v):
        t, r = unpack(v[:-1], p); return e*v[-1]*nu/p - loglen(t, r)
    for k in range(tries):
        x0 = np.zeros(2*p) if k == 0 else rng.normal(0, 0.6, 2*p)
        t, r = unpack(x0, p); ll = loglen(t, r); pos = e > 0
        c0 = max(np.max(ll[pos]*p/(nu*e[pos])), 0.1) + 3.0
        res = minimize(lambda v: v[-1], np.concatenate((x0, [c0])), jac=lambda v: np.eye(2*p+1)[-1], method='SLSQP',
                       constraints=[dict(type='ineq', fun=cons)], options=dict(maxiter=500, ftol=1e-13))
        if np.min(cons(res.x)) > -1e-8 and res.x[-1] < best[0]: best = (res.x[-1], res.x[:-1].copy())
    return best
if __name__ == "__main__":
    # check 1: equal weights, equal gaps -> n equal spikes of length 4^(1/n)
    for n in (1, 2, 5): print(n, np.exp(loglen(np.arange(n)*2*np.pi/n, np.ones(n)/n)), 4**(1/n))
    # check 2: preimage of [-b^m, a^m] under w^m, m=1: segment [-b,a] with capacity 1: a+b=4; atoms at 0 and at angle with weights 1/2
    t = np.array([0.0, 2.0]); r = np.array([0.5, 0.5]); L = np.exp(loglen(t, r)); print("two spikes", L, "sum (must be 4):", L.sum())
    t = np.array([0.0, 1.0, 2.5, 4.0]); r = np.array([0.25, 0.25, 0.25, 0.25]); L = np.exp(loglen(t, r))
    print("four spikes at right angles", L, " cross [-L3,L1] x i[-L4,L2]: cap formula for cross: sqrt((L1^2+L3^2... check via z^2 below")
    # cross with arms a,b (real) and c,d (imag): z^2 maps to [-max(c,d)^2, max(a,b)^2] only if a=b and c=d.
