# E31: irregular branch at the house radius, perturbed by a small head.   [N: float, grids]
# Hypothesis: f = 1 + c1 z^j + e z^(j+r) mod z^(j+r+1), 0 < r < j, rho = r/j (first two asymmetric coefficients; nothing between).
# Symmetric part below j + r off {j}: l_m = kap_m s_m, lam^2 = sum l_m^2.  y = l_r, y' = l_(j-r) (single head coefficients, first order).
#   Psi_j = X1 + O2,  Psi_r = -y + O2,  Psi_(j-r) = -y' + O2,  Psi_(j+r) = Xr - y X1 + O2;  O2 errors bounded by G lam^2 (times 1 + 2|X1| for the last).
#   X1 = c1 e^u - 2 sinh(u) sg1/tau,  Xr = e e^(u(1+rho)) - 2 sinh(u(1+rho)) sgr/((1+rho) tau),  sg1 = s_j/d, sgr = s_(j+r)/d.
# Test: compression of the Toeplitz matrix of Psi/G to the indices {0, r, j, j+r} is a contraction (exact for the sparse jet):
#   sigma_max(C) <= 1 + 3.54 lam^2.   Caps: single certified caps on sg1 and sgr.  Dold: s_j and s_(j+r) within sqrt(D) lam d/(2L) of multiples of j, j+r.
from lib import *
import e20, e23, sys
def smax(g,pr,pjr,a,b):
    n=len(b); C=np.zeros((n,4,4))
    C[:,0,0]=C[:,1,1]=C[:,2,2]=C[:,3,3]=g
    C[:,1,0]=pr; C[:,3,2]=pr; C[:,2,1]=pjr; C[:,2,0]=a; C[:,3,1]=a; C[:,3,0]=b
    return np.linalg.svd(C,compute_uv=False)[:,0]
def alive(tau,f,rho,lam,omega=None,c1s=(1,-1),es=(1,-1,2,-2,3,-3),ns=101,ny=7):
    Lv=LB*f; u=tau*Lv; G=math.exp(Lv); g=1/G; ur=u*(1+rho)
    cap1=e23.lamcap(math.exp(u)); capr=e23.lamcap(math.exp(ur)); slack=3.54*lam*lam+lam**3
    dres=math.sqrt(2**omega-1)*lam/(2*Lv) if omega is not None else None
    s1=np.linspace(-cap1,cap1,ns)
    if dres is not None: s1=s1[np.abs(s1-tau*np.round(s1/tau))<=dres+2*cap1/(ns-1)]
    if len(s1)==0: return False
    ys=np.linspace(-lam,lam,ny) if lam>0 else np.array([0.0])
    for c1 in c1s:
        X1=c1*math.exp(u)-2*math.sinh(u)*s1/tau
        for y in ys:
            rem=math.sqrt(max(lam*lam-y*y,0))
            for yp in ([0.0] if rem==0 else [-rem,0.0,rem]):
                a=X1*g; n=len(a); pr=np.full(n,-y*g); pjr=np.full(n,-yp*g)
                # allowed b = Psi_(j+r)/G : union over e and sgr in the cap (and Dold) of (e E - K sgr - y X1)/G
                K=2*math.sinh(ur)/((1+rho)*tau); E=math.exp(ur); tr=(1+rho)*tau
                ivs=[]
                for e in es:
                    if dres is None: ivs.append((e*E-K*capr,e*E+K*capr))
                    else:
                        for nn in range(int(math.floor(-capr/tr))-1,int(math.ceil(capr/tr))+2):
                            lo=max(-capr,nn*tr-dres); hi=min(capr,nn*tr+dres)
                            if lo<=hi: ivs.append((e*E-K*hi,e*E-K*lo))
                best=np.full(n,9.0)
                for lo,hi in ivs:
                    L0=(lo-y*X1)*g; H0=(hi-y*X1)*g           # arrays
                    A=L0.copy(); B=H0.copy()
                    for _ in range(28):                       # sigma_max is convex in b: ternary search
                        m1=A+(B-A)/3; m2=B-(B-A)/3
                        v1=smax(g,pr,pjr,a,m1); v2=smax(g,pr,pjr,a,m2)
                        A=np.where(v1<=v2,A,m1); B=np.where(v1<=v2,m2,B)
                    best=np.minimum(best,smax(g,pr,pjr,a,(A+B)/2))
                if (best<=1+slack).any(): return True
    return False
if __name__=="__main__":
    fs=(1.0,0.94)
    print("irregular branch: threshold lam_irr (dead for lam <= value), rows tau, columns rho = r/j;  omega = None (no Dold), 1, 2",flush=True)
    for om in (None,1):
        print("omega =",om,flush=True)
        for tau in (0.056,0.1,0.145,0.19,0.235,0.265,0.288):
            row=[]
            for rho in (1/3,0.5,2/3):
                ff=[f for f in fs if LB*f>=math.log(1.349716)/(1-tau)]
                def any_alive(lam): return any(alive(tau,f,rho,lam,om) for f in ff)
                if any_alive(0.0): row.append("alive@0"); continue
                lo,hi=0.0,0.6
                for _ in range(6):
                    mid=(lo+hi)/2
                    if any_alive(mid): hi=mid
                    else: lo=mid
                row.append("%.3f"%lo)
            print("  tau %.3f :"%tau,"  ".join(row),flush=True)
