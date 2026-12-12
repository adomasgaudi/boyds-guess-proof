# Two-component relaxation for an irregular deviation, independent of j and r.
# Prefix: f = a(w) + e w^m z^r + O(z^(N+1)), w = z^j, N = m j + r, 0 < r < j, a = (1, a_1..a_m) (a j=1 prefix).
# Split h = sum_s z^s h_s(w); u = h_0, v = h_r. Necessary: column (u, v) Schur to order m,
# column (a u, a v + e u_0 w^m) Schur to order m. Bound = 1/max u_0.
import numpy as np, cvxpy as cp, functools
from sdp import T
@functools.lru_cache(maxsize=None)
def problem(m):
    u = cp.Variable(m+1); v = cp.Variable(m+1)
    C = cp.Parameter((m+1, m+1)); e = cp.Parameter()
    S = [np.eye(m+1, k=-i) for i in range(m+1)]
    Tu = sum(u[i]*S[i] for i in range(m+1)); Tv = sum(v[i]*S[i] for i in range(m+1))
    E = np.zeros((m+1, m+1)); E[m, 0] = 1
    cons = [cp.sigma_max(cp.vstack([Tu, Tv])) <= 1,
            cp.sigma_max(cp.vstack([C @ Tu, C @ Tv + e*u[0]*E])) <= 1]
    return cp.Problem(cp.Maximize(u[0]), cons), u, v, C, e
@functools.lru_cache(maxsize=None)
def vbound(a, e=1):
    m = len(a)-1
    prob, u, v, C, ep = problem(m)
    C.value = T(a); ep.value = e
    prob.solve(solver=cp.CLARABEL)
    return 1.0/float(u.value[0])
if __name__ == '__main__':
    import sdp
    from tlib import *
    for nm, sg, q in models(1):
        s = series(q, 40)
        if s[1] != 1: continue
        print(nm, s[:12])
        for m in range(1, 27):
            a = tuple(s[:m+1])
            print('  m=%2d  vec e=1: %.6f  e=2: %.6f | class bound of a: %.6f' % (m, vbound(a, 1), vbound(a, 2), sdp.bound(a)), flush=True)
