# Branch (A): rigorous route through the INSIDE roots.  y_b = j w_b, nu = distribution of y_b (mass k/j = t/tau, mean: int y dnu = x).
#  (C_in)  int Xi_Y(y) dnu <= Omega + 2 x^2,  Xi_Y(y) = int_0^1 (1-s) e^{-2 Y s} (2 sinh(s y)/s)^2 ds,  Y >= max y_b   (Polya kernel + Lemma D)
#  target  Exc_in = 2 int phi(y + c tau) dnu,  phi(u) = sinh u - (sinh c/c) u ;  outside roots contribute <= 0 (credit ignored).
#  Branch (A) is dead at (tau,t,x) if sup_Y LP(Y) < e^{-c tau} - 2 sinh c.
import numpy as np, sys
from scipy.optimize import linprog
from density_check import ybounds
c=0.421799; S=2*np.sinh(c)
sg=np.linspace(1e-4,1,400); ws=(1-sg)*np.gradient(sg)
def Xi(Y,y): return np.sum(ws*np.exp(-2*Y*sg)*(2*np.sinh(sg*y)/sg)**2)
def phi(u): return np.sinh(u)-np.sinh(c)/c*u
def Omega(tau,x):
    y1,ys=ybounds(x,c,tau,3)
    return (2*y1+(np.exp(2*c*tau)-1-2*c*tau)/(c*tau)*ys)**2
def LP(tau,t,x,Y,Om,n=160):
    ys=np.linspace(0,Y,n)
    obj=-2*phi(ys+c*tau)
    A_eq=np.vstack([np.ones(n),ys]); b_eq=[t/tau,x]
    A_ub=np.array([[Xi(Y,y) for y in ys]]); b_ub=[Om+2*x*x]
    r=linprog(obj,A_ub=A_ub,b_ub=b_ub,A_eq=A_eq,b_eq=b_eq,bounds=[(0,None)]*n,method='highs')
    return -r.fun if r.status==0 else -np.inf
def V(tau,t,x):
    Om=Omega(tau,x); best=-np.inf; bY=None
    for Y in np.concatenate([np.linspace(x*tau/t+1e-3,1.5,12),np.linspace(1.7,8,14)]):
        v=LP(tau,t,x,Y,Om)
        if v>best: best=v; bY=Y
    return best,bY,Om
if __name__=="__main__":
    print("tau   t     x      Omega   sup_Y LP   (at Y)  margin   dead?")
    for tau in (0.10,0.15,0.20,0.25,0.289):
        for t in sorted({tau,0.289}):
            for x in (0.30,(1-t)*c):
                if x>(1-t)*c+1e-9: continue
                v,Y,Om=V(tau,t,x); m=np.exp(-c*tau)-S
                print("%.3f %.3f %.4f %.4f  %8.4f  %5.2f  %.4f  %s"%(tau,t,x,Om,v,Y,m,"DEAD" if v<m else "alive")); sys.stdout.flush()
