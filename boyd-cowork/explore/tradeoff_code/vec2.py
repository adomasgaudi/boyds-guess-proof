# Second j-free relaxation for an irregular node (gcd(r, j) = 1, j >= 3; variant A for 2r < j, variant B for 2r > j): test vectors p0(w) + z^r p1(w),
# outputs in the residues 0, r, 2r. Unknowns u = h_0, v = h_r, v2 = h_{2r}, vm = h_{j-r} (series in w, order m).
import numpy as np, cvxpy as cp, functools, sys, warnings
from sdp import T
from tlib import *
warnings.filterwarnings('ignore')
@functools.lru_cache(maxsize=None)
def problem(m, variant='A'):
    n = m+1
    u, v, v2, vm = (cp.Variable(n) for _ in range(4))
    C = cp.Parameter((n, n)); e = cp.Parameter()
    S = [np.eye(n, k=-i) for i in range(n)]
    Tm = lambda x: sum(x[i]*S[i] for i in range(n))
    Sh = np.eye(n, k=-1); P = np.eye(n)[:m, :]; E = np.zeros((n, n)); E[m, 0] = 1
    Tu, Tv, T2, Tmn = Tm(u), Tm(v), Tm(v2), Tm(vm)
    third = (lambda X2, Xv: [P @ X2, P @ Xv]) if variant == 'A' else (lambda X2, Xv: [X2, Sh @ Xv])
    Gh = cp.bmat([[Tu, Sh @ Tmn], [Tv, Tu], third(T2, Tv)])
    Au, Av, A2, Amn = C @ Tu, C @ Tv + e*u[0]*E, C @ T2, C @ Tmn
    GA = cp.bmat([[Au, Sh @ Amn], [Av, Au], third(A2, Av)])
    return cp.Problem(cp.Maximize(u[0]), [cp.sigma_max(Gh) <= 1, cp.sigma_max(GA) <= 1]), u, C, e
def vbound2(a, e=1, variant='A'):
    prob, u, C, ep = problem(len(a)-1, variant); C.value = T(a); ep.value = e
    prob.solve(solver=cp.CLARABEL)
    return 1.0/float(u.value[0])
if __name__ == '__main__':
    s = series(CUBIC, 40)
    for m in range(int(sys.argv[1]), int(sys.argv[2])+1):
        a = tuple(s[:m+1])
        print('m=%2d  second relaxation, 2r<j: %.6f   2r>j: %.6f' % (m, vbound2(a, 1, 'A'), vbound2(a, 1, 'B')), flush=True)
