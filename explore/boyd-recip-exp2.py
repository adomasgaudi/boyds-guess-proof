"""
boyd-recip-exp2.py -- adversarial search: maximise n*log t_w(E) at the Boyd radius R^n = theta0^{3/2}
over root-angle configurations (k off-circle pairs at angles psi, u circle roots at phi; all
conjugation-closed; off-circle moduli = R, which is worst because t_w is monotone in E).
If the maximum is < 0, the extended Pritsker argument (BOYD-RECIPROCAL.md section 3) would
rule out every configuration of that shape, *given* that the search found the true maximum.
[Computed, numerical; local search, not a proof]
usage: python boyd-recip-exp2.py n u restarts steps seed
"""
import os; os.environ.setdefault("OPENBLAS_NUM_THREADS", "1")
import numpy as np, sys, os, time
BUDGET = float(os.environ.get('BUDGET', '400'))  # seconds, hard stop of the search
T_START = time.time()
D = os.path.dirname(os.path.abspath(__file__))
g = {'__file__': os.path.join(D, 'boyd-recip-exp1.py'), '__name__': 'lib'}
exec(open(os.path.join(D, 'boyd-recip-exp1.py')).read(), g)
nlogtw, equidistributed, B0 = g['nlogtw'], g['equidistributed'], g['B0']

def full(up_psi, up_phi, real_psi):
    psis = list(up_psi) + [-a for a in up_psi] + list(real_psi)
    phis = list(up_phi) + [-a for a in up_phi]
    return psis, phis

def search(n, u, restarts, steps, seed, nreal=0, N=16):
    rng = np.random.default_rng(seed)
    k = (n - u) // 2
    kc = (k - nreal) // 2          # complex off-circle directions in upper half
    assert 2 * kc + nreal == k
    T = np.exp(B0)
    best = (-1e9, None)
    for r in range(restarts):
        if time.time() - T_START > BUDGET: break
        if r % 2 == 0:
            ps, ph = equidistributed(n - nreal, u, rng, jitter=1.0) if nreal == 0 else (None, None)
            if ps is None:
                up_psi = np.sort(rng.random(kc) * np.pi); up_phi = np.sort(rng.random(u // 2) * np.pi)
            else:
                up_psi = np.array([a for a in ps if a > 0]); up_phi = np.array([a for a in ph if a > 0])
        else:
            up_psi = np.sort(rng.random(kc) * np.pi); up_phi = np.sort(rng.random(u // 2) * np.pi)
        real_psi = [0.0 if j % 2 == 0 else np.pi for j in range(nreal)]
        cur = nlogtw(*full(up_psi, up_phi, real_psi), n, T, N)[0]
        step = 0.3
        for s in range(steps):
            if time.time() - T_START > BUDGET: break
            a = up_psi.copy(); b = up_phi.copy()
            if len(b) and (len(a) == 0 or rng.random() < 0.5):
                i = rng.integers(len(b)); b[i] = np.clip(b[i] + step * rng.normal(), 1e-3, np.pi - 1e-3)
            else:
                i = rng.integers(len(a)); a[i] = np.clip(a[i] + step * rng.normal(), 1e-3, np.pi - 1e-3)
            v = nlogtw(*full(a, b, real_psi), n, T, N)[0]
            if v > cur:
                cur, up_psi, up_phi = v, a, b
            if s % 50 == 49:
                step *= 0.7
        if cur > best[0]:
            best = (cur, (up_psi.copy(), up_phi.copy()))
        print('  restart %d: max n log t_w = %.5f' % (r, cur), flush=True)
    return best

if __name__ == '__main__':
    n, u, restarts, steps, seed = (int(x) for x in sys.argv[1:6])
    nreal = int(sys.argv[6]) if len(sys.argv) > 6 else 0
    print('n=%d u=%d kappa=%.3f nreal=%d  (Boyd radius; negative = method works)' % (n, u, (n - u) / (2 * n), nreal))
    best = search(n, u, restarts, steps, seed, nreal)
    v, (a, b) = best
    print('BEST %.5f' % v)
    print('psi/pi =', np.round(np.sort(a) / np.pi, 4).tolist())
    print('phi/pi =', np.round(np.sort(b) / np.pi, 4).tolist())
    # re-evaluate with finer quadrature
    psis = list(a) + [-x for x in a] + [0.0 if j % 2 == 0 else np.pi for j in range(nreal)]
    phis = list(b) + [-x for x in b]
    for N in (16, 32):
        print('  recheck N=%d: %.5f' % (N, nlogtw(psis, phis, n, np.exp(B0), N)[0]))
