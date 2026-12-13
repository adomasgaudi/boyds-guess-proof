# k4OPUC scan (float, NOT rigorous): python k4OPUC_scan.py nt K d:sig:xf ...
import sys; sys.path.insert(0, '.')
import numpy as np, itertools, time, warnings
warnings.filterwarnings('ignore')
from k4OPUC_lp import Prob, g_of
nt = int(sys.argv[1]); K = int(sys.argv[2]); m = k = 4; T0 = time.time()
def log(*a): print('[%5.0fs]' % (time.time() - T0), *a, flush=True)
def coupled(d, sig, xf, gs, K):
    P = Prob(k, d, xf, sig=sig, nt=nt, inside='exact', gs=gs, K=K)
    eq = {n: -P.I[n-1] for n in range(1, m)}
    v, mu = P.solve(eq, ret=True)
    if v is None: return None, None
    if K <= m: return g_of(P, v), None
    Sfree = [P.On(mu, n) + P.I[n-1] for n in range(m+1, K+1)]
    cache = {}
    def val(S):
        S = tuple(S)
        if S not in cache:
            e = dict(eq); e.update({m+1+i: S[i] - P.I[m+i] for i in range(len(S))})
            vv = P.solve(e); cache[S] = -1e9 if vv is None else g_of(P, vv)
        return cache[S]
    best, bS = -1e9, None
    for S in itertools.product(*[(int(np.floor(s)), int(np.floor(s)) + 1) for s in Sfree]):
        vv = val(S)
        if vv > best: best, bS = vv, S
    imp = True
    while imp:
        imp = False
        for i in range(len(bS)):
            for dl in (-1, 1):
                S = list(bS); S[i] += dl; vv = val(S)
                if vv > best + 1e-9: best, bS, imp = vv, tuple(S), True
    return g_of(P, v), (best, bS, np.round(Sfree, 3), len(cache))
rng = np.random.default_rng(0)
for spec in sys.argv[3:]:
    d, sig, xf = spec.split(':'); d = int(d); sig = int(sig); xf = float(xf)
    P = Prob(k, d, xf, sig=sig, nt=nt); v = P.solve()
    e0 = g_of(P, v)
    e2, e3 = coupled(d, sig, xf, [0, 0, 0], K)
    log('d %d sig %+d xf %.2f x %.4f | E0 (relaxed inside, rem 0) %.5f | E2 (exact c_in, gamma=0) %.5f | E3 (+ S_n in Z, n<=%d) %.5f  S=%s free=%s LPs %d'
        % (d, sig, xf, P.x, e0, e2, K, e3[0], e3[1], e3[2], e3[3]))
    worst = -1
    for r in (0.005, 0.02, 0.05):
        for t in range(4):
            g = rng.normal(size=3); g = r * g / np.linalg.norm(g)
            vv, _ = coupled(d, sig, xf, list(g), m)
            if vv is not None: worst = max(worst, vv)
    log('    max E2 over 12 random gamma with |gamma| in {0.005,0.02,0.05}: %.5f (gamma=0: %.5f)' % (worst, e2))
