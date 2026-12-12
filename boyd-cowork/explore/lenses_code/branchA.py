# Branch (A) of WEDGE-SCHUR 12.4: s_j = c_j j, X = c_j R^-j.  Dead if  Delta_max < R^-j - (G - 1/G).
#  (1) head route: Delta <= C * lam^2, lam^2 = sum_{m<j} l_m^2 <= kap_j^2 ( sqrt(j A) + ||O|| )^2  (Lemma T, Lemma D), all energy in the head.
#  (2) zero route (exact): Delta <= (2/j) sum_i phi(j lam_i), phi(y) = sinh y - (sinh c / c) y.
import numpy as np
from density_check import ybounds
from tail_check import Dgain
c=0.421799; S=2*np.sinh(c)
def lam2(tau,t,L=4.0):
    xs=np.linspace(0.05,min(c,(1-t)*c),300); y1,ys=ybounds(xs,c,tau,3)
    D=np.minimum(Dgain(L,c,t,xs),Dgain(L+tau,c,t,xs)); e=np.maximum(2*xs-D,0)/(1-4*tau/L)
    Op=2*tau*y1+(np.exp(2*c*tau)-1-2*c*tau)/c*ys
    kap=2*np.sinh(c*tau)/tau
    return (kap**2*(np.sqrt(tau*e)+Op)**2).max()
print("tau    margin   lam^2(t=tau) lam^2(t=.289)  needed C (t=tau)  needed C (t=.289)")
for tau in (0.06,0.08,0.10,0.12,0.15,0.18,0.20,0.23,0.25,0.27,0.289):
    m=np.exp(-c*tau)-S; a=lam2(tau,tau); b=lam2(tau,0.289)
    print("%.3f  %.4f   %.4f      %.4f        %.3f             %.3f"%(tau,m,a,b,m/a,m/b))
