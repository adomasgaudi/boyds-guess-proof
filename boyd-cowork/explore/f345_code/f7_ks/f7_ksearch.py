# PROTOTYPE (floating point, NOT rigorous; for node counts / cost only), fork 7, 12 Dec 2026, AI-only.
# k-restricted search: monic P of degree d, all roots in |z| <= R = theta^(3/(2d)), P(0) = eps = +-1,
# exactly k roots in |z| < 1 (none on the circle), first asymmetric index m <= k (index lemma, P irreducible
# non-reciprocal).  BIDIRECTIONAL tree: level j fixes the top coefficient a_j and the bottom coefficient a_(d-j).
# Pruning at level j:
#  (T) top:    c_n = s_n rho^n, rho = 1/R, Toeplitz PSD (Caratheodory-Toeplitz), as in rigor_search.js;
#  (B) bottom: roots 1/z_i of eps P* lie in |w| <= R' = e^{x_max}, x_max = (3/2) log theta (1 - k/d)
#              (an inside root has |z| >= prod over inside |z_i| = e^{-x}); Toeplitz PSD at radius 1/R';
#  (P) Pick:   g = eps P*/P = B_out/B_in (Krein-Langer class with exactly k negative squares), so
#              I - T_N T_N^T has at most k negative eigenvalues, N = j + 1 (T_N lower triangular Toeplitz of g);
#  (I) index:  at level j >= k, g_1 = ... = g_k = 0 is excluded (|S_m| >= m for some m <= k, g = 1/f).
# Leaves: full P; float roots; counted if all |z| <= R (1 + 1e-9) and exactly k inside.
# usage: python f7_ksearch.py d k [noP] [noB]
import sys, time, numpy as np
TH = 1.3247179572447460260; LB = 1.5 * np.log(TH)
def interval(c):
    """given c_0..c_{j-1} (list), return (lo, hi) for c_j with T_{j+1} PSD, or None if T_j not PSD"""
    j = len(c)
    if j == 1: return (-c[0], c[0])
    A = np.array([[c[abs(i - l)] for l in range(1, j)] for i in range(1, j)], float)
    u = np.array(c[1:j], float); ur = u[::-1]
    try:
        y = np.linalg.solve(A, u); yr = np.linalg.solve(A, ur)
    except np.linalg.LinAlgError: return None
    q = u @ y; ctr = u @ yr; rad = c[0] - q
    if rad < -1e-9 * c[0]: return None
    rad = max(rad, 0.0) * (1 + 1e-7) + 1e-9 * c[0]
    return ctr - rad, ctr + rad
def coef_range(s, a, j, rho, d):
    """integer range for a_j given a_1..a_{j-1} and power sums s_1..s_{j-1} (Newton), from the Toeplitz interval"""
    c = [d] + [s[n] * rho ** n for n in range(1, j)]
    iv = interval(c)
    if iv is None: return range(0)
    slo, shi = iv[0] / rho ** j, iv[1] / rho ** j
    K = sum(a[i] * s[j - i] for i in range(1, j))           # s_j = -j a_j - K
    lo = int(np.ceil((-shi - K) / j - 1e-9)); hi = int(np.floor((-slo - K) / j + 1e-9))
    return range(lo, hi + 1)
def newton_s(a, s, j):
    return -j * a[j] - sum(a[i] * s[j - i] for i in range(1, j))
def negidx(top, bot, N):
    """top = a_0..a_{N-1} (P* low coefficients), bot = P low coefficients a_d, a_{d-1}, ... ; g = eps P*/P mod z^N"""
    eps = bot[0]; g = np.zeros(N)
    for n in range(N):
        g[n] = top[n] - sum(bot[i] * g[n - i] for i in range(1, n + 1))
        g[n] /= bot[0]
    g *= eps
    T = np.zeros((N, N))
    for i in range(N): T[i, :i + 1] = g[i::-1]
    ev = np.linalg.eigvalsh(np.eye(N) - T @ T.T)
    return int(np.sum(ev < -1e-9 * max(1.0, np.abs(ev).max()))), g
def run(d, k, useP=True, useB=True, useI=True):
    R = TH ** (1.5 / d); rho = 1 / R; Rp = np.exp(LB * (1 - k / d)); rhop = 1 / Rp
    st = {'nodes': 0, 'leaves': 0, 'found': []}
    a = [0] * (d + 1); a[0] = 1
    s = [0] * (d + 1); s[0] = d                    # top power sums
    b = [0] * (d + 1); b[0] = 1; t = [0] * (d + 1); t[0] = d     # eps P* = monic, b_i = a_{d-i} / a_d, power sums t
    half = d // 2
    def leaf():
        P = np.array(a, float); r = np.roots(P)
        st['leaves'] += 1
        if np.max(abs(r)) <= R * (1 + 1e-9) and int(np.sum(abs(r) < 1 - 1e-9)) == k and np.min(abs(abs(r) - 1)) > 1e-9:
            st['found'].append(tuple(a))
    def rec(j):
        st['nodes'] += 1
        jb = d - j                                   # bottom index of this level
        if j > jb: leaf(); return
        for aj in coef_range(s, a, j, rho, d):
            if j == 1 and aj < 0: continue           # symmetry P(x) -> (-1)^d P(-x)
            a[j] = aj; s[j] = newton_s(a, s, j)
            if j == jb:                              # middle coefficient: also the bottom's level-j coefficient
                b[j] = a[d - j] * a[d]
                t[j] = -j * b[j] - sum(b[i] * t[j - i] for i in range(1, j))
                c = [d] + [t[n] * rhop ** n for n in range(1, j + 1)]
                if useB and interval(c[:j]) is None: continue
                rec(j + 1); continue
            # bottom coefficient a_{d-j}, i.e. b_j = a_{d-j} * a_d  (a_d = +-1 chosen at level 0)
            for bj in coef_range(t, b, j, rhop, d) if useB else range(-60, 61):
                b[j] = bj; a[d - j] = bj * a[d]
                t[j] = newton_s(b, t, j)
                if useP or useI:
                    N = j + 1
                    ni, g = negidx(a[:N], [a[d - i] for i in range(N)], N)
                    if useP and ni > k: continue
                    if useI and j >= k and np.all(np.abs(g[1:k + 1]) < 0.5): continue
                if j + 1 > d - j - 1: leafpre(j + 1)
                else: rec(j + 1)
    def leafpre(j):
        # all coefficients known when j > d - j; possibly a middle one remains when j == d - j
        rec(j)
    for ad in (1, -1):
        a[d] = ad
        rec(1)
    return st
if __name__ == "__main__":
    d = int(sys.argv[1]); k = int(sys.argv[2])
    t0 = time.time(); st = run(d, k, useP='noP' not in sys.argv, useB='noB' not in sys.argv, useI='noI' not in sys.argv)
    fam = [f for f in st['found']]
    print('d %d k %d  nodes %d leaves %d  found (all roots in disc, exactly k inside) %d  %.1fs' % (d, k, st['nodes'], st['leaves'], len(fam), time.time() - t0), flush=True)
    for f in fam[:6]: print('   ', f)
