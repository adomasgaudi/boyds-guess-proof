"""
boyd-conjh-nested.py -- how much does the layer-cake relaxation lose?
For a fixed test function G, compare per-arc costs
  relaxed  M_G(h) = int_0^h osc_t Im G(s e^{it}) ds/s        (each level's interval chosen freely)
  nested   N_G(h) = - min over unimodal profiles v <= h on a t-interval of int Re G(v e^{it}) dt
(nested superlevel intervals, by dynamic programming on a grid; t-domain of length 3 pi).
Usage: python boyd-conjh-nested.py G.npy x kappa      [Computed, numerical]
"""
import os; os.environ.setdefault("OPENBLAS_NUM_THREADS", "1")
import numpy as np, sys
D = os.path.dirname(os.path.abspath(__file__))
g = {'__file__': os.path.join(D, 'boyd-conjh-lp.py'), '__name__': 'lib'}
exec(open(os.path.join(D, 'boyd-conjh-lp.py')).read(), g)
Gval = g['Gval']

def Gfun(coef, B):
    return lambda z: sum(c * Gval(b, z) for c, b in zip(coef, B) if c != 0)

def costs(G, h, S=80, T=300, L=3 * np.pi):
    s_edges = np.linspace(0, h, S + 1)
    t = np.linspace(0, L, T + 1)
    relaxed = 0.0
    # level i covers (s_edges[i], s_edges[i+1]); cost of an interval at that level is
    # int_J [Re G(s_{i+1} e^{it}) - Re G(s_i e^{it})] dt   (exact layer increment)
    Pi = []
    prev = np.real(G(s_edges[0] * np.exp(1j * t)))
    for i in range(S):
        cur = np.real(G(s_edges[i + 1] * np.exp(1j * t)))
        f = cur - prev; prev = cur
        P = np.concatenate([[0], np.cumsum((f[1:] + f[:-1]) / 2 * np.diff(t))])
        Pi.append(P)
        # relaxed: best interval at this level alone
        relaxed += min(0.0, np.min(P[None, :] - np.maximum.accumulate(P)[:, None]) if False else (P - np.maximum.accumulate(P)).min())
    # nested DP: V(a,b) over a<=b
    INF = 1e18
    best = 0.0
    Vprev = None
    ia = np.arange(T + 1)
    for i in range(S):
        P = Pi[i]
        cost = P[None, :] - P[:, None]                      # cost[a,b] = P[b]-P[a]
        mask = ia[:, None] <= ia[None, :]
        if Vprev is None:
            V = np.where(mask, cost, INF)
        else:
            # M(a,b) = min_{a'<=a, b'>=b} Vprev(a',b')
            Mm = np.minimum.accumulate(Vprev, axis=0)
            Mm = np.minimum.accumulate(Mm[:, ::-1], axis=1)[:, ::-1]
            V = np.where(mask, cost + Mm, INF)
        best = min(best, V.min())
        Vprev = V
    return -relaxed, -best

if __name__ == '__main__':
    arr = np.load(sys.argv[1]); coef = arr[0] + 1j * arr[1]
    B = eval(open(sys.argv[1] + '.basis.txt').read())
    x = float(sys.argv[2]); kappa = float(sys.argv[3])
    G = Gfun(coef, B)
    print('Re G(1) = %.5f' % np.real(G(np.array(1.0 + 0j))))
    res = {}
    for name, h in (('1', 1.0), ('sqrt x', np.sqrt(x)), ('x', x)):
        r, nst = costs(G, h)
        res[name] = (r, nst)
        print('h = %-7s relaxed M = %.4f   nested N = %.4f' % (name, r, nst), flush=True)
    for j, lab in ((0, 'relaxed'), (1, 'nested')):
        C = kappa * (res['x'][j] + res['sqrt x'][j]) + 2 * (1 - 2 * kappa) * res['1'][j]
        print('%s C = %.4f  (need < 2 pi = 6.2832)' % (lab, C))
