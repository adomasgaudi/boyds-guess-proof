# E7: Theorem W (circle-rational head approximant) with the Witt product, both orientations; Dold divisibility;
# how many data polynomials each paper criterion certifies (G >= theta^{3/2} proved from the head alone).
from lib import *
def ps(c,N):
    d=len(c)-1; s=[0]*(N+1); a=[c[j] if j<=d else 0 for j in range(N+1)]
    for n in range(1,N+1):
        t=-n*a[n]
        for j in range(1,n): t-=a[j]*s[n-j]
        s[n]=t
    return s
def mob(n):
    r=1; p=2
    while p*p<=n:
        if n%p==0:
            n//=p
            if n%p==0: return 0
            r=-r
        p+=1
    if n>1: r=-r
    return r
def witt(s,m):
    g=[0]*(m+1)
    for dl in range(1,m+1):
        pi=sum(mob(dl//e)*s[e] for e in range(1,dl+1) if dl%e==0)
        assert pi%dl==0, ("Dold fails",dl,pi)
        g[dl]=pi//dl
    return g
def lhs_ok(L,d,m,p,q,sign):
    # returns the bound function value: 2sinh(L(1+q/d))+2sinh(L p/d) - exp(sign*L*m/d)
    return 2*math.sinh(L*(1+q/d))+2*math.sinh(L*p/d)-math.exp(sign*L*m/d)
def certifies(d,m,p,q,sign):
    # Boyd proved if the necessary inequality FAILS for every L<LB: bound is increasing in L for sign=-1;
    # for sign=+1 check on a grid of L in (0,LB]
    return all(lhs_ok(LB*i/400,d,m,p,q,sign)<0 for i in range(1,401))
seen=set(); tot=0; viol=0; cert=0; certw=0; wed=0; rows=[]
for r in load():
    if r['rec'] or r['kon'] or abs(r['c'][-1])!=1 or tuple(r['c']) in seen: continue
    seen.add(tuple(r['c'])); c=r['c']; d=r['d']; eps=c[-1]; tot+=1
    f=fseries(c,d); m=next(j for j in range(1,d+1) if f[j]!=0); cm=abs(f[m])
    out,ins=roots_split(c); L=d*math.log(max(abs(out)))
    best=None
    for sign,cc in ((+1,c),(-1,[eps*v for v in c[::-1]])):   # + : head of P* (s_n); - : head of eps*P (s_{-n})
        s=ps(cc,m); g=witt(s,m)
        p=sum(dl*g[dl] for dl in range(1,m+1) if g[dl]>0); q=sum(-dl*g[dl] for dl in range(1,m+1) if g[dl]<0)
        val=lhs_ok(L,d,m,p,q,sign)+ (1-cm)*math.exp(sign*L*m/d)
        if val<-1e-9: viol+=1
        ok=certifies(d,m,p,q,sign)
        if best is None or ok: best=(ok,sign,p,q,s[1:],[x for x in g[1:]])
        if ok: break
    cert+=best[0]
    if 3*r['k']<d:
        wed+=1; certw+=best[0]
        if not best[0]: rows.append((d,r['k'],m,round(r['G'],4),best[2],best[3],best[4]))
print("polys",tot,"violations of Theorem W:",viol)
print("Boyd certified by Theorem W + Witt head:",cert,"of",tot,"; wedge:",certw,"of",wed)
print("wedge polys NOT certified (d,k,m,G,p,q,s):")
for t in rows: print(t)
# K(C): cost bound for heads with |s_n|<=C
def K(C,lim=100000):
    tot=0
    for dl in range(1,lim):
        w=0; n=dl; p=2
        while p*p<=n:
            if n%p==0:
                w+=1
                while n%p==0: n//=p
            p+=1
        if n>1: w+=1
        b=(2**w)*C
        if b>=dl: tot+= (b//dl)*dl
    return tot
print("K(C) for C=1..8:",[K(C) for C in range(1,9)], " K(30)=",K(30)," K(100)=",K(100))
