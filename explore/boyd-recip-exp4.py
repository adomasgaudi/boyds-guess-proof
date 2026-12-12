"""
boyd-recip-exp4.py -- two criteria on the same configuration, at the Boyd radius R^n = theta0^{3/2}:
  A = n log t_w(E)   (extended Pritsker / Robinson; A < 0 rules the configuration out)
  B = n log cap(K)   (Dimitrov / Polya hedgehog;   B < 0 rules the configuration out)
A configuration survives both only if A >= 0 and B >= 0.
Mode 'check': evaluate the worst configurations found by exp2 (from its logs).
Mode 'search' n u seed: adversarial local search for max min(A, B).
B uses Richardson extrapolation of the panel method (M = 24, 48), A uses N = 24 (checked at 40).
[Computed, numerical; local search, not a proof]
"""
import os; os.environ.setdefault("OPENBLAS_NUM_THREADS", "1")
import numpy as np, sys, re, glob, time
D = os.path.dirname(os.path.abspath(__file__))
g = {'__file__': os.path.join(D, 'boyd-recip-exp1.py'), '__name__': 'lib'}
exec(open(os.path.join(D, 'boyd-recip-exp1.py')).read(), g)
h = {'__file__': os.path.join(D, 'boyd-recip-hedge.py'), '__name__': 'lib'}
exec(open(os.path.join(D, 'boyd-recip-hedge.py')).read(), h)
B0 = g['B0']

OBJ = os.environ.get('OBJ', 'min')   # 'min' = min(A, B); 'B' = Dimitrov criterion alone

def AB(psis, phis, n, N=24, rich=True):
    T = np.exp(B0); R = T ** (1.0 / n)
    A = g['nlogtw'](psis, phis, n, T, N)[0] if (OBJ == 'min' or rich) else -1e9
    segs = h['hedgehog_cfg'](psis, phis, R)
    if rich:
        b1 = n * np.log(h['capacity'](segs, 24)); b2 = n * np.log(h['capacity'](segs, 48))
        B = (4 * b2 - b1) / 3
    else:
        B = n * np.log(h['capacity'](segs, 24))
    return A, B

def parse(fn):
    s = open(fn).read()
    m = re.search(r'n=(\d+) u=(\d+).*nreal=(\d+)', s)
    n, u, nreal = map(int, m.groups())
    ps = eval(re.search(r'psi/pi = (\[.*\])', s).group(1)); ph = eval(re.search(r'phi/pi = (\[.*\])', s).group(1))
    psis = [x * np.pi for x in ps] + [-x * np.pi for x in ps] + [0.0 if j % 2 == 0 else np.pi for j in range(nreal)]
    phis = [x * np.pi for x in ph] + [-x * np.pi for x in ph]
    return n, u, psis, phis

if __name__ == '__main__':
    mode = sys.argv[1]
    if mode == 'check':
        for fn in sorted(glob.glob(os.path.join(D, 'boyd-recip-out', 'exp2-*.log'))):
            n, u, psis, phis = parse(fn)
            A, B = AB(psis, phis, n)
            A40 = g['nlogtw'](psis, phis, n, np.exp(B0), 40)[0]
            print('%-28s n=%d u=%d  A=%.4f (N=40: %.4f)  B=%.4f' % (os.path.basename(fn), n, u, A, A40, B))
        # equally spaced, no circle roots: Pritsker's own case
        for n in (20, 40):
            k = n // 2
            psis = list((np.arange(k) + 0.5) / k * 2 * np.pi)
            print('equally spaced u=0 n=%d: A=%.4f B=%.4f' % ((n,) + AB(psis, [], n)))
    elif mode == 'search':
        n, u, seed = int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4])
        budget = float(os.environ.get('BUDGET', '400'))
        t0 = time.time()
        rng = np.random.default_rng(seed)
        k = (n - u) // 2; kc = k // 2; nreal = k - 2 * kc
        full = lambda a, b: (list(a) + [-x for x in a] + [0.0 if j % 2 == 0 else np.pi for j in range(nreal)], list(b) + [-x for x in b])
        best = None
        while time.time() - t0 < budget:
            a = np.sort(rng.random(kc) * np.pi); b = np.sort(rng.random(u // 2) * np.pi)
            A, B = AB(*full(a, b), n, 16, rich=False); cur = min(A, B) if OBJ == 'min' else B; step = 0.3
            for s in range(150):
                if time.time() - t0 > budget: break
                a2, b2 = a.copy(), b.copy()
                if len(b2) and rng.random() < 0.5:
                    i = rng.integers(len(b2)); b2[i] = np.clip(b2[i] + step * rng.normal(), 1e-3, np.pi - 1e-3)
                else:
                    i = rng.integers(len(a2)); a2[i] = np.clip(a2[i] + step * rng.normal(), 1e-3, np.pi - 1e-3)
                A2, B2 = AB(*full(a2, b2), n, 16, rich=False)
                v2 = min(A2, B2) if OBJ == 'min' else B2
                if v2 > cur: a, b, cur, A, B = a2, b2, v2, A2, B2
                if s % 40 == 39: step *= 0.6
            Ar, Br = AB(*full(a, b), n, 32, rich=True)
            print('restart: crude obj=%.4f  refined A=%.4f B=%.4f  min=%.4f' % (cur, Ar, Br, min(Ar, Br)), flush=True)
            ob = min(Ar, Br) if OBJ == 'min' else Br
            if best is None or ob > best[0]:
                best = (ob, Ar, Br, a, b)
        print('BEST obj('+OBJ+')=%.4f A=%.4f B=%.4f' % best[:3])
        print('psi/pi =', np.round(best[3] / np.pi, 4).tolist())
        print('phi/pi =', np.round(best[4] / np.pi, 4).tolist())
