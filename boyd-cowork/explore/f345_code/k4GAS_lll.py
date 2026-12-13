# K4-GAS (float, NOT rigorous): column generation for the certificate LP dual at x0 = top with ADAPTED integer keys.
# Loop: solve the dual LP (fB_dual 'cyclo' + extra keys Q) -> extremal measure sigma -> LLL on the Gram form
#   G = sum_w sigma(w) Re(v(w) v(w)^*), v(w) = (1, w, ..., w^e), to find integer Q small on the atoms of sigma ->
#   keep Q with  int log|Q| dsigma < 0  (i.e. sigma violates |Res(P, Q)| >= 1) -> add as keys -> repeat.
# Validity of an extra key Q at x0 = top [P sketch]: for monic P, log|Res(P,Q)| = sum over roots of log|Q(alpha)| >= 0 if
#   gcd(P,Q) = 1; outer roots lie on |z| = R1 exactly (top); inner roots are swept onto |z| = 1, r2 and log|Q| is
#   subharmonic, so the swept integral is >= the point value.  Hence every true P (with gcd(P,Q)=1) gives a feasible measure.
# usage: python k4GAS_lll.py n k d nt rounds degs
import sys, time, numpy as np, flint
sys.path.insert(0, '../f_code')
from flp import L0, LB, radii, kappa, keyset, logPhi
from scipy.optimize import linprog
def logQ(c, z):          # c: coefficients low -> high
    return np.maximum(np.log(np.abs(np.polynomial.polynomial.polyval(z, c)) + 1e-300), -60.0)
def setup(n, k, d, nt, sig=-1):
    s = 1.0 / d; x0 = LB * (1 - k * s); R1, r2, Lam = [float(t) for t in radii(d)]
    kap = float(kappa(n, d)); L = float(L0); th = (np.arange(nt) + 0.5) * np.pi / nt
    c = sig * np.cos(n * th); t1 = 2 * n * (kap * np.maximum(c, 0) + np.minimum(c, 0))
    return dict(n=n, k=k, d=d, s=s, x0=x0, R1=R1, r2=r2, Lam=Lam, L=L, th=th, t1=t1, nt=nt, tau=x0 / (d - k))
def keyrow_cyc(S, q):
    th = S['th']; return np.r_[np.maximum(logPhi(q, 1.0, th), -60), np.maximum(logPhi(q, 1.0, th), -60), logPhi(q, S['R1'], th), logPhi(q, S['r2'], th)]
def keyrow_Q(S, c):      # symmetric split: half the mass at +theta, half at -theta (Q real => equal)
    th = S['th']; z = np.exp(1j * th)
    return np.r_[logQ(c, z), logQ(c, z), logQ(c, S['R1'] * z), logQ(c, S['r2'] * z)]
def solve(S, rows):
    nt = S['nt']; e = np.ones(nt); z = np.zeros(nt)
    obj = -np.r_[z, z, S['t1'], z]
    A_ub = [np.r_[e, z, e, z], np.r_[z, e, z, e], -S['Lam'] * np.r_[z, z, z, e]] + [-r for r in rows]
    b_ub = [S['L'] * (1 - S['k'] * S['s']), S['L'] * S['s'] * S['k'], -S['L'] * S['s'] * S['x0']] + [0.0] * len(rows)
    res = linprog(obj, A_ub=np.array(A_ub), b_ub=np.array(b_ub), A_eq=np.array([np.r_[z, z, e, z]]), b_eq=[S['x0']], bounds=[(0, None)] * (4 * nt), method='highs')
    return -res.fun, res.x.reshape(4, nt)
def atoms(S, X):         # list of (complex point, weight in root units) incl. conjugates
    th = S['th']; out = []
    for j, r in ((0, 1.0), (1, 1.0), (2, S['R1']), (3, S['r2'])):
        for i in np.where(X[j] > 1e-12)[0]:
            w = X[j][i] / S['tau'] / 2; out += [(r * np.exp(1j * th[i]), w), (r * np.exp(-1j * th[i]), w)]
    return out
def price(S, X, e, eps=1e-6, power=1.0, scale=1e9):
    at = atoms(S, X); G = np.zeros((e + 1, e + 1))
    for w, m in at:
        v = w ** np.arange(e + 1); G += (m ** power) * np.real(np.outer(v, np.conj(v)))
    G += eps * np.eye(e + 1)
    U = np.linalg.cholesky(G)          # G = U U^T ; Q(c) = |U^T c|^2 ; lattice rows = rows of U
    B = flint.fmpz_mat([[int(round(scale * U[i, j])) for j in range(e + 1)] for i in range(e + 1)])
    Bred = B.lll()
    # recover coefficient vectors: c = Bred * B^{-1}
    Bf = np.array([[int(B[i, j]) for j in range(e + 1)] for i in range(e + 1)], dtype=float)
    Rf = np.array([[int(Bred[i, j]) for j in range(e + 1)] for i in range(e + 1)], dtype=float)
    C = np.rint(Rf @ np.linalg.inv(Bf)).astype(np.int64)
    found = []
    for c in C:
        if not np.any(c): continue
        c = c[:np.max(np.nonzero(c)) + 1]
        if len(c) < 2: continue
        val = sum(m * logQ(c, np.array([w]))[0] for w, m in at)
        found.append((val, tuple(int(t) for t in c)))
    return sorted(found)
if __name__ == "__main__":
    n, k, d, nt, rounds = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4]), int(sys.argv[5])
    degs = [int(t) for t in sys.argv[6].split(',')]
    S = setup(n, k, d, nt); rows = [keyrow_cyc(S, q) for q in keyset(n)]
    keys = []; t0 = time.time()
    v, X = solve(S, rows); print('round 0: cyclotomic LP %.5f (B_n/n %.5f)' % (v, v / n), flush=True)
    for it in range(1, rounds + 1):
        new = []
        for e in degs:
            for p in (1.0, 0.5):
                for val, c in price(S, X, e, power=p)[:6]:
                    if val < -1e-3 and c not in keys and (tuple(-t for t in c) not in keys): new.append((val, c))
        new = sorted(set(new))[:12]
        if not new: print('round %d: no violated integer key found (degrees %s)' % (it, degs), flush=True); break
        for val, c in new:
            keys.append(c); rows.append(keyrow_Q(S, np.array(c, dtype=float)))
        v, X = solve(S, rows)
        print('round %d: +%d keys (most violated %.3f, deg %d, height %d) -> LP %.5f (B_n/n %.5f)  [%.0fs]' % (it, len(new), new[0][0], len(new[0][1]) - 1, max(abs(t) for t in new[0][1]), v, v / n, time.time() - t0), flush=True)
        print('    e.g.', new[0][1], flush=True)
    import json; json.dump(keys, open('C:/Users/fresh prince/AppData/Local/Temp/claude/s/594052356161/scratchpad/gas_keys_%d_%d.json' % (n, d), 'w'))
