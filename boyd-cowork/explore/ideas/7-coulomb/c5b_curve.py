# c5b_curve.py (= c5 + majorant re-optimised at the final measure) (FLOAT).  Trade-off curve: for target LP value v (as fraction of v*), the minimal relaxed outer
# log-gas excess e_rel over dual measures with value >= v (Frank-Wolfe, majorant fixed at the LP vertex, as c2c).
# Inverting: under ALD_out(e) (relaxed units; true e ~ e_rel + 0.41..0.47, see c4_calib.log) B_n <= v whenever e < e_min(v).
import sys, time, numpy as np
sys.path.insert(0, '../../f345_code'); sys.path.insert(0, '../../f_code')
import fp_energy as fe
from fp_fw import build
from flp import LB
from scipy.optimize import linprog
def curve(n, k, d, fracs, iters=40, sig=-1, nt=400):
    obj, A_ub, b_ub, A_eq, b_eq, th, x0 = build(n, k, d, sig, nt)
    NV = 4 * nt; N = d - k; tau = x0 / N; R = np.exp(tau); K = 3 * d
    lp = lambda o, Au, bu: linprog(o, A_ub=np.array(Au), b_ub=np.array(bu), A_eq=np.array(A_eq), b_eq=np.array(b_eq), bounds=[(0, None)] * NV, method='highs')
    r = lp(obj, A_ub, b_ub); vstar = -r.fun; X0 = r.x
    Ck = np.cos(np.outer(np.arange(1, K + 1), th)) / tau
    hfun = lambda t: 0.5 * np.log(4 * R * R * np.sin(t / 2) ** 2 + (R - 1) ** 2)
    p = Ck @ X0[2 * nt:3 * nt]; _, b0, b = fe.majorant(hfun, K, p ** 2 - N, N * (N - 1)); w = -b
    base = b0 * N * (N - 1) + N * np.sum(w) - N * np.log(N)
    for fr in fracs:
        v = fr * vstar; Au = A_ub + [obj]; bu = b_ub + [-v]; X = lp(obj, Au, bu).x; lo = -np.inf
        for it in range(iters):
            p = Ck @ X[2 * nt:3 * nt]; f = np.sum(w * p * p); g = (2 * w * p) @ Ck
            S = lp(np.r_[np.zeros(2 * nt), g, np.zeros(nt)], Au, bu).x; D = S - X; pd = Ck @ D[2 * nt:3 * nt]
            lo = max(lo, f + np.sum(2 * w * p * pd)); a = np.sum(w * pd * pd); bq = 2 * np.sum(w * p * pd)
            X = X + (1.0 if a <= 0 else min(1.0, max(0.0, -bq / (2 * a)))) * D
        fn = np.sum(w * (Ck @ X[2 * nt:3 * nt]) ** 2)
        pX = Ck @ X[2 * nt:3 * nt]; _, b0x, bx = fe.majorant(hfun, K, pX ** 2 - N, N * (N - 1)); wx = -bx
        ere = (np.sum(wx * pX * pX) - (b0x * N * (N - 1) + N * np.sum(wx) - N * np.log(N))) / N
        print('      re-optimised majorant at the FW measure: e_rel = %.3f (fixed-majorant value %.3f)' % (ere, (fn - base) / N), flush=True)
        print('(n,k,d)=(%d,%d,%d)  B_n <= %.4f (%.2f v*)  needs e_rel < %.3f [FW lower %.3f]   ->  2sinh(x0)+B_n/n = %.4f' %
              (n, k, d, v, fr, (fn - base) / N, (lo - base) / N, 2 * np.sinh(x0) + v / n), flush=True)
if __name__ == "__main__":
    n, k, d = map(int, sys.argv[1:4]); curve(n, k, d, [float(t) for t in sys.argv[4].split(',')])
