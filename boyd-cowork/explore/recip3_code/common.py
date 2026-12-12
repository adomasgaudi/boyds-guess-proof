"""recip3 common helpers (AI-only, unrefereed). Loads LOCAL's t_w solver explore/boyd-recip-tw.py
(read-only) and builds Pritsker cut systems with EITHER of the two arc matchings.
Constants: TH0 = real root of x^3 = x + 1; B0 = (3/2) log TH0 (Boyd's constant)."""
import os, importlib.util, numpy as np
os.environ.setdefault("OPENBLAS_NUM_THREADS", "1")
ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..', '..', '..'))
spec = importlib.util.spec_from_file_location('tw', os.path.join(ROOT, 'explore', 'boyd-recip-tw.py'))
tw = importlib.util.module_from_spec(spec); spec.loader.exec_module(tw)
TH0 = float(np.real([r for r in np.roots([1, 0, -1, -1]) if abs(r.imag) < 1e-12][0]))
B0 = 1.5 * np.log(TH0)
TWO_PI = 2 * np.pi

def build_E(psis, phis, R, system):
    """system = 'short' (LOCAL's choice: matching of smaller total angle) or 'long' (the complement).
    Returns comps, total arc angle."""
    comps = []; slits = {}
    for p in psis:
        for e in (2, 4):
            ang = round(float(np.mod(e * p, TWO_PI)), 12)
            slits[ang] = max(slits.get(ang, 0), e)
    for ang, e in slits.items():
        comps.append(('slit', ang, R ** (-e), R ** e))
    pts = sorted(float(np.mod(m * f, TWO_PI)) for f in phis for m in (2, 4))
    clean = []
    for x in pts:
        if clean and abs(clean[-1] - x) < 1e-12: clean.pop()
        else: clean.append(x)
    pts = clean; m = len(pts); tot = 0.0
    if m:
        gaps = [(pts[(i + 1) % m] - pts[i]) % TWO_PI for i in range(m)]
        t0, t1 = sum(gaps[0::2]), sum(gaps[1::2])
        short = 0 if t0 <= t1 else 1
        start = short if system == 'short' else 1 - short
        for i in range(start, m, 2):
            comps.append(('arc', pts[i] + gaps[i] / 2, gaps[i] / 2)); tot += gaps[i]
    return comps, tot

def nlogtw(psis, phis, n, c, system, N=32):
    """n log t_w(E) at n log R = c. Positive = Pritsker-type criterion FAILS for this system."""
    R = np.exp(c / n)
    comps, tot = build_E(psis, phis, R, system)
    return n * tw.logtw(comps, N), tot
