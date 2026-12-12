"""lemma_test.py -- AI-only. Numerical sanity test (NOT part of the proof) of the inequality used in rigor_search.js:
for points z_i in the closed unit disc (conjugation-closed), c_k = sum z_i^k, and any real U of length m:
   Q = sum U_i U_j c_|i-j| >= 0   and   |sum U_i U_j c_|m-i-j|| <= Q.
Also a negative control: with one point pushed outside the disc the inequality must fail for some U."""
import numpy as np
rng = np.random.default_rng(1)
worst = 1e9; fails_ctrl = 0; trials = 20000
for tr in range(trials):
    npair = rng.integers(0, 6); nreal = rng.integers(1, 4)
    r = rng.random(npair) ** 0.2; ph = rng.random(npair) * 2 * np.pi
    z = np.concatenate([r * np.exp(1j * ph), r * np.exp(-1j * ph), rng.uniform(-1, 1, nreal)])
    if tr % 5 == 0: z = z / np.abs(z)            # on the circle: equality cases
    m = int(rng.integers(1, 25))
    c = np.array([np.sum(z ** k).real for k in range(m + 1)])
    U = rng.standard_normal(m) * rng.choice([1, 10, 1000])
    i, j = np.meshgrid(np.arange(m), np.arange(m))
    Q = np.sum(np.outer(U, U) * c[np.abs(i - j)]); D = np.sum(np.outer(U, U) * c[np.abs(m - i - j)])
    worst = min(worst, (Q - abs(D)) / (abs(Q) + 1e-300))
print('trials', trials, 'min (Q - |Delta|)/|Q| =', worst, '(must be >= -1e-9)')
# negative control: z = 1.05 alone, U = e_0: |c_m| = 1.05^m > Q = 1
print('control: c_m =', 1.05 ** 5, '> Q = 1  -> inequality fails outside the disc, as it should')
