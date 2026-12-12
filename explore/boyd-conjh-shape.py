"""
boyd-conjh-shape.py -- test candidate per-arc shape lemmas on capacity-1 charts.
Chart: H(u) = prod_j |2 sin((u - x_j)/2)|^{q_j}, sum q_j = 2n; t = n u on each arc.
Candidate (Lambda): on an arc with maximum h, the superlevel set {H > s} has t-length
   <= Lam(h - s) := 2 arccos(1 - (h - s)/2)   whenever h - s < 4
(equality for the alternating star H = |2 cos t + c|). We report the largest ratio
length / Lam over random charts, including charts with very unequal weights.   [Computed]
"""
import os; os.environ.setdefault("OPENBLAS_NUM_THREADS", "1")
import numpy as np
rng = np.random.default_rng(7)
import sys
HMIN = float(sys.argv[1]) if len(sys.argv) > 1 else 0.5
U = np.linspace(0, 2 * np.pi, 400001)[:-1]; du = U[1] - U[0]
worst = (0, None)
for trial in range(600):
    N = int(rng.integers(2, 30))
    mode = trial % 4
    x = np.sort(rng.random(N) * 2 * np.pi)
    if mode == 1: x = np.sort((np.arange(N) + 0.3 * rng.random(N)) / N * 2 * np.pi)
    conc = [0.2, 1.0, 5.0, 0.05][mode]
    n = float(rng.uniform(1, 15))
    q = rng.dirichlet(np.ones(N) * conc) * 2 * n
    logH = np.zeros_like(U)
    for xj, qj in zip(x, q):
        logH += qj * np.log(np.abs(2 * np.sin((U - xj) / 2)) + 1e-300)
    idx = np.searchsorted(U, x)
    for k in range(N):
        a, b = idx[k], idx[(k + 1) % N]
        seg = logH[a:b] if b > a else np.concatenate([logH[a:], logH[:b]])
        if len(seg) < 5: continue
        lh = seg.max(); h = np.exp(lh)
        if h < HMIN: continue
        for frac in (0.1, 0.3, 0.5, 0.7, 0.9, 0.99):
            s = h * frac
            if h - s >= 4: continue
            L = n * du * np.count_nonzero(seg > np.log(s))
            lam = 2 * np.arccos(1 - (h - s) / 2)
            r = L / lam
            if r > worst[0]:
                worst = (r, dict(N=N, n=round(n, 2), h=round(h, 4), s_frac=frac, L=round(L, 3), Lam=round(lam, 3), mode=mode))
print('largest ratio superlevel-length / Lambda(h - s):', worst)
