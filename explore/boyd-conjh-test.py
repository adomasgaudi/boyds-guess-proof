"""
boyd-conjh-test.py -- attack Theorem J_G with the certificate G of kappa = 0.37 on random charts.
Random chart: N points x_j on the circle, weights q_j > 0 with sum 2n. H(u) = prod |2 sin((u-x_j)/2)|^{q_j}
(capacity-1 hedgehog). Checks (a) the mean-value identity (1/2pi) int Re G(F(e^{iu})) du = Re G(1),
(b) Theorem J_G: (1/n) sum_k M_G(h_k) >= -2 pi Re G(1), and reports the smallest slack.
Also tries charts near the alternating/equal stars.   [Computed, numerical]
"""
import os; os.environ.setdefault("OPENBLAS_NUM_THREADS", "1")
import numpy as np
D = os.path.dirname(os.path.abspath(__file__))
arr = np.load(os.path.join(D, 'boyd-recip-out', 'G-k037.npy')); a = arr[0] + 1j * arr[1]
B = eval(open(os.path.join(D, 'boyd-recip-out', 'G-k037.npy.basis.txt')).read())
m = np.array([b[1] for b in B], float); xb = B[0][2]
G = lambda z: np.sum(a[:, None] * (z[None, :] / xb) ** m[:, None], axis=0)
ReG1 = np.real(np.sum(a * xb ** (-m)))
# M_G(h) on a table
sg = np.linspace(0, 8, 4001)[1:]; tt = np.linspace(0, 2 * np.pi, 2048, endpoint=False); E = np.exp(1j * np.outer(m, tt))
osc = np.array([np.ptp(((a * s ** (m - 1) * xb ** (-m)) @ E).imag) for s in sg])
Mtab = np.concatenate([[0], np.cumsum(osc * (sg[1] - sg[0]))]); stab = np.concatenate([[0], sg])
Mf = lambda h: np.interp(h, stab, Mtab)
rng = np.random.default_rng(1)
worst = 1e9; worstid = 0; idw = 1e9
U = np.linspace(0, 2 * np.pi, 200001)[:-1]
for trial in range(400):
    N = rng.integers(2, 25)
    x = np.sort(rng.random(N) * 2 * np.pi)
    if trial % 3 == 0: x = np.sort((np.arange(N) + 0.2 * rng.random(N)) / N * 2 * np.pi)
    n = rng.uniform(0.5, 12)
    q = rng.dirichlet(np.ones(N) * rng.uniform(0.3, 5)) * 2 * n
    logH = np.zeros_like(U)
    for xj, qj in zip(x, q):
        logH += qj * np.log(np.abs(2 * np.sin((U - xj) / 2)) + 1e-300)
    H = np.exp(logH)
    # arcs
    idx = np.searchsorted(U, x)
    hk = [H[idx[k]:idx[k + 1]].max() if idx[k + 1] > idx[k] else 0 for k in range(N - 1)]
    hk.append(max(H[idx[-1]:].max() if idx[-1] < len(U) else 0, H[:idx[0]].max() if idx[0] > 0 else 0))
    hk = np.array(hk)
    if hk.max() > 8: continue
    # F on the circle: F(w) = prod (1 - w conj z_j)^{q_j} with principal branch
    w = np.exp(1j * U)
    F = np.exp(sum(qj * np.log(1 - w * np.exp(-1j * xj) + 0j) for xj, qj in zip(x, q)))
    ident = np.mean(np.real(G(F))) - ReG1
    idw = min(idw, -abs(ident))
    slack = np.sum(Mf(hk)) / n + 2 * np.pi * ReG1
    if slack < worst: worst, wn = slack, (N, n, hk.max())
print('max |mean-value identity error| = %.2e' % -idw)
print('min slack of J_G over random charts = %.4f (N, n, max h) = %s' % (worst, wn))
