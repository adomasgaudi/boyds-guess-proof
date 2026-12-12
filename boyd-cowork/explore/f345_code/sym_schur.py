# Symbolic derivation (sympy) of I_1..I_m as polynomials in the Schur parameters gamma_1..gamma_m, for c_0 = g0.
import sympy as sp
def inv_schur(gam, m):
    z = sp.symbols('z')
    f = gam[m]
    for j in range(m - 1, -1, -1):
        f = sp.series((gam[j] + z * f) / (1 + gam[j] * z * f), z, 0, m + 1).removeO()
        f = sp.expand(f)
    return [sp.expand(f.coeff(z, i)) for i in range(m + 1)]
def logc(c, m):
    z = sp.symbols('z')
    s = sum(c[i] * z**i for i in range(m + 1)) / c[0]
    L = sp.series(sp.log(s), z, 0, m + 1).removeO()
    return [sp.factor(sp.expand(n * L.coeff(z, n))) for n in range(1, m + 1)]
if __name__ == "__main__":
    import sys
    m = int(sys.argv[1])
    g = sp.symbols('g0:%d' % (m + 1))
    I = logc(inv_schur(g, m), m)
    for n, v in enumerate(I, 1): print('I_%d =' % n, v)
