import numpy as np, math, mpmath as mp
from scipy.optimize import minimize_scalar
mp.mp.dps=40
theta=mp.findroot(lambda x:x**3-x-1,1.32); b=1.5*mp.log(theta); B=mp.exp(b); phi=(1+mp.sqrt(5))/2
bf=float(b); lp=float(mp.log(phi))
print('theta',theta,'B',B,'b',b,'logphi',lp)
print('4sinh(b/2)',mp.nstr(4*mp.sinh(b/2),10),' tanh(b/2)',mp.nstr(mp.tanh(b/2),6))
# Y(t) monotone check
ts=np.linspace(0,0.5,100001); Y=(np.exp(bf*(1-2*ts))+1)*2*np.sinh(bf*ts); print('Y monotone',bool(np.all(np.diff(Y)>0)),'Ymax',Y.max())
def q(v): return (v*v-1)/(v*v-v-1)
def mu(rho):
    t=np.linspace(0,2*np.pi,400001); f=np.abs(q(rho*np.exp(1j*t)))
    i=f.argmax(); h=t[1]-t[0]
    r=minimize_scalar(lambda s:-abs(q(rho*np.exp(1j*s))),bounds=(t[i]-h,t[i]+h),method='bounded',options={'xatol':1e-14})
    # Lipschitz upper bound: |d/dt q| <= rho*max|q'|
    dq=np.abs(np.gradient(q(rho*np.exp(1j*t)),h)).max()
    return -r.fun, f.max()+dq*h/2
MU={}
for r in (1.0,0.9,0.85,0.8):
    m,ub=mu(r); MU[r]=ub; print('mu(%.2f)=%.7f  rigorous-ish upper bound %.7f'%(r,m,ub))
print('2/sqrt5',2/math.sqrt(5))
f9=lambda k: lp+math.log(1-MU[1.0]**k)/k
print('k=9 rho=1:',f9(9),' k=7:',f9(7),'k=8',f9(8),' increasing k=9..200:',all(f9(k+1)>f9(k) for k in range(9,200)))
def bnd(N,k,rs=(1.0,0.9,0.85,0.8)):
    best=-9
    for r in rs:
        x=r**N*MU[r]**k
        if x<1: best=max(best,lp+math.log(1-x)/k)
    return best
exc=[];mm=9
for k in (1,3,5,7):
    Ns=[N for N in range(1,400) if bnd(N,k,(0.9,))>=bf]
    Nk=Ns[0]; assert Ns==list(range(Nk,400))
    print('k',k,'rho=.9 threshold N>=',Nk, 'value at threshold',bnd(Nk,k,(0.9,)))
    for N in range(1,Nk,2):
        if math.gcd(N,k)!=1: continue
        m=bnd(N,k)-bf*(N+k)/(N+2*k)
        if m<=0: exc.append((N,k))
        else: mm=min(mm,m)
print('exceptions',exc,'min margin',mm)
# full independent scan: ALL odd coprime (N,k), k<=41, N<=400, using best rho: which fail?
fail=[(N,k) for k in range(1,42,2) for N in range(1,400,2) if math.gcd(N,k)==1 and bnd(N,k)-bf*(N+k)/(N+2*k)<=0]
print('all failing odd coprime pairs k<=41,N<400:',fail)
def fam(N,k,c,cp):
    d=N+2*k; co=[0]*(d+1); co[N+2*k]+=1; co[N]-=1; co[2*k]-=c; co[k]-=cp; co[0]+=c; return co
for (N,k) in exc:
    co=fam(N,k,1,-1); d=N+2*k
    r=mp.polyroots(co[::-1],maxsteps=1000,extraprec=400); H=max(abs(z) for z in r)
    print((N,k),'G=',mp.nstr(H**d,11),'G-B',mp.nstr(H**d-B,5),'k_in',sum(1 for z in r if abs(z)<1))
