# Two-variable compression relaxation for an irregular node, valid for every (j, r) with gcd = 1, j > 2*Pmax and r/j in the
# same pattern interval as rho.  Monomials w^q xi^p (w = z^j, xi = z^r), index q j + p r, value q + p rho.
# Prefix: a(w) (j = 1 prefix a_0..a_m) + e w^m xi.  Inputs = outputs = lattice points of the strip 0 <= q + p rho <= m + rho, |p| <= Pmax.
import numpy as np, cvxpy as cp, sys, warnings, math
from fractions import Fraction as Fr
warnings.filterwarnings('ignore')
def bound2d(a, rho, Pmax, e=1, extra=()):
    """extra: later known coefficients as ((q, p), value) pairs; all other coefficients of f below the cut are 0."""
    m = len(a)-1; rho = Fr(rho); top = m+rho
    for (qp, v) in extra: top = max(top, qp[0]+qp[1]*rho)
    val = lambda t: t[0]+t[1]*rho
    S = [(q, p) for p in range(-Pmax, Pmax+1) for q in range(-Pmax-2, m+Pmax+3) if 0 <= val((q, p)) <= top]
    pad = max([1]+[abs(qp[1]) for qp, v in extra])      # A(d) needs h at d - k for every k in the support of f
    D = [(q, p) for p in range(-2*Pmax-pad, 2*Pmax+pad+1) for q in range(-2*Pmax-2, m+2*Pmax+3) if 0 <= val((q, p)) <= top]   # every coefficient of h that can occur
    idx = {d: i for i, d in enumerate(D)}
    h = cp.Variable(len(D))
    c = {(i, 0): a[i] for i in range(m+1) if a[i]}; c[(m, 1)] = e
    for qp, v in extra: c[qp] = v
    def A(d):
        terms = [v*h[idx[(d[0]-k[0], d[1]-k[1])]] for k, v in c.items() if (d[0]-k[0], d[1]-k[1]) in idx]
        return sum(terms) if terms else 0
    n = len(S)
    def mat(fun):
        rows = []
        for x in S:
            row = []
            for y in S:
                d = (x[0]-y[0], x[1]-y[1])
                row.append(fun(d) if d in idx else 0)
            rows.append(row)
        return cp.bmat(rows)
    prob = cp.Problem(cp.Maximize(h[idx[(0, 0)]]), [cp.sigma_max(mat(lambda d: h[idx[d]])) <= 1, cp.sigma_max(mat(A)) <= 1])
    prob.solve(solver=cp.CLARABEL)
    return 1.0/float(h.value[idx[(0, 0)]]), n
def farey(n):
    s = sorted({Fr(p, q) for q in range(1, n+1) for p in range(0, q+1)}); return s
if __name__ == '__main__':
    m = int(sys.argv[1]); Pmax = int(sys.argv[2])
    from tlib import *
    a = tuple(series(CUBIC, m+2)[:m+1])
    F = farey(2*Pmax+1+m)
    print('a =', a, 'Pmax =', Pmax, 'intervals:', len(F)-1, flush=True)
    lo = 9
    for x, y in zip(F, F[1:]):
        rho = (x+y)/2
        b, n = bound2d(a, rho, Pmax)
        lo = min(lo, b)
        print('rho in (%s, %s): %.6f  (matrix %d)' % (x, y, b, n), flush=True)
    print('min over intervals: %.6f' % lo)
