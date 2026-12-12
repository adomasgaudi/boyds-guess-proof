"""
boyd-conjh-lp.py -- generalised Theorem J ("Theorem J_G", BOYD-CONJ-H.md section 2):
for any G analytic on |zeta| <= max h with G(0) = 0, a capacity-1 hedgehog chart satisfies
    (1/n) sum_k M_G(h_k) >= -2 pi Re G(1),   M_G(h) = int_0^h osc_t Im G(s e^{it}) ds / s.
For the reciprocal three-length hedgehog at R^{4n} = x this gives a contradiction (=> cap < 1) if
    C(G) := kappa [M_G(x) + M_G(sqrt x)] + 2(1 - 2 kappa) M_G(1) < 2 pi   with Re G(1) = -1.
C is convex in G; after discretising s and t it is a linear program. This script solves it over a
basis (scaled monomials + logs log(1 - zeta e^{-i th}/lam)) and reports the optimum.
[Computed, numerical: LP optimum on a grid; a found G is re-checked on finer grids]
usage: python boyd-conjh-lp.py kappa x [D] [T]
"""
import os; os.environ.setdefault("OPENBLAS_NUM_THREADS", "1")
import numpy as np, sys
from scipy.optimize import linprog

TWO_PI = 2 * np.pi

def basis_list(x, D):
    B = []
    for m in range(1, D + 1):
        B.append(('mono', m, x))
    LF = [float(v) for v in os.environ.get('LAMS', '1.02,1.1,1.3,1.7,2.5,4.0').split(',')]
    NTH = int(os.environ.get('NTH', '5'))
    for lam_f in LF:
        for th in np.linspace(0, np.pi, NTH):
            B.append(('log', lam_f * x, th))
    return B

def Gval(b, z):
    if b[0] == 'mono':
        return (z / b[2]) ** b[1]
    _, lam, th = b
    return np.log(1 - z * np.exp(-1j * th) / lam)

def s_nodes(x, per=24):
    """Gauss-Legendre nodes on [0,1], [1, sqrt x], [sqrt x, x]; returns nodes, weights, piece index."""
    g, w = np.polynomial.legendre.leggauss(per)
    S, W, P = [], [], []
    for p, (a, b) in enumerate(((0, 1), (1, np.sqrt(x)), (np.sqrt(x), x))):
        S.append((a + b) / 2 + (b - a) / 2 * g); W.append((b - a) / 2 * w); P.append(np.full(per, p))
    return np.concatenate(S), np.concatenate(W), np.concatenate(P)

def build(kappa, x, D=12, T=512, per=24):
    B = basis_list(x, D)
    S, W, P = s_nodes(x, per)
    t = np.linspace(0, TWO_PI, T, endpoint=False)
    Z = S[:, None] * np.exp(1j * t)[None, :]
    G = np.stack([Gval(b, Z) for b in B], axis=-1)          # (S, T, B)
    # piece weights: M(x) covers all pieces, M(sqrt x) pieces 0,1, M(1) piece 0
    fac = np.where(P == 0, 2 * kappa + 2 * (1 - 2 * kappa), np.where(P == 1, 2 * kappa, kappa))
    if os.environ.get('GENERAL'):   # all algebraic integers: n arcs <= x, n arcs <= sqrt x  -> M(x) + M(sqrt x)
        fac = np.where(P == 2, 1.0, 2.0)
    return B, S, W, P, t, G, fac

def solve(kappa, x, D=12, T=512, per=24):
    B, S, W, P, t, G, fac = build(kappa, x, D, T, per)
    nB = len(B); nS = len(S)
    # variables: cr (nB), ci (nB), U (nS), L (nS)
    nv = 2 * nB + 2 * nS
    ImG = G.imag; ReG = G.real
    rows = [];
    A = np.zeros((2 * nS * len(t), nv))
    r = 0
    for i in range(nS):
        blk = np.hstack([ImG[i], ReG[i]])                    # Im(c G) = cr Im G + ci Re G
        A[r:r + len(t), :2 * nB] = blk; A[r:r + len(t), 2 * nB + i] = -1; r += len(t)
        A[r:r + len(t), :2 * nB] = -blk; A[r:r + len(t), 2 * nB + nS + i] = 1; r += len(t)
    b = np.zeros(A.shape[0])
    G1 = np.array([Gval(bb, np.array(1.0 + 0j)) for bb in B])
    Aeq = np.zeros((1, nv)); Aeq[0, :nB] = G1.real; Aeq[0, nB:2 * nB] = -G1.imag
    cost = np.zeros(nv)
    cost[2 * nB:2 * nB + nS] = W * fac / S
    cost[2 * nB + nS:] = -W * fac / S
    CB = float(os.environ.get('CBOUND', '1e4'))
    bounds = [(-CB, CB)] * (2 * nB) + [(None, None)] * (2 * nS)
    res = linprog(cost, A_ub=A, b_ub=b, A_eq=Aeq, b_eq=[-1.0], bounds=bounds, method='highs')
    return res, B

def evaluate(coef, B, kappa, x, T=8192, per=64):
    """Re-evaluate C for fixed coefficients on finer grids (osc by dense max-min)."""
    S, W, P = s_nodes(x, per)
    t = np.linspace(0, TWO_PI, T, endpoint=False)
    osc = np.zeros(len(S))
    for i, s in enumerate(S):
        z = s * np.exp(1j * t)
        val = sum(c * Gval(b, z) for c, b in zip(coef, B) if c != 0)
        im = np.imag(val)
        osc[i] = im.max() - im.min()
    M = {}
    for p in range(3):
        M[p] = np.sum((W * osc / S)[P == p])
    Mx = M[0] + M[1] + M[2]; Mr = M[0] + M[1]; M1 = M[0]
    G1 = sum(c * Gval(b, np.array(1.0 + 0j)) for c, b in zip(coef, B))
    C = kappa * (Mx + Mr) + 2 * (1 - 2 * kappa) * M1
    if os.environ.get('GENERAL'):
        C = Mx + Mr
    return C, G1.real, Mx, Mr, M1

def J_only(kappa, x):
    """Theorem J baseline: best real lambda in G = log(1 - zeta/lambda)/(-log(1 - 1/lambda))."""
    best = 1e9
    for lf in np.linspace(1.001, 3, 300):
        lam = lf * x
        B = [('log', lam, 0.0)]
        C, g1, *_ = evaluate([1.0], B, kappa, x, T=2048, per=48)
        best = min(best, C / (-g1))
    return best

if __name__ == '__main__':
    kappa = float(sys.argv[1]); x = float(sys.argv[2])
    D = int(sys.argv[3]) if len(sys.argv) > 3 else 12
    T = int(sys.argv[4]) if len(sys.argv) > 4 else 512
    print('kappa=%.4f x=%.5f (n log R = %.5f)  target: C < 2 pi = %.5f' % (kappa, x, np.log(x) / 4, TWO_PI))
    print('Theorem J baseline (G = log(1 - zeta/lam), best lam): C/(-Re G(1)) = %.5f' % J_only(kappa, x))
    res, B = solve(kappa, x, D, T)
    print('LP status', res.status, res.message[:60], ' LP optimum C =', res.fun)
    nB = len(B)
    coef = res.x[:nB] + 1j * res.x[nB:2 * nB]
    C, g1, Mx, Mr, M1 = evaluate(coef, B, kappa, x)
    print('re-evaluated on fine grid: C = %.5f, Re G(1) = %.5f, ratio C/(-ReG1) = %.5f  (Mx %.4f Mr %.4f M1 %.4f)' % (C, g1, C / -g1, Mx, Mr, M1))
    out = os.environ.get('SAVE')
    if out:
        np.save(out, np.array([coef.real, coef.imag]))
        open(out + '.basis.txt', 'w').write(repr(B))
    big = np.argsort(-np.abs(coef))[:8]
    for i in big:
        print('   ', B[i], np.round(coef[i], 5))
