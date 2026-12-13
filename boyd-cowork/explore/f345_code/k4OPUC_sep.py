# k4OPUC: separate radial vs angular gain, and integrality to higher K (float).  python k4OPUC_sep.py nt d:sig:xf:K ...
import sys; sys.path.insert(0, '.')
import numpy as np, time, warnings
warnings.filterwarnings('ignore')
from k4OPUC_lp import Prob, g_of
nt = int(sys.argv[1]); m = k = 4; T0 = time.time()
def log(*a): print('[%5.0fs]' % (time.time() - T0), *a, flush=True)
for spec in sys.argv[2:]:
    d, sig, xf, K = spec.split(':'); d = int(d); sig = int(sig); xf = float(xf); K = int(K)
    P = Prob(k, d, xf, sig=sig, nt=nt, inside='radius'); vr = P.solve()
    P = Prob(k, d, xf, sig=sig, nt=nt, inside='exact', gs=[0, 0, 0], K=K)
    eq = {n: -P.I[n-1] for n in range(1, m)}
    v, mu = P.solve(eq, ret=True)
    log('d %d sig %+d xf %.2f | radius-only inside %.5f | exact %.5f' % (d, sig, xf, g_of(P, vr) if False else (2*m*np.sinh(P.x)+vr)/m, g_of(P, v)))
    if K <= m: continue
    # integrality n = 5..K: start at nearest integers, coordinate search +-1
    S = [int(round(P.On(mu, n) + P.I[n-1])) for n in range(m+1, K+1)]
    cache = {}
    def val(S):
        S = tuple(S)
        if S not in cache:
            e = dict(eq); e.update({m+1+i: S[i] - P.I[m+i] for i in range(len(S))})
            vv = P.solve(e); cache[S] = -1e9 if vv is None else g_of(P, vv)
        return cache[S]
    best = val(S); bS = tuple(S); imp = True
    while imp:
        imp = False
        for i in range(len(bS)):
            for dl in (-1, 1):
                T = list(bS); T[i] += dl; vv = val(T)
                if vv > best + 1e-9: best, bS, imp = vv, tuple(T), True
    log('    integrality n=5..%d: %.5f at S=%s (I_n=%s) LPs %d' % (K, best, bS, np.round(P.I[m:K], 3), len(cache)))
