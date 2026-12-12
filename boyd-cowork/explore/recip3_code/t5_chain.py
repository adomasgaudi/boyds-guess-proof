"""Task 4 (AI-only, numerical): every link of the chain on random combs (free needles, free switch points).
 (a)  gamma_i <= gamma_D - sum_gaps X(omega_j)            [Lemma S after uniformisation; X(w) = -2 log cos(pi w/2)]
 (a') gamma_i <= gamma_D - X(a_i)/J_i                     [Haliste; a_i = total gap measure, J_i = number of gaps]
 (b)  gamma_D <= sum_k 2 log cosh(L_k/2)                  [Lemma S]
 (c)  omega_N <= sum_k (2/pi) gd(L_k/2)                   [Carleman]
 (T)  min(gamma_1, gamma_2) <= gamma_D - (2/J) X((1 - omega_N)/2),  J = J_1 + J_2   [(a') for both systems + concavity of arccos(exp(-t))]
Reports the largest violation (should be <= 0) and the smallest slack of each."""
import sys, os, numpy as np
sys.path.insert(0, os.path.join(os.path.dirname(__file__), '..', 'recip2_code'))
from comb import Comb, gamma_mixed
gd = lambda x: 2*np.arctan(np.tanh(x/2)); X = lambda o: -2*np.log(np.cos(np.pi*o/2))
rng = np.random.default_rng(11); TP = 2*np.pi
viol = dict(a=-9., ap=-9., b=-9., c=-9., T=-9.); slack = dict(a=9., ap=9., T=9.); cnt = 0
while cnt < 250:
    n = int(rng.integers(1, 13)); xs = np.sort(rng.uniform(0, TP, n))
    if n > 1 and min(np.min(np.diff(xs)), xs[0] + TP - xs[-1]) < 0.04: continue
    Ls = rng.uniform(0.02, 0.9, n)*rng.choice([0.15, 0.5, 1.0])
    k = 2*int(rng.integers(1, 6)); sw = np.sort(rng.uniform(0, TP, k))
    if min(np.min(np.diff(sw)), sw[0] + TP - sw[-1]) < 0.03: continue
    if min(abs(np.mod(a - b + np.pi, TP) - np.pi) for a in sw for b in xs) < 0.03: continue
    C = Comb(xs, Ls, m=20)
    s1 = [(sw[i], sw[i+1]) for i in range(0, k, 2)]; s2 = [(sw[i], sw[i+1]) for i in range(1, k-1, 2)] + [(sw[-1], sw[0] + TP)]
    g1, gD, gp1 = gamma_mixed(C, s1); g2, _, gp2 = gamma_mixed(C, s2); omN = C.om.sum()
    for g, gp in ((g1, gp1), (g2, gp2)):
        ba = gD - sum(X(o) for o in gp); bh = gD - X(sum(gp))/len(gp)
        viol['a'] = max(viol['a'], g - ba); slack['a'] = min(slack['a'], ba - g)
        viol['ap'] = max(viol['ap'], g - bh); slack['ap'] = min(slack['ap'], bh - g)
    viol['b'] = max(viol['b'], gD - np.sum(2*np.log(np.cosh(Ls/2)))); viol['c'] = max(viol['c'], np.max(C.om - 2/np.pi*gd(Ls/2)))
    J = len(gp1) + len(gp2)
    # (T): min(g1, g2) <= gD - (2/J) * X((1-omN)/2)   [from a_i <= (2/pi) arccos(exp(-J_i g_D'/2)) with g_D' = gD - min gamma, concavity]
    bT = gD - (2.0/J)*X((1-omN)/2)
    viol['T'] = max(viol['T'], min(g1, g2) - bT); slack['T'] = min(slack['T'], bT - min(g1, g2)); cnt += 1
print('random combs:', cnt); print('max violation (<= ~1e-9 expected):', viol); print('smallest slack:', slack)
