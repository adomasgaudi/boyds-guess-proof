# Zero form of X:  j X = sum_i [ (a_i/R)^j - (R/conj a_i)^j ],  |X| <= (2/j) sum_i sinh(j lam_i),  lam_i = log(R/|a_i|), sum lam_i = c.
#  Exc := (2/j) sum_i phi(j lam_i), phi(y) = sinh y - (sinh c/c) y  (<= 0 for y <= c).  Then |X| <= (G - 1/G) + Exc.
#  D0: all j lam_i <= c  (inside roots: w_b <= c (1 - j/d)/j)  =>  |X| <= G - 1/G with no condition on the head.
import csv, numpy as np
from headtest import power_sums
rows=[]
for r in csv.DictReader(open('../../search/small_G.csv')):
    if r['reciprocal']!='0' or r['k_on']!='0': continue
    co=[int(v) for v in r['coefficients_leading_first'].split()]
    if abs(co[-1])!=1: continue
    p=co[::-1]; d=len(p)-1; eps=p[0]
    j=next((n for n in range(1,d+1) if eps*p[n]!=p[d-n]),None)
    if j is None: continue
    rts=np.roots(co); R=max(abs(rts)); G=R**d; c=np.log(G); k=int(np.sum(abs(rts)<1))
    lam=np.log(R/abs(rts)); X=np.real(np.sum((rts/R)**j-(R/rts.conj())**j))/j
    cj=eps*p[j]-p[d-j]; s=power_sums(p,j); smj=s[j]-j*cj
    Exc=(2/j)*np.sum(np.sinh(j*lam)-np.sinh(c)/c*j*lam)
    rows.append((abs(X)-(G-1/G)-Exc, Exc, j*lam.max()/c, abs(X)-(G-1/G), k, d, j, cj*smj, G))
A=np.array(rows)
print("n=%d: max(|X| - (G-1/G) - Exc) = %.2e (<=0) | D0 condition (deepest root j*lam <= c) holds for %d | Exc <= 0 for %d | max over data of |X|-(G-1/G) = %.3e"%(len(A),A[:,0].max(),np.sum(A[:,2]<=1+1e-9),np.sum(A[:,1]<=1e-12),A[:,3].max()))
w=A[(A[:,4]>=3)&(A[:,4]<A[:,5]/3)]
print("wedge n=%d: D0 holds for %d; c_j s_-j <= 0 for %d; both for %d; median j*lam_max/c = %.2f, max %.2f"%(len(w),np.sum(w[:,2]<=1+1e-9),np.sum(w[:,7]<=0),np.sum((w[:,2]<=1+1e-9)&(w[:,7]<=0)),np.median(w[:,2]),w[:,2].max()))
