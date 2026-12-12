"""R4 on real polynomials, BOTH cut systems, with the referee's two-pole solver (no use of the identity), plus an
independent recount of needles / gaps and the chain of Theorem T on each polynomial.  AI-only, floating point."""
import numpy as np, sys
from zsolver import *
from polyE import cut_data
X = lambda w: -2*np.log(np.cos(np.pi*w/2))
named = {
 'Lehmer d10': [1,1,0,-1,-1,-1,-1,-1,0,1,1],
 'Salem d4 1.7221': [1,-1,-1,-1,1], 'Salem d6 1.4013': [1,0,-1,-1,-1,0,1], 'Salem d8 1.2806': [1,0,0,-1,-1,-1,0,0,1],
 'Salem d14 1.2000': [1,0,0,-1,-1,0,0,1,0,0,-1,-1,0,0,1],
 'Salem d18 1.1883': [1,-1,1,-1,0,0,-1,1,-1,1,-1,1,-1,0,0,-1,1,-1,1],
 'd12 (RECIP3 worst slack)': [1,-1,1,0,-1,1,-1,1,-1,0,1,-1,1],
 'x^8+x^5-x^4+x^3+1': [1,0,0,1,-1,1,0,0,1],
 'x^6-x^5+x^3-x+1 type': [1,-1,0,1,0,-1,1],
}
def report(name, co, N=24):
    nd, sw, s, c = cut_data(co); d = len(co) - 1
    if not nd: print(name, 'no off-circle root'); return
    g = gammas(nd, sw, N); g2 = gammas(nd, sw, N + 8)
    U = uniformise(nd, sw, N); nn = len(clean_needles(nd))
    Js = [t['J'] for t in U['sys']]; As = [t['a'] for t in U['sys']]
    viaS = [U['gammaD'] + 2*np.log(cap_arcs(t['S'])) for t in U['sys']]
    hal = [U['gammaD'] - X(a)/J if J else U['gammaD'] for a, J in zip(As, Js)]
    print('%s: d=%d s=%.3f c=%.4f needles %d (<= sd = %d) switch %d (<= 2(1-s)d = %d) gaps J=%s sum %d (<= (2-s)d = %d)' % (name, d, s, c, nn, round(s*d), len(sw), round(2*(1-s)*d), Js, sum(Js), round((2-s)*d)))
    print('    gamma direct %s (N+8: %s) via S %s ; Haliste upper bounds %s ; a_i %s omN %.5f (<= 3sc/pi = %.5f) sum %.6f ; gammaD %.5f (<= 5sc^2/2d = %.5f)' % (np.round(g, 6), np.round(g2, 6), np.round(viaS, 6), np.round(hal, 6), np.round(As, 5), U['omN'], 3*s*c/np.pi, sum(As) + U['omN'], U['gammaD'], 2.5*s*c*c/d))
    ok = all(x >= -1e-6 for x in g) and all(h >= x - 1e-6 for h, x in zip(hal, g)) and sum(Js) <= round((2-s)*d) and nn <= round(s*d)
    print('    R4 (gamma >= 0 both systems), Haliste step, counts:', 'OK' if ok else '*** FAIL ***')
for k, v in named.items(): report(k, v)
