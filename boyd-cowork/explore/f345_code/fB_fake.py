# Insight fork B (float, NOT rigorous): "fake polynomial" search.  d - k outer roots on |z| = e^tau (x at the top),
# k = 2 inside roots (a conjugate pair or two reals) with product of moduli e^-x.  Maximise sig*O_n subject to
#   (R) sum over all roots of log|Phi_q(alpha)| >= 0, q = 1..Q    (what the certificates use), and optionally
#   (D) sum_{i<j} log|alpha_i - alpha_j| >= 0                     (|disc P| >= 1: the roots are distinct conjugates).
# Compares the best value found with and without (D) to the LP value.  Local optimisation from many starts.
import sys, numpy as np
from scipy.optimize import minimize
sys.path.insert(0, '../f_code')
from flp import L0, LB
from math import gcd
def prim(q): return np.array([np.exp(2j * np.pi * a / q) for a in range(1, q + 1) if gcd(a, q) == 1])
d, k, n, sig = int(sys.argv[1]), 2, int(sys.argv[2]), -1
Qmax = int(sys.argv[3]); starts = int(sys.argv[4])
L = float(L0); tau = L / d; x = (d - k) * tau; rho = np.exp(tau)
npairs = (d - k - 1) // 2                              # one real outer root + pairs (d - k odd here)
PR = [prim(q) for q in range(1, Qmax + 1)]
def roots(v):
    ang = v[:npairs]; phi = v[npairs]
    out = np.concatenate([rho * np.exp(1j * ang), rho * np.exp(-1j * ang), [rho * np.exp(1j * v[npairs + 1])]])   # last: real root, angle 0 or pi encoded
    r_in = np.exp(-x / 2)
    ins = np.array([r_in * np.exp(1j * phi), r_in * np.exp(-1j * phi)])
    return out, ins
def obj(v):
    out, ins = roots(v)
    return -sig * np.sum(2 * np.sinh(n * tau) * np.cos(n * np.angle(out)))
def resc(v):
    out, ins = roots(v); al = np.concatenate([out, ins])
    return np.array([np.sum(np.log(np.abs(al[:, None] - p[None, :]))) for p in PR])
def discc(v):
    out, ins = roots(v); al = np.concatenate([out, ins])
    D = np.abs(al[:, None] - al[None, :]); iu = np.triu_indices(len(al), 1)
    return np.array([np.sum(np.log(D[iu]))])
rng = np.random.default_rng(int(sys.argv[5]) if len(sys.argv) > 5 else 0)
for use_disc in (False, True):
    best = -9; arg = None; nfeas = 0
    for t in range(starts):
        v0 = np.r_[np.sort(rng.uniform(0.02, np.pi - 0.02, npairs)), rng.uniform(0.05, np.pi - 0.05), rng.choice([0.0, np.pi])]
        cons = [{'type': 'ineq', 'fun': resc}] + ([{'type': 'ineq', 'fun': discc}] if use_disc else [])
        bnds = [(1e-3, np.pi - 1e-3)] * npairs + [(0.0, np.pi), (v0[-1], v0[-1])]
        r = minimize(lambda v: -obj(v), v0, method='SLSQP', bounds=bnds, constraints=cons, options={'maxiter': 400, 'ftol': 1e-10})
        if np.min(resc(r.x)) > -1e-4 and (not use_disc or discc(r.x)[0] > -1e-4):
            val = obj(r.x); nfeas += 1
            if val > best: best = val; arg = r.x
    dv = discc(arg)[0] if arg is not None else float('nan')
    # cluster structure of the best configuration
    ang = np.sort(arg[:npairs] / np.pi) if arg is not None else []
    gaps = np.diff(ang) if len(ang) else []
    print('feasible local optima %d/%d;' % (nfeas, starts), 'd %d n %d  (R) q<=%d %s : best sig*O_n found %.5f  (log|disc| of it %.2f; min gap between outer angles %.4f pi; #gaps < 0.005 pi: %d)'
          % (d, n, Qmax, '+ (D)' if use_disc else '     ', best, dv, np.min(gaps) if len(gaps) else 0, int(np.sum(np.array(gaps) < 0.005))), flush=True)
