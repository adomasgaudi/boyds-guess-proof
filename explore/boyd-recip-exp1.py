"""
boyd-recip-exp1.py -- does Pritsker's method survive conjugates on the unit circle?

For a reciprocal configuration (k off-circle pairs at angles psi with modulus R, u circle
roots at angles phi), build the cut set E of BOYD-RECIPROCAL.md section 3:
  * each off-circle pair {beta, 1/conj(beta)}: radial slits [R^-2, R^2] at angle 2psi and
    [R^-4, R^4] at angle 4psi (collinear overlaps merged);
  * circle points e^{2i phi}, e^{4i phi} of P2 P4: paired by the shorter of the two
    alternating matchings of consecutive points (total length <= pi), coincident pairs removed.
Then compute n*log t_w(E) at R^n = T and the threshold T* where t_w(E) = 1.
Method succeeds for the configuration iff t_w(E) < 1, i.e. iff log T* > log T.
Boyd needs log T* >= B0 = 1.5 log theta0 = 0.42180 for every configuration.
[Computed, numerical; floating point, not certified]
"""
import os; os.environ.setdefault("OPENBLAS_NUM_THREADS", "1")
import numpy as np, sys, importlib.util, os
spec = importlib.util.spec_from_file_location('tw', os.path.join(os.path.dirname(__file__), 'boyd-recip-tw.py'))
tw = importlib.util.module_from_spec(spec); spec.loader.exec_module(tw)

TH0 = 1.324717957244746
B0 = 1.5 * np.log(TH0)
TWO_PI = 2 * np.pi

def wrap(a):
    return np.mod(a, TWO_PI)

def build_E(psis, phis, R):
    """psis: angles of the off-circle pairs (full list, conjugation-closed);
       phis: angles of the circle roots (conjugation-closed)."""
    comps = []
    # slits, merging collinear ones
    slits = {}
    for p in psis:
        for mult, e in ((2, 2), (4, 4)):
            ang = round(float(wrap(mult * p)), 12)
            slits[ang] = max(slits.get(ang, 0), e)
    for ang, e in slits.items():
        comps.append(('slit', ang, R ** (-e), R ** e))
    # circle points
    pts = sorted(float(wrap(m * f)) for f in phis for m in (2, 4))
    # remove coincident pairs
    clean = []
    for x in pts:
        if clean and abs(clean[-1] - x) < 1e-12:
            clean.pop()
        else:
            clean.append(x)
    pts = clean
    m = len(pts)
    arcs = []
    if m:
        assert m % 2 == 0
        gaps = [(pts[(i + 1) % m] - pts[i]) % TWO_PI for i in range(m)]
        tot0 = sum(gaps[0::2]); tot1 = sum(gaps[1::2])
        start = 0 if tot0 <= tot1 else 1
        for i in range(start, m, 2):
            a = pts[i]; g = gaps[i]
            arcs.append(('arc', a + g / 2, g / 2))
    return comps + arcs, (min(tot0, tot1) if m else 0.0)

def nlogtw(psis, phis, n, T, N=24):
    R = T ** (1.0 / n)
    comps, arclen = build_E(psis, phis, R)
    return n * tw.logtw(comps, N), arclen, len(comps)

def threshold(psis, phis, n, N=24, lo=0.05, hi=1.2):
    # find c = log T* with n log t_w = 0 (t_w increasing in T)
    f = lambda c: nlogtw(psis, phis, n, np.exp(c), N)[0]
    flo, fhi = f(lo), f(hi)
    if flo > 0: return lo, 'fails-even-at-lo'
    if fhi < 0: return hi, 'ok-beyond-hi'
    for _ in range(40):
        mid = (lo + hi) / 2
        if f(mid) < 0: lo = mid
        else: hi = mid
    return (lo + hi) / 2, ''

def equidistributed(n, u, rng=None, jitter=0.0):
    """n roots, u on the circle (u even), 2k = n - u off it (k even: non-real pairs).
       Upper half (0,pi): k/2 pair-directions (weight 2) and u/2 circle roots (weight 1),
       in random order, angles spaced proportionally to weight. Mirror for conjugates."""
    k = (n - u) // 2
    assert (n - u) % 2 == 0 and k % 2 == 0 and u % 2 == 0
    items = [2] * (k // 2) + [1] * (u // 2)
    if rng is not None:
        rng.shuffle(items)
    total = sum(items)
    pos = 0.0; psis = []; phis = []
    for w in items:
        a = (pos + w / 2) / total * np.pi
        if jitter and rng is not None:
            a += jitter * (rng.random() - 0.5) * np.pi / total
        (psis if w == 2 else phis).append(a)
        pos += w
    psis = psis + [-a for a in psis]
    phis = phis + [-a for a in phis]
    return psis, phis

if __name__ == '__main__':
    print('B0 = %.6f   Pritsker c = %.6f' % (B0, 0.5 * np.log(1 + np.sqrt(2))))
    rng = np.random.default_rng(1)
    which = sys.argv[1] if len(sys.argv) > 1 else 'all'
    if which in ('all', 'conv'):
        print('\n# convergence check (n=40, u=8, one random equidistributed config)')
        psis, phis = equidistributed(40, 8, np.random.default_rng(5))
        for N in (16, 24, 40):
            v, al, C = nlogtw(psis, phis, 40, np.exp(B0), N)
            print('N=%d  n log t_w at Boyd = %.6f  (arcs total %.3f, %d components)' % (N, v, al, C))
    if which in ('all', 'equi'):
        print('\n# equidistributed random-order configurations: threshold c* = n log R* where t_w = 1')
        print('# n   u   kappa   c*(mean)  c*(min)  c*(max)  over 6 orders   [Boyd needs c* >= 0.4218]')
        for n in (40, 80):
            for u in ([0, 4, 8, 12, 16, 20] if n == 40 else [0, 8, 16, 24, 32, 40]):
                if ((n - u) // 2) % 2: continue
                cs = []
                for rep in range(6 if u else 1):
                    psis, phis = equidistributed(n, u, rng)
                    c, flag = threshold(psis, phis, n)
                    cs.append(c)
                k = (n - u) / 2
                print('%3d %3d  %.3f   %.4f   %.4f   %.4f' % (n, u, k / n, np.mean(cs), min(cs), max(cs)), flush=True)
