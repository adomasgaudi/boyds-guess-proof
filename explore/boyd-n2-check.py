r"""BOYD-N2 sanity check [Computed]: on actual units, the case-split bound exp(logS_case) dominates
sum g_m^2 r^{2m} (g = P/P*, exact integer series), with c = n log house and the case m read off the actual roots.
Also checks the damped-Poisson comparison P(z,phi) <= (1+eps)^2 P(z/rho, phi) on random points."""
import importlib.util, math, cmath, random
from fractions import Fraction as Fr
import flint
spec = importlib.util.spec_from_file_location("n2", "boyd-n2-bound.py")
n2 = importlib.util.module_from_spec(spec); spec.loader.exec_module(n2)
spec2 = importlib.util.spec_from_file_location("chk", "boyd-f-eff-check.py")
chk = importlib.util.module_from_spec(spec2); spec2.loader.exec_module(chk)

random.seed(2)
worst = 0
for _ in range(20000):
    r = random.uniform(0.5, 0.999); n = random.randint(20, 5000); c = random.uniform(0.01, 0.43)
    d = random.uniform(0, c / n); rho = math.exp(d)
    phi = random.uniform(-math.pi, math.pi); t = random.uniform(-math.pi, math.pi)
    z = r * cmath.exp(1j * t); u = cmath.exp(1j * phi)
    P = lambda w: (1 - abs(w) ** 2) / abs(u - w) ** 2
    eps = r * (1 - math.exp(-c / n)) / (1 - r)
    worst = max(worst, P(z) / ((1 + eps) ** 2 * P(z / rho)))
print(f"damped Poisson: max P(z)/((1+eps)^2 P(z/rho)) = {worst:.6f} over 20000 samples (<= 1 expected)")

fails = 0
for name, Q in [("1-z^2-z^4", [1, 0, -1, 0, -1]), ("1-z^6-z^8", [1, 0, 0, 0, 0, 0, -1, 0, -1]), ("1+z+z^4", [1, 1, 0, 0, 1]), ("1-z^3-z^6", [1, 0, 0, -1, 0, 0, -1]), ("1-z-z^5", [1, -1, 0, 0, 0, -1])]:
    for n in (40, 80, 160):
        co = Q + [0] * (n + 1 - len(Q)); co[n] += 1
        for f in chk.nonrecip_factors(co):
            if f[-1] == -1: f = [-x for x in f]
            if abs(f[0]) != 1 or f[-1] != 1: continue
            deg = len(f) - 1
            rts = [complex(float(z.real.mid()), float(z.imag.mid())) for z, m in flint.fmpz_poly(f).complex_roots() for _ in range(m)]
            ins = sorted(abs(z) for z in rts if abs(z) < 1); j = len(ins)
            if j not in (2, 3): continue
            house = max(abs(z) for z in rts); c = deg * math.log(house)
            t = Fr(23, 25) if j == 2 else Fr(197, 200)
            m = sum(1 for x in ins if x >= float(t))
            rho_m = n2.rho_case(j, m, t)
            assert ins[0] <= float(rho_m) + 1e-12
            for r in (Fr(9, 10), Fr(95, 100), Fr(979, 1000)):
                R = math.exp(c / deg)
                if float(r) * R >= 1 or float(rho_m) * R >= 1 or (j - m - 1 > 0 and float(t) * R >= 1): continue
                M = int(60 / -math.log(float(r) * R)) + 10
                g = chk.series_ratio(f, f[::-1], M)
                S = sum(math.exp(2 * math.log(abs(x)) + 2 * k * math.log(float(r))) for k, x in enumerate(g) if x)
                v = n2.logS_case(deg, r, j, m, rho_m, t, n2.arb(repr(c)))
                ok = math.log(S) <= float(v[0].mid())
                fails += not ok
                print(f"  {name} n={deg} j={j} case m={m} c={c:.3f} r={float(r)}: log S = {math.log(S):.4f} <= {float(v[0].mid()):.4f} {'OK' if ok else 'FAIL'}")
print("FAILS:", fails)
