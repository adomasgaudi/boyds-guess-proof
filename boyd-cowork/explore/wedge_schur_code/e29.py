# E29: perturbed tree, depth 3, on the Boyd-series branch f = 1 + c1 z^j + 0 z^{2j} + c3 z^{3j} mod z^{3j+1} (c1 = +-1).   [N]
# Psi_j = X1 - F1;  Psi_2j = X2 + X1 Psi_j/2 - F2;  Psi_3j = X3 + (2/3) X2 Psi_j + (1/3) X1 Psi_2j - F3;  |F| <= G lam
# X_i = phi_i e^{iu} - 2 sinh(iu) sg_i/(i tau),  phi = log-coefficients of 1 + c1 y + c2 y^2 + c3 y^3;  (sg1,sg2,sg3) in K3 (joint cap, 3 moments).
from lib import *
from scipy.optimize import linprog
import e19, e23, e25, sys
QL=e19.QL
def K3(tau,u,ng=400,nd=140):
    rho=math.exp(u); w=1-tau; nq=len(QL)
    Y1,A1=e25.circ(1.0,ng,3); Yr,Ar=e25.circ(rho,ng,3); z=np.zeros((ng,1)); o=np.ones((ng,1))
    A=np.vstack([np.hstack([A1,-o,z]),np.hstack([Ar,z,-o])])
    ph2=np.linspace(0,math.pi,3001); H=[]
    dirs=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
    ga=(1+5**0.5)/2
    for i in range(nd):
        zc=1-2*(i+0.5)/nd; r=math.sqrt(1-zc*zc); th=2*math.pi*i/ga; dirs.append((r*math.cos(th),r*math.sin(th),zc))
    for y in dirs:
        y=np.array(y); b=np.concatenate([-(Y1@y),-(Yr@y)])
        r=linprog(c=[0]*nq+[1-w,w],A_ub=A,b_ub=b,bounds=[(0,None)]*nq+[(None,None)]*2,method='highs')
        c=r.x[:nq]; act=[k for k in range(nq) if c[k]>1e-12]
        def mx(rad):
            g=rad*np.exp(1j*ph2)
            return float((sum(y[i]*np.real(g**(i+1)) for i in range(3))+sum(c[k]*np.log(np.maximum(np.abs(np.polyval(QL[k],g)),1e-30)) for k in act)).max())
        l1,lr=mx(1.0),mx(rho); H.append((y[0],y[1],y[2],(1-w)*l1+w*max(l1,lr)))
    return np.array(H)
def gam_affine(pre,G):       # last Schur parameter as affine function of the last coefficient
    g0=e23.schur([p/G for p in pre]+[0.0]); g1=e23.schur([p/G for p in pre]+[1.0/G])
    if len(g0)<len(pre)+1 or len(g1)<len(pre)+1: return None
    al=g0[-1]; be=g1[-1]-g0[-1]
    return sorted([(-1-al)/be,(1-al)/be])
def alive(tau,f,lam,H,c1,c3,ns=81,nf=7,np2=9):
    Lv=LB*f; u=tau*Lv; G=math.exp(Lv); S=G-1/G; rad=G*lam
    c2=0; ph=[0,c1,c2-c1*c1/2,c3-c1*c2+c1**3/3]
    s1lo=-H[1,3]; s1hi=H[0,3]
    for i in range(ns):
        s1=s1lo+(s1hi-s1lo)*i/(ns-1)
        X1=ph[1]*math.exp(u)-2*math.sinh(u)*s1/tau
        for k in range(nf):
            F1=(-rad+2*rad*k/(nf-1)) if rad>0 else 0.0
            P1=X1-F1
            if abs(P1)>S: continue
            I2=gam_affine([1.0,P1],G)
            if I2 is None: continue
            for q in range(np2):
                P2=I2[0]+(I2[1]-I2[0])*(q+0.5)/np2
                I3=gam_affine([1.0,P1,P2],G)
                if I3 is None: continue
                r2=math.sqrt(max(rad*rad-F1*F1,0))
                for k2 in range(nf):
                    F2=(-r2+2*r2*k2/(nf-1)) if r2>0 else 0.0
                    X2=P2-X1*P1/2+F2
                    s2=(ph[2]*math.exp(2*u)-X2)*tau/math.sinh(2*u)
                    r3=math.sqrt(max(rad*rad-F1*F1-F2*F2,0))
                    xlo=I3[0]-(2/3)*X2*P1-(1/3)*X1*P2-r3; xhi=I3[1]-(2/3)*X2*P1-(1/3)*X1*P2+r3
                    a,b=sorted([(ph[3]*math.exp(3*u)-xhi)*3*tau/(2*math.sinh(3*u)),(ph[3]*math.exp(3*u)-xlo)*3*tau/(2*math.sinh(3*u))])
                    rest=H[:,3]-H[:,0]*s1-H[:,1]*s2; y3=H[:,2]
                    if (rest[np.abs(y3)<1e-9]<0).any(): continue
                    hi=min(b,(rest[y3>1e-9]/y3[y3>1e-9]).min()); lo=max(a,(rest[y3<-1e-9]/y3[y3<-1e-9]).max())
                    if lo<=hi: return True
                    if r2==0: break
            if rad==0: break
    return False
if __name__=="__main__":
    fs=(1.0,0.985,0.97,0.94,0.9)
    print("tau   lam0 at depth 3 on the Boyd branch (c1=+-1, c2=0, any c3 in -3..3); first surviving c3",flush=True)
    for tau in (0.056,0.1,0.145,0.175,0.205,0.235,0.265,0.288):
        Hs={f:K3(tau,tau*LB*f) for f in fs if LB*f>=math.log(1.349716)/(1-tau)}
        def who(lam): return sorted(set((c1,c3) for f,H in Hs.items() for c1 in (-1,1) for c3 in range(-3,4) if alive(tau,f,lam,H,c1,c3)))
        w0=who(0.0)
        if w0: print("%.3f alive at lam=0:"%tau,w0,flush=True); continue
        lo,hi=0.0,0.4; g=None
        for _ in range(6):
            mid=(lo+hi)/2; a=who(mid)
            if a: hi=mid; g=a
            else: lo=mid
        print("%.3f  %.4f  %s"%(tau,lo,g),flush=True)
