# Normalised Weyl sum w(n,d) = |sum_out cos n th|/(d-k) at the top (k = n = 2), E1 (smoothed disc energy)
# vs the cyclotomic LP numbers of INSIGHT-B sec. 3 (fB_decay.py), and the Boyd-family arc concentration.
import numpy as np
from e1_margins import E1, top, LB
LP = {41: 0.182, 100: 0.125, 200: 0.097, 400: 0.076}
for d in [41, 100, 200, 400]:
    k = n = 2; x0, t0 = top(k, d)
    m, _ = E1(k, d)                       # margin = 2 sinh x0 + O_k/k ; O_k = 2 sinh(k t0) sum_out cos
    S = (m - 2*np.sinh(x0)) * k / (2*np.sinh(k*t0))
    mi, _ = E1(k, d, ideal=True); Si = (mi - 2*np.sinh(x0)) * k / (2*np.sinh(k*t0))
    print(f'd={d}: w_E1 honest={S/(d-k):.3f}  w_E1 ideal={Si/(d-k):.3f}  w_LP={LP[d]:.3f}  ratio honest/LP={S/(d-k)/LP[d]:.2f}')
r = np.roots([1, 1, 0, -1]); out = r[np.abs(r) > 1]; phi = abs(np.angle(out[0]))
gap = 2*np.pi - 2*phi
print(f'Boyd x^3+x^2-1: outer arg phi={phi:.5f}; pair gap (2pi-2phi)/k = {gap:.4f}/k holds 2 of 2k outer roots;'
      f' uniform count there = {gap/np.pi:.3f}; concentration factor = {2*np.pi/gap:.2f}')
print('trace of Q: s_1 =', round(float(np.real(r.sum())),6), '-> |mu_hat(k)| of the stretch =', abs(np.real(r.sum()))/3)
