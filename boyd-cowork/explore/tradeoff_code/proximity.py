# Proximity Lemma check: f == f0 mod z^N  =>  |A(z0)| <= 2|z0|^N/|h0(z0)|,  |h(e0)| <= 2|e0|^N/|A0(e0)|
import numpy as np, tlib
from tlib import *
def blaschke(zeros):
    return lambda z: np.prod([(z-a)/(1-np.conj(a)*z) for a in zeros])
def AH(p):
    r = np.roots(p[::-1]); ins = r[abs(r) < 1]; out = r[abs(r) > 1]
    return blaschke(ins), blaschke(1/np.conj(out)), ins, 1/np.conj(out)
def check(p, q, name):
    N = agreement(p, q, 6*len(p))
    A, h, ins, eta = AH(p); A0, h0, ins0, eta0 = AH(q)
    print(name, 'N =', N, ' k,n =', len(ins), len(eta), ' model k0,n0 =', len(ins0), len(eta0))
    for z0 in ins0:
        print('   zero of A0 %.4f%+.4fi: |A(z0)| = %.3e  <= bound %.3e' % (z0.real, z0.imag, abs(A(z0)), 2*abs(z0)**N/abs(h0(z0))))
    for e0 in eta0:
        print('   zero of h0 %.4f%+.4fi: |h(e0)| = %.3e  <= bound %.3e' % (e0.real, e0.imag, abs(h(e0)), 2*abs(e0)**N/abs(A0(e0))))
p = [0]*31
for e, c in [(30, 1), (29, 1), (27, -1), (19, 1), (16, -1), (8, 1), (3, 1), (2, 1), (0, -1)]: p[e] = c
check(p, CUBIC, 'degree-30 example vs Boyd cubic')
x7 = [1, -1, 0, 0, 0, 0, 0, 1]               # x^7 - x + 1
for nm, sg, q in models(1):
    if agreement(x7, q, 30) == 4: check(x7, q, 'x^7-x+1 vs %s%+d' % (nm, sg))
x4 = [-1, -1, 0, 0, 1]
for nm, sg, q in models(1):
    if agreement(x4, q, 30) == 3: check(x4, q, 'x^4-x-1 vs %s%+d' % (nm, sg))
s6 = [1, 1, 0, -1, -1, 0, 1]                  # + + 0 - - 0 + ascending: (6,2,1), M = 1.3599
for nm, sg, q in models(1):
    if agreement(s6, q, 30) == 4: check(s6, q, '1.3599 sextic vs %s%+d' % (nm, sg))
