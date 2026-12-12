import numpy as np, math, random
from scipy.optimize import brentq
rng=random.Random(3)
theta=1.3247179572447460; B=theta**1.5; b=math.log(B); phi=(1+5**.5)/2
def ustar(a):
    f=lambda u:(1+u**a)*(1-u*u)-u
    us=np.linspace(1e-6,1-1e-9,200001); v=f(us); idx=np.where(np.sign(v[:-1])!=np.sign(v[1:]))[0]
    return brentq(f,us[idx[-1]],us[idx[-1]+1],xtol=1e-15), len(idx)
print('1/u*:',{a:round(1/ustar(a)[0],5) for a in (0.01,0.5,1,1.5,2,3,5,10,100)}, ' a->0 limit',4/(17**.5-1),'phi',phi)
print('number of roots of the u*-equation in (0,1) for a grid of a:',set(ustar(a)[1] for a in np.linspace(0.01,20,400)))
# window where P4 + (3.1) fails
aa=np.linspace(0.01,30,300000); gap=np.array([math.log(1/ustar(a)[0])*(a+2)/(a+1)-b for a in aa[::30]]); A=aa[::30]
neg=A[gap<0]; print('P4 route fails for N/k in [%.4f, %.4f], worst gap %.5f at %.3f'%(neg.min(),neg.max(),gap.min(),A[gap.argmin()]),' gap at a=1:',math.log(theta)*1.5-b)
def fam(N,k,c,cp):
    d=N+2*k; co=[0]*(d+1); co[N+2*k]+=1; co[N]-=1; co[2*k]-=c; co[k]-=cp; co[0]+=c; return co
viol=0;n=0;sharp1=[];
for d in range(3,61):
    for k in range(1,(d-1)//2+1):
        N=d-2*k; us=ustar(N/k)[0]
        for c in (1,-1):
            for cp in (1,-1):
                r=np.roots(fam(N,k,c,cp)[::-1]); a=np.abs(r); ins=a[a<1]; n+=1
                if (ins**k).max()>us+1e-9: viol+=1
                M=np.prod(a[a>1])
                if M<1/us-1e-9: viol+=1
                if k==1: sharp1.append((abs(M-1/us),N,c,cp))
print('P4: members',n,'violations',viol)
import collections; cs=collections.Counter(); 
for s,N,c,cp in sharp1: cs[(N%2,c,cp,s<1e-9)]+=1
print('P4 sharpness for k=1 by (N parity,c,c\',sharp?):',sorted(cs.items()))
for (N,k) in ((1,1),(2,1),(3,1)):
    for c in (1,-1):
        for cp in (1,-1):
            r=np.abs(np.roots(fam(N,k,c,cp)[::-1])); print((N,k,c,cp),'M=%.5f'%np.prod(r[r>1]),'1/u*=%.5f'%(1/ustar(N/k)[0]),end=' | ')
    print()
# ---- Proposition 5: identity on class members built from (L, positive masses), C cyclotomic squarefree, any m_0
import sympy as sp; x=sp.symbols('x')
def cycr(n): return [complex(sp.N(sp.exp(2*sp.pi*sp.I*sp.Rational(a,n)))) for a in range(n) if math.gcd(a,n)==1]
mx=0;cnt=0;bfail=0; lowfail=0
T=np.exp(2j*np.pi*(np.arange(1<<15)+.5)/(1<<15))
for trial in range(400):
    k=rng.randint(1,4); ns=rng.sample([1,2,3,4,5,6,7,8,9,10,12],rng.randint(1,3)); zs=[]; ms=[]
    for nn in ns:
        m=rng.uniform(.1,3)
        for w in cycr(nn): zs.append(w); ms.append(m)
    zs=np.array(zs); ms=np.array(ms); N=len(zs); d=N+2*k; sigma=rng.choice([1,-1])
    pure=rng.random()<.5
    l=[0.0]*(k-1)+[2*sigma] if pure else [2*rng.randint(-2,2) for _ in range(k-1)]+[2*sigma]
    Lf=lambda z: sum(l[i-1]*(z**i-z**-i) for i in range(1,k+1)); Hf=lambda z: sum(m*(w+z)/(w-z) for m,w in zip(ms,zs))
    C=np.real(np.poly(zs))
    pts=1.5*np.exp(2j*np.pi*(np.arange(d+1)+.3)/(d+1)); Pv=sigma*pts**k*np.polyval(C,pts)*(1+Lf(pts)+Hf(pts))/2
    co=np.linalg.solve(np.vander(pts,d+1),Pv).real; r=np.abs(np.roots(co))
    if int((r<1).sum())!=k: bfail+=1; continue
    logM=np.log(r[r>1]).sum(); m0=ms.sum()
    LT=Lf(T); HT=Hf(T); beta=(HT-1)/(HT+1); q=LT/(2+LT); lr=(LT/1j).real
    logML=np.mean(.5*np.log(1+lr**2/4)); kap=np.abs(lr).max()/math.sqrt(4+np.abs(lr).max()**2)
    rhs=logML+math.log((m0+1)/2)+np.mean(np.log(np.abs(1-beta*q)))
    mx=max(mx,abs(logM-rhs)); cnt+=1
    if np.abs(np.abs(beta)-1).max()>1e-6 or np.abs(beta*q).max()>kap+1e-9 or logML<.5*math.log(2)-1e-9: lowfail+=1
    Mlow=math.exp(logML)*(m0+1)/2*(1-kap); Mhi=math.exp(logML)*(m0+1)/2*(1+kap)
    if not (Mlow-1e-6<=math.exp(logM)<=Mhi+1e-6): lowfail+=1
    if pure and abs(math.exp(logML)-phi)>1e-6: lowfail+=1
print('P5: members',cnt,'count failures',bfail,'max identity error',mx,'bound failures',lowfail)
print('pure L constant phi(1-2/sqrt5)/2 =',phi*(1-2/5**.5)/2,' times 18 =',phi*(1-2/5**.5)/2*18,' times 16 =',phi*(1-2/5**.5)/2*16,' B=',B)
# Cauchy ratio (fixed)
def lc(m,M=4096):
    v=np.exp(2j*np.pi*np.arange(M)/M); return np.fft.fft(((v*v-1)/(v*v-v-1))**m)/M
MU={1.0:0.8944272,0.9:0.8996422,0.85:0.9079447,0.8:0.9265213}; worst=0
for k in (1,3,5,7,9):
    for N in (1,3,5,7,9,11,15,21,27):
        if math.gcd(N,k)!=1: continue
        for mp_ in range(1,60):
            cf=abs(lc(k*mp_)[(-N*mp_)%4096])
            for rho,mu in MU.items():
                bd=(rho**N*mu**k)**mp_
                if bd>1e-9: worst=max(worst,cf/bd)
print('max |Laurent coef|/Cauchy bound:',worst)
