import sympy as sp, mpmath as mp, json
x=sp.symbols('x')
asc=[1,4,6,4,1,0,0,0,-1,-4,-6,-4,0,4,6,4,1]
P=sum(c*x**i for i,c in enumerate(asc))
print(sp.factor(P))
print(sp.factor_list(P))
mp.mp.dps=60
def G(poly):
    p=sp.Poly(poly,x); co=[int(c) for c in p.all_coeffs()]
    r=mp.polyroots(co,maxsteps=2000,extraprec=2000)
    H=max(abs(z) for z in r); d=p.degree()
    kin=sum(1 for z in r if abs(z)<1-mp.mpf(10)**-20); on=sum(1 for z in r if abs(abs(z)-1)<=mp.mpf(10)**-20)
    return d,kin,on,H,H**d
for f,m in sp.factor_list(P)[1]:
    print(f,m,[mp.nstr(v,12) if not isinstance(v,int) else v for v in G(f)])
import numpy as np
r=np.roots(asc[::-1]); print(sorted(abs(r))); print('float k',sum(abs(r)<1), 'G float',max(abs(r))**16)
B=mp.mpf(1.32471795724474602596)**1.5; print(B, B**(mp.mpf(4)/3))
