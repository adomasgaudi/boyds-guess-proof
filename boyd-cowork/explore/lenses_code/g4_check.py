# Checks: Lemma E (energy bound from |disc|>=1) and Theorem G4 on the search data.
import csv, numpy as np
from headtest import power_sums
worstE=1e9; worstG4=1e9; n=0
for r in csv.DictReader(open('../../search/small_G.csv')):
    if r['reciprocal']!='0' or r['k_on']!='0': continue
    co=[int(x) for x in r['coefficients_leading_first'].split()]
    if abs(co[-1])!=1: continue
    p=co[::-1]; d=len(p)-1; eps=p[0]
    rts=np.roots(co); R=max(abs(rts)); c=d*np.log(R); G=R**d
    j=next(n_ for n_ in range(1,d+1) if eps*p[n_]!=p[d-n_]); cj=eps*p[j]-p[d-j]
    N=60*d
    s=power_sums(p,j)
    # Lemma E: sum_m r^m |s_m|^2/m <= d log d + (c+1) d,  r = exp(-2(c+1)/d)  (float power sums for large m)
    rr=np.exp(-2*(c+1)/d)
    lhs=sum(rr**m*abs(np.sum(rts**m))**2/m for m in range(1,N))
    worstE=min(worstE,(d*np.log(d)+(c+1)*d)-lhs)
    # exact identity: sum = -sum_{i,l} log|1 - r a_i conj(a_l)|
    ident=-np.sum(np.log(abs(1-rr*np.outer(rts,rts.conj()))))
    assert abs(ident-lhs)<1e-6*max(1,abs(lhs)),(ident,lhs)
    Lam=sum((R**m-R**-m)/m*abs(s[m]) for m in range(1,j+1))
    worstG4=min(worstG4,(G-1/G)-(R**j*abs(cj)-(np.exp(Lam)-1)))
    n+=1
print("n",n,"Lemma E min slack:",worstE,"  G4 min slack (>=0 required):",worstG4)
