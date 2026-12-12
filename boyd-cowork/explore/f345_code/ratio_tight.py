# Tightness test (float) of Theorem R at Boyd's family:  P = x^(3k) + x^(2k) - 1,  f = eps P/P* = f_c(z^k),
# f_c(w) = (1 - w^2 - w^3)/(1 + w - w^3) = 1 - w + ...   (|S_k|/k = 1).   Theorem R:  1 <= r^(-1) (M_r - 1/M_r),
# M_r = max_{|w|=r} |f_c(w)|, for every r < theta^(-1/2) (the modulus of the nearest pole).
import numpy as np
th = 1.3247179572447460260
w = np.exp(1j * np.linspace(0, 2 * np.pi, 20001))
best = (9, 0)
for r in np.linspace(0.02, th ** -0.5 - 0.002, 400):
    z = r * w; M = np.max(abs((1 - z**2 - z**3) / (1 + z - z**3))); v = (M - 1 / M) / r
    if v < best[0]: best = (v, r, M)
print('min over r of (M_r - 1/M_r)/r = %.5f at r = %.4f (M_r = %.5f, log M_r = %.5f; (3/2) log theta = %.5f; pole radius %.4f)' % (best[0], best[1], best[2], np.log(best[2]), 1.5 * np.log(th), th ** -0.5))
print('Theorem R is tight iff this minimum is 1.  It is not: the bound loses the factor above at Boyd\'s family.')
