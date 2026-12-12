# W9 test 2: the chain of inequalities on random combs (complex needles, random switch points).
#  (a) gamma_i <= gamma_D + sum_{Neumann pieces j of system i} 2 log cos(pi omega_j/2)      [key lemma after uniformisation]
#  (b) gamma_D <= sum_k 2 log cosh(L_k/2)                                               [Brownian subadditivity]
#  (c) omega(needle k) <= (2/pi) gd(L_k/2)                                              [domain monotonicity]
#  (d) gamma_1 + gamma_2 <= 2 gamma_D - 2 J log sec( pi (1 - omega_N) / (2J) ),  J = number of pieces (Jensen)
import numpy as np
from comb import Comb, gamma_mixed
gd = lambda x: 2*np.arctan(np.tanh(x/2))
rng = np.random.default_rng(7)
X = lambda om: -2*np.log(np.cos(np.pi*om/2))
mx = dict(a=-9, b=-9, c=-9, d=-9); cnt = 0; tight = 9
for trial in range(300):
    n = rng.integers(1, 9); xs = np.sort(rng.uniform(0, 2*np.pi, n))
    if n > 1 and min(np.min(np.diff(xs)), xs[0] + 2*np.pi - xs[-1]) < 0.05: continue
    Ls = rng.uniform(0.02, 0.9, n)*rng.choice([0.2, 1.0])
    k = 2*rng.integers(1, 7); sw = np.sort(rng.uniform(0, 2*np.pi, k))
    if min(np.min(np.diff(sw)), sw[0] + 2*np.pi - sw[-1]) < 0.03: continue
    if min(abs(np.mod(a - b + np.pi, 2*np.pi) - np.pi) for a in sw for b in xs) < 0.03: continue
    C = Comb(xs, Ls, m=24)
    s1 = [(sw[i], sw[i+1]) for i in range(0, k, 2)]; s2 = [(sw[i], sw[i+1]) for i in range(1, k-1, 2)] + [(sw[-1], sw[0] + 2*np.pi)]
    g1, gD, gp1 = gamma_mixed(C, s1); g2, gD, gp2 = gamma_mixed(C, s2)
    b1 = gD - sum(X(o) for o in gp1); b2 = gD - sum(X(o) for o in gp2)
    mx['a'] = max(mx['a'], g1 - b1, g2 - b2); tight = min(tight, b1 - g1, b2 - g2)
    mx['b'] = max(mx['b'], gD - np.sum(2*np.log(np.cosh(Ls/2))))
    mx['c'] = max(mx['c'], np.max(C.om - 2/np.pi*gd(Ls/2)))
    J = len(gp1) + len(gp2); omN = C.om.sum()
    assert abs(sum(gp1) + sum(gp2) + omN - 1) < 1e-6, (sum(gp1), sum(gp2), omN)
    mx['d'] = max(mx['d'], g1 + g2 - (2*gD - 2*J*np.log(1/np.cos(np.pi*(1 - omN)/(2*J)))))
    cnt += 1
print("random combs tested:", cnt)
print("max violation (should be <= 0 up to 1e-9):", mx, " smallest slack in (a):", tight)
