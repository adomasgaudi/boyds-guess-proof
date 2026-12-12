# Float experiment (NOT rigorous) for task 3: the JOINT extremal problem in the equidistribution limit d -> infinity.
# Limit model (BOYD-F.md 10.3(a)): nu = density rho(theta) dtheta on the circle, 0 <= rho <= L/(2 pi), mass x, symmetric;
#   O_n / n = 2 * integral cos(n theta) dnu,     c_out = e^{-x} exp(-sum O_n z^n/n) maps the disc into e^{-L} < |w| < 1.
# For m >= 1 and a sign:   Psi_m(nu) := [ F_sig(x; -O_1..-O_{m-1}) + sig O_m ] / m   >= sig S_m / m   (exact Schur remainder).
# m = 1:  sup Psi_1 = 2 sinh x + (2 L/pi) sin(pi x/L)   (bathtub).   Question: is sup Psi_m the same for every m (attained
# by the pull-back rho(m theta)), i.e. does the remainder cost nothing when O_1..O_m are treated jointly?
# usage: python joint_limit.py m xfrac [N starts]
import sys, numpy as np
from scipy.optimize import minimize
from schurf import Im_range
L = 1.5 * np.log(1.3247179572447460260)
def moments(rho, m, edges):
    # rho_i in [0,1] on cells of [0, pi] (symmetric density, value rho_i * L/(2 pi)); returns O_1..O_m
    out = []
    for n in range(1, m + 1):
        integ = (np.sin(n * edges[1:]) - np.sin(n * edges[:-1])) / n           # integral of cos(n theta) over each cell
        out.append(n * 2 * (L / (2 * np.pi)) * 2 * np.dot(rho, integ))            # factor 2: both half circles
    return out
def Psi(rho, m, sig, x, edges):
    O = moments(rho, m, edges)
    if m == 1: return 2 * np.sinh(x) + sig * O[0]
    r = Im_range([-v for v in O[:m - 1]], x)
    if r is None: return -1e3
    return ((r[1] if sig > 0 else -r[0]) + sig * O[m - 1]) / m
if __name__ == "__main__":
    m = int(sys.argv[1]); xf = float(sys.argv[2]); N = int(sys.argv[3]) if len(sys.argv) > 3 else 60; starts = int(sys.argv[4]) if len(sys.argv) > 4 else 6
    x = xf * L; edges = np.linspace(0, np.pi, N + 1); mid = (edges[1:] + edges[:-1]) / 2
    target = 2 * np.sinh(x) + (2 * L / np.pi) * np.sin(np.pi * x / L)
    rng = np.random.default_rng(m * 100 + int(xf * 100)); best = -1; arg = None
    for sig in (1, -1):
        cons = [{'type': 'eq', 'fun': lambda r: np.mean(r) - xf}]
        inits = []
        # pull-back of the m = 1 bathtub solution: rho = 1 where sig*cos(m theta) is largest
        c = sig * np.cos(m * mid); thr = np.quantile(c, 1 - xf); inits.append((c >= thr).astype(float))
        for j in range(1, m):                                                    # bathtub solutions of lower frequencies
            c = sig * np.cos(j * mid); thr = np.quantile(c, 1 - xf); inits.append((c >= thr).astype(float))
        while len(inits) < starts + m: inits.append(np.clip(xf + 0.4 * rng.standard_normal(N), 0, 1))
        for r0 in inits:
            r0 = np.clip(r0 + (xf - r0.mean()), 0, 1)
            res = minimize(lambda r: -Psi(r, m, sig, x, edges), r0, bounds=[(0, 1)] * N, constraints=cons, method='SLSQP', options={'maxiter': 300, 'ftol': 1e-10})
            v = -res.fun
            if abs(np.mean(res.x) - xf) < 1e-6 and v > best: best = v; arg = (sig, res.x)
    print('m %d  x = %.2f L : best Psi_m found %.6f   m=1 value 2 sinh x + (2L/pi) sin(pi x/L) = %.6f   difference %+.2e   (2 sinh x = %.5f)' % (m, xf, best, target, best - target, 2 * np.sinh(x)))
    print('   maximiser (sig=%d), rho/(L/2pi) on [0,pi]:' % arg[0], ''.join('#' if v > 0.9 else ('.' if v < 0.1 else '+') for v in arg[1]))
