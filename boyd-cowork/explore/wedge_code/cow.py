import json, math, numpy as np
from scipy.optimize import brentq
TH=1.3247179572447460; B=TH**1.5; PHI=(1+5**.5)/2
print('theta^1.5 =',B,' log =',math.log(B))
# (a) Smyth-only cow, (b) Res(P,P*) equispaced two-circle cow (g=k | n), (c) frequency-separated cow M-1/M>=1
def res_cow_M(t):
    F=lambda M:(1-t)*math.log(M*M-1)+t*math.log(1-M**-2)+2*t*math.log(1+M**(-(1/t-2)))
    return brentq(F,1.0001,3)
print(' t    Smyth-only   Res-cow(M)  Res-cow(G)  phi-cow(G)   needed M=theta^(1.5(1-t))')
for t in [0.001,0.02,0.05,0.1,0.15,0.2,0.25,0.30,1/3]:
    M=res_cow_M(t)
    print('%.3f  %.4f      %.4f      %.4f      %.4f       %.4f'%(t,TH**(1/(1-t)),M,M**(1/(1-t)),PHI**(1/(1-t)),TH**(1.5*(1-t))))
ts=np.linspace(0.001,1/3,400); G=[res_cow_M(t)**(1/(1-t)) for t in ts]
below=[t for t,g in zip(ts,G) if g<B]; print('Res-cow below Boyd for t in (0, %.4f]'%max(below))
# top-edge extension constant (Dixon-Dubickas gap 0.000260)
for gap in (1e-4,2.6e-4):
    delta=math.log(1+gap/TH)/math.log(TH); print('gap',gap,'=> Theorem A extends to k/d >=',1-(1+delta)/1.5)
# L4 lemma thresholds: need 1+4q^2+q^4 > B^4  (q = rho^j)
q=brentq(lambda q:1+4*q*q+q**4-B**4,0.5,1); print('L4: need rho^j >',q,' rho^(2j) >',q*q,' 6^(1/4)=',6**.25,'B^4=',B**4)
# resonance-free cow check: Boyd cubic  M-1/M
print('theta-1/theta=',TH-1/TH,' phi-1/phi=',PHI-1/PHI)
# k=1 rows of dataset (reversed Pisot): smallest G
rows=json.load(open('frontier.json'))
k1=sorted((G,d,M) for G,d,k,M,j,c in rows if k==1 and all(c[i]==0 or True for i in range(d+1)))
seen=set(); out=[]
for G,d,M in k1:
    key=(round(G,6),d)
    if key in seen: continue
    seen.add(key); out.append((round(G,5),d,round(M,5)))
print('k=1 (reversed Pisot) smallest G:',out[:10])
# primitive wedge minimum
prim=[]
for G,d,k,M,j,c in rows:
    if 2<=k and 3*k<d:
        g=0
        for i,ci in enumerate(c):
            if ci: g=math.gcd(g,i)
        if g==1: prim.append((round(G,5),d,k,round(M,5),j))
prim=sorted(set(prim)); print('primitive wedge smallest G:',prim[:8])
