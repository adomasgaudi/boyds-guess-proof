# k4OPUC: does the integrality gain survive the sup over gamma?  (float)  python k4OPUC_intg.py nt d sig K npts R
import sys; sys.path.insert(0, '.')
import numpy as np, time, warnings; warnings.filterwarnings('ignore')
from k4OPUC_lp import Prob, g_of
nt, d, sig, K, npts, R = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4]), int(sys.argv[5]), float(sys.argv[6])
m = 4; T0 = time.time()
def E3(gs):
    P = Prob(4, d, 1.0, sig=sig, nt=nt, inside='exact', gs=list(gs), K=K)
    eq = {n: -P.I[n-1] for n in range(1, m)}
    v, mu = P.solve(eq, ret=True)
    if v is None: return None, None, None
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
    return g_of(P, v), best, bS
rng = np.random.default_rng(11)
for t in range(npts):
    g = np.zeros(3) if t == 0 else rng.uniform(-R, R, 3)
    a, b, S = E3(g)
    print('[%4.0fs] d %d K %d gamma %s: no-integrality %s, with integrality %s S=%s' % (time.time()-T0, d, K, np.round(g, 4),
          a and '%.5f' % a, b and '%.5f' % b, S), flush=True)
