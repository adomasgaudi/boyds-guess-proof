# W7 part 6: remaining identifications
from mpmath import mp, mpf, log, exp, sqrt, findroot, pi, zeta, polyroots
mp.dps = 40
theta = findroot(lambda t: t**3 - t - 1, 1.3); B = theta**1.5; phi = (1 + sqrt(5))/2
pr = lambda name, v: print("%-66s %s" % (name, mp.nstr(v, 32)))
# cow (b) in the variable delta = M - 1/M, r = 1/t - 2:  delta^((r+2)/2) = M^(-r/2)/(1+M^-r)
cow = lambda r: findroot(lambda M: (M - 1/M)**((r + 2)/2) - M**(-r/2)/(1 + M**-r), mpf('1.35'))
pr("cow(b) r=0 (t=1/2): M", cow(mpf(0))); pr("   (1+sqrt17)/4", (1 + sqrt(17))/4)
s6 = max(z.real for z in polyroots([1, 0, -1, -1, -1, 0, 1], maxsteps=500, extraprec=300) if abs(z.imag) < mpf(10)**-30)
pr("cow(b) r=2 (t=1/4): M", cow(mpf(2))); pr("   Salem number of x^6-x^4-x^3-x^2+1", s6)
pr("cow(b) r=1 (t=1/3): M", cow(mpf(1)))
pr("P4 curve r=2: Pisot x^4-x^3-1", findroot(lambda M: (M - 1/M) - 1/(1 + M**-2), 1.38))
# Stankov family: rho^(d+2) = rho^2 + 1, G = rho^d = 1 + rho^-2
for d in (17, 23, 29, 41):
    rho = findroot(lambda z: z**(d + 2) - z*z - 1, 1 + log(2)/d); pr("Stankov d=%d: rho^d" % d, rho**d); pr("    1 + rho^-2", 1 + rho**-2)
L2 = (zeta(2, mpf(1)/3) - zeta(2, mpf(2)/3))/9
pr("M(1+x+y) = exp(3 sqrt3 L(chi_-3,2)/(4 pi)) (limit of M in the family)", exp(3*sqrt(3)*L2/(4*pi)))
# artifacts
pr("theta^2 = B^(4/3) (the spurious 1.75488)", theta**2); pr("B^(13/9) (spurious 1.8391)", B**(mpf(13)/9))
pr("B^theta (vs deck's 1.7484)", B**theta)
pr("1 - 1/2.1^2 (Szego floor at search bound 2.1)", 1 - 1/mpf('2.1')**2); pr("1 - 1/1.5248^2", 1 - 1/mpf('1.5248')**2)
pr("B - 1/B = 2 sinh(log B) (Schur term at the corner x = log B)", B - 1/B); pr("1 - (B - 1/B) (budget left for outside terms)", 1 - (B - 1/B))
pr("theta^(9/8) = B^(3/4) vs Pisot 1.3803 (T form at t=1/4)", theta**(mpf(9)/8))
pr("house(Q)^10 (STATE's wording) vs G", max(abs(z) for z in polyroots([1, 0, -1, -1, 1, 1], maxsteps=500, extraprec=300))**10)
pr("0.4218070 - log B (W2b's rational L0 margin)", mpf('0.4218070') - log(B))
pr("e^0.2114, e^0.3794, e^0.629 (lost J, K)", exp(mpf('0.2114'))); pr("", exp(mpf('0.3794'))); pr("", exp(mpf('0.629')))
pr("log sqrt(B) = (3/4) log theta vs 0.2114", log(B)/2)
pr("2 x 0.2114 - log B", 2*mpf('0.2114') - log(B))
