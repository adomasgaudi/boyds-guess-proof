# Idea area 5, test 2 (FLOAT). Normalised Weyl-sum bounds w(n,d) = B_n d / (2 n L0 (d-k)) given by the certificate LP at
# x0 = top (INSIGHT-B sec. 3), for many n, then the relative error of the Poisson-smoothed outer-root density at the scale
# Theorem R needs (log(1/rho) = log(theta)/(2k), the most generous value):  Delta = 2 sum_n rho^n w(n,d)  (Selberg/Vaaler/
# Koksma all reduce to such an l^1 sum of Weyl-sum bounds).  (E_k) with eps < 1 needs Delta < 1.
import sys, os, numpy as np
H = os.path.dirname(os.path.abspath(__file__)); E = os.path.normpath(os.path.join(H, '..', '..'))
sys.path.insert(0, os.path.join(E, 'f_code')); sys.path.insert(0, os.path.join(E, 'f345_code'))
from fB_dual import solve
from flp import L0, THETA
k, d = int(sys.argv[1]), int(sys.argv[2]); ns = [int(a) for a in sys.argv[3].split(',')]
L = float(L0); res = {}
for n in ns:
    v = max(solve(n, k, d, sig=s, mode='cyclo', nt=400)[0] for s in (-1, 1))
    w = min(1.0, v * d / (2 * n * L * (d - k))); res[n] = w
    print('k %d d %d n %3d  B_n %.4f  w %.4f  0.6sqrt(n log(d/n)/d) %.4f' % (k, d, n, v, w, 0.6 * np.sqrt(n * max(np.log(d / n), 0) / d)), flush=True)
nn = np.arange(1, 20 * d); wi = np.interp(nn, sorted(res), [res[n] for n in sorted(res)], right=1.0)
rho = THETA ** (-1 / (2 * k))
print('k %d d %d rho %.4f  Delta = %.3f  (of which n > %d: %.3f)' % (k, d, rho, 2 * np.sum(rho ** nn * wi), max(ns), 2 * np.sum((rho ** nn * wi)[nn > max(ns)])))
