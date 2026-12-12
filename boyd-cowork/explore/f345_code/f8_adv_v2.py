# Fork 8 (referee) adversarial tests of schur_rig3.prove_box.  Float sampling of the feasible set; any "True" for a
# threshold BELOW a sampled feasible value is a soundness bug.  AI-written.
import numpy as np, time, sys
from fractions import Fraction as Fr
from schurf import I_of_gamma
from schur_rig2 import prove_box as _pb
def prove_box(*a, cap=False, **k): return _pb(*a, **k)
rng = np.random.default_rng(int(sys.argv[1]) if len(sys.argv) > 1 else 8)
def sample(m, x1, x2, lo, hi, sig, sub, cap, N):
    best = -1e9; bestpt = None; nfeas = 0
    for t in range(N):
        x = rng.uniform(x1, x2)
        r = rng.random()
        if r < 0.3: g = rng.choice([-1, 1], m - 1) * (1 - 10 ** rng.uniform(-6, -1, m - 1))     # near the boundary
        elif r < 0.5: g = rng.uniform(-1, 1, m - 1) * rng.choice([1, 0.02], m - 1)
        else: g = rng.uniform(-1, 1, m - 1)
        gs = [np.exp(-x)] + list(g)
        I = I_of_gamma(gs, float(sig))                 # gamma_m = sig maximises sig I_m (slope >= 0)
        if any(not (lo[n] <= I[n] <= hi[n]) for n in range(m - 1)): continue
        if cap and 4 * np.sinh(x) * np.prod([1 - v * v for v in g[:m - 2]]) < 1: continue
        nfeas += 1
        v = sig * I[m - 1] - (2 * m * np.sinh(x) if sub else 0.0)
        if v > best: best = v; bestpt = (x, g)
    return best, nfeas, bestpt
bugs = 0; trials = 0; t0 = time.time()
while time.time() - t0 < float(sys.argv[2]) if len(sys.argv) > 2 else 400:
    m = int(rng.choice([3, 4])); sig = int(rng.choice([1, -1])); sub = bool(rng.random() < 0.5); cap = False
    x2 = rng.uniform(0.26, 0.42); x1 = x2 - rng.choice([0.001, 0.01, 0.05])
    scale = rng.choice([0.1, 0.4, 1.5, 5.0])
    lo = [-abs(rng.normal()) * scale * (n + 1) for n in range(m - 1)]; hi = [abs(rng.normal()) * scale * (n + 1) for n in range(m - 1)]
    if rng.random() < 0.3:                                       # thin or off-centre boxes
        j = int(rng.integers(0, m - 1)); c = rng.uniform(-1, 1) * scale * (j + 1); lo[j] = c - 0.01; hi[j] = c + 0.01
    best, nf, pt = sample(m, x1, x2, lo, hi, sig, sub, cap, 6000 if m < 5 else 12000)
    if nf == 0: continue
    trials += 1
    for delta in (1e-3, 1e-5):
        T = Fr(best - delta).limit_denominator(10**12)
        st = {}
        ok = prove_box(m, sig, Fr(x1).limit_denominator(10**9), Fr(x2).limit_denominator(10**9) + Fr(0),
                       [Fr(v).limit_denominator(10**9) for v in lo], [Fr(v).limit_denominator(10**9) for v in hi], T, sub=sub, maxboxes=4000, stats=st, cap=cap)
        if ok:
            bugs += 1
            print('BUG? m', m, 'sig', sig, 'sub', sub, 'cap', cap, 'x', (x1, x2), 'lo', lo, 'hi', hi, 'sampled sup', best, 'at', pt, 'thresh sup -', delta, flush=True)
    # sanity: threshold above the sampled sup is usually provable
print('trials', trials, 'soundness violations', bugs, '%.0fs' % (time.time() - t0), flush=True)
