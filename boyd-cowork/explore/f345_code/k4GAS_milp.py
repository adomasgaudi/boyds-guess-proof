# K4-GAS (float, NOT rigorous): "unit-charge" (quantised) version of the dual of the certificate LP at x0 = top.
# Outer roots: integer numbers of conjugate pairs at grid angles on |z| = R1 (plus real roots at 0, pi): mass tau each.
# Inner roots: mode 'lp'   -> the LP relaxation (swept measures nu0 on |z|=1, mu2 on |z|=r2, as in fB_dual)
#              mode 'pts'  -> 4 genuine points on a polar grid in the disc, sum log|beta| >= -x0  (|P(0)| >= 1)
#              mode 'ptsc' -> as 'pts' but inner masses continuous (only outer quantised)
#              mode 'lpc'  -> everything continuous (= the LP, check)
# Constraints: for every key q:  sum over all roots of log|Phi_q(alpha)| >= 0  (Res(P, Phi_q) >= 1).
# Objective: sum over outer roots of tau * t1(theta)  (same t1 as flp / fB_dual).
# usage: python k4GAS_milp.py n k d mode nt [timelimit] [extra keys file]
import sys, time, numpy as np
sys.path.insert(0, '../f_code')
from flp import L0, LB, radii, kappa, keyset, logPhi
from scipy.optimize import milp, LinearConstraint, Bounds
KEYS = None
OUTMASK = None   # optional 0/1 mask on the outer variables (restricted-support heuristic)
CELL = 0.0   # 0: point grid; 1: max over the full cell (relaxation of continuous angles)
def build(n, k, d, mode, nt, sig=-1, nr=14, na=90, extra=None):
    s = 1.0 / d; x0 = LB * (1 - k * s); R1, r2, Lam = [float(t) for t in radii(d)]
    kap = float(kappa(n, d)); L = float(L0); tau = x0 / (d - k)
    th = np.r_[0.0, (np.arange(nt) + 0.5) * np.pi / nt, np.pi]          # outer angles; endpoints = real roots
    c = sig * np.cos(n * th); t1 = 2 * n * (kap * np.maximum(c, 0) + np.minimum(c, 0))
    wout = np.r_[1, 2 * np.ones(nt), 1]                                  # roots per unit of the integer variable
    keys = KEYS if KEYS is not None else keyset(n)
    def lphi(q, r, a): return np.maximum(logPhi(q, r, a), -60.0)
    def lQ(roots, r, a):
        z = r * np.exp(1j * a); return np.maximum(np.sum(np.log(np.abs(z[:, None] - roots[None, :])), axis=1), -60.0)
    keyfun = [(lambda r, a, q=q: lphi(q, r, a)) for q in keys] + [(lambda r, a, R=R: lQ(R, r, a)) for R in (extra or [])]
    blocks = []   # list of (name, nvar, objective, integrality, ub, rows-per-key (list), extra rows)
    h = np.pi / nt; sub = np.linspace(-0.5, 0.5, 9) * h * CELL
    def cellmax(f, r):      # max over the cell around each outer grid angle (endpoint cells are one-sided)
        vals = np.array([f(r, np.clip(th + u, 0, np.pi)) for u in sub]); return vals.max(axis=0)
    Ko = np.array([cellmax(f, R1) for f in keyfun]) * wout[None, :]       # per integer unit
    c2 = np.array([sig * np.cos(n * np.clip(th + u, 0, np.pi)) for u in sub]); t1 = (2 * n * (kap * np.maximum(c2, 0) + np.minimum(c2, 0))).max(axis=0)
    cols_obj = [tau * t1 * wout]; cols_int = [np.ones(nt + 2)]; cols_key = [Ko]
    tot_out = wout.copy(); prodrow = [np.zeros(nt + 2)]; innrow = [np.zeros(nt + 2)]; lprow = [np.zeros(nt + 2)]
    if mode in ('lp', 'lpc'):
        thi = (np.arange(nt) + 0.5) * np.pi / nt
        # nu0 on |z|=1, mu2 on |z|=r2, in units of tau (continuous)
        K0 = np.array([f(1.0, thi) for f in keyfun]); K2 = np.array([f(r2, thi) for f in keyfun])
        cols_obj += [np.zeros(2 * nt)]; cols_int += [np.zeros(2 * nt)]; cols_key += [np.hstack([K0, K2])]
        tot_out = np.r_[tot_out, np.zeros(2 * nt)]
        innrow = [innrow[0], np.ones(2 * nt)]                            # |nu0| + |mu2| <= k (in tau units)
        lprow = [lprow[0], np.r_[np.zeros(nt), Lam * tau * np.ones(nt)]] # Lam |mu2| >= L0 s x0
        prodrow = [prodrow[0], np.zeros(2 * nt)]
        if mode == 'lpc': cols_int[0] = np.zeros(nt + 2)
    else:
        rmin = np.exp(-x0); rad = np.exp(np.linspace(np.log(rmin), np.log(0.9995), nr))
        ang = np.r_[0.0, (np.arange(na) + 0.5) * np.pi / na, np.pi]; wi = np.r_[1, 2 * np.ones(na), 1]
        RR, AA = np.meshgrid(rad, ang, indexing='ij'); RR = RR.ravel(); AA = AA.ravel(); WI = np.tile(wi, nr)
        Ki = np.array([f(RR, AA) if False else np.array([f(r, np.array([a]))[0] for r, a in zip(RR, AA)]) for f in keyfun]) * WI[None, :]
        cols_obj += [np.zeros(len(RR))]; cols_int += [np.ones(len(RR)) if mode == 'pts' else np.zeros(len(RR))]; cols_key += [Ki]   # 'ptsl': all continuous (an LP)
        tot_out = np.r_[tot_out, np.zeros(len(RR))]
        innrow = [innrow[0], WI.astype(float)]; prodrow = [prodrow[0], WI * np.log(RR)]; lprow = [lprow[0], np.zeros(len(RR))]
        if mode == 'ptsc': cols_int[0] = np.ones(nt + 2)
        if mode == 'ptsl': cols_int[0] = np.zeros(nt + 2)
    cobj = np.concatenate(cols_obj); integ = np.concatenate(cols_int); K = np.hstack(cols_key)
    inn = np.concatenate(innrow); prod = np.concatenate(prodrow); lpr = np.concatenate(lprow)
    cons = [LinearConstraint(K, 0, np.inf), LinearConstraint(tot_out[None, :], d - k, d - k)]
    if mode in ('lp', 'lpc'):
        cons += [LinearConstraint(inn[None, :], 0, k), LinearConstraint(lpr[None, :], L * s * x0, np.inf)]
    else:
        cons += [LinearConstraint(inn[None, :], k, k), LinearConstraint(prod[None, :], -x0, -x0)]   # |P(0)| = 1 (|P(0)| >= 2 forces M >= 2 > top)
    return cobj, integ, cons, th, tau, nt
def _ub(N, nt):
    ub = np.full(N, np.inf)
    if OUTMASK is not None: ub[:nt + 2] = np.where(OUTMASK > 0, np.inf, 0.0)
    return ub
def run(n, k, d, mode, nt, tl=300, extra=None, verbose=True):
    cobj, integ, cons, th, tau, nt = build(n, k, d, mode, nt, extra=extra)
    t = time.time()
    res = milp(-cobj, integrality=integ, constraints=cons, bounds=Bounds(0, _ub(len(cobj), nt)), options={'time_limit': tl, 'disp': False, 'mip_rel_gap': 1e-4})
    if res.x is None: print(mode, 'failed', res.message, 'dual bound', getattr(res, 'mip_dual_bound', None), flush=True); return None
    v = -res.fun; xo = res.x[:nt + 2]
    if verbose:
        on = np.where(xo > 1e-6)[0]
        print('n %d k %d d %d mode %-4s nt %d: value %.5f (B_n/n %.5f) bound %s  %.0fs  %s' % (n, k, d, mode, nt, v, v / n,
              ('%.5f' % -res.mip_dual_bound) if getattr(res, 'mip_dual_bound', None) is not None else '-', time.time() - t, res.message[:40]), flush=True)
        print('   outer (theta/pi : #units):', ' '.join('%.4f:%.2f' % (th[i] / np.pi, xo[i]) for i in on))
    return v, res
if __name__ == "__main__":
    n, k, d = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3]); mode = sys.argv[4]; nt = int(sys.argv[5])
    tl = float(sys.argv[6]) if len(sys.argv) > 6 else 300
    run(n, k, d, mode, nt, tl)
