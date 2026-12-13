# E25: full lattice tree from the root, for a given n (first asymmetric index in units of delta).   [N: float, grid]
# depth N < n: a_N = b_N (symmetric head); N = n: b_n != a_n; N > n: free.  Tests: Schur (S), single caps (C1), joint cap (C2, from depth n on).
# Usage: python e25.py n depth tau_lo tau_hi tau_step
from lib import *
from scipy.optimize import linprog
import e19, e20, e23, sys, time, os
QL=e19.QL; newton=e23.newton
_cache={}
def circ(rad,ng,Nmax):
    key=(round(rad,7),ng)
    if key not in _cache:
        if len(_cache)>600: _cache.clear()
        ph=(np.arange(ng)+0.5)*math.pi/ng; g=rad*np.exp(1j*ph)
        _cache[key]=(np.array([np.real(g**i) for i in range(1,13)]).T,np.array([np.log(np.maximum(np.abs(np.polyval(q,g)),1e-30)) for q in QL]).T)
    Y,A=_cache[key]; return Y[:,:Nmax],A
def excl(v,tau,rn,ng=400):
    n=len(v); w=1-tau
    Y1,A1=circ(1.0,ng,n); Yr,Ar=circ(rn,ng,n); nq=len(QL); z=np.zeros((ng,1)); o=np.ones((ng,1))
    A=np.vstack([np.hstack([Y1,A1,-o,z]),np.hstack([Yr,Ar,z,-o])])
    r=linprog(c=[-vi for vi in v]+[0]*nq+[1-w,w],A_ub=A,b_ub=np.zeros(2*ng),bounds=[(-1,1)]*n+[(0,None)]*nq+[(None,None)]*2,method='highs')
    if r.x is None: return -1
    y=r.x[:n]; c=r.x[n:n+nq]; act=[k for k in range(nq) if c[k]>1e-12]
    ph2=np.linspace(0,math.pi,6001)
    def mx(rad):
        g=rad*np.exp(1j*ph2)
        return float((sum(y[i-1]*np.real(g**i) for i in range(1,n+1))+sum(c[k]*np.log(np.maximum(np.abs(np.polyval(QL[k],g)),1e-30)) for k in act)).max())
    l1,lr=mx(1.0),mx(rn)
    return float(np.dot(y,v))-((1-w)*l1+w*max(l1,lr))
def cheap(a,b,n,tau,f):
    N=len(a)-1; Lv=LB*f; u=tau*Lv; G=math.exp(Lv)
    tt=newton(a); tb=newton(b)
    if abs(tt[N])*tau/n>e23.lamcap(math.exp(N*u/n))+1e-12: return 'C1',tt
    Psi=expser([0]+[(tt[i]*math.exp(-i*u/n)-tb[i]*math.exp(i*u/n))/i for i in range(1,N+1)],N)
    g=e23.schur([p/G for p in Psi])
    if len(g)<N+1 or any(abs(x)>1+1e-9 for x in g): return 'S',tt
    return None,tt
def tree(n,depth,grid,log=print,maxnodes=20000):
    level=[([1],[1],grid)]; nlp=0; hist=[]
    for N in range(1,depth+1):
        nxt=[]; cnt={'C1':0,'S':0,'C2':0}
        for a,b,al in level:
            cand={}
            for (tau,f) in al:
                u=tau*LB*f; E=math.exp(N*u/n); cap=e23.lamcap(E)*n/tau
                tt0=newton(a+[0])[N]
                for aN in range(int(math.ceil((tt0-cap)/N-1e-9)),int(math.floor((tt0+cap)/N+1e-9))+1):
                    if N<n: cand.setdefault((aN,aN),[]).append((tau,f)); continue
                    K=expser([0]+[(newton(a+[aN])[i]*math.exp(-i*u/n)-newton(b+[0])[i]*math.exp(i*u/n))/i for i in range(1,N+1)],N)[N]
                    bc=-K/E
                    for bN in range(int(math.floor(bc-2.2/E)),int(math.ceil(bc+2.2/E))+1):
                        if N==n and bN==aN: continue
                        cand.setdefault((aN,bN),[]).append((tau,f))
            for (aN,bN),pts in cand.items():
                a2=a+[aN]; b2=b+[bN]; al2=[]
                for (tau,f) in pts:
                    r,tt=cheap(a2,b2,n,tau,f)
                    if r is None and N>=n and not os.environ.get("NOC2"):
                        nlp+=1
                        if excl([tt[i]*tau/n for i in range(1,N+1)],tau,math.exp(tau*LB*f/n))>1e-6: r='C2'
                    if r is None: al2.append((tau,f))
                    else: cnt[r]+=1
                if al2: nxt.append((a2,b2,al2))
        level=nxt; hist.append((N,len(level)))
        log("   n=%d depth %d: nodes %d, alive grid points %d, kills %s, LPs so far %d"%(n,N,len(level),sum(len(x[2]) for x in level),cnt,nlp))
        if not level or len(level)>maxnodes: break
    return level,hist
if __name__=="__main__":
    n=int(sys.argv[1]); depth=int(sys.argv[2]); lo,hi,st=float(sys.argv[3]),float(sys.argv[4]),float(sys.argv[5])
    fs=(1.0,0.985,0.97,0.95,0.92,0.89,0.86,0.8,0.74)
    grid=[(lo+st*i,f) for i in range(int(round((hi-lo)/st))+1) for f in fs if LB*f>=math.log(1.349716)/(1-(lo+st*i))]
    t0=time.time(); print("n =",n,"grid points",len(grid),flush=True)
    lv,h=tree(n,depth,grid,log=lambda s:print(s,flush=True))
    for a,b,al in lv[:25]: print("      alive: a",a[1:],"b",b[1:],"tau %.3f-%.3f"%(min(t for t,_ in al),max(t for t,_ in al)),"f>=",min(f for _,f in al),"pts",len(al))
    print("time",round(time.time()-t0),flush=True)
