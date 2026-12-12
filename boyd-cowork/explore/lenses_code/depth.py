# Schur-Cohn depth: smallest N with |gamma_N(R)| >= 1 for the Blaschke function of P at radius R = exp(c/d),
# maximised over c in [0.2812, log B].  depth = how many Taylor coefficients of Psi are needed to refute house^d < B.
import numpy as np, csv, itertools, sys
from headtest import LB
def depth_at(p, R):
    d=len(p)-1
    q=np.array([p[n]*R**(n-d) for n in range(d+1)],dtype=float)  # monic
    N=0
    while len(q)>1:
        g=q[0]
        if abs(g)>=1: return N
        q=(q-g*q[::-1])[1:]/(1-g*g); N+=1
    return None
def depth(p, grid=np.linspace(0.2812,LB-1e-9,12)):
    d=len(p)-1; mx=0
    for c in grid:
        n=depth_at(p,np.exp(c/d))
        if n is None: return None
        mx=max(mx,n)
    return mx
if __name__=="__main__":
    from collections import Counter
    cnt=Counter(); worst=[]
    for r in csv.DictReader(open('../../search/small_G.csv')):
        if r['reciprocal']!='0' or r['k_on']!='0': continue
        co=[int(x) for x in r['coefficients_leading_first'].split()]
        if abs(co[-1])!=1 or float(r['G'])<1.5248: continue
        p=co[::-1]; d=len(p)-1; eps=p[0]
        j=next(n for n in range(1,d+1) if eps*p[n]!=p[d-n])
        D=depth(p); cnt[(D==j)]+=1
        if D!=j: worst.append((D,j,d,r['G']))
    print("search data: depth==j:",cnt[True]," depth!=j:",cnt[False],worst[:10])
    # height-1 scan
    for d in range(6,int(sys.argv[1])+1):
        c2=Counter(); ex=[]
        for mid in itertools.product((-1,0,1),repeat=d-1):
            if mid[-1]<0: continue
            for eps in (1,-1):
                p=[eps]+list(mid)+[1]
                j=next((n for n in range(1,d+1) if eps*p[n]!=p[d-n]),None)
                if j is None or 3*j>d: continue
                D=depth(p)
                if D is None: c2['None']+=1; continue
                key=D-j; c2[key]+=1
                if key>=3: ex.append((D,j,p[::-1]))
        print("d=%d  depth-j histogram:"%d, sorted(c2.items(),key=str), "max ex:", sorted(ex)[-2:])
