# Referee test 1: closed forms for R1, R1', R1'' (mpmath, 40 digits)
from mpmath import mp, mpf, log, findroot, exp, sqrt, polyroots
mp.dps = 40
theta = findroot(lambda x: x**3 - x - 1, 1.3)
B = theta**(mpf(3)/2); logB = log(B)
print("theta", theta); print("B = theta^(3/2)", B, "log B", logB)
print("sqrt(B) = theta^(3/4)", sqrt(B))
K = 1/(3*log(theta))           # claimed 1.1854
print("1/(3 log theta) =", K, "  4/(3 log theta) = 2/log B =", 4/(3*log(theta)))
def f(d):
    d = mpf(d); return K*d*(log(log(d))/log(d))**3
for d in [16,17,18,20,22,36,37,38,39,40,41,42,90,91,92,93,94,100,1000]:
    print(d, f(d), " share", f(d)/d)
# first even d with f>=2, f>=4 ; monotonicity of f on [16, 10^6]
prev = f(16); mono = True
first = {}
for d in range(17, 20001):
    v = f(d)
    if v < prev: mono = False; print("non monotone at", d)
    prev = v
    for T in (2,4,6):
        if T not in first and v >= T: first[T] = d
print("monotone on 16..20000:", mono, " first d with f>=T:", first)
# where is d*(loglog d/log d)^3 minimal? derivative sign change
# Lehmer
lam = max(r.real for r in polyroots([1,1,0,-1,-1,-1,-1,-1,0,1,1], maxsteps=500, extraprec=200) if abs(r.imag) < 1e-30)
print("Lehmer lambda", lam, "lambda^10", lam**10, "10 log lambda", 10*log(lam))
print("R1'' threshold 2 log(lambda)/log B = 4 log lambda/(3 log theta) =", 2*log(lam)/logB, " 2 log lambda =", 2*log(lam))
# hedgehog constants
x = (sqrt(17)-1)/2
print("(sqrt17-1)/2", x, "log", log(x), "half", log(x)/2, "check e^4c+e^2c:", exp(4*log(x)/2)+exp(2*log(x)/2))
print("Pritsker log(1+sqrt2)/2", log(1+sqrt(2))/2, "sqrt(1+sqrt2)", sqrt(1+sqrt(2)), " log2/4", log(2)/4, "log2/2", log(2)/2)
for s in [1, mpf(4)/5, mpf(2)/3, mpf(1)/2, 0]:
    print("R2 at s=", s, log(2)/(2*(2-s)), " G>=", exp(log(2)/(2*(2-s))), " vs Boyd", logB)
print("R2 crosses Boyd at s =", 2 - log(2)/(2*logB), "(>1: never)")
print("lost K asymptote crossing (pi-2)exp(-4 logB) = (pi-2)/theta^6 =", (mp.pi-2)*exp(-4*logB), (mp.pi-2)/theta**6)
