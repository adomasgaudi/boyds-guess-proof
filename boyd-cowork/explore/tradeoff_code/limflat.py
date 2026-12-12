# Limit world (V = 1): integer polynomial U, U(0) = 1.  M = exp mean log+|U|, t = share of the circle with |U| < 1,
# G = sup|U|, flatness = mean log+|U| / ((1 - t) log G).  Wedge: t < 1/3.  Pool: coefficients in {-1,0,1}, degree <= D.
import numpy as np, itertools, sys, math
D = int(sys.argv[1]); n = 1024; B = 1.3247179572447460**1.5
z = np.exp(2j*np.pi*(np.arange(n)+0.5)/n)
pw = np.array([z**i for i in range(D+1)])
best = []; cnt = 0; tot = 0
for chunk_head in itertools.product((-1, 0, 1), repeat=min(D, 4)):
    tails = np.array(list(itertools.product((-1, 0, 1), repeat=D-min(D, 4))), dtype=float) if D > 4 else np.zeros((1, 0))
    C = np.hstack([np.ones((len(tails), 1)), np.tile(chunk_head, (len(tails), 1)), tails])
    a = np.abs(C @ pw); la = np.log(np.maximum(a, 1e-300))
    x = np.maximum(la, 0).mean(axis=1); t = (a < 1).mean(axis=1); L = la.max(axis=1)
    fl = x/np.maximum((1-t)*L, 1e-12)
    ok = (t < 1/3) & (x <= math.log(B)) & (x > 1e-9)
    tot += len(C); cnt += int(ok.sum())
    for i in np.nonzero(ok)[0]: best.append((float(fl[i]), float(np.exp(x[i])), float(t[i]), float(np.exp(L[i])), tuple(int(v) for v in C[i])))
    best = sorted(best, reverse=True)[:4000]
print('D=%d: %d polynomials, %d in the wedge with M <= B' % (D, tot, cnt))
seen = set(); k = 0
for fl, M, t, G, U in best:
    key = (round(fl, 4), round(M, 4))
    if key in seen: continue
    seen.add(key); k += 1
    print('flatness %.4f  M=%.4f  t=%.4f  G=%.4f  U=%s' % (fl, M, t, G, [(i, c) for i, c in enumerate(U) if c]))
    if k >= 12: break
print('least G among them: %.4f' % min(b[3] for b in best))
