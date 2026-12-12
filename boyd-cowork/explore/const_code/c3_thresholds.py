# W7 constants audit, part 3: thresholds defined by equations (mpmath, 40 digits)
from mpmath import mp, mpf, log, exp, sqrt, findroot, sinh, pi, polyroots, findpoly, pslq, mpc, cos, sin, diff, identify
mp.dps = 40
theta = findroot(lambda t: t**3 - t - 1, 1.3); B = theta**1.5; b = log(B); phi = (1 + sqrt(5))/2
pr = lambda name, v: print("%-64s %s" % (name, mp.nstr(v, 32)))

print("=== cow (b): (1-t) log(M^2-1) + t log(1-M^-2) + 2t log(1+M^-(1/t-2)) = 0, G = M^(1/(1-t))")
def cowM(t):
    f = lambda M: (1 - t)*log(M*M - 1) + t*log(1 - M**-2) + 2*t*log(1 + M**(-(1/t - 2)))
    return findroot(f, mpf('1.42'))
for t in (mpf('0.001'), mpf('0.05'), mpf('0.1'), mpf('0.2'), mpf('0.25'), mpf('0.3'), mpf(1)/3):
    M = cowM(t); pr("t=%s  M_min, G_cow" % mp.nstr(t, 5), M); pr("", M**(1/(1 - t)))
tc = findroot(lambda t: cowM(t) - B**(1 - t), mpf('0.142'))
pr("crossing t: cowM(t) = B^(1-t)  (0.1421)", tc); pr("  1/t", 1/tc)
print("  identify:", identify(tc, ['log(2)', 'pi', 'sqrt(2)']), findpoly(tc, 8, maxcoeff=30))
M3 = findroot(lambda M: (M*M - 1)**3*(M + 1)**2 - M**4, mpf('1.36'))
pr("t=1/3: root of (M^2-1)^3 (M+1)^2 = M^4", M3); pr("   G = M^(3/2)  (1.5864)", M3**1.5)
pr("t->0 limit sqrt2", sqrt(2))

print("=== crystalline R4 range: exists s with log((M -+ q')/(1 - M q')) <= (1/4) log(1+4q^2+q^4), M=B^(1-t), q'=e^(-s(1-t)), q=e^(-st)")
def crys(sign):
    def F(s, t):
        M = B**(1 - t); qp = exp(-s*(1 - t)); q = exp(-s*t)
        return log((M + sign*qp)/(1 - M*qp)) - log(1 + 4*q*q + q**4)/4
    sol = findroot(lambda s, t: (F(s, t), diff(lambda ss: F(ss, t), s)), (mpf('5.5'), mpf('0.009')))
    return sol[0], sol[1]
for sign, lab in ((-1, "correct sup (M-q')/(1-Mq')"), (+1, "W3's formula (M+q')/(1-Mq')")):
    s0, t0 = crys(sign); pr(lab + ": t*", t0); pr("   s*", s0); pr("   1/t*", 1/t0)

print("=== Proposition 4: u*(r) root of (1+u^r)(1-u^2) = u")
def ustar(r): return findroot(lambda u: (1 + u**r)*(1 - u*u) - u, mpf('0.7'))
for r in (mpf('0.01'), mpf('0.5'), 1, mpf('1.5'), 2, 3, 5, 10):
    v = 1/ustar(mpf(r)); extra = ""
    if r in (1, 2, 3, 5, 10):
        N = int(r); co = [0]*(N + 3); co[0] = 1; co[1] -= 1; co[2] -= 1; co[N] += 1; co[N + 2] -= 1
        # x^(N+2) - x^(N+1) - x^N + x^2 - 1
        val = sum(c*v**(N + 2 - i) for i, c in enumerate(co)); extra = "  x^n(x^2-x-1)+x^2-1 with n=%d: residual %s" % (N, mp.nstr(val, 3))
    pr("1/u*(%s)" % r, v); print("   ", extra) if extra else None
pr("1/u*(0) = (1+sqrt17)/4", (1 + sqrt(17))/4); pr("1/u*(inf) = phi", phi)
gap = lambda r: log(1/ustar(r))*(r + 2)/(r + 1) - b
r0 = findroot(gap, mpf('1.55')); pr("window end: (1/u*(r))^((r+2)/(r+1)) = B  (1.5485)", r0)
print("   identify r0:", findpoly(r0, 6, maxcoeff=30))
rm = findroot(lambda r: diff(gap, r), mpf('1.25')); pr("worst miss at r =", rm); pr("   miss in log G (0.00171)", -gap(rm)); pr("   miss in log M (0.00119)", -gap(rm)*(rm + 1)/(rm + 2))
pr("gap at r=1 (must be 0: Boyd)", gap(mpf(1)))
print("   small cases via P4+(3.1):", [mp.nstr(exp(gap(mpf(N)/k) + b), 6) for N, k in ((3, 1), (5, 1), (7, 1), (9, 1), (1, 3))])

print("=== t below which needed M = B^(1-t) exceeds the Pisot quintic's M (0.130)")
M5 = max(r.real for r in polyroots([1, -1, -1, 1, 0, -1], maxsteps=500, extraprec=300) if abs(r.imag) < mpf(10)**-30)
pr("M5 (x^5-x^4-x^3+x^2-1)", M5); pr("1 - (2/3) log M5/log theta", 1 - mpf(2)/3*log(M5)/log(theta))
pr("no measure in (theta, 1.3497): 1-(2/3)log(1.3497..)/log theta (0.2890)", 1 - mpf(2)/3*log(mpf('1.3497161046696958653'))/log(theta))

print("=== Theorem 3 case (ii): mu(rho) = max_{|v|=rho} |(v^2-1)/(v^2-v-1)|")
def mu(rho):
    g = lambda a: abs((rho*rho*exp(2j*a) - 1)/(rho*rho*exp(2j*a) - rho*exp(1j*a) - 1))**2
    best = max((g(mpf(i)*pi/2000), i) for i in range(2001))
    a0 = best[1]*pi/2000
    if 0 < best[1] < 2000: a0 = findroot(lambda a: diff(g, a), a0)
    return sqrt(g(a0)), a0
mus = {}
for rho in (mpf(1), mpf('0.9'), mpf('0.85'), mpf('0.8')):
    m, a0 = mu(rho); mus[rho] = m; pr("mu(%s), argmax angle/pi = %s" % (rho, mp.nstr(a0/pi, 8)), m)
    if rho != 1: print("    minimal polynomial of mu^2 (deg<=8, coeff<=2000):", findpoly(m*m, 8, maxcoeff=2000, tol=mpf(10)**-30))
def rhs(N, k, rho, m):
    v = rho**N*m**k
    return log(phi) + log(1 - v)/k if v < 1 else mpf('-inf')
print("thresholds at rho = 0.9 (first N from which rhs >= b):")
for k in (1, 3, 5, 7):
    N = 1
    while rhs(N, k, mpf('0.9'), mus[mpf('0.9')]) < b: N += 1
    print("   k=%d: N >= %d   (rhs there %s, one below %s)" % (k, N, mp.nstr(rhs(N, k, mpf('0.9'), mus[mpf('0.9')]), 8), mp.nstr(rhs(N - 1, k, mpf('0.9'), mus[mpf('0.9')]), 8)))
print("same thresholds with rho optimised over a grid 0.62..1 (the natural, rho-free version):")
grid = [mpf(i)/100 for i in range(62, 101)]
mug = {r: mu(r)[0] for r in grid}
for k in (1, 3, 5, 7):
    N = 1
    while max(rhs(N, k, r, mug[r]) for r in grid) < b: N += 1
    rb = max(grid, key=lambda r: rhs(N, k, r, mug[r]))
    print("   k=%d: N >= %d (best rho %s)" % (k, N, rb))

print("=== Voutier count bound  d/(2 log B) (loglog d/log d)^3: first d with value >= 2, >= 4")
f = lambda d: d/(2*b)*(log(log(mpf(d)))/log(mpf(d)))**3
first = {}
for d in range(3, 200):
    for T in (2, 4):
        if T not in first and f(d) >= T: first[T] = d
print("  ", first, " values at 37,38,39:", [mp.nstr(f(d), 6) for d in (37, 38, 39)])

print("=== is G(Q) = house(x^5-x^3-x^2+x+1)^5 multiplicatively related to M5, theta, phi, 2 ?")
r = polyroots([1, 0, -1, -1, 1, 1], maxsteps=500, extraprec=300); G5 = max(abs(z) for z in r)**5
pr("G5", G5)
print("   pslq(log G5, log M5, log theta, log phi, log 2) with |coeff|<=200:", pslq([log(G5), log(M5), log(theta), log(phi), log(2)], maxcoeff=200, maxsteps=20000))
print("   pslq(log G5, log M5) :", pslq([log(G5), log(M5)], maxcoeff=1000, maxsteps=20000))
xi = findroot(lambda z: z**10 + z**9 - z**8 - 3*z**7 - 2*z**6 + z**5 + 3*z**4 - z**2 + z + 1, G5**(mpf(2)/5)); pr("xi^(5/2), xi root of deg-10 poly", xi**2.5)

print("=== hedgehog ceilings (RECIP R5): reduced spike X = exp(c*nu/p*2) ; try algebraic identification (11 digits only)")
mp.dps = 15
data = [(1.0, 2, 0.4456807190124849), (0.8, 3, 0.48836824671887985), (2/3, 4, 0.5288366748888051), (0.5, 6, 0.6105046085971112), (0.4, 8, 0.6863570815885662), (1/3, 10, 0.7569123818945191)]
for s, p, c in data:
    nu = 2 - s; X = exp(mpf(2*c*nu/p))
    print("   s=%.4f p=%d c=%.10f  X=short reduced spike=%s  X^2+X=%s  findpoly(X):" % (s, p, c, mp.nstr(X, 12), mp.nstr(X*X + X, 12)), findpoly(X, 6, maxcoeff=8, tol=1e-9), " findpoly(X^2+X):", findpoly(X*X + X, 4, maxcoeff=12, tol=1e-9))
