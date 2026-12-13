# 1-opuc (FLOAT): Clark / para-orthogonal family. For lambda in mu_N^*, Jensen:
#  (J_lambda) mean_t log|u(e^it) - lambda| = log M(eps P - lambda P*) - x ,  u = eps P/P*,  x = log M(P)
# Summed over primitive N-th roots: sum_lambda mean log|u - lambda| >= log|Phi_N(1)| - phi(N) x   (norm is an integer poly)
# Tightness test: Boyd x^{3k}+x^{2k}-1 ; validity test: random non-reciprocal units.
import numpy as np, itertools
from sympy import totient
def roots(c): return np.roots(c[::-1])           # c = coefficients low->high
def mahler(c): r = roots(c); return abs(c[-1]) * np.prod(np.maximum(1, abs(r)))
def info(c):
    c = np.array(c, float); cs = c[::-1].copy()     # P* coefficients
    eps = cs[0] / c[0]; u = lambda z: eps*np.polyval(c[::-1], z)/np.polyval(cs[::-1], z)
    x = np.log(mahler(c)); return c, cs, eps, u, x
T = np.exp(1j*(np.arange(40000)+0.5)*2*np.pi/40000)
def test(c, Ns=(1,2,3,4,5,6,8,12), verbose=False):
    c, cs, eps, u, x = info(c); U = u(T); worst = []
    for N in Ns:
        lams = [np.exp(2j*np.pi*a/N) for a in range(N) if np.gcd(a, N) == 1]
        lhs = sum(np.mean(np.log(np.abs(U - l))) for l in lams)
        exact = sum(np.log(mahler(eps*c - l*cs)) if N > 1 else 0 for l in lams) - len(lams)*x
        if N == 1:  # remove z^m factor
            w = np.trim_zeros(eps*c - cs, 'fb'); exact = np.log(mahler(w)) - x
        bound = (np.log(abs(np.prod([1 - l for l in lams]))) if N > 1 else 0.0) - len(lams)*x
        worst.append((N, lhs, exact, bound, lhs - bound))
    return x, worst
P_boyd = lambda k: [-1] + [0]*(2*k-1) + [1] + [0]*(k-1) + [1]
for k in (1, 2, 3):
    x, w = test(P_boyd(k)); print('Boyd k=%d x=%.5f (log theta=%.5f):' % (k, x, np.log(1.324717957)))
    for N, lhs, ex, b, s in w: print('   N=%2d  sum mean log|u-l| = %.5f  Jensen exact %.5f  bound %.5f  slack %.2e' % (N, lhs, ex, b, s))
# validity on random non-reciprocal units with coefficients in {-1,0,1}
rng = np.random.default_rng(1); bad = 0; cnt = 0; minslack = 9
for _ in range(150):
    d = rng.integers(5, 14); c = list(rng.integers(-1, 2, d+1)); c[0] = rng.choice([-1, 1]); c[-1] = 1
    r = roots(c)
    if np.min(np.abs(np.abs(r) - 1)) < 1e-3 or np.allclose(c, c[::-1]) or np.allclose(c, [-v for v in c[::-1]]): continue
    x, w = test(c, Ns=(1, 2, 3, 4, 5)); cnt += 1
    for N, lhs, ex, b, s in w:
        minslack = min(minslack, s); bad += (s < -1e-6) + (abs(lhs-ex) > 1e-3)
print('random: %d polys, violations/Jensen mismatches %d, min slack %.4f' % (cnt, bad, minslack))
