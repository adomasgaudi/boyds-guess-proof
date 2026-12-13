# Confinement fork (FLOAT test): how tight is the Rouche annulus vs the true root moduli?
# p(z) = gamma0 + sig z^k + Delta(z) (numerator of the degree-k Blaschke product); D(r) = sum |Delta_j| r^j.
# outer radius: smallest r with r^k - gamma0 > D(r); inner: largest r with gamma0 - r^k > D(r).
import numpy as np, sys
from confine_explore import blaschke
def rouche(gam, s, k):
    p, q = blaschke(gam, s); g0 = gam[0]
    D = p.copy(); D[0] -= g0; D[k] -= s; D = np.abs(D)
    rs = np.linspace(0.5, 1.0, 5001); Dr = np.array([np.sum(D * r ** np.arange(k + 1)) for r in rs])
    out = rs[(rs ** k - g0) > Dr]; inn = rs[(g0 - rs ** k) > Dr]
    return (out.min() if len(out) else np.nan, inn.max() if len(inn) else np.nan), abs(np.roots(p[::-1]))
k = int(sys.argv[1]); x = float(sys.argv[2]); G = float(sys.argv[3])
rng = np.random.default_rng(0); worst = [9, 0, 0, 9]
for t in range(400):
    gam = [np.exp(-x)] + list(rng.uniform(-G, G, k - 1))
    for s in (1, -1):
        (ro, ri), rm = rouche(gam, s, k)
        worst = [min(worst[0], -np.log(ro)) if ro == ro else 0, max(worst[1], -np.log(rm.max())) if False else worst[1], max(worst[2], -np.log(ri)) if ri == ri else 9, worst[3]]
        worst[1] = max(worst[1], 0); worst[3] = min(worst[3], -np.log(rm.max()))
print('k %d x %.3f |gamma_j|<=%.2f: Rouche u1 >= %.4f (true min u = %.4f);' % (k, x, G, worst[0], worst[3]))
