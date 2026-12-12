# Explicit borders from Theorem U (uniform small k):  Boyd holds if Lambda' <= log(2 - theta^(-1/2)).
import numpy as np
from scipy.optimize import brentq
theta=1.3247179572447460; LB=1.5*np.log(theta); lam0=np.log(2-theta**-0.5)
def Lam(d,j,c=LB):
    tau=j/d; x=c*tau
    sig=(np.sinh(x)/x)**2*np.exp(2*(c+1)*tau)
    return c*np.sqrt(2*j*(j+1)*sig*(np.log(d)+c+1)/d)
print("lam0 =",lam0)
for k in (1,2,3,4,5,6,8,10,20,50,100):
    d=k*3+1
    while Lam(d,k)>lam0: d=int(d*1.01)+1
    lo=int(d/1.02)
    while Lam(lo,k)>lam0: lo+=1
    print("k=%3d  border d >= %d   (24k(k+1)(log d+1.5) = %.0f)"%(k,lo,24*k*(k+1)*(np.log(lo)+1.5)))
# G_0(tau): root of G - 1/G = G^-tau
for tau in (0,0.05,0.1,0.2,0.25,0.3,1/3):
    print("tau=%.3f G0=%.5f"%(tau,brentq(lambda G:G-1/G-G**-tau,1.2,2)))
print("B=",theta**1.5, "phi=",(1+5**.5)/2)
