# j=1 class bound with a complex last coefficient: prefix (a_0..a_{m-1}, a_m + delta), delta complex.
# Lexicographic limit (j -> infinity) of an irregular node: geometric mean of this bound over delta = e*exp(i phi).
import numpy as np, cvxpy as cp, functools, sys, warnings
from tlib import *
warnings.filterwarnings('ignore')
@functools.lru_cache(maxsize=None)
def problem(N):
    h = cp.Variable(N+1, complex=True); C = cp.Parameter((N+1, N+1), complex=True)
    S = [np.eye(N+1, k=-i) for i in range(N+1)]
    Th = sum(h[i]*S[i] for i in range(N+1))
    cons = [cp.sigma_max(Th) <= 1, cp.sigma_max(C @ Th) <= 1, cp.imag(h[0]) == 0]
    return cp.Problem(cp.Maximize(cp.real(h[0])), cons), h, C
def T(c):
    N = len(c)-1; M = np.zeros((N+1, N+1), dtype=complex)
    for i in range(N+1):
        for k in range(i+1): M[i, k] = c[i-k]
    return M
def cbound(c):
    prob, h, C = problem(len(c)-1); C.value = T(c); prob.solve(solver=cp.CLARABEL)
    return 1.0/float(np.real(h.value[0]))
def gmean(a, e=1, K=24):
    # a = (1, a_1..a_m); by conjugation symmetry only the upper half circle is needed
    v = []
    for i in range(K):
        phi = np.pi*(i+0.5)/K
        v.append(cbound(tuple(a[:-1])+(a[-1]+e*np.exp(1j*phi),)))
    return float(np.exp(np.mean(np.log(v)))), min(v), max(v)
if __name__ == '__main__':
    s = series(CUBIC, 40)
    for m in range(int(sys.argv[1]), int(sys.argv[2])+1):
        a = tuple(s[:m+1])
        g, lo, hi = gmean(a, 1, int(sys.argv[3]))
        pm = [cbound(tuple(a[:-1])+(a[-1]+d,)) for d in (1, -1, 1j)]
        print('m=%2d  geometric mean over the circle %.6f (min %.6f max %.6f) | delta=+1: %.6f  -1: %.6f  i: %.6f | sqrt(+1,-1) %.6f' % (m, g, lo, hi, pm[0], pm[1], pm[2], (pm[0]*pm[1])**0.5), flush=True)
