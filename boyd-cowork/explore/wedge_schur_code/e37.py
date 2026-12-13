# E37: coherences C1 = [z^j] exp(-l), C2 = [z^2j] exp(-l) on real polynomials satisfying (L2j): size against the head energy,
# second-order formulas C1 ~ (1/2)(l*l)_j, C2 ~ (1/2)(l*l)_2j, and the third-order remainders.   [N]
from lib import *
import sys
rng=np.random.default_rng(21)
def test(c):
    d=len(c)-1; f=fseries(c,d); js=[i for i in range(1,d+1) if f[i]!=0]
    if not js: return None
    j=js[0]
    if 2*j>d or j<3 or any(f[m]!=0 for m in range(j+1,2*j)): return None
    rts=np.roots(c); R=max(abs(rts)); G=R**d
    if G>float(sys.argv[1]): return None
    N=2*j
    s=[0]+[float(np.real(np.sum(rts**m))) for m in range(1,N+1)]
    sm=[0]+[float(np.real(np.sum(rts**(-m)))) for m in range(1,N+1)]
    Psi=expser([0]+[(s[m]*R**-m-sm[m]*R**m)/m for m in range(1,N+1)],N)
    kap=[0]+[(R**m-R**-m)/m for m in range(1,N+1)]
    X1=f[j]*R**j-kap[j]*s[j]; X2=(f[2*j]-f[j]**2/2)*R**(2*j)-kap[2*j]*s[2*j]
    l=[0]+[kap[m]*s[m] if m not in (j,2*j) else 0.0 for m in range(1,N+1)]
    C1=Psi[j]-X1; C2=Psi[2*j]-X2-X1*X1/2-X1*C1
    e=expser([0]+[-l[m] for m in range(1,N+1)],N)
    ex=max(abs(C1-e[j]),abs(C2-e[2*j]))
    lh2=sum(l[m]**2 for m in range(1,j)); l2=sum(l[m]**2 for m in range(1,N))
    if lh2<1e-10: return None
    c1_2=0.5*sum(l[a]*l[j-a] for a in range(1,j)); c2_2=0.5*sum(l[a]*l[2*j-a] for a in range(1,2*j))
    ss=sum(round(s[a])*round(s[j-a]) for a in range(1,j)); A=sum(s[m]**2/m for m in range(1,j))
    ph=np.linspace(0,2*math.pi,2048,endpoint=False); sup=float(np.abs(sum(l[m]*np.exp(1j*m*ph) for m in range(1,j))).max())
    psi=(math.exp(sup)-1-sup-sup*sup/2)/sup**2 if sup>1e-9 else 0
    return dict(sup=sup,rem=abs(C1-c1_2)/(lh2*psi) if psi>0 else 0,ex=ex,r1=abs(C1)/lh2,r1b=abs(C1-c1_2)/lh2**1.5,r2=abs(C2)/l2,r2b=abs(C2-c2_2)/l2**1.5,cs=abs(ss)/(j/2*A) if A>0 else 0,lam=math.sqrt(l2),j=j,d=d,sign=np.sign(C1)*np.sign(f[j]),coh=abs(c1_2)/(0.5*lh2))
out=[]
rows=load(); seen=set()
for r in rows:
    if r['rec'] or r['kon'] or abs(r['c'][-1])!=1 or tuple(r['c']) in seen: continue
    seen.add(tuple(r['c'])); t=test(r['c'])
    if t: out.append(t)
nd=len(out)
for it in range(40000):
    d=int(rng.integers(16,61)); j=int(rng.integers(3,d//4+1)); eps=int(rng.choice([1,-1])); cc=int(rng.choice([1,-1])); c2=int(rng.integers(-1,2))
    p=[1]+[int(rng.integers(-1,2)) if rng.random()<0.3 else 0 for i in range(1,2*j+1)]      # top coefficients p_1..p_2j
    c=[0]*(d+1); c[0]=1; c[d]=eps
    for i in range(1,2*j+1):
        c[i]=p[i]
        bot=p[i]+(cc*p[i-j] if i>=j else 0)+(c2 if i==2*j else 0)                           # eps p_{d-i} = [z^i] P* f
        if d-i>2*j: c[d-i]=eps*bot
        else: c=None; break
    if c is None: continue
    for i in range(2*j+1,d-2*j): c[i]=int(rng.integers(-1,2)) if rng.random()<0.5 else 0
    t=test(c)
    if t: out.append(t)
print("cases with a non-empty head: data",nd,"random",len(out)-nd)
print("exactness of the (C1, C2) form: max error",max(t['ex'] for t in out))
print("max |C1|/lam_h^2 = %.3f   max |C1 - (l*l)_j/2|/lam_h^3 = %.3f"%(max(t['r1'] for t in out),max(t['r1b'] for t in out)))
print("max |C2|/lam^2   = %.3f   max |C2 - (l*l)_2j/2|/lam^3  = %.3f"%(max(t['r2'] for t in out),max(t['r2b'] for t in out)))
print("weighted Cauchy-Schwarz |(s*s)_j| <= (j/2) sum s_m^2/m : largest ratio %.3f"%max(t['cs'] for t in out))
print("sup|l_h| on the circle: median %.2f, max %.2f ; remainder / (lam_h^2 psi(sup)) max %.3f"%(np.median([t["sup"] for t in out]),max(t["sup"] for t in out),max(t["rem"] for t in out)))
big=[t for t in out if t['j']>=8]
print("j >= 8 (%d cases): median |(l*l)_j| / lam_h^2 = %.3f, 90th percentile %.3f"%(len(big),np.median([t['coh'] for t in big]),np.percentile([t['coh'] for t in big],90)))
