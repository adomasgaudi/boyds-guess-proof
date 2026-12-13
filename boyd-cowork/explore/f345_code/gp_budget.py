# GAP-PATTERN (AI-only, FLOAT, NOT rigorous): ideal per-x certificate budget g_m(k,d,x) with and without the box remainder.
import sys, os, time, json
os.environ.setdefault('OMP_NUM_THREADS', '1')
F345 = r'C:/Users/fresh prince/Desktop/coding/godel-monodromy/boyd-cowork/explore/f345_code'
sys.path.insert(0, F345); os.chdir(F345)
import numpy as np
from f9_tilt import CertLP, supbox, L
def B(m, k, d, x, nt=None):
    lp = CertLP(m, k, d, x, nt=nt)
    return {sig: lp([0.0] * (m - 1) + [float(sig)]) for sig in (1, -1)}
def row(k, d, xf, rem=True, ms=None, nt=None):
    x = xf * L * (1 - k / d); t = time.time()
    Bs = {n: B(n, k, d, x, nt) for n in range(1, k + 1)}
    out = {'k': k, 'd': d, 'xf': xf, 'x': x, 'sh': 2 * np.sinh(x)}
    for m in (ms or range(1, k + 1)):
        z = 2 * np.sinh(x) + max(Bs[m][1], Bs[m][-1]) / m
        out['z%d' % m] = z
        if rem and m >= 2:
            Bp = [Bs[n][1] for n in range(1, m)]; Bm = [Bs[n][-1] for n in range(1, m)]
            g = max((supbox(m, sg, x, Bp, Bm, np.zeros(m - 1)) + Bs[m][sg]) / m for sg in (1, -1))
            out['g%d' % m] = g
    out['t'] = time.time() - t
    return out
if __name__ == '__main__':
    k = int(sys.argv[1]); xf = float(sys.argv[2]); rem = sys.argv[3] == '1'; nt = int(sys.argv[4]) or None
    for d in [int(v) for v in sys.argv[5:]]:
        print(json.dumps(row(k, d, xf, rem, nt=nt)), flush=True)
