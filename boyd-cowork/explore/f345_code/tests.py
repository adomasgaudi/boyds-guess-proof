# Tests of the Schur-remainder tools (float comparisons of rigorous enclosures; AI-written).  Run: python tests.py
import numpy as np, random, time
from fractions import Fraction as Fr
from flint import arb
from schur_rig import F_eval, F_eval_series, F_point, Infeasible
from schur_rig3 import prove_box
from schurf import box_sup
print('T1. explicit polynomials C_n (schur_poly.py) against the Schur recursion on power series, 300 random points')
random.seed(1); worst = 0; cnt = 0
for t in range(300):
    m = random.choice([2, 3, 4, 5]); sig = random.choice([1, -1]); x = arb(random.uniform(0.2, 0.42)); I = [arb(random.uniform(-0.1, 0.1) * n) for n in range(1, m)]
    try: a = F_eval(m, sig, x, I, arb(0), arb(1))[0]; b = F_eval_series(m, sig, x, I, arb(0), arb(1))[0]
    except Infeasible: continue
    worst = max(worst, abs(float((a - b).mid()))); cnt += 1
print('   points', cnt, 'max |difference| %.2e' % worst)
print('T2. tightness at Boyd family x^(3m) + x^(2m) - 1 (k = m roots inside, I_n = O_n = 0 for n < m):')
for m in (1, 2, 3, 4, 5):
    P = np.zeros(3 * m + 1); P[0] = 1; P[m] = 1; P[-1] = -1
    r = np.roots(P); ins = r[abs(r) < 1]; out = r[abs(r) > 1]; x = float(np.sum(np.log(abs(out))))
    Im = float(np.sum(ins ** m - ins ** (-m)).real); Om = float(np.sum(out ** m - out ** (-m)).real)
    Fm = 2 * np.sinh(x) if m == 1 else float(F_point(m, -1, Fr(x).limit_denominator(10**12), [Fr(0)] * (m - 1)).mid())
    print('   m %d: -I_m = %.9f = F_-(x,0) = %.9f = 2 m sinh x;  -O_m = %.6f;  -S_m = %.6f = m' % (m, -Im, Fm, -Om, -(Im + Om)))
print('T3. explicit polynomials (random height-1, degree 4..11, 2 <= k <= 5): I_m in [-F_-, F_+] for m <= k, endpoint for m = k')
rng = np.random.default_rng(1); cnt = 0; viol = 0; tight = 0.0
while cnt < 400:
    d = int(rng.integers(4, 12)); co = rng.integers(-1, 2, d + 1); co[0] = 1; co[-1] = rng.choice([-1, 1])
    r = np.roots(co)
    if np.min(abs(abs(r) - 1)) < 1e-3: continue
    ins = r[abs(r) < 1]; k = len(ins)
    if k < 2 or k > 5: continue
    x = -float(np.sum(np.log(abs(ins)))); cnt += 1
    I = [float(np.sum(ins ** n - ins ** (-n)).real) for n in range(1, k + 1)]
    for m in range(2, k + 1):
        fp = float(F_point(m, 1, Fr(x), [Fr(v) for v in I[:m - 1]]).mid()); fm = float(F_point(m, -1, Fr(x), [Fr(v) for v in I[:m - 1]]).mid())
        if I[m - 1] > fp + 1e-7 or -I[m - 1] > fm + 1e-7: viol += 1
        if m == k: tight = max(tight, min(abs(fp - I[m - 1]), abs(fm + I[m - 1])))
print('   polynomials', cnt, 'violations', viol, ' max distance of I_k from the nearer endpoint %.1e' % tight)
print('T4. prove_box (schur_rig3) against the float supremum: must prove sup + tol, must not prove sup - tol')
for m, x, B in ((2, 0.39, [0.15]), (3, 0.39, [0.15, 0.35]), (4, 0.38, [0.17, 0.38, 0.62]), (4, 0.292, [0.292, 0.606, 0.9]), (5, 0.37, [0.19, 0.42, 0.68, 0.97])):
    for sig in (1, -1):
        fs = box_sup(m, x, B, B, sig, ngrid=7 if m <= 4 else 5)[0] if m > 2 else 4 * np.sinh(x) + (B[0] ** 2 * np.tanh(x / 2) if sig < 0 else 0)
        res = []
        for tol in (0.002 * m, -0.002 * m):
            t = time.time(); st = {}
            ok = prove_box(m, sig, Fr(x) - Fr(1, 1000), Fr(x), [-Fr(b) for b in B], [Fr(b) for b in B], Fr(fs) + Fr(tol), stats=st, maxboxes=60000 if tol > 0 else 3000)
            res.append('%s (%s boxes, %.1fs)' % (ok, st.get('boxes'), time.time() - t))
        print('   m %d sig %+d x %.3f box %s: float sup %.5f = 2 m sinh x %+.5f | sup+%.3f proved: %s | sup-%.3f proved: %s' % (m, sig, x, B, fs, fs - 2 * m * np.sinh(x), 0.002 * m, res[0], 0.002 * m, res[1]), flush=True)
