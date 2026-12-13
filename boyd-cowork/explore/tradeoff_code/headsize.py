# Head size in the sense of the Schur session: lam^2 = sum over 0 < m < 2j, j not dividing m, of (2 sinh(m L/d) s_m/m)^2,
# s_m = power sums of the roots, j = first asymmetric index, L = log B (the value a counterexample would have at most).
# Evaluated on every polynomial of the pools with k < d/3 and M < B, against the thresholds lam_0(tau) of WEDGE-SCHUR section 15.
import pickle, math, numpy as np
from tlib import *
LB = math.log(B)
TH = [(0.056, 0.237), (0.115, 0.212), (0.175, 0.169), (0.235, 0.119), (0.288, 0.037)]
def lam0(tau): return float(np.interp(tau, [a for a, b in TH], [b for a, b in TH]))
def head(p):
    d = len(p)-1; s = series(list(p), d+1); j = next(i for i in range(1, d+1) if s[i])
    # Newton sums from the top coefficients: P = x^d + e_1 x^(d-1) + ..
    e = [p[d-i] for i in range(0, min(2*j, d)+1)]; S = [0]*(len(e))
    for m in range(1, len(e)):
        S[m] = -m*e[m] - sum(e[i]*S[m-i] for i in range(1, m))
    lam2 = sum((2*math.sinh(m*LB/d)*S[m]/m)**2 for m in range(1, min(2*j, d)) if m % j)
    lat = [S[m] for m in range(j, min(2*j, d)+1, j)]
    return j, math.sqrt(lam2), lat
rows = {}
for f in ['stress_stage2.pkl', 'stress_stage2_six.pkl']:
    for r in pickle.load(open(f, 'rb')): rows[tuple(r[-1])] = (r[2], r[3], r[4], r[9])
for rec in load_exact(): rows.setdefault(tuple(rec['poly'][::-1]), (rec['M'], rec['d'], rec['k'], rec['G']))
out = []
for p, (M, d, k, G) in rows.items():
    if not (3*k < d and k >= 1 and M < B): continue
    q = list(p)
    r = np.abs(np.roots(q[::-1]))
    if (r < 1).sum() > d/2: q = rev(q); q = [x*q[-1] for x in q]      # orient: more roots outside
    j, lam, lat = head(q); out.append((j/d, lam, lam0(j/d), M, G, d, k, j))
out = np.array(out)
print(len(out), 'polynomials with k < d/3 and M < B')
print('tau = j/d  | n | share with lam = 0 | median lam | max lam | Schur threshold lam_0 | share above the threshold')
for lo, hi in ((0, .056), (.056, .1), (.1, .15), (.15, .2), (.2, .25), (.25, .334)):
    v = out[(out[:, 0] >= lo) & (out[:, 0] < hi)]
    if len(v): print('[%.3f, %.3f) | %4d | %.2f | %.3f | %.3f | %.3f..%.3f | %.2f' % (lo, hi, len(v), (v[:, 1] < 1e-9).mean(), np.median(v[:, 1]), v[:, 1].max(), lam0(hi), lam0(lo), (v[:, 1] > v[:, 2]).mean()))
big = out[out[:, 1] > out[:, 2]]
print('above the threshold: %d of %d; their least G: %.4f; least M: %.4f' % (len(big), len(out), big[:, 4].min() if len(big) else 0, big[:, 3].min() if len(big) else 0))
print('ratio lam / tau: median %.2f, max %.2f;  lam / sqrt(tau): max %.2f' % (np.median(out[:, 1]/out[:, 0]), (out[:, 1]/out[:, 0]).max(), (out[:, 1]/np.sqrt(out[:, 0])).max()))
