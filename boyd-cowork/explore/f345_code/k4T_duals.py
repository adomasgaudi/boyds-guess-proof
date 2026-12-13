# K4-TESTS test 3 (FLOAT): key weights (= duals of the key constraints of the outer-measure LP) of the COUPLED
# m = k = 4 certificate (k4pick_cpl.Coupled, imported, not edited) at g = 0, at the logged ridge optima, and along the
# ridge g = (t, 0, -sig' t) up to the wall.  Also: outer dual measure mass near angle 0 and pi.
import os; os.environ['OMP_NUM_THREADS'] = '1'
import sys, time, numpy as np, warnings; warnings.filterwarnings('ignore')
sys.path.insert(0, '../f_code')
from scipy.optimize import linprog
from k4pick_cpl import Coupled, logPhi_pts, L
def solve(C, g):
    k, d = C.k, C.d; a, I = C.roots_I(g)
    if np.max(np.abs(a)) >= 1: return None
    Win = np.array([np.sum(logPhi_pts(q, a)) for q in C.keys]); s = L / d
    obj = np.r_[s * Win, s * (d - k), C.x, np.array(I[:k - 1]), -np.array(I[:k - 1])]
    row = np.r_[-Win, -(d - k), 0.0, np.zeros(2 * (k - 1))][None, :]
    r = linprog(obj, A_ub=np.vstack([C.A, row]), b_ub=np.r_[C.b, 0.0], bounds=C.bnds, method='highs')
    if r.status != 0: return ('infeasible' if r.status == 3 else 'status %d' % r.status)
    V = (C.sig * I[k - 1] + r.fun) / k
    cq = r.x[:C.nN]; nt = len(C.b) // 2
    meas = -r.ineqlin.marginals[:2 * nt]                   # outer dual measure on |z| = 1 and |z| = R1
    TH = (np.arange(nt) + 0.5) * np.pi / nt
    near = lambda th0: float(np.sum(meas[:nt][np.abs(TH - th0) < 0.15]) + np.sum(meas[nt:][np.abs(TH - th0) < 0.15]))
    mu = r.x[C.nN + 2:C.nN + 2 + k - 1] - r.x[C.nN + 2 + k - 1:C.nN + 2 + 2 * (k - 1)]
    return V, cq, mu, near(0.0), near(np.pi), float(np.sum(meas))
def fmt(C, out, v0=None):
    if isinstance(out, str) or out is None: return str(out)
    V, cq, mu, n0, npi, tot = out
    top = sorted([(w, q) for q, w in zip(C.keys, cq) if w > 1e-7], reverse=True)
    tot_c = cq.sum()
    c12 = {q: cq[C.keys.index(q)] for q in (1, 2, 3, 4, 8)}
    return ('V %.5f%s | c1 %.4f c2 %.4f c3 %.4f c4 %.4f c8 %.4f (sum c %.4f, %d active) | top: %s | mu %s | dual mass near 0: %.3f, near pi: %.3f of %.2f'
            % (V, '' if v0 is None else ' (V-V0 %+.5f)' % (V - v0), c12[1], c12[2], c12[3], c12[4], c12[8], tot_c, len(top),
               ' '.join('%d:%.4f' % (q, w) for w, q in top[:8]), np.round(mu, 4), n0, npi, tot))
OPT = {(1.0, 1): [(-0.0343, 0.0033, 0.0355)], (1.0, -1): [(-0.042, -0.0163, -0.0417)],
       (0.96, 1): [(0.054, 0.003, -0.057)], (0.96, -1): [(0.0766, 0.0172, 0.0836)]}
T0 = time.time(); d = 41; nt = int(sys.argv[1]) if len(sys.argv) > 1 else 1200
for (xf, sig), pts in OPT.items():
    C = Coupled(d, xf * L * (1 - 4 / d), sig, nt=nt)
    o0 = solve(C, [0.0, 0.0, 0.0]); v0 = o0[0]
    print('[%4.0fs] d %d x %.2f top sig %+d' % (time.time() - T0, d, xf, sig), flush=True)
    print('   g = 0           :', fmt(C, o0), flush=True)
    for g in pts: print('   ridge opt %s:' % (g,), fmt(C, solve(C, list(g)), v0), flush=True)
    g0 = np.array(pts[0]); u = g0 / max(abs(g0[0]), 1e-9)          # ridge direction through the optimum, |g1| = t
    for t in (0.01, 0.02, 0.03, 0.04, 0.05, 0.06, 0.07, 0.08, 0.09, 0.10):
        g = list(u * t); print('   ridge t %.2f %s:' % (t, np.round(g, 4)), fmt(C, solve(C, g), v0), flush=True)
