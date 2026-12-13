# Confinement fork (AI-only, FLOAT, NOT rigorous): margin budget.  g_k = (sup_box F_sig + B_k^sig)/k at m = k,
# base = standard certificate, conf = certificate with the inside roots confined to the sampled annulus (f9_tilt.CertLP).
# Also the m = k-1 condition (no confinement possible).  Ideal per-x LP certificates.
import sys, time, numpy as np
from f9_tilt import CertLP, supbox, confinement, L
def budget(k, d, xfs):
    s = 1.0 / d; top = L * (1 - k * s); out = []
    for xf in xfs:
        x = xf * top; t = time.time(); base = {}
        for n in range(1, k + 1):
            lp = CertLP(n, k, d, x)
            for sig in (1, -1): base[(n, sig)] = lp([0.0] * (n - 1) + [float(sig)])
        Bp = [base[(n, 1)] for n in range(1, k)]; Bm = [base[(n, -1)] for n in range(1, k)]
        conf = confinement(k, x, Bp, Bm); lpc = CertLP(k, k, d, x, conf=conf)
        row = []
        for sig in (1, -1):
            sb = supbox(k, sig, x, Bp, Bm, np.zeros(k - 1))
            g0 = (sb + base[(k, sig)]) / k; gc = (sb + lpc([0.0] * (k - 1) + [float(sig)])) / k
            m1 = k - 1
            g1 = (supbox(m1, sig, x, Bp[:m1 - 1], Bm[:m1 - 1], np.zeros(m1 - 1)) + base[(m1, sig)]) / m1 if m1 >= 2 else None
            row.append((sig, g0, gc, g1))
        print('k %d d %d x=%.2f top  u in [%.3f,%.3f] | ' % (k, d, xf, conf[0], conf[1]) + ' | '.join(
            'sig %+d: base %.4f conf %.4f (m=k-1: %.4f)' % (sg, a, b, c) for sg, a, b, c in row) + '  [%.0fs]' % (time.time() - t), flush=True)
if __name__ == "__main__":
    k = int(sys.argv[1]); xfs = (1.0, 0.96, 0.92)
    for d in [int(v) for v in sys.argv[2:]]: budget(k, d, xfs)
