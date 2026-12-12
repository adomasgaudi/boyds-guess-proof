"""
boyd-recip-hedge.py -- logarithmic capacity of Dimitrov's hedgehog K = U [0, a_j^2] U [0, a_j^4]
for a reciprocal root configuration (port of the panel method of dimitrov-capacity.js to numpy:
piecewise-constant charge on cosine-graded panels, collocation at midpoints, exact panel
integrals of log|z - t|).  Dimitrov (via Polya): cap(K) < 1 and P2 not a square  =>  alpha is a
root of unity.  [Computed, numerical; not certified]
"""
import os; os.environ.setdefault("OPENBLAS_NUM_THREADS", "1")
import numpy as np

def zlogz(z):
    out = np.zeros_like(z)
    nz = z != 0
    out[nz] = z[nz] * np.log(z[nz])
    return out

def capacity(segs, M=24):
    """segs: list of (u, w) complex endpoints."""
    P0 = []; P1 = []
    k = np.arange(M)
    s0 = (1 - np.cos(np.pi * k / M)) / 2; s1 = (1 - np.cos(np.pi * (k + 1) / M)) / 2
    for u, w in segs:
        d = w - u
        P0.append(u + d * s0); P1.append(u + d * s1)
    P0 = np.concatenate(P0); P1 = np.concatenate(P1)
    Z = (P0 + P1) / 2
    d = (P1 - P0)[None, :]
    zeta = (Z[:, None] - P0[None, :]) / d
    r = zlogz(zeta) - zlogz(zeta - 1)
    # integral over s in [0,1] of log|z - (u + s d)| ds, times panel length |d| (charge density per length)
    A = (np.log(np.abs(d)) + r.real - 1) * np.abs(d)
    n = len(Z)
    B = np.zeros((n + 1, n + 1))
    B[:n, :n] = A; B[:n, n] = -1.0
    B[n, :n] = np.abs(P1 - P0)
    rhs = np.zeros(n + 1); rhs[n] = 1.0
    x = np.linalg.solve(B, rhs)
    return np.exp(x[n])

def hedgehog_cfg(psis, phis, R):
    """spikes: for each off-circle pair at angle psi (modulus R): [0, R^2 e^{2i psi}], [0, R^4 e^{4i psi}]
       (the inside partners give shorter collinear spikes, absorbed); circle roots: unit spikes at 2phi, 4phi.
       Collinear spikes merged (longest kept)."""
    sp = {}
    for p in psis:
        for m, e in ((2, 2), (4, 4)):
            a = round(float(np.mod(m * p, 2 * np.pi)), 12)
            sp[a] = max(sp.get(a, 0), R ** e)
    for f in phis:
        for m in (2, 4):
            a = round(float(np.mod(m * f, 2 * np.pi)), 12)
            sp[a] = max(sp.get(a, 0), 1.0)
    return [(0j, L * np.exp(1j * a)) for a, L in sp.items()]

if __name__ == '__main__':
    print('segment [0,1]: %.6f (0.25)' % capacity([(0j, 1 + 0j)]))
    for N in (2, 3, 6):
        v = [(0j, np.exp(2j * np.pi * k / N)) for k in range(N)]
        for M in (24, 48):
            print('regular %d-star M=%d: %.6f (exact %.6f)' % (N, M, capacity(v, M), 4 ** (-1 / N)))
    n, a, b = 3, 1.2, 0.7
    v = []
    for k in range(n):
        v.append((0j, a * np.exp(2j * np.pi * k / n))); v.append((0j, b * np.exp(2j * np.pi * k / n + 1j * np.pi / n)))
    print('alternating star: %.6f (exact %.6f)' % (capacity(v), ((a ** n + b ** n) / 4) ** (1 / n)))
    # 40-star convergence of log cap * 40
    v = [(0j, np.exp(2j * np.pi * k / 40)) for k in range(40)]
    for M in (12, 24, 48):
        print('40-star M=%d: 40*log cap = %.5f (exact %.5f)' % (M, 40 * np.log(capacity(v, M)), -np.log(4)))
