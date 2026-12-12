# Compression relaxation on a lattice of any rank.  A monomial is an integer vector x; its value is <x, gens> (gens[0] = 1 is
# the block z^j, the others are the ratios index/j of the further generators).  f is given by its nonzero coefficients c
# (dict vector -> value) up to the value 'top'; every other coefficient of f with value <= top is 0.
# Inputs = outputs = lattice points with |x_i| <= P[i-1] (i >= 1) and value in [0, top]; unknowns: h at all points with
# |x_i| <= 2 P[i-1].  Valid for actual indices whenever the points with |x_i| <= 2 P[i-1] have distinct indices.
import numpy as np, cvxpy as cp, itertools, warnings
from fractions import Fraction as Fr
warnings.filterwarnings('ignore')
def points(gens, P, top, mult, pad=None):
    pad = pad or [0]*len(P)
    rng = [range(-mult*p-e, mult*p+e+1) for p, e in zip(P, pad)]
    out = []; g0 = gens[0]
    for tail in itertools.product(*rng):
        v = sum(Fr(t)*g for t, g in zip(tail, gens[1:]))
        q = 0
        while q*g0 + v < 0: q += 1
        while (q-1)*g0 + v >= 0: q -= 1
        while q*g0 + v <= top: out.append((q,)+tail); q += 1
    return out
def bound_lat(c, gens, P, top, keep=None):
    gens = [Fr(g) for g in gens]; top = Fr(top)
    pad = [max(abs(k[i]) for k in c) for i in range(1, len(gens))]     # A(d) needs h at d - k for every k in the support of f
    S = points(gens, P, top, 1); D = points(gens, P, top, 2, pad)
    if keep: S = [x for x in S if keep(x)]; D = [x for x in D if keep(x)]     # sublattice (e.g. Z^2 plus one half-point)
    idx = {d: i for i, d in enumerate(D)}
    h = cp.Variable(len(D)); zero = tuple([0]*len(gens))
    sub = lambda x, y: tuple(a-b for a, b in zip(x, y))
    def A(d):
        terms = [v*h[idx[sub(d, k)]] for k, v in c.items() if v and sub(d, k) in idx]
        return sum(terms) if terms else 0
    def mat(fun):
        return cp.bmat([[fun(sub(x, y)) if sub(x, y) in idx else 0 for y in S] for x in S])
    prob = cp.Problem(cp.Maximize(h[idx[zero]]), [cp.sigma_max(mat(lambda d: h[idx[d]])) <= 1, cp.sigma_max(mat(A)) <= 1])
    prob.solve(solver=cp.CLARABEL)
    return 1.0/float(h.value[idx[zero]]), len(S)
if __name__ == '__main__':
    import sys
    from strip2d import bound2d
    # check against strip2d at m = 1
    rho = Fr(3, 11)
    print('rank 2, m=1, rho=3/11: %.6f (strip2d: %.6f)' % (bound_lat({(0, 0): 1, (1, 0): -1, (1, 1): 1}, [1, rho], [2], 1+rho)[0], bound2d((1, -1), rho, 2)[0]), flush=True)
    # zero continuation of 1 - w + w xi
    for top in (Fr(3, 2), 2, Fr(5, 2), 3):
        print('zeros up to value %s: %.6f (matrix %d)' % (top, *bound_lat({(0, 0): 1, (1, 0): -1, (1, 1): 1}, [1, rho], [2], top)), flush=True)
