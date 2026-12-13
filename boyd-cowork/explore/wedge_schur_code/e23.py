# E23: combined tree at the house radius for lattice nodes.  [N: float, grid in (tau, L)]
# Lattice delta, j = n delta, y = z^delta, u = tau L.  Node of depth N (n <= N): integers a_1..a_N (a_i = p_{i delta}),
# b_1..b_N (b_i = eps p_{d - i delta}), a_i = b_i for i < n, b_n - a_n = c_j != 0.
#   tt = Newton sums of 1 + sum a_i v^i  (s_{i delta} = delta tt_i),  tb = Newton sums of 1 + sum b_i v^i  (s_{-i delta} = delta tb_i)
#   Psi = exp( sum_i (tt_i e^{-i u/n} - tb_i e^{i u/n}) y^i / i ),  Phi = Psi/G Schur.
# Tests at each grid point (tau, f), L = f L_B:  (S) Schur parameters gamma_1..gamma_N of Phi in [-1, 1];
#   (C1) single caps |tt_i| tau/n <= lam(e^{i u/n}) (certified nodes; trivial cap e^{i u/n} beyond the table);
#   (C2) joint cap e21.excl on v_i = tt_i tau/n, i <= N.
from lib import *
import e20, e21, sys, json, time
def newton(a):
    n=len(a)-1; t=[0]*(n+1)
    for i in range(1,n+1): t[i]=-i*a[i]-sum(a[k]*t[i-k] for k in range(1,i))
    return t
def schur(c):          # c = Taylor jet of a function; returns Schur parameters
    f=list(c); out=[]
    while f:
        g=f[0]; out.append(g)
        if abs(g)>=1-1e-9:                       # |gamma| = 1: finite Blaschke product, the algorithm stops (pass); > 1: fail
            if abs(g)<=1+1e-9: out+= [0.0]*(len(c)-len(out))
            break
        if len(f)==1: break
        num=[f[i] for i in range(1,len(f))]                 # (f - g)/y
        den=[1-g*f[0]]+[-g*f[i] for i in range(1,len(f)-1)] # 1 - g f  (truncated)
        q=[]
        for i in range(len(num)):
            q.append((num[i]-sum(q[k]*den[i-k] for k in range(i)))/den[0])
        f=q
    return out
def lamcap(rho):
    l=e20.lam(rho); return min(l,rho)
def tests(a,b,n,tau,f,joint=True):
    N=len(a)-1; Lv=LB*f; u=tau*Lv; G=math.exp(Lv)
    tt=newton(a); tb=newton(b)
    for i in range(1,N+1):
        if abs(tt[i])*tau/n>lamcap(math.exp(i*u/n))+1e-12: return 'C1'
    Psi=expser([0]+[(tt[i]*math.exp(-i*u/n)-tb[i]*math.exp(i*u/n))/i for i in range(1,N+1)],N)
    g=schur([p/G for p in Psi])
    if len(g)<N+1 or any(abs(x)>1+1e-12 for x in g): return 'S'
    if joint and e21.excl([tt[i]*tau/n for i in range(1,N+1)],N,tau,u*N/n)>1e-6: return 'C2'
    return None
def run(head,an,c,n,grid,depth,verbose=True,maxnodes=4000):
    a0=[1]+list(head)+[an]; b0=[1]+list(head)+[an+c]
    alive0=[g for g in grid if tests(a0,b0,n,g[0],g[1]) is None]
    level=[(a0,b0,alive0)] if alive0 else []
    stats=[(n,len(level),len(alive0))]
    for N in range(n+1,depth+1):
        nxt=[]; cnt={'C1':0,'S':0,'C2':0}
        for a,b,al in level:
            cand={}
            for (tau,f) in al:
                u=tau*LB*f; E=math.exp(N*u/n)
                tt0=newton(a+[0])[N]; tb0=newton(b+[0])[N]
                amax=lamcap(E)*n/tau
                for aN in range(int(math.floor((-amax+tt0)/N))-1,int(math.ceil((amax+tt0)/N))+2):
                    if abs(tt0-N*aN)*tau/n>lamcap(E)+1e-12: continue
                    # Psi_N = K - aN/E*(-1)... linear in bN with slope E: scan integers near the Schur window
                    K=expser([0]+[(newton(a+[aN])[i]*math.exp(-i*u/n)-newton(b+[0])[i]*math.exp(i*u/n))/i for i in range(1,N+1)],N)[N]
                    bc=-K/E
                    for bN in range(int(math.floor(bc-2.2/E)),int(math.ceil(bc+2.2/E))+1):
                        cand.setdefault((aN,bN),[]).append((tau,f))
            for (aN,bN),pts in cand.items():
                a2=a+[aN]; b2=b+[bN]; al2=[]
                for (tau,f) in pts:
                    r=tests(a2,b2,n,tau,f,joint=False)
                    if r is None: r=tests(a2,b2,n,tau,f,joint=True)
                    if r is None: al2.append((tau,f))
                    else: cnt[r]+=1
                if al2: nxt.append((a2,b2,al2))
            if len(nxt)>maxnodes: break
        level=nxt; stats.append((N,len(level),sum(len(x[2]) for x in level)))
        if verbose: print("   depth",N,"nodes",len(level),"alive grid points",stats[-1][2],"killed by",cnt,flush=True)
        if not level or len(level)>maxnodes: break
    return stats,level
if __name__=="__main__":
    t0=time.time()
    grid=[(0.154+0.001*i,f) for i in range(13) for f in (1.0,0.995,0.99,0.985,0.98,0.97)]
    for head in ((-1,),(1,)):
        print("n = 2, head",head,"p_j = 2, c = -1",flush=True)
        st,lv=run(head,2,-1,2,grid,8)
        for a,b,al in lv[:10]: print("      alive node a",a[1:],"b",b[1:],"tau",min(t for t,_ in al),max(t for t,_ in al),"f min",min(f for _,f in al))
    print("time",round(time.time()-t0))
