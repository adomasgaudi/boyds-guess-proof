# W7 constants audit, part 4: (a) "tight at Boyd?" checks by plugging in x^(3m)+x^(2m)-1;
# (b) test of the Mahler-measure trade-off  M >= B^(1-t), t = k/d,  on all height-1 units of degree <= 11.
import numpy as np, sympy as sp, itertools, time
from mpmath import mp, mpf, log, sqrt, sinh, findroot, polyroots
mp.dps = 30
theta = findroot(lambda t: t**3 - t - 1, 1.3); B = theta**1.5; b = log(B); phi = (1 + sqrt(5))/2
print("=== (a) tightness at Boyd's family")
for m in (1, 2, 3):
    co = [0]*(3*m + 1); co[0] = 1; co[m] = 1; co[-1] = -1
    r = polyroots(co, maxsteps=1000, extraprec=300)
    lam = [log(abs(z)) for z in r]
    R3 = sum(2*sinh(m*abs(l)) for l in lam)/m
    Sm = sum(z**m - z**(-m) for z in r)
    Om = sum(z**m - z**(-m) for z in r if abs(z) > 1); Im = sum(z**m - z**(-m) for z in r if abs(z) < 1)
    szego = sum(1 - (abs(z)/max(abs(w) for w in r))**2 for z in r)
    print(" m=%d: R3 sum 2sinh(j|lam|)/j = %s (tight iff 1) ; |S_m|/m = %s ; |I_m|/m = %s (theta^-2 = %s) ; |O_m|/m = %s (theta^-3 = %s)"
          % (m, mp.nstr(R3, 12), mp.nstr(abs(Sm)/m, 12), mp.nstr(abs(Im)/m, 12), mp.nstr(theta**-2, 12), mp.nstr(abs(Om)/m, 12), mp.nstr(theta**-3, 12)))
    print("       Szego-floor sum(1-|beta|^2) = %s vs 1 - 1/B^2 = theta^-2 = %s" % (mp.nstr(szego, 12), mp.nstr(1 - B**-2, 12)))
print(" R3 closed form: theta^-2 + 2(theta^.5 - theta^-.5) =", mp.nstr(theta**-2 + 2*(sqrt(theta) - 1/sqrt(theta)), 15))
print(" (3.2) at N=k=1, rho=1: log phi + log(1-2/sqrt5) =", mp.nstr(log(phi) + log(1 - 2/sqrt(5)), 10), " needed log theta =", mp.nstr(log(theta), 10))
print(" P5 at Boyd (m_0=1, pure L): phi(1-2/sqrt5) =", mp.nstr(phi*(1 - 2/sqrt(5)), 10), "<= M = theta <= phi(1+2/sqrt5) =", mp.nstr(phi*(1 + 2/sqrt(5)), 10))
print(" P4 at Boyd: M - 1/M = 1/(1+M^-1) ?", mp.nstr(theta - 1/theta, 15), mp.nstr(1/(1 + 1/theta), 15))
print(" R4 at Boyd cubic, rho -> 1/H: quarter-log(1+4y+y^2), y = rho^2 = 1/theta:", mp.nstr(log(1 + 4/theta + theta**-2)/4, 10), " vs log B", mp.nstr(b, 10))

print("=== (b) trade-off test: all monic height-1 P, P(0)=+-1, degree 3..11, no root within 1e-7 of the circle, non-reciprocal")
lB = float(b); t0 = time.time()
best = {}          # (d,k) -> list of (ratio, M, G, coeffs)
viol = []
for d in range(3, 12):
    mids = np.array(list(itertools.product((-1, 0, 1), repeat=d - 1)), dtype=float)
    for eps in (1.0, -1.0):
        co = np.hstack([np.ones((len(mids), 1)), mids, np.full((len(mids), 1), eps)])
        # x -> -x symmetry not removed (cheap enough)
        comp = np.zeros((len(co), d, d)); comp[:, 0, :] = -co[:, 1:]
        idx = np.arange(d - 1); comp[:, idx + 1, idx] = 1.0
        ev = np.abs(np.linalg.eigvals(comp))
        k = (ev < 1 - 1e-7).sum(1); on = (np.abs(ev - 1) <= 1e-7).sum(1)
        logM = np.where(ev > 1, np.log(ev), 0).sum(1); H = ev.max(1)
        recip = (np.abs(co - eps*co[:, ::-1]).sum(1) == 0)
        ok = (on == 0) & (~recip) & (k >= 1) & (k < d/2.0)
        need = lB*(1 - k/d)
        ratio = logM/need
        for i in np.where(ok)[0]:
            key = (d, int(k[i]))
            best.setdefault(key, []).append((float(ratio[i]), float(np.exp(logM[i])), float(H[i]**d), tuple(int(c) for c in co[i])))
    for key in list(best):
        if key[0] == d:
            best[key] = sorted(best[key])[:40]
x = sp.symbols('x')
print(" (d,k): smallest log M / ((1-k/d) log B) over IRREDUCIBLE P   [ratio < 1 would refute the trade-off form; Boyd's edge has ratio 1]")
rows = []
for key in sorted(best):
    for ratio, M, G, co in best[key]:
        P = sp.Poly(list(co), x)
        if P.is_irreducible:
            rows.append((key, ratio, M, G, co)); break
for key, ratio, M, G, co in rows:
    d, k = key; tag = "wedge" if 2 <= k < d/3 else ("edge" if 3*k == d else ("k=1" if k == 1 else "k>d/3"))
    print("  d=%2d k=%d t=%.3f %-6s ratio=%.5f  M=%.6f  G=%.6f  %s" % (d, k, k/d, tag, ratio, M, G, sp.Poly(list(co), x).as_expr()))
print(" min ratio in the open wedge (2<=k<d/3):", min((r[1], r[0]) for r in rows if 2 <= r[0][1] < r[0][0]/3))
print(" min ratio for k=1, d>=4:", min((r[1], r[0]) for r in rows if r[0][1] == 1 and r[0][0] >= 4))
print(" min ratio for d/3<k<d/2:", min((r[1], r[0]) for r in rows if r[0][1] > r[0][0]/3))
print(" time %.1f s" % (time.time() - t0))
