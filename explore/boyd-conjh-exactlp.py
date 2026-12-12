"""
boyd-conjh-exactlp.py -- the exact test of Lemma C' (BOYD-CONJ-H.md section 7): for FIXED chart points
x_1..x_N and a type assignment (arc i must have h_i <= T_i), the weights q (angles) enter linearly:
    delta(x, assign) = min over q >= 0, sum q = 2n, of  max_i max_{u in arc i} [ sum_j q_j L(u, x_j) - log T_i ]
L(u, y) = log|2 sin((u - y)/2)|. delta = -(n log cap) of the worst hedgehog with these harmonic measures
and this assignment, when lengths are scaled to the thresholds (T = R^{4n}, R^{2n}, 1 at R^n = theta0^{3/2}).
delta > 0 for all (x, assign)  <=>  Conjecture H at this (n, k).  u is sampled (M points per arc), which only
LOWERS delta, so a positive value found here is a true lower bound for that (x, assign) up to the sampling
of x itself.  Outer adversarial search over x and the assignment.          [Computed, numerical]
usage: python boyd-conjh-exactlp.py n k seed   (BUDGET seconds)
"""
import os; os.environ.setdefault("OPENBLAS_NUM_THREADS", "1")
import numpy as np, sys, time
from scipy.optimize import linprog
B0 = 1.5 * np.log(1.324717957244746)

def delta(x, types, n, logT, M=40):
    N = len(x)
    xs = np.sort(np.mod(x, 2 * np.pi))
    rows = []; rhs = []
    frac = (np.arange(M) + 0.5) / M
    for i in range(N):
        a = xs[i]; b = xs[(i + 1) % N] + (2 * np.pi if i == N - 1 else 0)
        u = a + (b - a) * frac
        Lm = np.log(np.abs(2 * np.sin((u[:, None] - xs[None, :]) / 2)) + 1e-300)
        rows.append(np.hstack([Lm, -np.ones((M, 1))])); rhs.append(np.full(M, logT[types[i]]))
    A = np.vstack(rows); b_ = np.concatenate(rhs)
    c = np.zeros(N + 1); c[-1] = 1
    Aeq = np.zeros((1, N + 1)); Aeq[0, :N] = 1
    res = linprog(c, A_ub=A, b_ub=b_, A_eq=Aeq, b_eq=[2 * n], bounds=[(0, None)] * N + [(None, None)], method='highs')
    return res.fun if res.status == 0 else np.inf

if __name__ == '__main__':
    n, k, seed = (int(v) for v in sys.argv[1:4])
    budget = float(os.environ.get('BUDGET', '300'))
    u = n - 2 * k
    xB = np.exp(4 * B0)
    logT = {0: np.log(xB), 1: 0.5 * np.log(xB), 2: 0.0}      # 0: R^4 spike, 1: R^2 spike, 2: unit spike
    types0 = [0] * k + [1] * k + [2] * (2 * u)
    N = len(types0)
    rng = np.random.default_rng(seed)
    t0 = time.time()
    # start: even interleave, equally spaced
    items = sorted([(i / k, 0) for i in range(k)] + [((i + 0.5) / k, 1) for i in range(k)] + [((j + 0.25) / max(1, 2 * u), 2) for j in range(2 * u)])
    base_types = [t for _, t in items]
    x0 = np.arange(N) / N * 2 * np.pi
    d0 = delta(x0, base_types, n, logT)
    print('n=%d k=%d kappa=%.3f N=%d  even star: delta = %.4f  (= -n log cap; Conjecture H wants > 0)' % (n, k, k / n, N, d0), flush=True)
    best = (d0, x0, base_types)
    r = 0
    while time.time() - t0 < budget:
        if r % 3 == 0:
            x = x0 + 0.1 * rng.normal(size=N); ty = list(base_types)
        elif r % 3 == 1:
            x = np.sort(rng.random(N) * 2 * np.pi); ty = list(rng.permutation(types0))
        else:
            x = best[1] + 0.05 * rng.normal(size=N); ty = list(best[2])
        cur = delta(x, ty, n, logT); step = 0.15
        for s in range(300):
            if time.time() - t0 > budget: break
            x2 = x.copy(); ty2 = list(ty)
            if rng.random() < 0.25:
                i, j = rng.integers(N, size=2); ty2[i], ty2[j] = ty2[j], ty2[i]
            else:
                i = rng.integers(N); x2[i] += step * rng.normal()
            d = delta(x2, ty2, n, logT)
            if d < cur: x, ty, cur = x2, ty2, d
            if s % 60 == 59: step *= 0.6
        dfine = delta(x, ty, n, logT, M=200)
        print('  restart %d: local min delta = %.4f (M=200: %.4f)' % (r, cur, dfine), flush=True)
        if dfine < best[0]: best = (dfine, x, ty)
        r += 1
    order = np.argsort(np.mod(best[1], 2 * np.pi))
    print('BEST delta = %.4f ; types in cyclic order: %s' % (best[0], ''.join('LSU'[best[2][i]] for i in range(N))))
