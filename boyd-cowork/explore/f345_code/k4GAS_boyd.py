# K4-GAS (float): tightness check at Boyd's x^12 + x^8 - 1 (n = k = 4, d = 12): its exact roots against the constraints
# of k4GAS_milp (Res(P,Phi_q) >= 1 for the key set, outer objective sum tau*t1) and the LP / MILP values at d = 12.
import sys, numpy as np
sys.path.insert(0, '../f_code')
from flp import L0, LB, radii, kappa, keyset, logPhi
n = k = 4; d = 12; sig = -1
al = np.roots([1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, -1]); out = al[np.abs(al) > 1]; inn = al[np.abs(al) < 1]
kap = float(kappa(n, d)); R1 = float(radii(d)[0])
c = sig * np.cos(n * np.angle(out)); t1 = 2 * n * (kap * np.maximum(c, 0) + np.minimum(c, 0))
tau = np.log(np.abs(out))
print('house %.6f R1 %.6f, L = %.6f (L0 %.6f); outer %d inner %d' % (np.abs(out).max(), R1, d * np.log(np.abs(out).max()), float(L0), len(out), len(inn)))
print('true sig*O_4 = %.5f ; sum tau*t1 = %.5f' % (sig * np.real(np.sum(out ** n - np.conj(out) ** (-n))), np.sum(tau * t1)))
print('min over keys of log|Res(P,Phi_q)|: %.4f' % min(sum(np.sum(np.log(np.abs(np.exp(1j * a) - al))) for a in [2 * np.pi * j / q for j in range(1, q + 1) if np.gcd(j, q) == 1]) for q in keyset(n)))
from k4GAS_milp import run
for mode, nt in (('lpc', 400), ('lp', 200)):
    run(n, k, d, mode, nt, tl=120)
