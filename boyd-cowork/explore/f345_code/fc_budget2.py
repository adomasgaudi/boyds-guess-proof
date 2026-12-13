# Confinement fork (FLOAT, NOT rigorous): gain from the TRIVIAL confinement u_i <= x (every inside root has
# |a_i| >= e^{-x} because the u_i are positive and sum to x), i.e. inner circle e^{-x} instead of e^{-L0}, outer = unit circle.
# Applied to all frequencies n <= k (so also the boxes and the remainder improve).  Ideal per-x LP certificates.
import sys, time, numpy as np
import f9_tilt, numpy as _np
_lp0 = f9_tilt.logPhi
f9_tilt.logPhi = lambda q, r, th: _np.maximum(_lp0(q, r, th), -60.0)   # clip: only makes upper constraints stricter
from f9_tilt import CertLP, supbox, confinement, L
def budget(k, d, xfs, sampled=False):
    s = 1.0 / d; top = L * (1 - k * s)
    for xf in xfs:
        x = xf * top; t = time.time(); res = []
        for mode in ('base', 'triv'):
            B = {}
            for n in range(1, k + 1):
                lp = CertLP(n, k, d, x, conf=None if mode == 'base' else (0.0, x))
                for sig in (1, -1): B[(n, sig)] = lp([0.0] * (n - 1) + [float(sig)])
            g = {}
            for m in range(1, k + 1):
                Bp = [B[(n, 1)] for n in range(1, m)]; Bm = [B[(n, -1)] for n in range(1, m)]
                g[m] = max((supbox(m, sig, x, Bp, Bm, np.zeros(m - 1)) + B[(m, sig)]) / m for sig in (1, -1))
            if sampled and mode == 'triv':
                Bp = [B[(n, 1)] for n in range(1, k)]; Bm = [B[(n, -1)] for n in range(1, k)]
                conf = confinement(k, x, Bp, Bm); conf = (conf[0], min(conf[1], x)); lpc = CertLP(k, k, d, x, conf=conf)
                g['conf'] = max((supbox(k, sig, x, Bp, Bm, np.zeros(k - 1)) + lpc([0.0] * (k - 1) + [float(sig)])) / k for sig in (1, -1))
            res.append((mode, g))
        print('k %d d %d x=%.2f top | ' % (k, d, xf) + ' | '.join('%s: %s' % (mo, ' '.join('g%s %.4f' % (m, v) for m, v in g.items())) for mo, g in res) + '  [%.0fs]' % (time.time() - t), flush=True)
if __name__ == "__main__":
    k = int(sys.argv[1]); sampled = 'conf' in sys.argv
    for d in [int(v) for v in sys.argv[2:] if v.isdigit()]: budget(k, d, (1.0, 0.96, 0.92, 0.85), sampled)
