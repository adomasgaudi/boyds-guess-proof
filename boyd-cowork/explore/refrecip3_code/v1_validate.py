"""Validation of the referee's solvers against exact values."""
import numpy as np
from intcap import cap_intervals
from zsolver import *
r = sorted(np.concatenate((np.roots([1, 0, -3, -0.7]).real, np.roots([1, 0, -3, 1.7]).real)))
print('3 intervals, preimage of [-1.2,1.2] under x^3-3x+0.5: %.12f exact %.12f' % (cap_intervals([(r[0], r[1]), (r[2], r[3]), (r[4], r[5])]), 0.6**(1/3)))
# arcs on the circle
for a in (0.5, 2.0, 5.0): print('arc %.1f: %.12f exact %.12f' % (a, cap_arcs([(0, a)]), np.sin(a/4)))
n, b = 5, 0.7; print('5 equal arcs: %.12f exact %.12f' % (cap_arcs([(TP*k/n, TP*k/n + b) for k in range(n)]), np.sin(n*b/4)**(1/n)))
# two-pole: E = [e^-L, e^L]: 2 cap J(E) = 2*(cosh L - 1)/4
L = 0.8; print('one slit: gamma %.10f exact %.10f' % (two_pole([Slit(0.0, -L, L)], 24), np.log((np.cosh(L) - 1)/2)))
# slit at 0 (height L1) and at pi (height L2), no arcs: J(E) = [-cosh L2,-1] u [1,cosh L1]
L1, L2 = 0.9, 0.5
print('two slits: gamma %.10f exact %.10f' % (two_pole([Slit(0.0, -L1, L1), Slit(np.pi, -L2, L2)], 24), np.log(2*cap_intervals([(-np.cosh(L2), -1), (1, np.cosh(L1))]))))
# slit at 0 standing on a Dirichlet arc [-0.6,0.6], plus Dirichlet arcs [2,2.5] and [-2.5,-2]: J(E) real
for N in (12, 16, 24, 32):
    g = two_pole(build_E([(0.0, L1)], [(-0.6, 0.6), (2.0, 2.5), (TP-2.5, TP-2.0)]), N)
    ex = np.log(2*cap_intervals([(np.cos(2.5), np.cos(2.0)), (np.cos(0.6), np.cosh(L1))]))
    print('N=%d slit crossing arc + 2 arcs: gamma %.10f exact %.10f diff %.1e' % (N, g, ex, g - ex))
# slit at 0 in a Neumann interval, arcs [0.3,1.2] and mirror
for N in (12, 16, 24, 32):
    g = two_pole(build_E([(0.0, L1), (np.pi, L2)], [(0.3, 1.2), (TP-1.2, TP-0.3)]), N)
    ex = np.log(2*cap_intervals([(-np.cosh(L2), -1), (np.cos(1.2), np.cos(0.3)), (1, np.cosh(L1))]))
    print('N=%d two slits + arcs: gamma %.10f exact %.10f diff %.1e' % (N, g, ex, g - ex))
# identity gamma = gamma_D + 2 log cap(S), with S from harmonic measures (independent route)
nd = [(0.3, 0.2), (1.1, 0.1), (2.9, 0.2), (4.0, 0.1), (5.5, 0.2)]; sw = [0.7, 2.0, 3.5, 5.0]
for N in (16, 24, 32):
    U = uniformise(nd, sw, N); g = gammas(nd, sw, N)
    print('N=%d identity: direct %s  via S %s  (J, a): %s omN %.6f tot %.8f' % (N, np.round(g, 7), np.round([U['gammaD'] + 2*np.log(cap_arcs(s['S'])) for s in U['sys']], 7), [(s['J'], round(s['a'], 5)) for s in U['sys']], U['omN'], U['tot']))
# one needle: gamma_D = 2 log cosh(L/2), omega = (2/pi) gd(L/2)
U = uniformise([(0.0, 0.6)], [], 32); print('one needle: gammaD %.10f exact %.10f ; om %.10f exact %.10f' % (U['gammaD'], 2*np.log(np.cosh(0.3)), U['omN'], (2/np.pi)*np.arccos(1/np.cosh(0.3))))
