# Proximity at the inside roots:  f = eps P/P* = A/h, A = h mod w^j, so A - h = w^j q, |q| <= 2 on the disc, and at an inside root b:
#   |h(b)| = |b|^j |q(b)| <= 2 |b|^j,   -log|h(b)| = sum_out log( |a - b| / |1 - conj(a) b| )  >= j w_b - log 2.
# Also the identity: cross term of the energy identity = -2 sum_b log|h(b)|.
import csv, numpy as np
worst=1e9; n=0; mx=0
for r in csv.DictReader(open('../../search/small_G.csv')):
    if r['reciprocal']!='0' or r['k_on']!='0': continue
    co=[int(v) for v in r['coefficients_leading_first'].split()]
    if abs(co[-1])!=1: continue
    p=co[::-1]; d=len(p)-1; eps=p[0]
    j=next((m for m in range(1,d+1) if eps*p[m]!=p[d-m]),None)
    if j is None: continue
    rts=np.roots(co); out=rts[abs(rts)>1]; ins=rts[abs(rts)<1]
    for b in ins:
        lh=-np.sum(np.log(abs(out-b)/abs(1-out.conj()*b)))      # log|h(b)|
        slack=np.log(2)+j*np.log(abs(b))-lh                      # >= 0
        worst=min(worst,slack); n+=1
        mx=max(mx,np.exp(lh)/abs(b)**j)                          # |q(b)| <= 2
print("inside roots tested %d: min of log 2 + j log|b| - log|h(b)| = %.4f (>=0); max |q(b)| = %.4f (<=2)"%(n,worst,mx))
