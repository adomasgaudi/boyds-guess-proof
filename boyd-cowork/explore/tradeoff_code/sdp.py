# Class bound of a prefix: m(c) = 1/max{mu : exists Schur prefixes h, A=c*h (mod z^(N+1)), h_0 = mu}.
# Schur prefix <=> ||T_N(h)|| <= 1 (lower triangular Toeplitz). Convex in h; real h suffices.
import numpy as np, cvxpy as cp, functools
@functools.lru_cache(maxsize=None)
def problem(N):
    h = cp.Variable(N+1)
    C = cp.Parameter((N+1, N+1))
    S = [np.eye(N+1, k=-i) for i in range(N+1)]
    Th = sum(h[i]*S[i] for i in range(N+1))
    cons = [cp.sigma_max(Th) <= 1, cp.sigma_max(C @ Th) <= 1]
    return cp.Problem(cp.Maximize(h[0]), cons), h, C
def T(c):
    N = len(c)-1; M = np.zeros((N+1, N+1))
    for i in range(N+1):
        for k in range(i+1): M[i, k] = c[i-k]
    return M
@functools.lru_cache(maxsize=None)
def bound(c):
    """c: tuple (1, c_1, ..., c_N). returns lower bound for M over the class (float, solver accuracy ~1e-7)."""
    N = len(c)-1
    prob, h, C = problem(N)
    C.value = T(c)
    prob.solve(solver=cp.CLARABEL)
    if prob.status not in ('optimal', 'optimal_inaccurate'): return float('inf')
    return 1.0/float(h.value[0])
if __name__ == '__main__':
    for c in [(1, 1), (1, 2), (1, 1, 0), (1, 1, 1), (1, 1, -1), (1, 1, 2), (1, 1, 3), (1, 1, 0, 0), (1, 1, 0, 1), (1, 1, 0, -1), (1, 1, 1, 1), (1, 1, 1, 2), (1, 1, 1, 0)]:
        print(c, '%.6f' % bound(c))
