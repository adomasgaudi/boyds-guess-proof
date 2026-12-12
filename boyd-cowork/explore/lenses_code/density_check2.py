# High-degree test of the chain behind Theorem L on random sparse units, d in 60..160:
#  A := |s_j| + 0.75488 ||(m/j) s_m||_{m<j}  <=  1.25293 [ sqrt(2 j d x) + 2 j y1 + (d/c)(e^{2c tau}-1-2c tau) ystar ]   (L = 3, S bounded by the energy)
import numpy as np
from density_check import ybounds
rng=np.random.default_rng(11); worst=0; n=0; rows=[]
for t in range(600):
    d=int(rng.integers(60,161)); co=np.zeros(d+1,dtype=int); co[0]=1; co[-1]=rng.choice([1,-1])
    for i in rng.choice(np.arange(1,d),size=int(rng.integers(1,6)),replace=False): co[i]=rng.choice([-1,1])
    p=co[::-1]; eps=p[0]
    j=next((m for m in range(1,d+1) if eps*p[m]!=p[d-m]),None)
    if j is None or j>d//3: continue
    rts=np.roots(co)
    if min(abs(abs(rts)-1))<1e-7: continue
    out=rts[abs(rts)>1]; lam=np.log(abs(out)); c=d*lam.max(); x=lam.sum(); tau=j/d
    s=np.array([np.real(np.sum(rts**m)) for m in range(1,j+1)])
    A=abs(s[-1])+0.75488*np.sqrt(np.sum((np.arange(1,j)/j)**2*s[:-1]**2))
    y1,ys=ybounds(x,c,tau,3)
    Bd=1.25293*(np.sqrt(2*j*d*x)+2*j*y1+(d/c)*(np.exp(2*c*tau)-1-2*c*tau)*ys)
    worst=max(worst,A/Bd); n+=1; rows.append((A/Bd,d,j,c))
rows.sort(reverse=True); print("n=%d  max A/bound = %.3f (<=1)"%(n,worst)); print(rows[:5])
