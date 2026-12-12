# Fork 10 (AI-only).  Float experiment (NOT rigorous): limit joint problem, m up to 6.
# Psi_m(nu) = max_sig [F_sig(x; -O_1..-O_{m-1}) + sig O_m]/m = 2 sinh x prod_{j<m}(1-gamma_j^2)(1+|gamma_m|) of c_out = e^{-H},
# H = Herglotz transform of nu, 0 <= nu <= L dtheta/2pi, mass x, symmetric.  Compare with the m = 1 value
# V1 = 2 sinh x + (2L/pi) sin(pi x/L) and with the proved limit bound 2 sinh L (f10_JOINT.md Lemma U).
# usage: python f10_joint_num.py m xfrac N starts maxiter
import sys, time, numpy as np
from scipy.optimize import minimize
from schurf import Im_range
L = 1.5 * np.log(1.3247179572447460260)
def moments(rho, m, edges):
    out = []
    for n in range(1, m + 1):
        integ = (np.sin(n * edges[1:]) - np.sin(n * edges[:-1])) / n
        out.append(n * 2 * (L / (2 * np.pi)) * 2 * np.dot(rho, integ))
    return out
def Psi(rho, m, x, edges):
    O = moments(rho, m, edges)
    if m == 1: return 2 * np.sinh(x) + abs(O[0])
    r = Im_range([-v for v in O[:m - 1]], x)
    if r is None: return -1e3
    return max(r[1] + O[m - 1], -r[0] - O[m - 1]) / m
if __name__ == "__main__":
    m = int(sys.argv[1]); xf = float(sys.argv[2]); N = int(sys.argv[3]); starts = int(sys.argv[4]); mi = int(sys.argv[5])
    x = xf * L; edges = np.linspace(0, np.pi, N + 1); mid = (edges[1:] + edges[:-1]) / 2
    V1 = 2 * np.sinh(x) + (2 * L / np.pi) * np.sin(np.pi * x / L)
    rng = np.random.default_rng(7 * m + int(100 * xf)); inits = []
    for j in range(1, m + 1):
        for sg in (1, -1):
            c = sg * np.cos(j * mid); inits.append((c >= np.quantile(c, 1 - xf)).astype(float))
    for t in range(starts):
        base = inits[rng.integers(len(inits))]
        inits.append(np.clip(base + 0.5 * rng.standard_normal(N), 0, 1) if t % 2 else np.clip(xf + 0.5 * rng.standard_normal(N), 0, 1))
    best = -1; arg = None; t0 = time.time()
    cons = [{'type': 'eq', 'fun': lambda r: np.mean(r) - xf}]
    for r0 in inits:
        r0 = np.clip(r0 + (xf - r0.mean()), 0, 1)
        res = minimize(lambda r: -Psi(r, m, x, edges), r0, bounds=[(0, 1)] * N, constraints=cons, method='SLSQP', options={'maxiter': mi, 'ftol': 1e-11})
        if abs(np.mean(res.x) - xf) < 1e-6 and -res.fun > best: best = -res.fun; arg = res.x
    print('m %d x=%.2fL N %d starts %d: best Psi %.6f | V1 %.6f | diff %+.2e | 2 sinh L %.6f | %.0fs' % (m, xf, N, len(inits), best, V1, best - V1, 2 * np.sinh(L), time.time() - t0), flush=True)
    print('   maximiser:', ''.join('#' if v > 0.9 else ('.' if v < 0.1 else '+') for v in arg))
