"""Task 2 (AI-only, numerical): tests of
 Lemma S   cap(K1 u K2) * cap(K1 n K2) <= cap(K1) * cap(K2)  on arc unions of the unit circle
           (RECIP2's key lemma is the case K1 u K2 = circle, cap(circle) = 1),
 Claim U   cap(S) <= cos(pi*A/2)^(1/J) for S = circle minus J open gaps of total measure A (fraction of 2 pi).
Exact inputs: one arc of angle a has capacity sin(a/4); n equal equally spaced arcs of angle b: sin(n b/4)^(1/n).
General unions: Cowork's cap_arcs (recip2_code/comb.py), validated below against the exact cases."""
import sys, os, numpy as np
sys.path.insert(0, os.path.join(os.path.dirname(__file__), '..', 'recip2_code'))
from comb import cap_arcs, merge
TP = 2*np.pi
rng = np.random.default_rng(3)
# validation
e = 0
for a in (0.3, 2.0, 5.5): e = max(e, abs(cap_arcs([(0, a)], 40) - np.sin(a/4)))
for n, b in ((2, 2.5), (3, 1.0), (5, 0.9)): e = max(e, abs(cap_arcs([(TP*k/n, TP*k/n + b) for k in range(n)], 40) - np.sin(n*b/4)**(1/n)))
print('solver validation: max error vs exact formulas %.2e' % e)
# --- exact single-arc family: K1, K2 arcs covering the circle, intersection = two arcs symmetric => use z->z^2 when equal
#     K1 = circle minus gap g at angle 0, K2 = circle minus gap g at angle pi: K1 n K2 exact = sqrt(cos(g/2)); product = cos(g/4)^2
w = max(np.sqrt(np.cos(g/2)) / np.cos(g/4)**2 for g in np.linspace(0.01, 3.1, 300))
print('exact family (two opposite equal gaps): max cap(K1nK2)/(cap K1 cap K2) = %.6f (<= 1 required)' % w)
def capU(arcs):
    m = merge(arcs)
    return 1.0 if m is None else cap_arcs(m, 32)
def inter(A, B):
    out = []
    for a, b in A:
        for c, d in B:
            for sh in (-TP, 0, TP):
                lo, hi = max(a, c+sh), min(b, d+sh)
                if hi - lo > 1e-9: out.append((lo, hi))
    return out
def randset():
    k = rng.integers(1, 4); p = np.sort(rng.uniform(0, TP, 2*k))
    if np.min(np.diff(p)) < 0.05 or p[0] + TP - p[-1] < 0.05: return None
    return [(p[2*i], p[2*i+1]) for i in range(k)] if rng.random() < .5 else [(p[2*i+1], p[2*i+2]) for i in range(k-1)] + [(p[-1], p[0]+TP)]
worst = 0; cnt = 0; worstT = 0; cntT = 0
while cnt < 600:
    A, B = randset(), randset()
    if A is None or B is None: continue
    I = inter(A, B)
    if not I: continue
    pts = sorted([x % TP for ab in I for x in ab]);
    if len(pts) > 1 and min(np.diff(pts)) < 0.03: continue
    cu = capU(A + B); ci = capU(I); r = cu*ci/(capU(A)*capU(B)); worst = max(worst, r); cnt += 1
    if merge(A + B) is None: worstT = max(worstT, r); cntT += 1
print('Lemma S on %d random pairs of arc unions: max ratio %.6f ; of which %d cover the circle (RECIP2 case): max %.6f' % (cnt, worst, cntT, worstT))
# RECIP2 case forced: complementary gap families
worst = 0
for t in range(400):
    k = rng.integers(2, 6); p = np.sort(rng.uniform(0, TP, 2*k))
    if np.min(np.diff(p)) < 0.04 or p[0] + TP - p[-1] < 0.04: continue
    gaps = [(p[2*i], p[2*i+1]) for i in range(k)]; grp = rng.integers(0, 2, k)
    if grp.min() == grp.max(): grp[0] ^= 1
    comp = lambda gs: [(gs[i][1], gs[(i+1) % len(gs)][0] + (TP if i == len(gs)-1 else 0)) for i in range(len(gs))]
    S = comp(gaps); S1 = comp([g for g, q in zip(gaps, grp) if q == 0]); S2 = comp([g for g, q in zip(gaps, grp) if q == 1])
    worst = max(worst, capU(S)/(capU(S1)*capU(S2)))
print('RECIP2 lemma on random complementary gap families: max cap(S1nS2)/(cap S1 cap S2) = %.6f' % worst)
# --- Claim U
worst = 0; arg = None
for t in range(3000):
    J = rng.integers(1, 7); p = np.sort(rng.uniform(0, TP, 2*J))
    if np.min(np.diff(p)) < 0.03 or p[0] + TP - p[-1] < 0.03: continue
    gaps = [(p[2*i], p[2*i+1]) for i in range(J)]; A = sum(b-a for a, b in gaps)/TP
    S = [(gaps[i][1], gaps[(i+1) % J][0] + (TP if i == J-1 else 0)) for i in range(J)]
    r = cap_arcs(S, 24)/np.cos(np.pi*A/2)**(1/J)
    if r > worst: worst, arg = r, (J, A, p.tolist())
print('Claim U on random gap families: max cap(S)/cos(pi A/2)^(1/J) = %.6f at' % worst, arg)
