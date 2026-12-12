# Referee test 10: Voutier's Corollary 2 (log M > 2/(log 3d)^3, d>=2) and the remark "1/4 -> 0.56 for 22<=d<=190" in R1'.
from mpmath import mp, mpf, log, findroot
mp.dps = 30
theta = findroot(lambda x: x**3-x-1, 1.3); logB = 1.5*log(theta)
f1 = lambda d: 2*d*(mpf(1)/4)*(log(log(d))/log(d))**3/logB          # Theorem
f2 = lambda d: 2*d*2/(log(3*d))**3/logB                              # Corollary 2: = 8d/(3 log(theta) log(3d)^3)
vals = [(f2(d), d) for d in range(2, 5001)]
print("min over 2<=d<=5000 of f2(d) = 8d/(3 log theta (log 3d)^3):", min(vals))
for T in (2, 4, 6, 8):
    d1 = next(d for d in range(3, 100000) if f1(d) >= T); d2 = next(d for d in range(2, 100000) if all(f2(e) >= T for e in range(d, d+400)))
    print("off-circle roots <= %d covered: Theorem from d>=%d ; Corollary 2 from d>=%d" % (T, d1, d2))
cross = next(d for d in range(30, 10**5) if f1(d) > f2(d)); print("Theorem beats Corollary 2 from d =", cross)
for d in (42, 60, 100, 200, 1000): print(d, "f1 =", float(f1(d)), " f2 =", float(f2(d)), " with 0.56 (22<=d<=190):", float(f1(d)*0.56*4) if 22 <= d <= 190 else None)
