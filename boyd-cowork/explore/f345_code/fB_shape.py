# Insight fork B (float): shape of the extremal (dual) measure for n = k = 2, d = 41, sig = -1, and the values
# int log|Phi_q| dsigma* for q beyond the key set (are the large-q constraints automatically slack?).
import sys, numpy as np
from fB_dual import solve
sys.path.insert(0, '../f_code')
from flp import logPhi, radii
nt = 600; d = 41
v, X = solve(2, 2, d, sig=-1, mode='cyclo', nt=nt)
th = (np.arange(nt) + 0.5) * np.pi / nt
R1, r2, Lam = [float(t) for t in radii(d)]
mu1 = X[2]; nu0 = X[1]
print('dual value %.5f; mu1 (outer, mass %.4f) support, as theta/pi intervals:' % (v, mu1.sum()))
on = mu1 > 1e-9 * mu1.max()
segs = []; i = 0
while i < nt:
    if on[i]:
        j = i
        while j + 1 < nt and on[j + 1]: j += 1
        segs.append((th[i] / np.pi, th[j] / np.pi, mu1[i:j + 1].sum())); i = j + 1
    else: i += 1
print('   ', '  '.join('[%.3f,%.3f] m=%.4f' % s for s in segs))
print('   density on the support relative to the uniform density of the same total mass: max %.2f' % (mu1.max() / (mu1.sum() / nt)))
on = nu0 > 1e-9 * max(nu0.max(), 1e-30)
print('nu0 (inside mass on |z|=1, %.4f) at theta/pi =' % nu0.sum(), np.round(th[on] / np.pi, 3)[:20])
print('constraint values int log|Phi_q| dsigma*  (slack; ~0 = active):')
out = []
for q in list(range(1, 41)) + [60, 84, 97, 120, 151, 200, 301, 401]:
    val = (np.dot(np.maximum(logPhi(q, 1.0, th), -60), X[0] + X[1]) + np.dot(logPhi(q, R1, th), X[2]) + np.dot(logPhi(q, r2, th), X[3]))
    out.append('%d:%.4f' % (q, val))
print('   ', ' '.join(out))
