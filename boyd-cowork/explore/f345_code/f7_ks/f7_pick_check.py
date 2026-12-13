# Float check (NOT rigorous) of the Krein-Langer / Pick inertia lemma used by f7_ksearch.py:
# for P with exactly k roots in |z| < 1, none on the circle, P(0) = eps = +-1, g = eps P*/P has
# I - T_N T_N^T with exactly k negative eigenvalues for N large (at most k for every N).
import numpy as np, sys
def gser(P, N):            # P coefficients high -> low (monic), returns g = eps P*/P mod z^N
    d = len(P) - 1; eps = P[-1]
    num = np.array(P, float)                 # P*(z) = sum a_i z^i  (a_0 = 1 is the constant term)
    den = np.array(P[::-1], float)           # P(z) = sum a_{d-i} z^i
    g = np.zeros(N)
    for n in range(N):
        acc = (num[n] if n <= d else 0.0) - sum(den[i] * g[n - i] for i in range(1, min(n, d) + 1))
        g[n] = acc / den[0]
    return eps * g
def negidx(g):
    N = len(g); T = np.zeros((N, N))
    for i in range(N): T[i, :i + 1] = g[i::-1]
    ev = np.linalg.eigvalsh(np.eye(N) - T @ T.T)
    return int(np.sum(ev < -1e-9 * max(1, np.abs(ev).max())))
if __name__ == "__main__":
    rng = np.random.default_rng(0); bad = 0; cnt = 0
    tests = [[1, 0, 1, 0, 0, 0, -1], [1, 0, 0, 1, 0, 0, 0, 0, 0, -1], [1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, -1]]
    while cnt < 300:
        d = int(rng.integers(4, 14)); P = [1] + list(rng.integers(-1, 2, d - 1)) + [int(rng.choice([-1, 1]))]
        r = np.roots(P)
        if np.min(abs(abs(r) - 1)) < 1e-2: continue
        tests.append(P); cnt += 1
    for P in tests:
        r = np.roots(P); k = int(np.sum(abs(r) < 1))
        idx = [negidx(gser(P, N)) for N in (5, 15, 40)]
        if max(idx) > k or idx[-1] != k: bad += 1; print('mismatch', P, k, idx)
    print('polynomials', len(tests), 'mismatches', bad, '(index <= k for N = 5, 15; = k at N = 40)')
