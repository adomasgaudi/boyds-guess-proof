# Insight fork B (float): decay of the cyclotomic LP value with d (n = k = 2, sig = -1, x0 = top), as a relative
# Weyl-sum bound w = B_n d / (2 n L0 (d - k))  (at the top all outside roots lie on |z| = house, so
# O_n = 2 sinh(n tau) sum cos(n theta_j) and B_n / (2 n tau (d-k)) bounds the normalised Weyl sum).
import sys, numpy as np
sys.path.insert(0, '../f_code')
from flp import design, keyset, LB, L0
n, k = 2, 2
for d in [int(a) for a in sys.argv[1:]]:
    s = 1.0 / d; x0 = LB * (1 - k * s)
    c = design(n, -1, d, k, s, x0, keyset(n, max(80, d), 60), nt=max(2399, 8 * d))
    w = c['val'] * d / (2 * n * float(L0) * (d - k))
    print('d %4d  LP B_2 %.5f  relative Weyl-sum bound w %.4f  max active q %d  sqrt(log d / d) %.4f' % (d, c['val'], w, max(c['c']), np.sqrt(np.log(d) / d)), flush=True)
