# K4-GAS (float, NOT rigorous): reproduce the extremal dual measure of the certificate LP at (n,k,d)=(4,4,41), sig=-1, x0=top.
import sys, time, numpy as np
from fB_dual import solve
sys.path.insert(0, '../f_code')
from flp import L0, LB, radii, kappa
n, k, d = 4, 4, 41
nt = int(sys.argv[1]) if len(sys.argv) > 1 else 400
t = time.time(); v, X = solve(n, k, d, sig=-1, mode='cyclo', nt=nt)
th = (np.arange(nt) + 0.5) * np.pi / nt; tau = float(L0) / d
print('nt %d dual %.5f B4/4 %.5f  time %.1fs  masses' % (nt, v, v / 4, time.time() - t), X.sum(axis=1), 'tau', tau)
np.save('C:/Users/fresh prince/AppData/Local/Temp/claude/s/594052356161/scratchpad/gas_X_%d.npy' % nt, X)
for name, mu in (('mu1', X[2]), ('nu0', X[1]), ('mu2', X[3]), ('mu0', X[0])):
    on = mu > 1e-7 * max(mu.max(), 1e-30); segs = []; i = 0
    while i < nt:
        if on[i]:
            j = i
            while j + 1 < nt and on[j + 1]: j += 1
            m = mu[i:j + 1].sum(); c = (mu[i:j + 1] * th[i:j + 1]).sum() / m
            segs.append('%.4f(%.2f)' % (c / np.pi, m / tau)); i = j + 1
        else: i += 1
    print(name, len(segs), 'clumps: theta/pi(mass in tau):', ' '.join(segs))
