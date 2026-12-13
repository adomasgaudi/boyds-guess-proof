# E26: perturbed empty-head tree, depth 2, for every j at once.   [N: float, grids]
# Hypothesis on P: f = eps P/P* = 1 + c1 z^j + c2 z^{2j} mod z^{2j+1} (asymmetric part on the lattice j up to 2j).
# The symmetric part off the lattice (head m<j and j<m<2j) is arbitrary, of size lam^2 = sum l_m^2, l_m = kap_m s_m.
# Rotation average: sum_i Psi_{ij} y^i is bounded by G, so the Schur test applies to (1, Psi_j, Psi_2j) alone.
# Newton + Littlewood-Paley (as in H2):  Psi_j = X1 - F1,  Psi_2j = X2 + X1 Psi_j/2 - F2,  F1^2 + F2^2 <= G^2 lam^2,
#   X1 = c1 e^u - 2 sinh(u) sg1/tau,  X2 = (c2 - c1^2/2) e^{2u} - sinh(2u) sg2/tau,  sg_i = s_{ij}/d  (real, not quantised here).
# Caps: (sg1, sg2) in K(tau, L) = polygon from the joint cap of beta = alpha^j (two moments, split lemma).
from lib import *
from scipy.optimize import linprog
import e19, e23, e25, sys
QL=e19.QL
def Kpoly(tau,u,ndir=40,ng=400):
    rho=math.exp(u); w=1-tau; nq=len(QL)
    Y1,A1=e25.circ(1.0,ng,2); Yr,Ar=e25.circ(rho,ng,2); z=np.zeros((ng,1)); o=np.ones((ng,1))
    ph2=np.linspace(0,math.pi,4001); out=[]
    for kdir in range(ndir):
        th=2*math.pi*kdir/ndir; y=np.array([math.cos(th),math.sin(th)])
        A=np.vstack([np.hstack([A1,-o,z]),np.hstack([Ar,z,-o])]); b=np.concatenate([-(Y1@y),-(Yr@y)])
        r=linprog(c=[0]*nq+[1-w,w],A_ub=A,b_ub=b,bounds=[(0,None)]*nq+[(None,None)]*2,method='highs')
        c=r.x[:nq]; act=[k for k in range(nq) if c[k]>1e-12]
        def mx(rad):
            g=rad*np.exp(1j*ph2)
            return float((y[0]*np.real(g)+y[1]*np.real(g*g)+sum(c[k]*np.log(np.maximum(np.abs(np.polyval(QL[k],g)),1e-30)) for k in act)).max())
        l1,lr=mx(1.0),mx(rho); out.append((y[0],y[1],(1-w)*l1+w*max(l1,lr)))
    return out
def slice2(K,s1):
    lo,hi=-9.0,9.0
    for y1,y2,h in K:
        r=h-y1*s1
        if abs(y2)<1e-12:
            if r<0: return None
        elif y2>0: hi=min(hi,r/y2)
        else: lo=max(lo,r/y2)
    return (lo,hi) if lo<=hi else None
def alive(tau,f,lam,K,c1s=(1,-1,2,-2),c2s=range(-8,9),ns=161,nf=11,second=False,omega=None):
    # omega: Dold residue with D = 2^omega - 1 squarefree-cofactor proper divisors: s_j within sqrt(D) lam d/(2L) of a multiple of j,
    #        s_2j - s_j within the same of a multiple of 2j (all other divisors of 2j are below j)
    # second=True: second-order error box |F1| <= G lam^2, |F2| <= G (1+|X1|) lam^2  (H2(i) applied to the off-lattice coefficients)
    Lv=LB*f; u=tau*Lv; G=math.exp(Lv); S=G-1/G; rad=G*lam*lam if second else G*lam
    s1lo=min(-h for y1,y2,h in K if abs(y2)<1e-9 and y1<0); s1hi=min(h for y1,y2,h in K if abs(y2)<1e-9 and y1>0)
    hits=[]
    dres=math.sqrt(2**omega-1)*lam/(2*Lv) if omega else None      # in units of d
    for c1 in c1s:
        for i in range(ns):
            s1=s1lo+(s1hi-s1lo)*i/(ns-1); sl=slice2(K,s1)
            if sl is None: continue
            if dres is not None and abs(s1-tau*round(s1/tau))>dres+(s1hi-s1lo)/(ns-1): continue
            X1=c1*math.exp(u)-2*math.sinh(u)*s1/tau
            for k in range(nf):
                F1=-rad+2*rad*k/(nf-1) if rad>0 else 0.0
                P1=X1-F1
                if abs(P1)>S: continue
                g0=e23.schur([1/G,P1/G,0.0]); g1=e23.schur([1/G,P1/G,1.0/G])
                if len(g0)<3 or len(g1)<3: continue
                al=g0[2]; be=g1[2]-g0[2]                    # gamma_2 = al + be*Psi_2j
                lo,hi=sorted([(-1-al)/be,(1-al)/be])
                r2=G*(1+abs(X1))*lam*lam if second else math.sqrt(max(rad*rad-F1*F1,0))
                xlo=lo-X1*P1/2-r2; xhi=hi-X1*P1/2+r2         # allowed X2
                for c2 in c2s:
                    base=(c2-c1*c1/2)*math.exp(2*u)
                    a,b=sorted([(base-xhi)*tau/math.sinh(2*u),(base-xlo)*tau/math.sinh(2*u)])   # allowed sg2
                    A,B=max(a,sl[0]),min(b,sl[1])
                    if A>B: continue
                    if dres is not None:
                        okd=False
                        for nn in range(int(math.floor((A-s1-dres)/(2*tau))),int(math.ceil((B-s1+dres)/(2*tau)))+1):
                            if max(A,s1+2*tau*nn-dres)<=min(B,s1+2*tau*nn+dres): okd=True; break
                        if not okd: continue
                    hits.append((c1,c2,round(s1,4),round(A,4)))
                if nf==1 or rad==0: break
    return hits
if __name__=="__main__":
    fs=(1.0,0.97,0.94,0.9,0.85,0.8)
    lams=(0.0,0.02,0.05,0.1,0.15,0.2,0.3,0.4)
    print("tau : smallest lam on the list with a surviving point (over G); survivors' (c1,c2) at that lam")
    for tau in (0.056,0.07,0.085,0.1,0.115,0.13,0.145,0.16,0.175,0.19,0.205,0.22,0.235,0.25,0.265,0.28,0.288):
        res=None
        Ks={f:Kpoly(tau,tau*LB*f) for f in fs if LB*f>=math.log(1.349716)/(1-tau)}
        for lam in lams:
            got=set()
            for f,K in Ks.items():
                for h in alive(tau,f,lam,K): got.add((h[0],h[1],f))
            if got: res=(lam,sorted(set((a,b) for a,b,_ in got)),max(f for _,_,f in got),min(f for _,_,f in got)); break
        print("%.3f"%tau,":",res,flush=True)
