# E21: joint (multi-variable) cap for lattice heads, DUAL form (valid upper bounds, float).   [N]
# gamma = alpha^(j/n), conjugates in |g| <= r_n = e^{u/n}.  h(g) = sum_{i<=n} y_i Re g^i + sum_q c_q log|Q_q(g)|, c_q >= 0.
# Split lemma: sum_i y_i s_{i delta}/d <= (1-w) max_{|g|=1} h + w max_{|g|=r_n} h,  w = 1 - tau  (x/L <= 1 - k/d <= 1 - tau).
# A head with v_i = s_{i delta}/d = tt_i tau/n is excluded at (tau, L) if some (y, c) gives  sum y_i v_i > that bound.
from lib import *
from scipy.optimize import linprog
import e19, e20, itertools, sys
QL=e19.QL
def excl(v,n,tau,u,ng=900):
    rn=math.exp(u/n); w=1-tau
    ph=(np.arange(ng)+0.5)*math.pi/ng
    def rows(rad):
        g=rad*np.exp(1j*ph)
        return np.array([np.real(g**i) for i in range(1,n+1)]).T, np.array([np.log(np.maximum(np.abs(np.polyval(q,g)),1e-30)) for q in QL]).T
    Y1,A1=rows(1.0); Yr,Ar=rows(rn); nq=len(QL); z=np.zeros((ng,1)); o=np.ones((ng,1))
    A=np.vstack([np.hstack([Y1,A1,-o,z]),np.hstack([Yr,Ar,z,-o])])
    cost=[-vi for vi in v]+[0]*nq+[1-w,w]
    r=linprog(c=cost,A_ub=A,b_ub=np.zeros(2*ng),bounds=[(-1,1)]*n+[(0,None)]*nq+[(None,None)]*2,method='highs')
    y=r.x[:n]; c=r.x[n:n+nq]
    ph2=np.linspace(0,math.pi,20001)
    def mx(rad):
        g=rad*np.exp(1j*ph2)
        return float((sum(y[i-1]*np.real(g**i) for i in range(1,n+1))+sum(c[k]*np.log(np.maximum(np.abs(np.polyval(QL[k],g)),1e-30)) for k in range(nq) if c[k]>1e-12)).max())
    l1,lr=mx(1.0),mx(rn)
    return float(np.dot(y,v))-((1-w)*l1+w*max(l1,lr))      # > 0 means excluded
if __name__=="__main__":
    taus=[0.056+0.008*i for i in range(30)]; Ls=(1.0,0.88)
    for n in (2,3):
        rng_a=range(-3,4) if n<=3 else range(-2,3); left=[]; tot=0
        for mid in itertools.product(rng_a,repeat=n-1):
            if all(m==0 for m in mid): continue
            for an in range(-6,7):
                for c in (1,-1,2,-2):
                    a=[1]+list(mid)+[an]; tt=e20.newton(a); alive=[]
                    for tau in taus:
                        for f in Ls:
                            _,g=e20.survive(a,c,n,[tau],Ls=(f,))
                            if not g: continue
                            u=tau*LB*f
                            if excl([tt[i]*tau/n for i in range(1,n+1)],n,tau,u)<=1e-6: alive.append((round(tau,3),f))
                    if e20.survive(a,c,n,taus,Ls=Ls)[1]: tot+=1
                    if alive: left.append((mid,an,c,tt[1:],alive[0],alive[-1],len(alive)))
        print("n =",n,": heads surviving exact Psi_j + single caps:",tot,"; still alive after the joint cap:",len(left),flush=True)
        for r in left[:30]: print("   ",r,flush=True)
