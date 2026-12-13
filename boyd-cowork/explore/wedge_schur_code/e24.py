# E24: sanity of the tree tests on real polynomials (delta = 1, n = j): every data polynomial must pass
# Schur and cap tests at its own (tau, L).  A failure of C2 can only be the exception P | Q.   [N]
from lib import *
import e23
rows=load(); seen=set(); bad=[]; n_ok=0; tot=0
for r in rows:
    if r['rec'] or r['kon'] or abs(r['c'][-1])!=1 or tuple(r['c']) in seen: continue
    seen.add(tuple(r['c'])); c=r['c']; d=r['d']; eps=c[-1]
    f=fseries(c,d); j=next(i for i in range(1,d+1) if f[i]!=0)
    out,ins=roots_split(c); k=len(ins)
    if j>k or d<12: continue
    Lv=d*math.log(max(abs(out))); tau=j/d
    N=min(2*j,d//2,6)
    a=[1]+[c[i] for i in range(1,N+1)]; b=[1]+[eps*c[d-i] for i in range(1,N+1)]
    tot+=1
    res=e23.tests(a,b,j,tau,Lv/LB,joint=True)
    if res is None: n_ok+=1
    else: bad.append((d,j,k,round(math.exp(Lv),3),res,c))
print("tested",tot,"passed",n_ok)
for x in bad[:20]: print("  FAIL",x)
