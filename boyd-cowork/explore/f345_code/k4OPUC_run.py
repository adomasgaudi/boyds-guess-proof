# k4OPUC driver (float, NOT rigorous).  python k4OPUC_run.py d sig xf nt K [gamma search: 0/1]
import sys; sys.path.insert(0, '.')
import numpy as np, itertools, time
from k4OPUC_lp import Prob, g_of, L0
from scipy.optimize import minimize
d = int(sys.argv[1]); sig = int(sys.argv[2]); xf = float(sys.argv[3]); nt = int(sys.argv[4]); K = int(sys.argv[5])
gsearch = int(sys.argv[6]) if len(sys.argv) > 6 else 0
k = m = 4
T0 = time.time()
def log(*a): print('[%5.0fs]' % (time.time() - T0), *a, flush=True)
P = Prob(k, d, xf, sig=sig, nt=nt, inside='relaxed')
v = P.solve(); log('d', d, 'sig', sig, 'xf', xf, 'x %.5f' % P.x, 'E0 relaxed inside, zero remainder: B/4 %.5f g %.5f' % (v/4, g_of(P, v)))
def coupled(gs, K, branch=True, verbose=False):
    P = Prob(k, d, xf, sig=sig, nt=nt, inside='exact', gs=gs, K=K)
    eq = {n: -P.I[n-1] for n in range(1, m)}
    v, mu = P.solve(eq, ret=True)
    if v is None: return None, None, P
    base = g_of(P, v)
    if K <= m or not branch: return base, None, P
    # O_n = S_n - I_n, S_n integer, m < n <= K: maximise over integer vectors (local lattice search from roundings)
    Ofree = [P.On(mu, n) for n in range(m+1, K+1)]
    Sfree = [Ofree[i] + P.I[m + i] for i in range(len(Ofree))]
    cache = {}
    def val(S):
        S = tuple(S)
        if S not in cache:
            e = dict(eq); e.update({m+1+i: S[i] - P.I[m+i] for i in range(len(S))})
            vv = P.solve(e); cache[S] = -1e9 if vv is None else g_of(P, vv)
        return cache[S]
    best = -1e9; bS = None
    for S in itertools.product(*[(int(np.floor(s)), int(np.floor(s)) + 1) for s in Sfree]):
        vv = val(S)
        if vv > best: best, bS = vv, S
    improved = True
    while improved:          # coordinate moves +-1
        improved = False
        for i in range(len(bS)):
            for dl in (-1, 1):
                S = list(bS); S[i] += dl; vv = val(S)
                if vv > best + 1e-9: best, bS, improved = vv, tuple(S), True
    if verbose: log('   free S_n (n=%d..%d):' % (m+1, K), np.round(Sfree, 3), 'best integer S', bS, 'LPs', len(cache))
    return base, best, P
g0 = [0.0]*(k-1)
b, i, P = coupled(g0, m)
log('E1+E2 exact inside at gamma=0, O_1..O_3 = 0: g %.5f   (sig I_4 = %.5f = 2m sinh x %.5f)' % (b, sig*P.I[m-1], 2*m*np.sinh(P.x)))
log('   inside roots |a| =', np.round(np.abs(P.roots), 4), 'arg/(pi/4) =', np.round(np.angle(P.roots)/(np.pi/4), 3))
P1 = Prob(k, d, xf, sig=sig, nt=nt, inside='exact', gs=g0, K=m); v1 = P1.solve()
log('E1 exact inside at gamma=0, low frequencies free: g %.5f' % g_of(P1, v1))
if K > m:
    b, i, P = coupled(g0, K, verbose=True)
    log('E3 gamma=0 + integrality S_n in Z for n=5..%d: g %.5f (no integrality %.5f)' % (K, i, b))
if gsearch:
    # sup over gamma of the coupled bound without integrality (E2), then integrality at the maximiser
    def f(g):
        if max(abs(np.array(g))) >= 0.95: return 10.0
        bb, _, _ = coupled(list(g), m)
        return 10.0 if bb is None else -bb
    best = (-f(g0), g0)
    for start in ([0.08, 0, 0], [-0.08, 0, 0], [0, 0.08, 0], [0, -0.08, 0], [0, 0, 0.08], [0, 0, -0.08]):
        vv = -f(start); log('   gamma', start, 'E2 g %.5f' % vv)
        if vv > best[0]: best = (vv, start)
    r = minimize(f, best[1], method='Nelder-Mead', options=dict(initial_simplex=None, xatol=2e-3, fatol=2e-5, maxfev=60))
    log('E2 sup over gamma (Nelder-Mead, %d evals): g %.5f at gamma' % (r.nfev, -r.fun), np.round(r.x, 4))
    if K > m:
        b, i, P = coupled(list(r.x), K, verbose=True)
        log('E3 at that gamma: g %.5f (no integrality %.5f)' % (i, b))
