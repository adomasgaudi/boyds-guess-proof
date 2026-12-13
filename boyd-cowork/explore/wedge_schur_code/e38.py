# E38: does the coherence bound close the regular branch at SECOND order?   [N; d -> infinity form, L = L_B, worst x, t]
# Second order: C1 = (1/2)(l*l)_j, C2 = (1/2)(l*l)_2j.  Weighted Cauchy-Schwarz with the energy weights 1/m:
#   |(l*l)_j| <= kap_j^2 (j/2) sum_{m<j} s_m^2/m,     |(l*l)_2j| <= kap_2j^2 (2j/2) sum_{m<2j, m != j} s_m^2/m.
#   sum s_m^2/m <= ( sqrt(d Ahat) + sqrt(sum O_m^2/m) )^2,  sum_{m<=N} O_m^2/m = sum m (O_m/m)^2 <= N max_u (u r1^-m) Omega   (Lemma C).
# b1, b2 := these bounds for |C1|, |C2|.  mu(tau) := largest factor such that the box |C1| <= mu b1, |C2| <= mu b2 is dead in the tree.
import io,contextlib,math,sys
with contextlib.redirect_stdout(io.StringIO()):
    import e11
from e11 import L,G,Ahat,Omega,theta
from lib import LB
import e23,e26
lt=math.log(1.349716)
def Opart(tau,x):      # (1/d) sum_{m<=N} O_m^2/m <= tau' * min_nu max_u u e^{..} Omega,  N = tau' d
    best=1e9; us=[i/100 for i in range(1,101)]
    for mult in (0.5,1,2,3,4,6,8,12,20):
        nu=mult*tau; best=min(best,max(u*math.exp(u*tau/nu+2*L*tau*u) for u in us)*max(Omega(nu,x),0))
    return tau*best
def bounds(tau):
    b1=b2=0
    for t in [tau+(0.289-tau)*i/3 for i in range(4)]:
        xs=[lt+(L*(1-t)-lt)*i/5 for i in range(6)] if L*(1-t)>lt else [L*(1-t)]
        for x in xs:
            K1=2*math.sinh(tau*L)/tau; K2=2*math.sinh(2*tau*L)/(2*tau)
            E1=(math.sqrt(Ahat(tau,t,x,True))+math.sqrt(Opart(tau,x)))**2
            E2=(math.sqrt(Ahat(2*tau,t,x,True))+math.sqrt(Opart(2*tau,x)))**2
            b1=max(b1,0.5*K1*K1*(tau/2)*E1); b2=max(b2,0.5*K2*K2*tau*E2)
    return b1,b2
def alive_box(tau,f,B1,B2,K,ns=241,nf=13,c1s=(1,-1,2,-2),c2s=range(-8,9)):
    Lv=LB*f; u=tau*Lv; Gv=math.exp(Lv); S=Gv-1/Gv
    s1lo=min(-h for y1,y2,h in K if abs(y2)<1e-9 and y1<0); s1hi=min(h for y1,y2,h in K if abs(y2)<1e-9 and y1>0)
    for c1 in c1s:
        for i in range(ns):
            s1=s1lo+(s1hi-s1lo)*i/(ns-1); sl=e26.slice2(K,s1)
            if sl is None: continue
            X1=c1*math.exp(u)-2*math.sinh(u)*s1/tau
            for k in range(nf):
                C1=-B1+2*B1*k/(nf-1); P1=X1+C1
                if abs(P1)>S: continue
                g0=e23.schur([1/Gv,P1/Gv,0.0]); g1=e23.schur([1/Gv,P1/Gv,1.0/Gv])
                if len(g0)<3 or len(g1)<3: continue
                al=g0[2]; be=g1[2]-g0[2]; lo,hi=sorted([(-1-al)/be,(1-al)/be])
                xlo=lo-X1*X1/2-X1*C1-B2; xhi=hi-X1*X1/2-X1*C1+B2
                for c2 in c2s:
                    base=(c2-c1*c1/2)*math.exp(2*u)
                    a,b=sorted([(base-xhi)*tau/math.sinh(2*u),(base-xlo)*tau/math.sinh(2*u)])
                    if max(a,sl[0])<=min(b,sl[1]): return True
    return False
fs=(1.0,0.97,0.94,0.9)
print("tau   b1 = bound for |C1|   b2 = bound for |C2|   mu (box mu*(b1,b2) dead)   closes at second order?",flush=True)
for tau in (0.056,0.07,0.085,0.1,0.115,0.13,0.145,0.16,0.175,0.19,0.205,0.22,0.235,0.25,0.265,0.288):
    b1,b2=bounds(tau)
    Ks={f:e26.Kpoly(tau,tau*LB*f) for f in fs if LB*f>=lt/(1-tau)}
    lo,hi=0.0,8.0
    for _ in range(8):
        mid=(lo+hi)/2
        if any(alive_box(tau,f,mid*b1,mid*b2,K) for f,K in Ks.items()): hi=mid
        else: lo=mid
    print("%.3f   %.4f   %.4f   %.2f   %s"%(tau,b1,b2,lo,"YES" if lo>=1 else "no"),flush=True)
