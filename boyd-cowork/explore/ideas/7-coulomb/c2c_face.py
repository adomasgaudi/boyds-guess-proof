# c2c_face.py (FLOAT).  Smallest ALD_out constant e at which the certificate-LP value starts to drop:
#   e_face = min over OPTIMAL dual measures of  [ sum_k w_k p_k^2 - (b0 N(N-1) + N sum w - N log N) ] / N
# for the majorant (b0, -w) optimised at the LP vertex (any majorant gives a valid ALD consequence).
# Frank-Wolfe over the optimal face (value >= v* - slack), as fp_fw.py.  Reports the FW upper bound and the FW-gap
# lower bound on e_face.  For e < e_face(lower) the ALD_out(e)-constrained LP value is strictly below v*.
import sys, time, numpy as np
sys.path.insert(0, '../../f345_code'); sys.path.insert(0, '../../f_code')
import fp_energy as fe
from fp_fw import build
from scipy.optimize import linprog
def main(n, k, d, sig=-1, K=None, iters=40, slack=1e-5, nt=400):
    obj, A_ub, b_ub, A_eq, b_eq, th, x0 = build(n, k, d, sig, nt)
    nt = len(th); NV = 4 * nt; N = d - k; tau = x0 / N; R = np.exp(tau); K = K or 3 * d
    lp = lambda o, Au, bu: linprog(o, A_ub=np.array(Au), b_ub=np.array(bu), A_eq=np.array(A_eq), b_eq=np.array(b_eq), bounds=[(0, None)] * NV, method='highs')
    r = lp(obj, A_ub, b_ub); vstar = -r.fun; X = r.x
    Ck = np.cos(np.outer(np.arange(1, K + 1), th)) / tau
    hfun = lambda t: 0.5 * np.log(4 * R * R * np.sin(t / 2) ** 2 + (R - 1) ** 2)
    p = Ck @ X[2 * nt:3 * nt]; _, b0, b = fe.majorant(hfun, K, p ** 2 - N, N * (N - 1)); w = -b
    base = b0 * N * (N - 1) + N * np.sum(w) - N * np.log(N)
    Au = A_ub + [obj]; bu = b_ub + [-(vstar - slack)]
    pn0 = p[n - 1]
    print('(n,k,d)=(%d,%d,%d) v*=%.5f  N=%d  p_n at vertex %.2f  single-mode estimate p_n^2/(nN) = %.3f' % (n, k, d, vstar, N, pn0, pn0 ** 2 / (n * N)), flush=True)
    print('   vertex: e = %.3f' % ((np.sum(w * p * p) - base) / N), flush=True)
    t = time.time()
    for it in range(iters):
        p = Ck @ X[2 * nt:3 * nt]; f = np.sum(w * p * p)
        g = (2 * w * p) @ Ck; gfull = np.r_[np.zeros(2 * nt), g, np.zeros(nt)]
        S = lp(gfull, Au, bu).x; D = S - X; pd = Ck @ D[2 * nt:3 * nt]
        gap = -np.sum(2 * w * p * pd)                     # f(X) - f_min <= gap  (convexity)
        a = np.sum(w * pd * pd); bq = 2 * np.sum(w * p * pd); gam = 1.0 if a <= 0 else min(1.0, max(0.0, -bq / (2 * a)))
        X = X + gam * D
        if it % 5 == 0 or it == iters - 1:
            fn = np.sum(w * (Ck @ X[2 * nt:3 * nt]) ** 2)
            print('   FW %2d  e_face <= %.3f   e_face >= %.3f   value %.5f   p_n %.2f  (%.0fs)' % (it, (fn - base) / N, (f - gap - base) / N, -obj @ X, (Ck @ X[2 * nt:3 * nt])[n - 1], time.time() - t), flush=True)
if __name__ == "__main__":
    n, k, d = map(int, sys.argv[1:4]); main(n, k, d, iters=int(sys.argv[4]) if len(sys.argv) > 4 else 40)
