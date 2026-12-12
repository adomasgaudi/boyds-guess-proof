# E11: range from Theorem H2 (asymptotic in d; tau=j/d, t=k/d).  [N]
# counterexample needs  kap_j|s_j| + G*E*||l|| > R^j-(G-1/G);  worst case L=L_B.
from lib import *
L=LB; G=theta**1.5; lt=math.log(theta)
def Omega(nu,x):   # N = nu*d
    return 2*L*L*(1+4*L*nu)*(1+4*nu*x/math.e)-2*x*x
def omegas(tau,x):
    b1=b0=1e9
    us=[i/200 for i in range(1,201)]
    for mult in (0.25,0.5,1,2,3,4,6,8,12,20,40):
        nu=mult*tau; Om=max(Omega(nu,x),0)
        b1=min(b1,max(u**4*math.exp(u*tau/nu+2*L*tau*u) for u in us)*Om)
        b0=min(b0,max(u**2*math.exp(u*tau/nu+2*L*tau*u) for u in us)*Om)
    return math.sqrt(b1),math.sqrt(b0)
def I(Lr,g): return 1/(2*g)-(1-math.exp(-2*g*Lr))/(4*g*g*Lr)
def Ahat(tau,t,x,useT):
    best=2*x
    if useT:
        for Lr in (2.5,3,3.6,4,5,6,8):
            if tau>Lr/2: continue
            D=(2/Lr)*(2*((1-t)*I(Lr,L)+t*I(Lr,x/t))-1)
            if 1-4*tau/Lr>0: best=min(best,(2*x-D)/(1-4*tau/Lr))
    return best
def lhs(tau,t,x,useT):
    K=2*math.sinh(tau*L)/tau
    w1,w0=omegas(tau,x); Ah=Ahat(tau,t,x,useT); B=tau*Ah
    m2=0; m1=K*1.25293*(math.sqrt(B)+tau*w1)          # first-order (H*), second-order (H2)
    for i in range(101):
        al=B*i/100; rr=math.sqrt(max(B-al,0))
        m2=max(m2,K*(math.sqrt(al)+tau*w1)+G*K*K*(rr+tau*w1)*(rr+tau*w0))
    return min(m1,m2),m1,m2
def ok(tau,useT,tfix=None):
    thr=math.exp(tau*L)-theta**-0.5
    ts=[tfix] if tfix else [tau+(1/3-tau)*i/8 for i in range(9)]
    for t in ts:
        xmax=L*(1-t)
        for i in range(41):
            x=lt+(xmax-lt)*i/40
            if lhs(tau,t,x,useT)[0]>thr: return False
    return True
for useT in (False,True):
    lo,hi=0.005,0.3
    for _ in range(30):
        mid=(lo+hi)/2
        if ok(mid,useT): lo=mid
        else: hi=mid
    print("Lemma T" if useT else "Lemma E only","border tau =",lo,"= 1/%.2f"%(1/lo))
tau=1/20; print("terms at tau=1/20, t=tau, x=L(1-t):",lhs(tau,tau,L*(1-tau),True),"thr",math.exp(tau*L)-theta**-0.5)
