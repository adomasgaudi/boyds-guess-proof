# Tail lemma: lower bound for the high-frequency energy, by positivity of Fejer kernels on the diagonal.
#  nu(u) = sum_i alpha_i (1-u/L_i)^+  (alpha_i>=0), nu(u) <= 1/u.   J = int nu(u) w(u) du - nu(0)/2,
#  w(u) = (1-t) e^{-2 c u} + t e^{-2 (x/t) u}.   Then  A (1 - tau nu(0)) <= d (2x - J),  A = sum_{K<=j} sigma_K^2/K.
import numpy as np, sys
from scipy.optimize import linprog
def tri_int(L,g):   # int_0^L (1-u/L) e^{-2 g u} du
    return 1/(2*g)-(1-np.exp(-2*g*L))/(4*g*g*L)
def solve(c,t,x,Ls=None,cap=None):
    if Ls is None: Ls=np.concatenate([np.arange(0.5,12.01,0.25),[15,20,30]])
    obj=np.array([(1-t)*tri_int(L,c)+(t*tri_int(L,x/t) if t>0 else 0)-0.5 for L in Ls])
    us=np.arange(0.02,30.0,0.02)
    Aub=np.array([[max(0,1-u/L) for L in Ls] for u in us]); bub=1/us
    if cap is not None:
        Aub=np.vstack([Aub,np.ones(len(Ls))]); bub=np.append(bub,cap)
    r=linprog(-obj,A_ub=Aub,b_ub=bub,bounds=[(0,None)]*len(Ls),method='highs')
    al=r.x; return -r.fun, al.sum(), [(L,a) for L,a in zip(Ls,al) if a>1e-9]
if __name__=="__main__":
    c=0.421799
    for t in (0,1/60,1/40,1/30,1/20,1/10,1/5,1/3):
        J,n0,sup=solve(c,t,c)
        L1=max(((1-t)*tri_int(L,c)+(t*tri_int(L,c/t) if t>0 else 0)-0.5)*4/L for L in np.arange(1,8,0.05))
        print("t=%.4f: J_opt=%.4f nu(0)=%.3f  (single Fejer: %.4f)  2c-J=%.4f  support %s"%(t,J,n0,L1,2*c-J,[(float(L),round(float(a),3)) for L,a in sup][:6]))
