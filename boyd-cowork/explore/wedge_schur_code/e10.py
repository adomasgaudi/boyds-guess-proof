# E10: Theorem H2 (second-order head).  Psi=eps P(Rz)/P*(z/R)=exp(-sum_{m<j} l_m z^m + X z^j+...), |Psi|<=G.
#  (i)  sum_{0<n<j} Psi_n^2 <= G^2 sum_{m<j} l_m^2      (ii) |Psi_j - X| <= G * E * ||l||,  E=||(m/j) l_m||
# Tested on data and on random integer polynomials with a symmetric head of length j (no irreducibility needed). [N]
from lib import *
rng=np.random.default_rng(7)
def test(c):
    d=len(c)-1; f=fseries(c,d)
    js=[i for i in range(1,d+1) if f[i]!=0]
    if not js: return None
    j=js[0]
    rts=np.roots(c); R=max(abs(rts)); G=R**d
    s=[0]+[float(np.real(np.sum(rts**m))) for m in range(1,j+1)]
    sm=[0]+[float(np.real(np.sum(rts**(-m)))) for m in range(1,j+1)]
    D=[0]+[(s[m]*R**-m-sm[m]*R**m)/m for m in range(1,j+1)]
    Psi=expser(D,j)
    kap=[0]+[(R**m-R**-m)/m for m in range(1,j+1)]
    l=[kap[m]*s[m] for m in range(1,j)]
    X=f[j]*R**j-kap[j]*s[j]
    l2=sum(t*t for t in l); E=math.sqrt(sum(((m+1)/j)**2*l[m]**2 for m in range(j-1)))
    if l2<1e-14: return None
    p2=sum(Psi[n]**2 for n in range(1,j))
    return p2/(G*G*l2), abs(Psi[j]-X)/(G*E*math.sqrt(l2)), abs(Psi[j]-X)/l2, d, j, G
res=[]
rows=load(); seen=set()
for r in rows:
    if r['rec'] or r['kon'] or abs(r['c'][-1])!=1: continue
    if tuple(r['c']) in seen: continue
    seen.add(tuple(r['c'])); t=test(r['c'])
    if t: res.append(t)
nd=len(res)
for it in range(6000):
    d=int(rng.integers(8,61)); j=int(rng.integers(2,d//2+1)); eps=int(rng.choice([1,-1]))
    h=int(rng.choice([1,1,2,3])); spars=rng.choice([0.2,0.5,1.0])
    c=[0]*(d+1); c[0]=1; c[d]=eps
    for i in range(1,j):
        v=int(rng.integers(-h,h+1)) if rng.random()<spars else 0
        c[i]=v; c[d-i]=eps*v
    for i in range(j,d-j+1): c[i]=int(rng.integers(-h,h+1)) if rng.random()<spars else 0
    t=test(c)
    if t and t[5]<50: res.append(t)
print("cases: data",nd,"random",len(res)-nd)
print("max (i) ratio",max(r[0] for r in res)," max (ii) ratio",max(r[1] for r in res)," max |Psi_j-X|/sum l^2",max(r[2] for r in res))


