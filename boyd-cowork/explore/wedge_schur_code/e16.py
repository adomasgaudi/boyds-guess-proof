# E16: hybrid Theorem W2 (exact Witt head A/B of the quanta delta<=d0, l^2 remainder u).  [N]
#  identity  c R^j = Theta_j - AA_j - del_j ;  |del_j| <= M_j + a/(1-a) max_{n<j} M_n  (a<1),  M_n=|sum_{i<=n}(i/n) mu_i Theta_{n-i}|
#  and M_n <= kap_n|u_n| + sqrt(Gam^2-1) * (sum_{i<n}(i/n)^2 mu_i^2)^(1/2)
from lib import *
rng=np.random.default_rng(11)
def mob(n):
    r=1; p=2; m=n
    while p*p<=m:
        if m%p==0:
            m//=p
            if m%p==0: return 0
            r=-r
        p+=1
    if m>1: r=-r
    return r
def test(c,d0):
    d=len(c)-1; f=fseries(c,d); js=[i for i in range(1,d+1) if f[i]!=0]
    if not js: return None
    j=js[0]
    if j<2: return None
    rts=np.roots(c); R=max(abs(rts)); G=R**d
    s=[0]+[float(np.real(np.sum(rts**m))) for m in range(1,j+1)]
    sm=[0]+[float(np.real(np.sum(rts**(-m)))) for m in range(1,j+1)]
    kap=[0]+[(R**m-R**-m)/m for m in range(1,j+1)]
    g={}
    for dl in range(1,min(d0,j)+1):
        pi=sum(mob(dl//e)*round(s[e]) for e in range(1,dl+1) if dl%e==0)
        assert pi%dl==0; g[dl]=pi//dl
    sA=[0]+[sum(dl*g[dl] for dl in g if n%dl==0 and g[dl]>0) for n in range(1,j+1)]
    sB=[0]+[sum(-dl*g[dl] for dl in g if n%dl==0 and g[dl]<0) for n in range(1,j+1)]
    p=sum(dl*g[dl] for dl in g if g[dl]>0); q=sum(-dl*g[dl] for dl in g if g[dl]<0)
    if p+q==0: return None
    u=[0]+[s[n]+sB[n]-sA[n] for n in range(1,j+1)]; mu=[kap[n]*u[n] for n in range(j+1)]
    Th=expser([0]+[(s[n]*R**-n-sm[n]*R**n)/n-kap[n]*sB[n] for n in range(1,j+1)],j)
    AA=expser([0]+[-kap[n]*sA[n] for n in range(1,j+1)],j)
    W=expser([0]+[-kap[n]*sA[n]-mu[n] for n in range(1,j+1)],j)
    dl_j=W[j]-AA[j]
    ident=abs(f[j]*R**j-(Th[j]-AA[j]-dl_j))
    M=[0]+[abs(sum((i/n)*mu[i]*Th[n-i] for i in range(1,n+1))) for n in range(1,j+1)]
    a=sum(kap[i]*abs(sA[i]) for i in range(1,j))
    Gam=G*R**q
    Mb=[0]+[kap[n]*abs(u[n])+math.sqrt(Gam**2-1)*math.sqrt(sum((i/n)**2*mu[i]**2 for i in range(1,n))) for n in range(1,j+1)]
    okM=max(M[n]-Mb[n] for n in range(1,j+1))
    res=dict(ident=ident,okM=okM,a=a,j=j,d=d)
    if a<1:
        bnd=M[j]+a/(1-a)*max(M[1:j]+[0]); res['r1']=abs(dl_j)-bnd
        full=(Gam-1/Gam)+(R**p-R**-p)+Mb[j]+a/(1-a)*max(Mb[1:j]+[0]); res['slack']=full-abs(f[j])*R**j
        res['W']=2*math.sinh(math.log(G)*(1+q/d))+2*math.sinh(math.log(G)*p/d)-abs(f[j])*R**j if all(abs(t)<1e-9 for t in u[1:j]) else None
    return res
out=[]
rows=load(); seen=set()
for r in rows:
    if r['rec'] or r['kon'] or abs(r['c'][-1])!=1 or tuple(r['c']) in seen: continue
    seen.add(tuple(r['c']))
    for d0 in (1,2,3):
        t=test(r['c'],d0)
        if t: out.append(t)
nd=len(out)
for it in range(3000):
    d=int(rng.integers(10,61)); j=int(rng.integers(3,d//2+1)); eps=int(rng.choice([1,-1]))
    c=[0]*(d+1); c[0]=1; c[d]=eps
    for i in range(1,j):
        v=int(rng.integers(-1,2)) if rng.random()<0.4 else 0
        c[i]=v; c[d-i]=eps*v
    for i in range(j,d-j+1): c[i]=int(rng.integers(-1,2)) if rng.random()<0.5 else 0
    for d0 in (1,2,4):
        t=test(c,d0)
        if t and t['d']>0: out.append(t)
print("cases",len(out),"(data",nd,")")
print("identity max error",max(t['ident'] for t in out))
print("M_n <= Parseval bound: max violation",max(t['okM'] for t in out))
A=[t for t in out if 'r1' in t]
print("a<1 cases",len(A),"; max(|del_j| - bound)",max(t['r1'] for t in A),"; min slack of full W2 inequality",min(t['slack'] for t in A))
D=out[:nd]; print("data only: identity err",max(t['ident'] for t in D),"; a<1:",sum('r1' in t for t in D),"max(|del|-bound)",max(t['r1'] for t in D if 'r1' in t),"min slack",min(t['slack'] for t in D if 'r1' in t))
big=sorted(out,key=lambda t:-t['ident'])[:3]; print([(t['d'],t['j'],t['ident']) for t in big])
