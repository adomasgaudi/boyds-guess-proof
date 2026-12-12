# W9 test 1: key lemma cap(S1 n S2) <= cap(S1) cap(S2) for closed S1 u S2 = unit circle.
# Symmetric sets: S = J^{-1}(L), L in [-1,1], cap(S)^2 = 2 cap(L).  So test 2cap(L1 n L2) <= 2cap(L1) 2cap(L2), L1 u L2 = [-1,1].
# Also the product bound cap(S) <= prod cos(gap/4): gaps of L in [-1,1] -> circle gaps (interior gap (a,b): two circle gaps of
# angle arccos(a)-arccos(b) each; gap touching +-1: one circle gap of twice the angle).
import sys, numpy as np
sys.path.insert(0, '../refrecip_code')
from capint import cap
rng = np.random.default_rng(1)
worst = 0; worstp = 0; n = 0
for trial in range(400):
    k = rng.integers(2, 7)
    pts = np.sort(rng.uniform(-1, 1, 2*k))
    if np.min(np.diff(pts)) < 0.02: continue
    gaps = [(pts[2*i], pts[2*i+1]) for i in range(k)]          # open gaps of L = L1 n L2
    # split the gaps into two groups
    grp = rng.integers(0, 2, k)
    if grp.min() == grp.max(): grp[0] = 1 - grp[0]
    def setminus(gs):
        e = [-1.0] + [v for g in gs for v in g] + [1.0]
        return [(e[2*i], e[2*i+1]) for i in range(len(gs)+1)]
    L = setminus(gaps); L1 = setminus([g for g, q in zip(gaps, grp) if q == 0]); L2 = setminus([g for g, q in zip(gaps, grp) if q == 1])
    c, c1, c2 = 2*cap(L), 2*cap(L1), 2*cap(L2)
    r = c/(c1*c2); worst = max(worst, r)
    prod = 1.0
    for a, b in gaps:
        g = np.arccos(a) - np.arccos(b); prod *= np.cos(g/4)**2
    rp = np.sqrt(c)/prod; worstp = max(worstp, rp); n += 1
print("tests", n, " max 2cap(L1nL2)/(2cap(L1) 2cap(L2)) =", worst, " max cap(S)/prod cos(gap/4) =", worstp, "(both must be <= 1)")
