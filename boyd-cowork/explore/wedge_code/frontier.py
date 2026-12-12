# Empirical frontier: for nonreciprocal irreducible factors of sparse +-1 polynomials,
# record (d, k=#roots inside, G=house^d, M, j=first index with a_i != eps*a_{d-i}).
import itertools, sys, time, json
import numpy as np, flint
TH=1.3247179572447460; B=TH**1.5
def info(c):
    d=len(c)-1
    r=np.roots(c[::-1])
    a=np.abs(r); k=int((a<1).sum()); H=a.max(); G=H**d; M=float(np.prod(a[a>1]))
    eps=c[0]  # P(0)=+-1 ; P* coefficients a_{d-i}; compare a_i with eps*a_{d-i}
    j=next((i for i in range(d+1) if c[i]!=eps*c[d-i]),None)
    return d,k,G,M,j
seen={}
def proc(co):
    p=flint.fmpz_poly(co)
    for q,e in p.factor()[1]:
        c=[int(t) for t in q.coeffs()]
        d=len(c)-1
        if d<3 or abs(c[0])!=1: continue
        if c[-1]<0: c=[-t for t in c]
        if c==c[::-1] or c==[-t for t in c[::-1]]: continue
        key=tuple(c)
        if key in seen: continue
        seen[key]=info(c)
t0=time.time()
Dtri,Dquad,Dpent=int(sys.argv[1]),int(sys.argv[2]),int(sys.argv[3])
for D in range(3,Dtri+1):
    for a in range(1,D):
        for s1 in (1,-1):
            for s0 in (1,-1):
                co=[0]*(D+1); co[D]=1; co[a]=s1; co[0]=s0; proc(co)
for D in range(4,Dquad+1):
    for a,b in itertools.combinations(range(1,D),2):
        for s in itertools.product((1,-1),repeat=3):
            co=[0]*(D+1); co[D]=1; co[a]=s[0]; co[b]=s[1]; co[0]=s[2]; proc(co)
for D in range(5,Dpent+1):
    for a,b,e in itertools.combinations(range(1,D),3):
        for s in itertools.product((1,-1),repeat=4):
            co=[0]*(D+1); co[D]=1; co[a]=s[0]; co[b]=s[1]; co[e]=s[2]; co[0]=s[3]; proc(co)
print('polys',len(seen),'time',time.time()-t0)
rows=[(v[2],v[0],v[1],v[3],v[4],k) for k,v in seen.items()]
json.dump([[float(r[0]),r[1],r[2],float(r[3]),r[4],list(r[5])] for r in rows if r[0]<2.6],open('/home/claude/boyd/explore/wedge_code/frontier.json','w'))
# both orientations: P and reversal (k -> d-k) are separate polys with different G; both appear by enumeration symmetry
print('violations of j<=min(k,d-k):',sum(1 for r in rows if r[4] is None or r[4]>min(r[2],r[1]-r[2])))
print('below Boyd:',[(r[1],r[2],r[0]) for r in rows if r[0]<B-1e-9])
print('--- wedge (2<=k<d/3), smallest G:')
w=sorted(r for r in rows if 2<=r[2] and 3*r[2]<r[1])
for r in w[:25]: print('G=%.5f d=%d k=%d t=%.3f M=%.5f j=%d'%(r[0],r[1],r[2],r[2]/r[1],r[3],r[4]), r[5] if r[1]<=24 else '')
print('--- min G by t-bin, d>=12')
import collections
bins=collections.defaultdict(lambda:(9,))
for r in rows:
    if r[1]>=12:
        b=int(20*r[2]/r[1]); 
        if r[0]<bins[b][0]: bins[b]=r[:5]
for b in sorted(bins): print('t in [%.2f,%.2f): '%(b/20,(b+1)/20),bins[b])
