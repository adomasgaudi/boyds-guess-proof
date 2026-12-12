# Lemma N and Theorem H:  Psi_j = X + N_j,  X = c_j R^j - kap_j s_j,  |N_j| <= (1/2) e^{rho_max} sum_{m<j} (kap_m s_m)^2,
# rho(phi) = -sum_{m<j} kap_m s_m cos(m phi).  Checked on search data and on random heads.
import csv, numpy as np
from headtest import power_sums, exp_series
rng=np.random.default_rng(1)
# (a) Lemma N on random real heads
worst=0
for trial in range(20000):
    j=int(rng.integers(2,40)); l=[0.0]+list(rng.normal(0,rng.uniform(0.01,0.6),j-1)*rng.choice([0,1],j-1,p=[.3,.7]))+[0.0]
    N=exp_series(l,j)[j]
    ph=np.linspace(0,2*np.pi,2048,endpoint=False)
    rho=sum(l[m]*np.cos(m*ph) for m in range(1,j))
    bound=0.5*np.exp(max(rho.max(),0))*sum(x*x for x in l)
    if bound>0: worst=max(worst,abs(N)/bound)
print("Lemma N: max |N_j|/bound over 20000 random heads =",worst)
# (b) Theorem H on data
mx=-1e9; nontriv=0
for r in csv.DictReader(open('../../search/small_G.csv')):
    if r['reciprocal']!='0' or r['k_on']!='0': continue
    co=[int(x) for x in r['coefficients_leading_first'].split()]
    if abs(co[-1])!=1: continue
    p=co[::-1]; d=len(p)-1; eps=p[0]
    R=max(abs(np.roots(co))); G=R**d
    j=next(n for n in range(1,d+1) if eps*p[n]!=p[d-n]); cj=eps*p[j]-p[d-j]
    s=power_sums(p,j); kap=[0]+[(R**m-R**-m)/m for m in range(1,j+1)]
    X=cj*R**j-kap[j]*s[j]
    ph=np.linspace(0,2*np.pi,4096,endpoint=False)
    rho=-sum(kap[m]*s[m]*np.cos(m*ph) for m in range(1,j)) if j>1 else np.zeros(1)
    e2=sum((kap[m]*s[m])**2 for m in range(1,j))
    nontriv+= e2>0
    rhs=abs(X)-0.5*np.exp(max(rho.max(),0))*e2
    mx=max(mx,rhs-(G-1/G))
print("Theorem H: max (lower bound - (G-1/G)) over data (must be <= 0):",mx," nontrivial heads:",nontriv)
