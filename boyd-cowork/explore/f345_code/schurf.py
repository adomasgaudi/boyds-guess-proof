# Float (NOT rigorous) tools for the exact Schur remainder.  Used for exploration and for tightness tests only.
# Notation (BOYD-F345.md section 1): c(z) = g0 * exp(sum_{n>=1} I_n z^n/n), g0 = exp(-x), is the inside Blaschke product
# normalised to be positive at 0.  Its Schur parameters are g0, g1, ..., and for given g0..g_{m-1} the m-th Taylor
# coefficient is affine in the next parameter t in [-1,1].
import numpy as np
def inv_schur(gam, t):
    """Taylor coefficients c_0..c_m (m = len(gam)) of the Schur function with parameters gam[0..m-1] and f_m(0) = t.
    Works for floats or numpy arrays (vectorised)."""
    m = len(gam)
    f = [t]
    for j in range(m - 1, -1, -1):
        g = gam[j]
        zf = [0 * t] + f                       # z f_{j+1}, coefficients 0..m-j
        L = len(zf)
        # f_j = (g + zf) / (1 + g zf)
        num = [g + zf[0]] + zf[1:]
        den = [1 + g * zf[0]] + [g * v for v in zf[1:]]
        out = []
        for i in range(L):
            acc = num[i]
            for l in range(1, i + 1):
                acc = acc - den[l] * out[i - l]
            out.append(acc / den[0])
        f = out
    return f
def log_coeffs(c):
    """I_1..I_m with c/c_0 = exp(sum I_n z^n/n)."""
    m = len(c) - 1
    e = [v / c[0] for v in c]
    g = [0 * c[0]] * (m + 1)
    for n in range(1, m + 1):
        acc = n * e[n]
        for j in range(1, n):
            acc = acc - j * g[j] * e[n - j]
        g[n] = acc / n
    return [n * g[n] for n in range(1, m + 1)]
def I_of_gamma(gam, t):
    return log_coeffs(inv_schur(gam, t))
def schur_params(I, x):
    """forward Schur algorithm: I_1..I_{m-1} -> g_1..g_{m-1} (g_0 = exp(-x)).  Returns list (may leave [-1,1])."""
    m = len(I) + 1
    gs = [np.exp(-x)]
    # solve successively: I_n is affine in g_n given the earlier ones
    for n in range(1, m):
        lo = I_of_gamma(gs, -1.0)[n - 1]; hi = I_of_gamma(gs, 1.0)[n - 1]
        if hi == lo: return None
        t = (2 * I[n - 1] - lo - hi) / (hi - lo)
        gs.append(t)
    return gs
def Im_range(I, x):
    """(min I_m, max I_m) over all Schur functions with c_0 = e^{-x} and given I_1..I_{m-1}; None if infeasible."""
    gs = schur_params(I, x)
    if gs is None or any(abs(g) > 1 for g in gs[1:]): return None
    m = len(I) + 1
    return I_of_gamma(gs, -1.0)[m - 1], I_of_gamma(gs, 1.0)[m - 1]
def box_sup(m, x, Bp, Bm, sign, ngrid=None, refine=True):
    """float estimate of sup of sign*I_m over the box  -Bp[n] <= I_n <= Bm[n]  (n = 1..m-1; I_n = -O_n,
    Bp[n] >= O_n, Bm[n] >= -O_n).  Returns (value, argmax I)."""
    from scipy.optimize import minimize
    import itertools
    if m == 1:
        return 2 * np.sinh(x), ()
    def val(I):
        r = Im_range(list(I), x)
        if r is None: return None
        return r[1] if sign > 0 else -r[0]
    best = -1e9; arg = None
    ng = ngrid or (5 if m <= 4 else 3)
    axes = [np.linspace(-Bp[n], Bm[n], ng) for n in range(m - 1)]
    cand = []
    for pt in itertools.product(*axes):
        v = val(pt)
        if v is not None: cand.append((v, pt))
    cand.sort(reverse=True)
    if not cand: return None, None
    best, arg = cand[0]
    if refine:
        bnds = [(-Bp[n], Bm[n]) for n in range(m - 1)]
        for v0, pt in cand[:4]:
            def obj(I):
                v = val(I)
                return 1e3 if v is None else -v
            r = minimize(obj, pt, bounds=bnds, method='L-BFGS-B')
            if -r.fun > best: best, arg = -r.fun, tuple(r.x)
    return best, arg
if __name__ == "__main__":
    # tightness tests at Boyd's family x^(3m) + x^(2m) - 1  (k = m roots inside)
    th = 1.3247179572447460260
    for m in (1, 2, 3, 4, 5):
        P = np.zeros(3 * m + 1); P[0] = 1; P[m] = 1; P[-1] = -1
        r = np.roots(P); ins = r[abs(r) < 1]; out = r[abs(r) > 1]
        x = np.sum(np.log(abs(out)))
        I = [np.sum(ins ** n - ins ** (-n)).real for n in range(1, m + 1)]
        O = [np.sum(out ** n - out ** (-n)).real for n in range(1, m + 1)]
        rng = Im_range(I[:m - 1], x) if m > 1 else (-2 * np.sinh(x), 2 * np.sinh(x))
        print('m', m, 'k', len(ins), 'x', x, 'I', np.round(I, 6), 'O', np.round(O, 6), 'S_m', I[-1] + O[-1],
              'I_m range', rng, '2m sinh x', 2 * m * np.sinh(x))
