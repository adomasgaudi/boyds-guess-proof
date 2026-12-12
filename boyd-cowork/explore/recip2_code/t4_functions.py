# W9 test 4: the proved lower bounds for c = d log(house) as functions of s, thresholds, comparisons.
from mpmath import mp, mpf, pi, sqrt, log, findroot, atan, tanh, cosh, exp, polyroots
mp.dps = 30
theta = findroot(lambda x: x**3 - x - 1, 1.3); B = mpf(3)/2*log(theta)
gd = lambda x: 2*atan(tanh(x/2))
f = lambda s: pi/(3*s + sqrt(20*s*(2 - s)))                      # Theorem 1, s < 1
f1 = pi/(3 + sqrt(10))                                           # Theorem 1, s = 1
fcl = lambda s: pi/(3*s + sqrt(40*s*(2 - s)))                    # classical Polya version (no Pritsker weight), s < 1
def fG(s):                                                       # with Dubinin's Gonchar theorem for the harmonic measure
    return findroot(lambda c: sqrt(20*s*(2 - s))*c - pi*(1 - 2/pi*(gd(s*c/2) + gd(s*c))), 0.45)
def fGD(s):                                                      # ... and Dubinin for the capacity of disc + equal needles
    return findroot(lambda c: 8/s*(log(cosh(s*c/2)) + log(cosh(s*c))) - pi**2/4*(1 - 2/pi*(gd(s*c/2) + gd(s*c)))**2/(2 - s), 0.45)
print("theta =", theta, " Boyd (3/2) log theta =", B)
print("f(1-) = pi/(3 + 2 sqrt 5) =", f(1), " exp:", exp(f(1)), "  f at s=1: pi/(3+sqrt 10) =", f1, " exp:", exp(f1))
s0 = findroot(lambda s: f(s) - B, 0.99); print("s0 (f(s0) = Boyd) =", s0)
# closed form: 3s + sqrt(20 s (2-s)) = pi/B =: K  ->  29 s^2 - (6K + 40) s + K^2 = 0
K = pi/B; print("   check quadratic root:", ((6*K + 40) - sqrt((6*K + 40)**2 - 116*K**2))/58)
print("fG(1-) =", fG(1), " fGD(1-) =", fGD(1), " both > Boyd:", fG(1) > B, fGD(1) > B)
print("classical f at s->1:", fcl(1), " classical s=1 (single system): pi/(3+sqrt 20) =", pi/(3 + sqrt(20)))
print("  s     f(s)      fG(s)     fGD(s)    f_classical  K-asymptote (1/4)log((pi-2)/s)   exp(f)")
for s in ['1', '0.999', '0.99', '0.95', '0.9', '0.8', '2/3', '0.5', '0.4', '1/3', '0.2', '0.1', '0.01', '0.0001']:
    sv = mpf(eval(s)) if '/' not in s else mpf(s.split('/')[0])/mpf(s.split('/')[1])
    print("%6s  %.6f  %.6f  %.6f  %.6f    %.4f      %.5f" % (s, f(sv), fG(sv), fGD(sv), fcl(sv), log((pi - 2)/sv)/4, exp(f(sv))))
print("min over s<1 of fG:", min(fG(mpf(k)/1000) for k in range(1, 1001, 7)), " (Boyd", B, ")")
# crossing of f with lost-K numbers and shou
print("log 1.451 =", log(mpf('1.451')), " lost J reciprocal 0.3794, lost J 0.2114; Pritsker (1/2)log(1+sqrt2) =", log(1 + sqrt(2))/2)
# Salem numbers: log tau >= pi/(4 (1 + sqrt(4d - 6))); classical: pi/(4(1 + 2 sqrt(2d-3)))
for d in (4, 10, 18, 44, 100, 1000, 10**6):
    v = (mpf(1)/4)*(log(log(d))/log(d))**3/d
    print("Salem d=%d: log tau >= %.6f (weighted) %.6f (classical);  Voutier/d... log M > %.3e ; Dimitrov log2/(4d) = %.3e" % (d, pi/(4*(1 + sqrt(4*d - 6))), pi/(4*(1 + 2*sqrt(2*d - 3))), (mpf(1)/4)*(log(log(d))/log(d))**3, log(2)/(4*d)))
