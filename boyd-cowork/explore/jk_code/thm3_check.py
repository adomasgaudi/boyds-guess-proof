# Numeric constants and finite list for Theorem 3 (five-term family) of BOYD-JK.md.  Runs in ~2 s.
import numpy as np, math, mpmath as mp
mp.mp.dps=40
theta=mp.findroot(lambda x:x**3-x-1,1.32); b=1.5*mp.log(theta); B=mp.e**b; phi=(1+mp.sqrt(5))/2
bf=float(b); lp=float(mp.log(phi))
beta=np.linspace(0,2*np.pi,2000001)
def mu(rho):
    v=rho*np.exp(1j*beta); return float(np.abs((v*v-1)/(v*v-v-1)).max())
RH=[1.0,0.9,0.85,0.8]; MU={r:mu(r) for r in RH}
print('mu(rho) =',MU)
print('case (i) constant 4 sinh(b/2) =',mp.nstr(4*mp.sinh(b/2),10),'(< 1 needed)')
print('k>=9, rho=1: log phi + log(1-mu(1)^9)/9 =',lp+math.log(1-MU[1.0]**9)/9,' >= b =',bf)
def bnd(N,k):
    best=-9
    for r in RH:
        x=r**N*MU[r]**k*(1+1e-6)
        if x<1: best=max(best,lp+math.log(1-x)/k)
    return best
exc=[]; minmargin=9
for k in (1,3,5,7):
    Nk=next(N for N in range(1,2000) if lp+math.log(1-0.9**N*MU[0.9]**k*(1+1e-6))/k>=bf)
    print('k =',k,': rho=0.9 bound >= b for all N >=',Nk)
    for N in range(1,Nk,2):
        if math.gcd(N,k)!=1: continue
        m=bnd(N,k)-bf*(N+k)/(N+2*k)
        if m<0: exc.append((N,k))
        else: minmargin=min(minmargin,m)
print('pairs (N,k) not covered by the bound:',exc,'; smallest margin among covered small pairs:',minmargin)
for (N,k) in exc:
    d=N+2*k; co=[0]*(d+1); co[N+2*k]+=1; co[N]-=1; co[2*k]-=1; co[0]+=1; co[k]+=1   # (z^N-1)(z^2k-1)+z^k
    r=mp.polyroots(co[::-1],maxsteps=500,extraprec=200); H=max(abs(x) for x in r)
    print('  (N,k) =',(N,k),' G =',mp.nstr(H**d,12),' G - B =',mp.nstr(H**d-B,5))
