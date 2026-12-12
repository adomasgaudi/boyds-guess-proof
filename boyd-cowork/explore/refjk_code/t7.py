import sys, math, numpy as np, mpmath as mp
sys.path.insert(0,'/home/claude/boyd/explore/refjk_code')
from scipy.optimize import brentq
B=1.3247179572447460**1.5
for N,k in ((1,1),(3,1),(5,1),(7,1),(9,1),(1,3)):
    a=N/k; f=lambda u:(1+u**a)*(1-u*u)-u; us=brentq(f,0.5,0.9999); print((N,k),'P4+(3.1) lower bound for G: %.5f'%((1/us)**((N+2*k)/(N+k))),'> B' if (1/us)**((N+2*k)/(N+k))>B+1e-9 else '= B')
mp.mp.dps=40
co=[0]*8; co[7]+=1; co[1]-=1; co[6]-=1; co[3]+=1; co[0]+=1
r=mp.polyroots(co[::-1],maxsteps=500,extraprec=300); print('(1,3) G =',mp.nstr(max(abs(z) for z in r)**7,15))
# sec 4 example
asc=[1,0,-1,0,1,0,0,1,1]; d=8; eps=1; st=asc[::-1]; U=[asc[i]-st[i] for i in range(9)]; S=[asc[i]+st[i] for i in range(9)]
j=next(i for i,u in enumerate(U) if u); top=max(i for i,u in enumerate(U) if u); W=U[j:top+1]; print('U',U,'j',j,'W',W)
Wn=np.array(W[::-1],float); zr=np.roots(Wn); sg=W[-1]; Cd=np.polyder(Wn/sg)
m=np.array([-np.polyval(S[::-1],z)/(2*sg*z**(j+1)*np.polyval(Cd,z)) for z in zr]).real
print('roots/masses',[(np.round(z,3),round(mm,4)) for z,mm in zip(zr,m)])
print('moments',[round(float((m*zr**-i).sum().real),6) for i in range(12)],' expected [5|i]+[2|i]-1:',[ (5 if i%5==0 else 0)//5*1+(1 if i%2==0 else 0)-1+(0) if False else (1 if i%5==0 else 0)+(1 if i%2==0 else 0)-1 for i in range(12)])
r=np.abs(np.roots(asc[::-1])); print('k',int((r<1).sum()),'G',r.max()**8)
