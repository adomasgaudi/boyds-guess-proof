# K4-GAS (float): local search over GENUINE configurations (unit charges, distinct points): (d-k-1)/2 outer conjugate pairs
# + 1 real outer root on |z| = R1 (x0 = top), 2 inner conjugate pairs (radii r_a, r_b with r_a^2 r_b^2 >= e^-x0, i.e. |P(0)|>=1)
# Constraints: sum over all roots of log|Phi_q(alpha)| >= 0 for q in keyset(n).  Objective: sum tau*t1 over outer roots.
# Starts: rounded atoms of the continuous LP optimum + jitter, and random starts.  Lower bound for the unit-charge problem.
import sys, numpy as np
from math import gcd
from scipy.optimize import minimize
sys.path.insert(0, '../f_code')
from flp import L0, LB, radii, kappa, keyset
n, k, d = int(sys.argv[1]), 4, int(sys.argv[2]); starts = int(sys.argv[3]); sig = -1
s = 1.0 / d; x0 = LB * (1 - k * s); R1 = float(radii(d)[0]); kap = float(kappa(n, d)); tau = x0 / (d - k)
npairs = (d - k - 1) // 2; real_out = (d - k) - 2 * npairs
PR = [np.array([np.exp(2j * np.pi * a / q) for a in range(1, q + 1) if gcd(a, q) == 1]) for q in keyset(n)]
def t1(th):
    c = sig * np.cos(n * th); return 2 * n * (kap * np.maximum(c, 0) + np.minimum(c, 0))
def roots(v):
    a = v[:npairs]; rs = v[npairs]; ph = v[npairs + 1: npairs + 3]; ra = v[npairs + 3: npairs + 5]
    out = np.r_[R1 * np.exp(1j * a), R1 * np.exp(-1j * a), [R1 * np.exp(1j * rs)][:real_out]]
    inn = np.r_[ra * np.exp(1j * ph), ra * np.exp(-1j * ph)]
    return out, inn
def obj(v):
    a = v[:npairs]; return tau * (2 * np.sum(t1(a)) + (t1(np.array([v[npairs]]))[0] if real_out else 0))
def cons(v):
    out, inn = roots(v); al = np.r_[out, inn]
    return np.r_[[np.sum(np.log(np.abs(al[:, None] - p[None, :]))) for p in PR], 2 * np.sum(np.log(v[npairs + 3: npairs + 5])) + x0]
rng = np.random.default_rng(int(sys.argv[4]) if len(sys.argv) > 4 else 1)
best = -9; bv = None; nf = 0
peaks = np.array([(2 * j + 1) * np.pi / (2 * n) for j in range(n)]) if sig == -1 else None
for t in range(starts):
    a0 = np.sort(np.clip(rng.choice(peaks, npairs) + rng.normal(0, 0.15, npairs), 0.01, np.pi - 0.01)) if t % 2 == 0 else np.sort(rng.uniform(0.01, np.pi - 0.01, npairs))
    v0 = np.r_[a0, rng.choice([0.0, np.pi]), rng.uniform(0.1, 3.0, 2), rng.uniform(np.exp(-x0 / 2), 0.99, 2)]
    lo = np.exp(-x0) ; bnds = [(1e-4, np.pi - 1e-4)] * npairs + [(v0[npairs], v0[npairs])] + [(0, np.pi)] * 2 + [(lo, 0.9999)] * 2
    # phase 1: maximise the smallest constraint (feasibility), then phase 2 from there
    w0 = np.r_[v0, -5.0]
    p1 = minimize(lambda w: -w[-1], w0, method='SLSQP', bounds=bnds + [(-50, 1)], constraints=[{'type': 'ineq', 'fun': lambda w: cons(w[:-1]) - w[-1]},
                  {'type': 'eq', 'fun': lambda w: 2 * np.sum(np.log(w[npairs + 3: npairs + 5])) + x0}], options={'maxiter': 300})
    v0 = p1.x[:-1]
    r = minimize(lambda v: -obj(v), v0, method='SLSQP', bounds=bnds, constraints=[{'type': 'ineq', 'fun': cons}, {'type': 'eq', 'fun': lambda v: 2 * np.sum(np.log(v[npairs + 3: npairs + 5])) + x0}], options={'maxiter': 500, 'ftol': 1e-11})
    print('  start %d: phase1 %.3f, final min cons %.4f, obj %.5f' % (t, p1.x[-1], np.min(cons(r.x)), obj(r.x)), flush=True)
    if np.min(cons(r.x)) > -1e-6:
        nf += 1; val = obj(r.x)
        if val > best: best = val; bv = r.x
print('phase-1 last min constraint %.3f' % p1.x[-1]); print('d %d: genuine configs, %d/%d feasible local optima, best sum tau*t1 = %.5f (B_n/n %.5f)' % (d, nf, starts, best, best / n), flush=True)
if bv is not None:
    out, inn = roots(bv); print('   inner roots', np.round(inn[:2], 3), ' outer pair angles/pi', np.round(np.sort(bv[:npairs]) / np.pi, 3))
