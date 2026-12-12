# Fork 9 driver (FLOAT): only the top condition m = k (and optionally m = k-1), small-step tilt optimisation.
import sys, time, numpy as np
from f9_tilt import CertLP, supbox, confinement, L
from scipy.optimize import minimize
def one(k, d, xf, ms, out):
    s = 1.0 / d; x = xf * L * (1 - k * s); t0 = time.time(); base = {}
    for n in range(1, k + 1):
        lp = CertLP(n, k, d, x)
        for sig in (1, -1): base[(n, sig)] = lp([0.0] * (n - 1) + [float(sig)])
    for m in ms:
        Bp = [base[(n, 1)] for n in range(1, m)]; Bm = [base[(n, -1)] for n in range(1, m)]
        lp = CertLP(m, k, d, x); conf = confinement(k, x, Bp, Bm) if m == k else None
        lpc = CertLP(m, k, d, x, conf=conf) if conf else None
        for sig in (1, -1):
            def G(mu, lpx): return supbox(m, sig, x, Bp, Bm, np.array(mu)) + lpx(list(mu) + [float(sig)])
            def opt(lpx):
                simp = np.vstack([np.zeros(m - 1), 0.03 * np.eye(m - 1)])
                r = minimize(lambda mu: G(mu, lpx), np.zeros(m - 1), method='Nelder-Mead', options={'xatol': 2e-4, 'fatol': 2e-6, 'maxfev': 12 * m, 'initial_simplex': simp})
                return G(np.zeros(m - 1), lpx), r.fun, r.x
            g0, gt, mu = opt(lp)
            line = 'k %d d %d x=%.2f top m %d sig %+d | base %.4f tilt %.4f (mu %s) rem/m %.4f' % (k, d, xf, m, sig, g0 / m, gt / m, np.round(mu, 3), (supbox(m, sig, x, Bp, Bm, np.zeros(m - 1)) - 2 * m * np.sinh(x)) / m)
            if lpc:
                gc, gtc, muc = opt(lpc)
                line += ' | confine u in [%.3f,%.3f]: base %.4f tilt %.4f' % (conf[0], conf[1], gc / m, gtc / m)
            out(line + '  [%.0fs]' % (time.time() - t0))
if __name__ == "__main__":
    k = int(sys.argv[1]); d = int(sys.argv[2]); xf = float(sys.argv[3]); ms = [int(v) for v in sys.argv[4].split(',')]
    one(k, d, xf, ms, lambda *a: print(*a, flush=True))
