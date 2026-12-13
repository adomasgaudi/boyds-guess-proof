# Two-scale limit table.  Pi(w, xi) = sum_q w^q pi_q(xi), w-degree D, pi_D = xi^a (needed for a finite house limit),
# pi_q of height 1 and degree <= E, pi_0(0) = +-1.  P_N(x) = Pi(x^N, x).  Limits as N -> infinity:
#   M = exp mean_xi sum_i log+|w_i(xi)|,  G = (sup_xi max_i |w_i|)^D,  t = (1/D) mean #{|w_i| < 1},  flatness = log M/((1-t) log G).
# usage: python pitable.py D E [Mmax]
import numpy as np, itertools, sys, math, pickle
D = int(sys.argv[1]); E = int(sys.argv[2]); MMAX = float(sys.argv[3]) if len(sys.argv) > 3 else 1.5247
def grid(n): return np.exp(2j*np.pi*(np.arange(n)+0.5)/n)
def branches(coefs, xi):
    """coefs: array (m, D+1, E+1) ascending in xi, index q = power of w.  returns |w| of shape (m, len(xi), D)."""
    pw = np.array([xi**i for i in range(E+1)])                 # (E+1, n)
    c = coefs @ pw                                              # (m, D+1, n) values pi_q(xi)
    m, _, n = c.shape
    comp = np.zeros((m, n, D, D), dtype=complex)
    comp[:, :, np.arange(1, D), np.arange(D-1)] = 1
    lead = c[:, D, :]
    for q in range(D): comp[:, :, q, D-1] = -c[:, q, :]/lead
    return np.abs(np.linalg.eigvals(comp))
polys = [np.array(t, dtype=float) for t in itertools.product((-1, 0, 1), repeat=E+1)]
mids = [p for p in polys if p.any()] + [np.zeros(E+1)]
p0s = [p for p in polys if p[0] != 0]
xi0 = grid(40); xi1 = grid(1536); cand = []
tops = []
for a in range(E+1):
    t = np.zeros(E+1); t[a] = 1; tops.append(t)
allmid = list(itertools.product(range(len(mids)), repeat=D-1))
for top in tops:
    for p0 in p0s:
        for s in range(0, len(allmid), 4000):
            blk = allmid[s:s+4000]
            C = np.array([[p0]+[mids[i] for i in mm]+[top] for mm in blk])
            r = branches(C, xi0)
            x = np.log(np.maximum(r, 1)).sum(axis=2).mean(axis=1)
            for i in np.nonzero(x < math.log(MMAX)+0.02)[0]: cand.append(C[i])
print('D=%d E=%d: %d candidates after the coarse sieve' % (D, E, len(cand)), flush=True)
rows = []
for s in range(0, len(cand), 200):
    C = np.array(cand[s:s+200]); r = branches(C, xi1)
    x = np.log(np.maximum(r, 1)).sum(axis=2).mean(axis=1); xin = -np.log(np.minimum(r, 1)).sum(axis=2).mean(axis=1)
    L = D*np.log(r.max(axis=(1, 2))); t = (r < 1).sum(axis=2).mean(axis=1)/D
    Lr = -D*np.log(r.min(axis=(1, 2)))
    uni = (np.abs(r-1) < 1e-7).mean(axis=(1, 2))               # share of branches on the unit circle (cyclotomic-type factor)
    for i in range(len(C)):
        Ci = C[i]; rev = Ci[::-1, ::-1]
        # reciprocal Pi: w^D xi^E Pi(1/w, 1/xi) = +-Pi up to a shift in xi
        def norm(A):
            A = A.copy(); nz = np.nonzero(np.abs(A).sum(axis=0))[0]; A = np.roll(A, -nz[0], axis=1) if len(nz) else A
            return A
        if np.array_equal(norm(rev), norm(Ci)) or np.array_equal(norm(rev), -norm(Ci)): continue
        if uni[i] > 1e-3: continue
        if 1e-6 < x[i] < math.log(MMAX): rows.append((float(np.exp(x[i])), float(np.exp(L[i])), float(t[i]), float(x[i]/((1-t[i])*L[i])), float(np.exp(Lr[i])), float(xin[i]), C[i].astype(int).tolist()))
pickle.dump(rows, open('pitable_%d_%d.pkl' % (D, E), 'wb'))
rows.sort(); seen = set(); n = 0
print('M        G        t       flat    G(reverse)  Pi (pi_0 .. pi_D, ascending in xi)')
for M, G, t, fl, Gr, xin, C in rows:
    key = (round(M, 5), round(G, 3), round(t, 3))
    if key in seen: continue
    seen.add(key); n += 1
    print('%.6f %.4f  %.4f  %.4f  %10.4f  %s' % (M, G, t, fl, Gr, C))
print('%d rows, %d distinct (M, G, t)' % (len(rows), n))
w = [r for r in rows if r[2] < 1/3 - 1e-3]
print('wedge rows (t < 1/3): %d;  least G: %s;  largest flatness: %s' % (len(w), '%.4f' % min(r[1] for r in w) if w else '-', '%.4f' % max(r[3] for r in w) if w else '-'))
print('all rows: least G %.4f' % min(r[1] for r in rows))
