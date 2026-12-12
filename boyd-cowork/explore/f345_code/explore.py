# Float exploration (NOT rigorous): per-degree certificates + float box-sup of the Schur remainder.
# usage: python explore.py k d [N mult]
import sys, os, json, time, numpy as np
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'f_code'))
from flp import design, finalize, tojson, fromjson, keyset, L0, LB
from schurf import box_sup
HERE = os.path.dirname(os.path.abspath(__file__))
def getcerts(k, d, xfs=(1.0, 0.97, 0.93, 0.85, 0.7), N=80, mult=60, tag=''):
    fn = os.path.join(HERE, 'certs', 'float%s_k%d_d%d.json' % (tag, k, d))
    if os.path.exists(fn): return [fromjson(c) for c in json.load(open(fn))]
    out = []
    for n in range(1, k + 1):
        for sig in (1, -1):
            for xf in xfs:
                c = design(n, sig, d, k, 1.0 / d, xf * LB * (1 - k / d), keyset(n, N, mult), nt=max(2399, 601 * n))
                if c is not None: out.append(finalize(c))
    json.dump([tojson(c) for c in out], open(fn, 'w'))
    return out
def Bs(certs, k, s, x1, x2):
    L = float(L0); B = {}
    for n in range(1, k + 1):
        y = n * L * s; triv = 2 * n * x2 * np.sinh(y) / y
        for sig in (1, -1):
            best = triv
            for c in certs:
                if c['n'] != n or c['sig'] != sig or s * c['d0'] > 1 + 1e-12: continue
                a, lam, w0, w1 = float(c['a']), float(c['lam']), float(c['w0']), float(c['w1'])
                v = max(lam * x + L * max(0.0, a * (1 - k * s) + s * (k * w0 + w1 * x)) for x in (x1, x2))
                best = min(best, v)
            B[(n, sig)] = best
    return B
def scan(certs, k, d, nx=60, xmin=0.2, verbose=False):
    s = 1.0 / d; xtop = float(L0) * (1 - k * s); worst = np.zeros(k + 1); arg = [None] * (k + 1)
    xs = np.linspace(xmin, xtop, nx + 1)
    for j in range(nx):
        x1, x2 = xs[j], xs[j + 1]; B = Bs(certs, k, s, x1, x2)
        for m in range(1, k + 1):
            Bp = [B[(n, 1)] for n in range(1, m)]; Bm = [B[(n, -1)] for n in range(1, m)]
            gp = (box_sup(m, x2, Bp, Bm, 1, refine=False)[0] + B[(m, 1)]) / m
            gm = (box_sup(m, x2, Bp, Bm, -1, refine=False)[0] + B[(m, -1)]) / m
            g = max(gp, gm)
            if g > worst[m]: worst[m] = g; arg[m] = (round(x2, 4), '+' if gp > gm else '-', round(B[(m, 1)] / m, 4), round(B[(m, -1)] / m, 4))
    return worst[1:], arg[1:]
if __name__ == "__main__":
    k = int(sys.argv[1]); d = int(sys.argv[2]); t = time.time()
    N = int(sys.argv[3]) if len(sys.argv) > 3 else 80; mult = int(sys.argv[4]) if len(sys.argv) > 4 else 60
    tag = '' if N == 80 and mult == 60 else '_N%d_%d' % (N, mult)
    certs = getcerts(k, d, N=N, mult=mult, tag=tag); t1 = time.time() - t
    w, a = scan(certs, k, d)
    print('k', k, 'd', d, 'worst g_m:', ' '.join('%.4f' % v for v in w), 'at', a, 'OK' if max(w) < 1 else 'FAIL', 'design %.0fs scan %.0fs' % (t1, time.time() - t - t1), flush=True)
