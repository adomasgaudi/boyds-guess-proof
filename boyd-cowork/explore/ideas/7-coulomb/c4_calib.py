# c4_calib.py (FLOAT).  Calibrate the Weyl-sum (majorant) relaxation of the outer log-gas energy used in c2/c2c:
#   e_rel(config) = [sum_k w_k p_k^2 - (b0 N(N-1) + N sum w - N log N)] / N   (<= true e_out, since S_out <= majorant)
# for real point configurations on |z| = R: Fekete, Fekete + one cosine mode at frequency n of the LP's size, the
# clustered realisation of the LP vertex (c3), and the true e of each.
import sys, numpy as np
sys.path.insert(0, '../../f345_code'); sys.path.insert(0, '../../f_code')
import fp_energy as fe
from fB_dual import solve
from flp import LB
from c3_cluster_cost import realise, S
for (n, k, d) in [(4, 4, 41), (5, 5, 60)]:
    N = d - k; x0 = LB * (1 - k / d); tau = x0 / N; R = np.exp(tau); K = 3 * d
    hfun = lambda t: 0.5 * np.log(4 * R * R * np.sin(t / 2) ** 2 + (R - 1) ** 2)
    v, X = solve(n, k, d, sig=-1, mode='cyclo', nt=400); th = (np.arange(400) + 0.5) * np.pi / 400; mu = X[2]
    Ck = np.cos(np.outer(np.arange(1, K + 1), th)) / tau; pv = Ck @ mu
    _, b0, b = fe.majorant(hfun, K, pv ** 2 - N, N * (N - 1)); w = -b; base = b0 * N * (N - 1) + N * np.sum(w) - N * np.log(N)
    def rel(z):
        p = np.array([np.real(np.sum(z ** j)) for j in range(1, K + 1)]); return (np.sum(w * p * p) - base) / N, p[n - 1]
    def true(z): return (N * np.log(N) - S(R * z)) / N     # (radius R: S shifts by N(N-1) tau; report circle version below)
    def true_c(z): return (N * np.log(N) - S(z)) / N
    print('(n,k,d)=(%d,%d,%d)  LP vertex p_n = %.2f' % (n, k, d, pv[n - 1]))
    zF = np.exp(2j * np.pi * (np.arange(N) + 0.5) / N)
    print('   Fekete:                 e_rel %.3f   true e (unit circle) %.3f' % (rel(zF)[0], true_c(zF)))
    for a in [0.1, 0.2, 0.3]:
        # equal-mass points at the quantiles of density (1 + 2a cos(n th))/2pi  (sign -1 at n th = 0 to match sig=-1)
        g = np.linspace(0, 2 * np.pi, 200001); F = (g - (2 * a / n) * np.sin(n * g)) / (2 * np.pi)
        z = np.exp(1j * np.interp((np.arange(N) + 0.5) / N, F, g))
        er, pn = rel(z); print('   smooth mode a=%.1f:       e_rel %.3f   true e %.3f   p_n %.2f   p_n^2/(nN) %.3f' % (a, er, true_c(z), pn, pn ** 2 / (n * N)))
    for delta in [np.pi / 400, tau]:
        z = realise(th, mu, N, delta); er, pn = rel(z)
        print('   LP-vertex clusters d=%.4f: e_rel %.3f   true e %.3f   p_n %.2f' % (delta, er, true_c(z), pn))
