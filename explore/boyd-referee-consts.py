import math, flint
from fractions import Fraction as Fr
P=lambda lowhigh: flint.fmpz_poly(lowhigh)
def irr(p):
    c,f=p.factor(); return len(f)==1 and f[0][1]==1
def roots(p):
    flint.ctx.prec=120
    return [complex(float(z.real.mid()),float(z.imag.mid())) for z,m in p.complex_roots() for _ in range(m)]
def stats(p):
    r=roots(p); n=len(r)
    R=max(abs(z) for z in r); M=math.prod(max(1,abs(z)) for z in r)
    k=sum(abs(z)>1+1e-12 for z in r); j=sum(abs(z)<1-1e-12 for z in r)
    return dict(n=n,house=R,t=n*math.log(R),logM=math.log(M),k=k,j=j)
th=max(z.real for z in roots(P([-1,-1,0,1]))); B0=1.5*math.log(th)
print('theta0',th,'B0',B0,'th^1.5',th**1.5,'th^.75',th**0.75)
# Thm 2 table
for name,c in [('x3-x-1',[-1,-1,0,1]),('x4-x3-1',[-1,0,0,-1,1]),('x5-x4-x3+x2-1',[-1,0,1,-1,-1,1]),('x3-x2-1',[-1,0,-1,1]),('x6-x5-x4+x2-1',[-1,0,1,0,-1,-1,1]),('x5-x3-x2-x-1',[-1,-1,-1,-1,0,1])]:
    p=P(c); g=max(z.real for z in roots(p)); n=p.degree()
    print(name,'irr',irr(p),'gamma',round(g,6),'need',round(1.5*(n-1)/n*math.log(th),5),'logg',round(math.log(g),5),'margin',round(math.log(g)-1.5*(n-1)/n*math.log(th),5), 'pisot', sorted(abs(z) for z in roots(p))[-2]<1)
# boyd cubic
print('x3+x2-1',stats(P([-1,0,1,1])))
print('x5-x3-x2+x+1',stats(P([1,1,-1,-1,0,1])))
print('x8-x7+x4-x2+1',stats(P([1,0,-1,0,1,0,0,-1,1])))
# Lemma S1
for A in (1,2,3): print('S1 A',A,(A+math.sqrt(A*A+16))/4)
print('log phi',math.log((1+5**.5)/2),'log1.465567',math.log(1.465567),'log1.748405',math.log(1.748405))
print('1/c0',1/0.75488,1/0.68233,1/0.57195)
print('0.38226/B0',0.38226/B0, 'half log3',0.5*math.log(3),'log2/2',math.log(2)/2,'2logth/log2',2*math.log(th)/math.log(2))
# J2 sec1 thresholds
for n in (3,6,7,8,9,10): print('S2 thr n',n, th**(3*(n-2)/(4*n)), th**(3*(n-2)/(2*n)))
# Garth rows: reversal alpha
for c in [[1,0,-1,1],[1,0,-1,0,0,0,1],[1,-1,0,1,-1,1],[1,1,0,-1,-1,0,1],[1,0,-1,0,0,-1],[1,0,0,0,0,0,-1,1],[1,0,0,0,0,0,-1,0,-1],[1,0,0,0,0,-1,1],[1,0,0,-1,1],[1,1,0,0,1]]:
    p=P(c); rev=P(list(reversed(c))); s=stats(rev); n=s['n']
    thr=1.5*(n-2)/n*math.log(th)
    w=max(abs(z) for z in roots(p))
    print('Garth',c,'irr',irr(p),'|w|',round(w,6),'outside(p)',sum(abs(z)>1 for z in roots(p)),'alpha j',s['j'],'logM',round(s['logM'],6),'margin',round(s['logM']-thr,4),'t',round(s['t'],6))
# x31-2 and x31+x-1
print('x31-2 eis irr',irr(P([-2]+[0]*30+[1])), 'house^31', stats(P([-2]+[0]*30+[1]))['house']**31)
s=stats(P([-1,1]+[0]*29+[1])); print("x31+x-1 house^31",s["house"]**31,"irr",irr(P([-1,1]+[0]*29+[1])))
p=P([-1,0,1]+[0]*28+[1]); q,r=divmod(p,P([1,-1,1])); print('x31-x2-1 /(x2-x+1) rem',r, 'house^29', stats(q)['house']**29, irr(q))
