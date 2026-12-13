# NUMERICAL check (floats) of the 2x2 reduction: simulate a discretised ring (N neurons), find the bump, take the Jacobian
# -I + diag(active) W, and compare its leading eigenvalues with 0 (translation) and mu(M_e) - 1 from the closed forms.
import numpy as np
def closed(a, w):
    s, c = np.sin(a), np.cos(a); q = a - s * c; T = 1 + a * (w + c) / (s - a * c) - 2 * s * c / q; D = 2 * s * w / q
    disc = complex(T * T - 4 * D) ** 0.5; return sorted([-(T - disc) / 2, -(T + disc) / 2], key=lambda z: -z.real)
def simulate(a, w, N=1200):
    s, c = np.sin(a), np.cos(a); J1 = 2 * np.pi / (a - s * c); J0 = -np.pi * (w + c) / (s - a * c); I0 = w  # amplitude A = 1
    ph = 2 * np.pi * np.arange(N) / N; W = (J0 + J1 * np.cos(ph[:, None] - ph[None, :])) / N
    r = np.maximum(np.cos(ph) - c, 0) * 1.05
    for _ in range(4000): r += 0.05 * (-r + np.maximum(W @ r + I0, 0))
    act = (W @ r + I0) > 0; Jac = -np.eye(N) + act[:, None] * W
    ev = np.linalg.eigvals(Jac); ev = ev[np.argsort(-ev.real)]
    return ev[:3], act.mean() * np.pi
for a, w in [(1.0, 0.5), (1.6, 0.2), (2.3, 1.0), (2.0, 0.05)]:
    ev, ahat = simulate(a, w); print('a=%.2f w=%.2f  sim half-width %.3f  sim top eigs %s  closed-form %s' %
        (a, w, ahat, np.round(ev, 4), np.round(closed(a, w), 4)))
