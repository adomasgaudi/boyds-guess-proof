# Float test (NOT rigorous): range of the frequency-2k Weyl functional over (near-)optimal dual measures of row k.
# If the range of O_2k is narrower than 1 around a non-integer, integrality of S_2k = I_2k + O_2k would cut the LP.
import sys, numpy as np
sys.path.insert(0, '.'); sys.path.insert(0, '../f_code')
from flp import L0, LB, radii, kappa, keyset, logPhi
from scipy.optimize import linprog
def build(n, k, d, nt):
    s=1.0/d; x0=LB*(1-k*s); R1,r2,Lam=[float(t) for t in radii(d)]; kap=float(kappa(n,d)); L=float(L0)
    h=np.pi/nt; th=(np.arange(nt)+0.5)*h; c=-np.cos(n*th); t1=2*n*(kap*np.maximum(c,0)+np.minimum(c,0))
    e=np.ones(nt); z=np.zeros(nt); Aub=[]; bub=[]
    Aeq=[np.r_[z,z,e,z]]; beq=[x0]
    Aub+= [np.r_[e,z,e,z], np.r_[z,e,z,e], -Lam*np.r_[z,z,z,e]]; bub+=[L*(1-k*s), L*s*k, -L*s*x0]
    for q in keyset(n):
        row=np.r_[logPhi(q,1.0,th),logPhi(q,1.0,th),logPhi(q,R1,th),logPhi(q,r2,th)]; Aub.append(-np.maximum(row,-60)); bub.append(0.0)
    return th,t1,Aub,bub,Aeq,beq
def run(k,d,nt=300,eps=(0,0.01,0.03)):
    n=k; th,t1,Aub,bub,Aeq,beq=build(n,k,d,nt); Z=np.zeros(nt); N=4*nt
    r=linprog(-np.r_[Z,Z,t1,Z],A_ub=np.array(Aub),b_ub=np.array(bub),A_eq=np.array(Aeq),b_eq=np.array(beq),bounds=[(0,None)]*N,method='highs')
    opt=-r.fun; g=np.r_[Z,Z,2*(2*n)*np.cos(2*n*th),Z]
    for ep in eps:
        A=Aub+[-np.r_[Z,Z,t1,Z]]; b=bub+[-(opt-ep)]
        lo=linprog(g,A_ub=np.array(A),b_ub=np.array(b),A_eq=np.array(Aeq),b_eq=np.array(beq),bounds=[(0,None)]*N,method='highs')
        hi=linprog(-g,A_ub=np.array(A),b_ub=np.array(b),A_eq=np.array(Aeq),b_eq=np.array(beq),bounds=[(0,None)]*N,method='highs')
        print('k %d d %d  B_k %.4f  value >= opt-%.2f : O_2k in [%.4f, %.4f]  width %.4f'%(k,d,opt,ep,lo.fun,-hi.fun,-hi.fun-lo.fun),flush=True)
for k,d in [(4,41),(5,60)]: run(k,d)
