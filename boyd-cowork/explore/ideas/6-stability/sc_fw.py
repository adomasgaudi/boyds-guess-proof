# sc_fw.py (FLOAT ONLY).  Decisive form, as fp_fw.py: over the OPTIMAL face of the certificate LP (value >= v* - slack),
# maximise  H(mu, b) = [majorant bound of E_oo](mu) + E_ii(b) + E_io(b, mu)   (the Res(P,P*) = det SC(P) constraint, sec. of sc_energy.py)
# by alternating: b <- argmax_b (adversary inner roots), then Frank-Wolfe steps in mu (H concave in mu for fixed majorant, b).
# If H >= 0 is reached, some optimal dual measure + some inner configuration satisfies the constraint: gain = 0 at that slack.
# Run with slack > 0 to measure how far the value must drop: bisection on slack is done by the caller.
import sys, numpy as np, time
from sc_energy import Problem, Eii, lio, shapes, majorant
def run(n, k, d, sig, slack, outer=6, fw=25, verbose=True):
    P = Problem(n, k, d, sig); r = P.lp(P.A_ub, P.b_ub); vstar = -r.fun; X = r.x; nt = P.nt
    Au = list(P.A_ub) + [P.obj]; bu = list(P.b_ub) + [-(vstar - slack)]
    z = np.zeros(nt); best = -1e9; shp = shapes(k)
    for o in range(outer):
        # adversary over all shapes
        gb = (-1e9, None)
        for sh in shp:
            g, b = P.best_b(X, *sh, starts=6, rng=np.random.default_rng(o))
            if g > gb[0]: gb = (g, b)
        b = gb[1]; l = lio(b, P.th, P.R, P.tau); e = Eii(b)
        for it in range(fw):
            mu1 = X[2 * nt:3 * nt]; p = P.Ck @ mu1
            mj = majorant(P.hfun, P.K, p ** 2, P.N2); _, b0, bk = mj
            H = mj[0] + e + l @ mu1
            best = max(best, H)
            if H >= 0: break
            grad = (2 * bk * p) @ P.Ck + l                    # dH/dmu1 (majorant fixed)
            rs = P.lp.__func__(P, Au, bu) if False else None
            from scipy.optimize import linprog
            rs = linprog(-np.r_[z, z, grad, z], A_ub=np.array(Au), b_ub=np.array(bu), A_eq=np.array(P.A_eq), b_eq=np.array(P.b_eq),
                         bounds=[(0, None)] * (4 * nt), method='highs')
            D = rs.x - X; pd = P.Ck @ D[2 * nt:3 * nt]
            # H along X + g D:  quadratic  sum bk (p + g pd)^2 + l.(mu1 + g dmu1);  bk <= 0 -> concave
            a = np.sum(bk * pd * pd); bq = 2 * np.sum(bk * p * pd) + l @ D[2 * nt:3 * nt]
            gam = 1.0 if a >= 0 else min(1.0, max(0.0, -bq / (2 * a)))
            if gam <= 0: break
            X = X + gam * D
        if verbose: print('  slack %.4f outer %d: H = %.3f (E_ii %.2f, E_io %.2f, outer-outer bound %.2f), value %.5f, |b| %s'
                          % (slack, o, H, e, l @ X[2 * nt:3 * nt], mj[0], -P.obj @ X, np.round(np.sort(np.abs(b)), 3)), flush=True)
        if H >= 0: return vstar, True, H
    return vstar, False, best
if __name__ == "__main__":
    n, k, d, sig = map(int, sys.argv[1:5]); slacks = [float(s) for s in sys.argv[5].split(',')] if len(sys.argv) > 5 else [1e-5]
    t0 = time.time()
    for s in slacks:
        v, ok, H = run(n, k, d, sig, s)
        print('RESULT n %d k %d d %d sig %+d slack %.4f: LP %.5f; feasible with Res(P,P*) at value >= %.5f: %s (best H %.3f) [%.0fs]'
              % (n, k, d, sig, s, v, v - s, ok, H, time.time() - t0), flush=True)
        if ok: break
