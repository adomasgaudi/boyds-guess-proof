# fp_pb.py (FLOAT ONLY).  Test of the pull-back principle PB (INSIGHT-A item 5) on actual polynomials.
# For P (monic, irreducible, non-reciprocal unit) with first nonzero index m, k roots inside, degree d, L = d log house,
# x = log M:
#   PB      :  |S_m|/m <= 2 sinh x + B_1(D = d/m, k' = k/m; x, L)          (frequency-1 certificate LP at degree d/m)
#   PB-lite :  |S_m|/m <= 2 sinh x + B_m(d, k; x, L)/m                     (frequency-m LP at degree d, NO remainder)
#   METHOD  :  |S_m|/m <= (2 m sinh x + exact remainder over the box + B_m)/m   (what the rigorous pipeline uses)
# B_n(...) = max over sig of the optimum of the flp.design LP, with L0 replaced by the polynomial's own L (so the
# certificate lemma applies to P itself: R1 = e^{L/D}, kap = sinh(nL/D)/(nL/D), r2 = e^{-L} slightly decreased).
import sys, itertools, numpy as np
sys.path.insert(0, '../f_code')
from flp import logPhi, keyset
from scipy.optimize import linprog
def lp_bound(n, sig, D, kp, x, L, nt=1801):
    tau0 = L / D; R1 = np.exp(tau0) * (1 + 1e-9); r2 = np.exp(-L) * (1 - 1e-6); Lam = L * (1 + 1e-6) + 1e-6
    kap = np.sinh(n * tau0) / (n * tau0)
    TH = (np.arange(nt) + 0.5) * np.pi / nt; keys = keyset(n)
    F0 = np.maximum(np.array([logPhi(q, 1.0, TH) for q in keys]).T, -60)
    F1 = np.array([logPhi(q, R1, TH) for q in keys]).T; F2 = np.array([logPhi(q, r2, TH) for q in keys]).T
    c = sig * np.cos(n * TH); t1 = 2 * n * (kap * np.maximum(c, 0) + np.minimum(c, 0))
    nN = len(keys); one = np.ones((nt, 1)); zer = np.zeros((nt, 1))
    A = np.vstack([np.hstack([F0, -one, zer, zer, zer]), np.hstack([F0, zer, zer, -one, zer]),
                   np.hstack([F1, -one, -one, zer, zer]), np.hstack([F2, zer, zer, -one, -Lam * one])])
    b = np.r_[np.zeros(2 * nt), -t1, np.zeros(nt)]
    s = 1.0 / D
    obj = np.r_[np.zeros(nN), L * (1 - kp * s), x, L * s * kp, L * s * x]
    r = linprog(obj, A_ub=A, b_ub=b, bounds=[(0, None)] * nN + [(0, None), (None, None), (0, None), (None, 0)], method='highs')
    return r.fun if r.status == 0 else np.inf
def data(co):
    r = np.roots(co); ab = abs(r)
    if np.min(abs(ab - 1)) < 1e-7: return None
    d = len(co) - 1; ins = r[ab < 1]; out = r[ab > 1]; k = len(ins)
    if k == 0 or k == d: return None
    H = ab.max(); L = d * np.log(H); x = float(np.sum(np.log(abs(out))))
    S = [float(np.sum(r ** n - r ** (-n)).real) for n in range(1, d + 1)]
    m = next((n for n in range(1, d + 1) if abs(S[n - 1]) > 0.5), None)
    if m is None: return None
    I = [float(np.sum(ins ** n - ins ** (-n)).real) for n in range(1, m + 1)]
    O = [float(np.sum(out ** n - out ** (-n)).real) for n in range(1, m + 1)]
    return dict(d=d, k=k, m=m, L=L, G=np.exp(L), x=x, Sm=S[m - 1], I=I, O=O)
if __name__ == "__main__":
    import sympy as sp
    z = sp.symbols('z')
    dmin, dmax, Gmax = int(sys.argv[1]), int(sys.argv[2]), float(sys.argv[3])
    rows = []
    for d in range(dmin, dmax + 1):
        cnt = 0
        for mid in itertools.product((-1, 0, 1), repeat=d - 1):
            for e in (1, -1):
                co = (1,) + mid + (e,)
                # one representative under z -> -z and P -> P*? keep all, cheap filters first
                r = np.roots(co); H = abs(r).max()
                if d * np.log(H) > np.log(Gmax): continue
                D_ = data(co)
                if D_ is None or D_['m'] < 2: continue
                if not sp.Poly(list(co), z).is_irreducible: continue
                if list(co) == [c * e for c in co[::-1]] or list(co) == [-c * e for c in co[::-1]]: continue
                D_['co'] = co; rows.append(D_); cnt += 1
        print('degree', d, 'candidates with m >= 2 and G <=', Gmax, ':', cnt, flush=True)
    seen = set(); worst = []
    for R in rows:
        key = (R['d'], round(R['G'], 9), round(R['x'], 9))
        if key in seen: continue
        seen.add(key)
        d, k, m, L, x = R['d'], R['k'], R['m'], R['L'], R['x']
        lhs = abs(R['Sm']) / m
        b1 = max(lp_bound(1, sg, d / m, k / m, x, L) for sg in (1, -1))
        bm = max(lp_bound(m, sg, d, k, x, L) for sg in (1, -1))
        pb = 2 * np.sinh(x) + b1; lite = 2 * np.sinh(x) + bm / m
        exact_I = abs(R['I'][-1]) / m - 2 * np.sinh(x)          # remainder actually used by P
        worst.append((lhs / pb, lhs / lite, R['co'], d, k, m, R['G'], x, lhs, pb, lite, exact_I, abs(R['O'][-1]) / m, bm / m))
    worst.sort(key=lambda t: -max(t[0], t[1]))
    print('\n%d distinct polynomials tested.  Columns: lhs/PB  lhs/PB-lite  d k m G x  |S_m|/m  PB-rhs  lite-rhs  (|I_m|/m - 2sinh x)  |O_m|/m  B_m/m  coeffs' % len(worst))
    for t in worst[:25]:
        print('%.4f %.4f  d%2d k%d m%d G %.4f x %.4f  lhs %.3f PB %.3f lite %.3f  remI %+.4f  |O_m|/m %.4f B_m/m %.4f  %s' % (t[0], t[1], t[3], t[4], t[5], t[6], t[7], t[8], t[9], t[10], t[11], t[12], t[13], ''.join({1: '+', 0: '0', -1: '-'}[c] for c in t[2])), flush=True)
    rem = sorted(worst, key=lambda t: -t[11])
    print('largest remainder actually used, |I_m|/m - 2 sinh x (positive = the Schur remainder is really needed by P):')
    for t in rem[:6]: print('   remI %+.5f  d%2d k%d m%d G %.4f x %.4f  lhs/PB %.4f  %s' % (t[11], t[3], t[4], t[5], t[6], t[7], t[0], ''.join({1: '+', 0: '0', -1: '-'}[c] for c in t[2])))
    print('count remI > 1e-9:', sum(1 for t in worst if t[11] > 1e-9), 'of', len(worst))
    print('violations of PB:', sum(1 for t in worst if t[0] > 1 + 1e-9), ' of PB-lite:', sum(1 for t in worst if t[1] > 1 + 1e-9))
