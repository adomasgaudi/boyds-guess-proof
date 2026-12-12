# Insight fork B (float, NOT rigorous): the certificate LP of flp.design and its dual.
# Dual (derived in INSIGHT-B.md sec. 1): maximise  int t1 dmu1  over positive symmetric measures
#   mu0, nu0 on |z| = 1, mu1 on |z| = R1, mu2 on |z| = r2   with
#   |mu1| = x0,  |mu0| + |mu1| <= L0 (1 - k s),  |nu0| + |mu2| <= L0 s k,  Lam |mu2| >= L0 s x0,
#   and for every key q:   int log|Phi_q| d(mu0 + nu0 + mu1 + mu2) >= 0.
# 'cyclo' : exactly the dual of flp.design (should reproduce its value),
# 'pot1'  : the cyclotomic constraints replaced by  int log|z - w| dsigma(w) >= 0 for every z on |z| = 1
#           (implies the constraint for every q; lower bound for ANY cyclotomic key set),
# 'pot3'  : the same for every z on all three circles; by the Frostman-Maria maximum principle this gives
#           int log|Q| dsigma >= 0 for EVERY nonzero Q in Z[x]: lower bound for every auxiliary-function certificate
#           with arbitrary integer-polynomial keys (Serre-type barrier).
import sys, numpy as np
sys.path.insert(0, '../f_code')
from flp import L0, LB, radii, kappa, keyset, logPhi
from scipy.optimize import linprog
def kern(r, rho, th, ph, h):
    """(1/2)[log|r e^{i th} - rho e^{i ph}| + log|r e^{i th} - rho e^{-i ph}|]; self-cell averaged when r == rho"""
    A = np.log(np.abs(r * np.exp(1j * th[:, None]) - rho * np.exp(1j * ph[None, :])))
    B = np.log(np.abs(r * np.exp(1j * th[:, None]) - rho * np.exp(-1j * ph[None, :])))
    if r == rho:
        i = np.arange(len(th)); hh = h * rho
        # average of log|.| over a cell of length hh centred at the point: log(hh/2) - 1 (+ log r correction small)
        A[i, i] = np.log(hh / 2) - 1
        j = 0; B[j, j] = np.log(hh / 2) - 1 if th[0] < h else B[j, j]
        B[-1, -1] = np.log(hh / 2) - 1 if np.pi - th[-1] < h else B[-1, -1]
    return 0.5 * (A + B)
def solve(n, k, d, sig=-1, mode='cyclo', nt=400, xf=1.0):
    s = 1.0 / d; x0 = xf * LB * (1 - k * s); R1, r2, Lam = radii(d); R1 = float(R1); r2 = float(r2); Lam = float(Lam)
    kap = float(kappa(n, d)); L = float(L0)
    h = np.pi / nt; th = (np.arange(nt) + 0.5) * h
    c = sig * np.cos(n * th); t1 = 2 * n * (kap * np.maximum(c, 0) + np.minimum(c, 0))
    # variables: [mu0 (nt), nu0 (nt), mu1 (nt), mu2 (nt)] point masses (each split +-theta)
    N = 4 * nt; obj = -np.r_[np.zeros(nt), np.zeros(nt), t1, np.zeros(nt)]
    A_ub = []; b_ub = []; A_eq = []; b_eq = []
    e = np.ones(nt); z = np.zeros(nt)
    A_eq.append(np.r_[z, z, e, z]); b_eq.append(x0)
    A_ub.append(np.r_[e, z, e, z]); b_ub.append(L * (1 - k * s))
    A_ub.append(np.r_[z, e, z, e]); b_ub.append(L * s * k)
    A_ub.append(-Lam * np.r_[z, z, z, e]); b_ub.append(-L * s * x0)
    if mode == 'cyclo':
        for q in keyset(n):
            row = np.r_[logPhi(q, 1.0, th), logPhi(q, 1.0, th), logPhi(q, R1, th), logPhi(q, r2, th)]
            row = np.maximum(row, -60); A_ub.append(-row); b_ub.append(0.0)
    else:
        zs = [(1.0, th)] if mode == 'pot1' else [(1.0, th), (R1, th), (r2, th)]
        for (r, tz) in zs:
            K0 = kern(r, 1.0, tz, th, h); K1 = kern(r, R1, tz, th, h); K2 = kern(r, r2, tz, th, h)
            M = np.hstack([K0, K0, K1, K2])
            A_ub.extend(list(-M)); b_ub.extend([0.0] * nt)
    res = linprog(obj, A_ub=np.array(A_ub), b_ub=np.array(b_ub), A_eq=np.array(A_eq), b_eq=np.array(b_eq), bounds=[(0, None)] * N, method='highs')
    if res.status != 0: return None, None
    return -res.fun, res.x.reshape(4, nt)
if __name__ == "__main__":
    n, k, d = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3]); modes = sys.argv[4].split(',') if len(sys.argv) > 4 else ['cyclo', 'pot1', 'pot3']
    nt = int(sys.argv[5]) if len(sys.argv) > 5 else 400
    for mode in modes:
        v, X = solve(n, k, d, mode=mode, nt=nt)
        if v is None: print(mode, 'infeasible/failed'); continue
        m = X.sum(axis=1)
        print('n %d k %d d %d %-5s dual value %.5f  (B_n/n %.5f)  masses mu0 %.4f nu0 %.4f mu1 %.4f mu2 %.4f' % (n, k, d, mode, v, v / n, *m), flush=True)
