# Conditional borders in the strip (all at c = 0.421799, x = c worst case checked on a grid of x).
#  e = (2x - D)/(1 - 4 tau/L) (Lemma T, L = 4), O-part: ||O||_{l2(m<=j)} <= 2 j y1 + small (Lemma D), kap = 0.8464/d.
#  (ii) sign case c_j s_(-j) <= 0:   0.75488 E <= B^(-tau) - theta^(-1/2),  E <= 0.8464 [ sqrt(tau e) + 2 tau y1 + .. ]
#  (i)  S2 with constant C:  0.8464 [ sqrt(tau e phi) + Opart ] + C * 0.8464^2 [ sqrt(tau e (1-phi)) + Opart ]^2 <= 0.13116 for all phi in [0,1]
import numpy as np
from density_check import ybounds
from tail_check import Dgain
c=0.421799; B=1.5247027
def parts(tau,t,L=4.0):
    xs=np.linspace(0.05,c,400); y1,ys=ybounds(xs,c,tau,3)
    D=np.minimum(Dgain(L,c,t,xs),Dgain(L+tau,c,t,xs)); e=np.maximum(2*xs-D,0)/(1-4*tau/L)
    Op=2*tau*y1+(np.exp(2*c*tau)-1-2*c*tau)/c*ys
    return e,Op
def ok_sign(tau,t):
    e,Op=parts(tau,t); E=0.8464*(np.sqrt(tau*e)+Op)
    return (0.75488*E).max()<=B**(-tau)-0.868837
def ok_s2(tau,t,C):
    e,Op=parts(tau,t); ph=np.linspace(0,1,201)[:,None]
    v=0.8464*(np.sqrt(tau*e*ph)+Op)+C*0.8464**2*(np.sqrt(tau*e*(1-ph))+Op)**2
    return v.max()<=0.13116
def border(f):
    lo,hi=1e-3,0.33
    for _ in range(40):
        mid=(lo+hi)/2
        if f(mid): lo=mid
        else: hi=mid
    return lo
print("(ii) sign case: j<=d/%.1f (any k<=d/3), k<=d/%.1f (j=k)"%(1/border(lambda u:ok_sign(u,1/3)),1/border(lambda u:ok_sign(u,u))))
for C in (0.578,1.0,2.0,5.0):
    print("(i) S2 with C=%.3f: j<=d/%.1f (any k<=d/3), k<=d/%.1f (j=k)"%(C,1/border(lambda u:ok_s2(u,1/3,C)),1/border(lambda u:ok_s2(u,u,C))))
