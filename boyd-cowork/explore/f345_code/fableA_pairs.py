import numpy as np, itertools, sys, time
th = np.real([r for r in np.roots([1,0,-1,-1]) if abs(r.imag)<1e-12][0])
L = 1.5*np.log(th)
DMAX = int(sys.argv[1]); G=720
t = 2*np.pi*(np.arange(G)+0.5)/G   # avoid exact roots of unity of low order? keep offset grid
t = np.concatenate([t, 2*np.pi*np.arange(G)/G])
z = np.exp(1j*t)
def cyc(q):
    # cyclotomic polynomial values on grid
    v = np.ones_like(z)
    from math import gcd
    for a in range(1,q+1):
        if gcd(a,q)==1: v = v*(z-np.exp(2j*np.pi*a/q))
    return np.abs(v)
cy = {q:cyc(q) for q in range(1,31)}
Qs = {'1':np.ones(len(z))}
for q in range(1,31): Qs['P%d'%q]=cy[q]
for q1 in range(1,13):
    for q2 in range(q1,13): Qs['P%d*P%d'%(q1,q2)]=cy[q1]*cy[q2]
for n in range(1,25): Qs['1-z^%d'%n]=np.abs(1-z**n); Qs['1+z^%d'%n]=np.abs(1+z**n)
names=list(Qs); QM=np.array([Qs[n] for n in names])
res=[]
t0=time.time()
for d in range(2, DMAX+1):
    V = z[None,:]**np.arange(d+1)[:,None]   # (d+1, G)
    mids = np.array(list(itertools.product((-1,0,1), repeat=d-1)),dtype=float).reshape(-1,d-1)
    for lead in (1,-1):
        C = np.hstack([np.ones((len(mids),1)), mids, lead*np.ones((len(mids),1))])  # coefficient of z^0..z^d
        for i0 in range(0,len(C),20000):
            Cc=C[i0:i0+20000]
            A=np.abs(Cc@V)
            for qi,nm in enumerate(names):
                ok=np.all(A>=QM[qi][None,:]-1e-9,axis=1)
                for idx in np.nonzero(ok)[0]:
                    c=Cc[idx]
                    r=np.roots(c[::-1]); a=np.abs(r)
                    k=int(np.sum(a<1-1e-9)); M=float(np.prod(a[a>1])); 
                    if 1<=k<=4:
                        res.append((M,k,d,nm,float(A[idx].max()),tuple(int(v) for v in c)))
    print('d',d,len(res),round(time.time()-t0,1),flush=True)
res.sort()
seen=set()
print('theta^1.5',th**1.5,'phi',(1+5**.5)/2)
import collections
cnt=collections.OrderedDict()
for M,k,d,nm,sup,c in res:
    key=(round(M,4),k)
    cnt.setdefault(key,[0,sup,c,nm]); cnt[key][0]+=1; 
    if sup<cnt[key][1]: cnt[key][1]=sup; cnt[key][2]=c; cnt[key][3]=nm
for key in list(cnt)[:40]: print(key,cnt[key])
for M,k,d,nm,sup,c in res[:0]:
    print('M %.5f k %d d %d Q=%s sup|A| %.3f'%(M,k,d,nm,sup), c)
