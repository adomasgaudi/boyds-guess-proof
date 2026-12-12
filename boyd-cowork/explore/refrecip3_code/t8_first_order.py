"""First-order (d -> infinity, s -> 1) ceiling of the two-system criterion, by linear programming over mixtures of local
comb patterns (HEURISTIC, as RECIP3 sec. 5: gamma_1 + gamma_2 = circle average of local (all-Dirichlet + all-Neumann)
constants; each region split evenly between the systems).  Local pattern pi with t tall, q short needles per period;
region r: fraction f_r of the circle, mu_r = periods per circle / d.  Reduced heights 4 c mu, 2 c mu.
Need: sum f_r G_pi(c mu_r)/mu_r >= 0, sum f_r mu_r t_r = 1/2 = sum f_r mu_r q_r, sum f_r = 1.
RECIP3's design (tall-only on 2/3, short-only on 1/3) gives log(phi) = 0.48121."""
import numpy as np
from scipy.optimize import linprog, brentq
from zsolver import *
def G(needles, N=20):       # needles: list of (angle, height) in the reduced plane
    gN = two_pole([Slit(p, -L, L) for p, L in needles], N)
    n = len(needles); feet = [p for p, L in needles]
    pieces = [Slit(p, 0.0, L) for p, L in needles] + [Arc(feet[k], feet[(k+1) % n] + (TP if k == n-1 else 0.0)) for k in range(n)]
    return gN + one_pole(pieces, N)[0]
pats = {'T': (1, 0, lambda x: [(0.0, 4*x)]), 'S': (0, 1, lambda x: [(0.0, 2*x)])}
for al in (0.5, 0.42, 0.34, 0.26, 0.18): pats['A%.2f' % al] = (1, 1, (lambda al: lambda x: [(0.0, 4*x), (TP*al, 2*x)])(al))
pats['TTS'] = (2, 1, lambda x: [(0.0, 4*x), (TP/3, 4*x), (2*TP/3, 2*x)]); pats['TSS'] = (1, 2, lambda x: [(0.0, 4*x), (TP/3, 2*x), (2*TP/3, 2*x)])
xs = np.linspace(0.03, 2.4, 80); tab = {k: np.array([G(v[2](x)) for x in xs]) for k, v in pats.items()}
print('check G_T against 2 log(sinh(4x)/2): max err %.1e ; G_S: %.1e' % (np.max(np.abs(tab['T'] - 2*np.log(np.sinh(4*xs)/2))), np.max(np.abs(tab['S'] - 2*np.log(np.sinh(2*xs)/2)))))
mus = np.linspace(0.05, 4.0, 160)
def best(c, use):
    cols = [(k, m) for k in use for m in mus if xs[0] <= c*m <= xs[-1]]
    obj = np.array([np.interp(c*m, xs, tab[k])/m for k, m in cols])
    A = np.array([[1.0]*len(cols), [m*pats[k][0] for k, m in cols], [m*pats[k][1] for k, m in cols]])
    r = linprog(-obj, A_eq=A, b_eq=[1, 0.5, 0.5], bounds=(0, None))
    return (-r.fun, [(cols[i], round(r.x[i], 4)) for i in np.nonzero(r.x > 1e-6)[0]]) if r.success else (-9, [])
for name, use in (('T,S only (RECIP3 class)', ['T', 'S']), ('alternating equal spacing only', ['A0.50']), ('all patterns', list(pats))):
    c = brentq(lambda c: best(c, use)[0], 0.3, 0.7, xtol=1e-6)
    print('%-32s first-order ceiling c = %.5f   design (pattern, mu): fraction  %s' % (name, c, best(c + 1e-6, use)[1]))
