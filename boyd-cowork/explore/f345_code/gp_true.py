# GAP-PATTERN (FLOAT, heuristic): true slack of the problem on height-1 polynomials.
# min over monic P with coefficients in {-1,0,1}, P(0) = +-1, P != +-P*, house > 1, of log(house^d)/L_B, by (d, k).
import itertools, numpy as np, sys
th = 1.324717957244746; LB = 1.5 * np.log(th)
best = {}
for d in range(3, int(sys.argv[1]) + 1):
    for c0 in (1, -1):
        mids = np.array(list(itertools.product((-1, 0, 1), repeat=d - 1)), dtype=float)
        n = len(mids)
        # coefficients high->low: 1, mids..., c0
        C = np.zeros((n, d, d)); C[:, 1:, :-1] = np.eye(d - 1)
        coef = np.hstack([mids, np.full((n, 1), c0)])           # a_{d-1}..a_0
        C[:, 0, :] = -coef
        for i0 in range(0, n, 20000):
            ev = np.linalg.eigvals(C[i0:i0 + 20000]); a = np.abs(ev)
            H = a.max(1); K = (a < 1 - 1e-9).sum(1)
            full = np.hstack([np.ones((len(H), 1)), coef[i0:i0 + 20000]])
            rec = np.all(full == full[:, ::-1], 1) | np.all(full == -full[:, ::-1], 1)
            ok = (~rec) & (H > 1 + 1e-7)
            val = d * np.log(H) / LB
            for kk in np.unique(K[ok]):
                sel = ok & (K == kk); j = np.argmin(np.where(sel, val, np.inf))
                key = (d, int(kk))
                if key not in best or val[j] < best[key][0]: best[key] = (val[j], full[j].astype(int).tolist())
    print('d %2d: ' % d + '  '.join('k%d %.3f' % (k, best[(d, k)][0]) for k in range(1, d) if (d, k) in best), flush=True)
