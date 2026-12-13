# c3_cluster_cost.py (FLOAT).  Coulomb cost of the extremal (clustered) dual measure of the certificate LP.
# mu1 (outer, swept to |z| = R1) from fB_dual.solve; realised by N equal-mass points at the quantiles of mu1
# (conjugation-symmetric); points falling in one grid atom are spread at angular spacing delta inside the atom.
# e_ang = (N log N - S)/N, S = sum_{i != j} log|z_i - z_j| (points on the unit circle);  CbetaE log-density relative
# to the Fekete configuration = -(beta/2) N e_ang.
import sys, numpy as np
sys.path.insert(0, '../../f345_code'); sys.path.insert(0, '../../f_code')
from fB_dual import solve
from flp import LB
def S(z):
    D = np.abs(z[:, None] - z[None, :]); np.fill_diagonal(D, 1.0); return float(np.sum(np.log(D)))
def realise(th, mu, N, delta):
    # full-circle atoms: mass mu_i/2 at +th_i and -th_i
    ang = np.r_[th, -th]; m = np.r_[mu, mu] / 2; o = np.argsort(ang); ang = ang[o]; m = m[o] / m.sum() * N
    cum = np.cumsum(m); q = np.arange(N) + 0.5
    idx = np.searchsorted(cum, q)
    pts = []
    for a in np.unique(idx):
        c = int(np.sum(idx == a)); pts += list(ang[a] + delta * (np.arange(c) - (c - 1) / 2))
    return np.exp(1j * np.array(pts))
if __name__ == "__main__":
    for (n, k, d) in [(2, 2, 41), (4, 4, 41), (5, 5, 60)]:
        nt = 600; v, X = solve(n, k, d, sig=-1, mode='cyclo', nt=nt)
        th = (np.arange(nt) + 0.5) * np.pi / nt; mu = X[2]; N = d - k; x0 = LB * (1 - k / d); tau = x0 / N
        on = mu > 1e-9 * mu.max(); natoms = 2 * int(np.sum(on))
        print('(n,k,d)=(%d,%d,%d): B_n %.5f, N = %d outer roots, tau = %.4f, atoms (full circle) = %d, max density/uniform = %.1f' % (n, k, d, v, N, tau, natoms, mu.max() / (mu.sum() / nt)))
        zF = np.exp(2j * np.pi * np.arange(N) / N); print('   Fekete check e = %.2e' % ((N * np.log(N) - S(zF)) / N))
        for name, delta in [('grid cell pi/nt', np.pi / nt), ('radial scale tau', tau), ('tau/10', tau / 10), ('1e-4', 1e-4)]:
            z = realise(th, mu, N, delta); e = (N * np.log(N) - S(z)) / N
            # Weyl sum check: realised p_n vs measure p_n
            pn_meas = float(np.sum(mu * np.cos(n * th)) / tau); pn_real = float(np.real(np.sum(z ** n)))
            print('   delta = %-18s (%.2e): e_ang = %6.3f  -> CUE (beta=2) log-prob vs Fekete = %7.1f ; p_n measure %.2f realised %.2f' % (name, delta, e, -N * e, pn_meas, pn_real))
        # the |Disc| >= 1 floor on outer pairs (optimistic inner allowance as in fp_energy): S_out >= -Ein
        Ein = k * (k - 1) * np.log(2) + 2 * k * N * tau
        print('   |Disc|>=1 allows e_ang up to about log N + Ein/N = %.2f ;  log N = %.2f' % (np.log(N) + Ein / N, np.log(N)))
