import csv, numpy as np, itertools
from headtest import power_sums
def info(co):
    p=co[::-1]; d=len(p)-1; eps=p[0]
    j=next((n for n in range(1,d+1) if eps*p[n]!=p[d-n]),None)
    if j is None: return None
    rts=np.roots(co)
    if min(abs(abs(rts)-1))<1e-7: return None
    R=max(abs(rts)); G=R**d; c=np.log(G); k=int(np.sum(abs(rts)<1))
    ins=rts[abs(rts)<1]
    if k==0: return None
    y=j*(-np.log(abs(ins)).max()+c/d)/c     # j lam_max / c ; depth statement: <= 1
    lam=np.log(R/abs(rts)); Exc=(2/j)*np.sum(np.sinh(j*lam)-np.sinh(c)/c*j*lam)
    cj=eps*p[j]-p[d-j]; s=power_sums(p,j)
    X=np.real(np.sum((rts/R)**j-(R/rts.conj())**j))/j
    return d,k,j,G,y,Exc,cj*(s[j]-j*cj),abs(X)-(G-1/G), int(np.sum(abs(np.log(abs(ins))+np.log(abs(ins)).min())<1e-9))
rows=[]
for r in csv.DictReader(open('../../search/small_G.csv')):
    if r['reciprocal']!='0' or r['k_on']!='0': continue
    co=[int(v) for v in r['coefficients_leading_first'].split()]
    if abs(co[-1])!=1: continue
    t=info(co)
    if t: rows.append(t+(co,))
bad=[r for r in rows if r[4]>1+1e-9]
print("data: %d fail the depth statement:"%len(bad))
for r in sorted(bad,key=lambda r:r[3]): print("  d=%d k=%d j=%d G=%.4f  j*lam_max/c=%.3f  Exc=%.4f  c_j s_-j=%d  |X|-(G-1/G)=%.4f  %s"%(r[0],r[1],r[2],r[3],r[4],r[5],r[6],r[7],r[9]))
# all height-1 units of degree 6..11: how does the depth ratio behave against G ?
import sympy as sp
x=sp.symbols('x')
stat=[]
for d in range(5,12):
    for mid in itertools.product((-1,0,1),repeat=d-1):
        for e in (1,-1):
            co=[1]+list(mid)+[e]
            t=info(co)
            if t is None or t[3]>3.0: continue
            stat.append(t[:8]+(co,))
S=np.array([s[:8] for s in stat],dtype=float)
print("height-1 units d=5..11 with G<=3 (reducible ones included): n=%d, depth statement fails for %d"%(len(S),np.sum(S[:,4]>1+1e-9)))
for lo,hi in ((1,1.6),(1.6,1.8),(1.8,2.0),(2.0,2.5),(2.5,3.0)):
    m=(S[:,3]>=lo)&(S[:,3]<hi); f=m&(S[:,4]>1+1e-9)
    print("  G in [%.1f,%.1f): n=%d, fail %d, of which Exc>0: %d, wedge (3<=k<d/3) fails: %d, max ratio %.2f"%(lo,hi,m.sum(),f.sum(),(f&(S[:,5]>1e-12)).sum(),(f&(S[:,1]>=3)&(S[:,1]<S[:,0]/3)).sum(),S[m,4].max() if m.any() else 0))
worst=sorted([s for s in stat if s[4]>1+1e-9],key=lambda s:s[3])[:8]
for s in worst: print("   smallest G failing: d=%d k=%d j=%d G=%.4f ratio=%.3f Exc=%.4f cs=%d |X|-S=%.4f %s"%(s[:8]+(s[8],)))
