# c6_saddle.py (FLOAT).  Bracket the minimal relaxed outer log-gas excess over dual measures with LP value >= v:
#   E(v) = min_X max_w e_rel(X; w),  e_rel(X; w) = [sum w_k p_k(X)^2 - (b0 N(N-1) + N sum w - N log N)]/N,
# w ranging over cosine majorants of h_R (each gives a VALID consequence of ALD_out).  Alternating rounds:
#   lower bound = max over rounds of (FW lower bound of min_X e_rel(X; w_j))   [valid for the min-max]
#   upper bound = min over rounds of e_rel(X_j; best majorant at X_j)          [achieved by X_j]
# Also: e_rel of Fekete with its own best majorant (calibration to true e = 0).
import sys, numpy as np
sys.path.insert(0, '../../f345_code'); sys.path.insert(0, '../../f_code')
import fp_energy as fe
from fp_fw import build
from scipy.optimize import linprog
def go(n, k, d, fracs, rounds=4, iters=30, sig=-1, nt=400):
    obj, A_ub, b_ub, A_eq, b_eq, th, x0 = build(n, k, d, sig, nt)
    NV = 4 * nt; N = d - k; tau = x0 / N; R = np.exp(tau); K = 3 * d
    lp = lambda o, Au, bu: linprog(o, A_ub=np.array(Au), b_ub=np.array(bu), A_eq=np.array(A_eq), b_eq=np.array(b_eq), bounds=[(0, None)] * NV, method='highs')
    r = lp(obj, A_ub, b_ub); vstar = -r.fun; X0 = r.x
    Ck = np.cos(np.outer(np.arange(1, K + 1), th)) / tau
    hfun = lambda t: 0.5 * np.log(4 * R * R * np.sin(t / 2) ** 2 + (R - 1) ** 2)
    def maj(p):
        _, b0, b = fe.majorant(hfun, K, p ** 2 - N, N * (N - 1)); w = -b; return w, b0 * N * (N - 1) + N * np.sum(w) - N * np.log(N)
    pF = np.array([N if (j % N == 0) else 0.0 for j in range(1, K + 1)])   # Fekete (N-th roots of unity, rotated)
    wF, bF = maj(pF); print('(n,k,d)=(%d,%d,%d) Fekete with own best majorant: e_rel = %.3f (true e = 0)' % (n, k, d, (np.sum(wF * pF * pF) - bF) / N), flush=True)
    for fr in fracs:
        Au = A_ub + [obj]; bu = b_ub + [-fr * vstar]; X = lp(obj, Au, bu).x; LO = -np.inf; UP = np.inf
        for rd in range(rounds):
            w, base = maj(Ck @ X[2 * nt:3 * nt]); UP = min(UP, (np.sum(w * (Ck @ X[2 * nt:3 * nt]) ** 2) - base) / N)
            lo = -np.inf
            for it in range(iters):
                p = Ck @ X[2 * nt:3 * nt]; f = np.sum(w * p * p); g = (2 * w * p) @ Ck
                S = lp(np.r_[np.zeros(2 * nt), g, np.zeros(nt)], Au, bu).x; D = S - X; pd = Ck @ D[2 * nt:3 * nt]
                lo = max(lo, f + np.sum(2 * w * p * pd)); a = np.sum(w * pd * pd); bq = 2 * np.sum(w * p * pd)
                X = X + (1.0 if a <= 0 else min(1.0, max(0.0, -bq / (2 * a)))) * D
            LO = max(LO, (lo - base) / N)
        w, base = maj(Ck @ X[2 * nt:3 * nt]); UP = min(UP, (np.sum(w * (Ck @ X[2 * nt:3 * nt]) ** 2) - base) / N)
        print('   value >= %.2f v* (B_n/n %.4f, 2sinh x0 + B_n/n %.4f):  E(v) in [%.3f, %.3f]' % (fr, fr * vstar / n, 2 * np.sinh(x0) + fr * vstar / n, LO, UP), flush=True)
if __name__ == "__main__":
    n, k, d = map(int, sys.argv[1:4]); go(n, k, d, [float(t) for t in sys.argv[4].split(',')])
