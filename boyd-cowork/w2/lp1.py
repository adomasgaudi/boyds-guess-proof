# exploratory: how small can eps be in  2cos(theta) + sum_n c_n log|Phi_n(R e^{i theta})| <= eps, c_n>=0 ?
import numpy as np, sys
from scipy.optimize import linprog
from math import gcd
def prim(n): return np.array([np.exp(2j*np.pi*a/n) for a in range(1,n+1) if gcd(a,n)==1])
def logPhi(n,z):
    out=np.zeros(z.shape)
    for r in prim(n): out+=np.log(np.abs(z-r))
    return out
LB=1.5*np.log(1.3247179572447460)
def run(d,N,T=4000):
    R=np.exp(LB/d); th=np.linspace(0,np.pi,T); z=R*np.exp(1j*th)
    F=np.array([logPhi(n,z) for n in range(1,N+1)]).T   # T x N
    # vars c_1..c_N, eps ; minimize eps
    A=np.hstack([F,-np.ones((T,1))]); b=-2*np.cos(th)
    res=linprog(np.r_[np.zeros(N),1],A_ub=A,b_ub=b,bounds=[(0,None)]*N+[(None,None)],method='highs')
    return res.x[-1],res.x[:-1]
for d in (41,100,400,2000):
    for N in (6,12,30,60):
        e,c=run(d,N)
        print(d,N,round(e,4),'sum c',round(c.sum(),3),'nz',[(i+1,round(v,3)) for i,v in enumerate(c) if v>1e-6][:12])
