# E36: the coherence form of the perturbed tree.   [N]
# Exact (hypothesis L2j): Psi_j = X1 + C1, Psi_2j = X2 + X1^2/2 + X1 C1 + C2, with C1 = [z^j] exp(-l), C2 = [z^2j] exp(-l),
# l = sum_{m<2j, m != j} l_m z^m.  The head enters ONLY through (C1, C2).  Alive region in the (C1, C2) plane, per tau.
from lib import *
import e23, e26, sys
def alive_pt(tau,f,C1,C2,K,c1s=(1,-1,2,-2),c2s=range(-8,9),ns=241):
    Lv=LB*f; u=tau*Lv; G=math.exp(Lv); S=G-1/G
    s1lo=min(-h for y1,y2,h in K if abs(y2)<1e-9 and y1<0); s1hi=min(h for y1,y2,h in K if abs(y2)<1e-9 and y1>0)
    for c1 in c1s:
        for i in range(ns):
            s1=s1lo+(s1hi-s1lo)*i/(ns-1); sl=e26.slice2(K,s1)
            if sl is None: continue
            X1=c1*math.exp(u)-2*math.sinh(u)*s1/tau; P1=X1+C1
            if abs(P1)>S: continue
            g0=e23.schur([1/G,P1/G,0.0]); g1=e23.schur([1/G,P1/G,1.0/G])
            if len(g0)<3 or len(g1)<3: continue
            al=g0[2]; be=g1[2]-g0[2]; lo,hi=sorted([(-1-al)/be,(1-al)/be])
            xlo=lo-X1*X1/2-X1*C1-C2; xhi=hi-X1*X1/2-X1*C1-C2
            for c2 in c2s:
                base=(c2-c1*c1/2)*math.exp(2*u)
                a,b=sorted([(base-xhi)*tau/math.sinh(2*u),(base-xlo)*tau/math.sinh(2*u)])
                if max(a,sl[0])<=min(b,sl[1]): return (c1,c2)
    return None
if __name__=="__main__":
    fs=(1.0,0.97,0.94,0.9)
    print("tau : least |C1| alive along C2 = 0 (sign +, sign -) ; least |C2| alive along C1 = 0 (+, -) ; branch (c1,c2) found",flush=True)
    for tau in (0.056,0.1,0.145,0.19,0.235,0.265,0.288):
        Ks={f:e26.Kpoly(tau,tau*LB*f) for f in fs if LB*f>=math.log(1.349716)/(1-tau)}
        def first(dir1,dir2):
            lo,hi=0.0,0.5; br=None
            def any_(r):
                for f,K in Ks.items():
                    b=alive_pt(tau,f,dir1*r,dir2*r,K)
                    if b: return b
                return None
            if not any_(hi): return (None,None)
            for _ in range(8):
                mid=(lo+hi)/2; b=any_(mid)
                if b: hi=mid; br=b
                else: lo=mid
            return (round(hi,4),br)
        print("%.3f : C1+ %s  C1- %s | C2+ %s  C2- %s"%(tau,first(1,0),first(-1,0),first(0,1),first(0,-1)),flush=True)
