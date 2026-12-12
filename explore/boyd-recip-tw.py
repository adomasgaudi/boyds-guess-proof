"""
boyd-recip-tw.py -- numerical weighted Chebyshev constant t_w(E), w(z) = |z|^{-1/2},
for E a finite union of radial slits and arcs of the unit circle.

Pritsker 2021, Lemma 5:  t_w(E) = exp(-g_G(0,inf)/2) * sqrt(cap E),  G = C \\ E.
With mu = equilibrium measure of E, U^mu = V_E on E and g(0,inf) = V_E + int log|t| dmu,
so  log t_w = -V_E - (1/2) * int log|t| dmu(t).

Method: Nystrom / Chebyshev collocation. Each component is parametrised by s in [-1,1];
density f(s)/sqrt(1-s^2) ds with f sampled at N Chebyshev-Gauss nodes. The log|s-t|
singularity of the self-interaction is integrated exactly via
   int_{-1}^{1} log|s-t| T_j(t) dt / sqrt(1-t^2) = -pi log 2 (j=0),  -pi T_j(s)/j (j>=1).
Everything else uses Gauss-Chebyshev quadrature. Accuracy is checked by doubling N.
Floating point, NOT certified. Used only for exploration (labelled [Computed, numerical]).

Components:  ('slit', psi, a, b)   = { r e^{i psi} : a <= r <= b }
             ('arc',  c,  w)       = { e^{i(c + w s)} : -1 <= s <= 1 }  (half-angle w)
"""
import os; os.environ.setdefault("OPENBLAS_NUM_THREADS", "1")
import numpy as np

def nodes(N):
    k = np.arange(1, N + 1)
    return np.cos((2 * k - 1) * np.pi / (2 * N))

def gamma(comp, s):
    if comp[0] == 'slit':
        _, psi, a, b = comp
        return np.exp(1j * psi) * ((a + b) / 2 + (b - a) / 2 * s)
    _, c, w = comp
    return np.exp(1j * (c + w * s))

def self_smooth(comp, s, t):
    """log|gamma(s)-gamma(t)| - log|s-t|  (smooth)."""
    if comp[0] == 'slit':
        _, psi, a, b = comp
        return np.full((len(s), len(t)), np.log((b - a) / 2))
    _, c, w = comp
    d = s[:, None] - t[None, :]
    with np.errstate(divide='ignore', invalid='ignore'):
        r = np.log(np.abs(2 * np.sin(w * d / 2)) / np.abs(d))
    r[np.abs(d) < 1e-14] = np.log(w)
    return r

def singular_matrix(N, x):
    # S[i,k] = int log|x_i - t| * (interp basis of node k)(t) dt/sqrt(1-t^2)
    j = np.arange(1, N)
    Tn = np.cos(np.outer(j, np.arccos(x)))          # T_j(x_k), shape (N-1, N)
    S = -np.pi * np.log(2) / N * np.ones((N, N))
    S -= np.pi * (2.0 / N) * (Tn.T / j) @ Tn          # sum_j T_j(x_i) T_j(x_k)/j
    return S

def solve(comps, N=48):
    C = len(comps)
    x = nodes(N)
    pts = [gamma(c, x) for c in comps]
    A = np.zeros((C * N + 1, C * N + 1))
    S = singular_matrix(N, x)
    allp = np.concatenate(pts)
    with np.errstate(divide='ignore'):
        A[:-1, :-1] = (np.pi / N) * np.log(np.abs(allp[:, None] - allp[None, :]))
    for p in range(C):
        row = slice(p * N, (p + 1) * N)
        A[row, row] = S + (np.pi / N) * self_smooth(comps[p], x, x)
    A[:-1, -1] = 1.0
    A[-1, :-1] = np.pi / N
    rhs = np.zeros(C * N + 1)
    rhs[-1] = 1.0
    sol = np.linalg.solve(A, rhs)
    f = sol[:-1]
    V = sol[-1]
    logabs = np.concatenate([np.log(np.abs(p)) for p in pts])
    I0 = (np.pi / N) * np.dot(logabs, f)
    return dict(V=V, I0=I0, logtw=-V - I0 / 2, cap=np.exp(-V), g0=V + I0,
                minf=f.min())

def logtw(comps, N=48):
    return solve(comps, N)['logtw']

if __name__ == '__main__':
    # validation 1: single slit [1/x, x] on R+, t_w = (sqrt x - 1/sqrt x)/2  (Pritsker Lemma 7)
    for x in [1.5, 3.0, 5.8284, 10.0]:
        r = solve([('slit', 0.0, 1 / x, x)], 32)
        print('slit x=%.4f  logtw num %.12f  exact %.12f  cap num %.10f exact %.10f' %
              (x, r['logtw'], np.log((np.sqrt(x) - 1 / np.sqrt(x)) / 2), r['cap'], (x - 1 / x) / 4))
    # validation 2: single arc of half-angle w: cap = sin(w/2)
    for w in [0.3, 1.0, 2.0, 3.0]:
        r = solve([('arc', 0.0, w)], 32)
        print('arc w=%.2f cap num %.12f exact %.12f   logtw %.6f' % (w, r['cap'], np.sin(w / 2), r['logtw']))
    # validation 3: n equally spaced slits [1/x^(1/n), x^(1/n)]: t_w = t_w(I)^(1/n) (map z^n)
    for n in [3, 7]:
        x = 5.8284
        comps = [('slit', 2 * np.pi * k / n, x ** (-1 / n), x ** (1 / n)) for k in range(n)]
        for N in [24, 48]:
            r = solve(comps, N)
            print('n=%d N=%d  n*logtw %.10f  exact %.10f' % (n, N, n * r['logtw'], np.log((np.sqrt(x) - 1 / np.sqrt(x)) / 2)))
