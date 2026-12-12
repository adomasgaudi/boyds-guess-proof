# E8: cap lemma (Lemma C) and the linear-range Theorem L.  Float only: [N].
# Lemma C: for any root set with outside moduli <= R=e^{L/d}, r1=exp(-1/N-2L/d), H=(1+4LN/d)e^{4L/d}:
#   sum_{m>=1} r1^m (O_m/m)^2 <= (1/2)[ H (2L/d)^2 ( d^2 + 2 sum r1^m |sigma_m|^2 ) - 4x^2 ]      (a)
#                              <= 2 L^2 H (1+4Nx/(e d)) - 2x^2 =: Omega   (b, needs Lemma E: integer unit)
from lib import *
import sys
rng=np.random.default_rng(1)
def sums(out,ins,N,L,d):
    x=float(np.sum(np.log(np.abs(out))))
    r1=math.exp(-1/N-2*L/d); H=(1+4*L*N/d)*math.exp(4*L/d)
    b=np.concatenate([1/np.conj(out),ins])
    Mx=int(30*N)+5
    lo=np.log(out); lb=np.log(b)
    lhs=0; sg=0
    for m in range(1,Mx+1):
        Om=np.sum(np.exp(m*lo)-np.exp(-m*np.conj(lo)))
        sm=np.sum(np.exp(m*lb))
        lhs+=r1**m*abs(Om/m)**2; sg+=r1**m*abs(sm)**2
    rhsa=0.5*(H*(2*L/d)**2*(d*d+2*sg)-4*x*x)
    rhsb=2*L*L*H*(1+4*N*x/(math.e*d))-2*x*x
    return lhs,rhsa,rhsb,x
# data
rows=load(); seen=set(); wa=1e9; wb=1e9; cnt=0; ra=0; rb=0
for r in rows:
    if r['rec'] or r['kon'] or abs(r['c'][-1])!=1: continue
    c=r['c']; d=r['d']
    if tuple(c) in seen: continue
    seen.add(tuple(c)); cnt+=1
    out,ins=roots_split(c); L=d*math.log(max(abs(out)))
    for N in (1,2,4,8,d//3+1,d):
        lhs,a,b,x=sums(out,ins,N,L,d)
        wa=min(wa,a-lhs); wb=min(wb,b-lhs); ra=max(ra,lhs/a); rb=max(rb,lhs/b)
print("data polys",cnt,"min slack (a)",wa,"(b)",wb,"max ratio lhs/rhs (a)",ra,"(b)",rb)
# random configurations for (a) (no integrality): include clustered ones
w=1e9; rr=0
for t in range(3000):
    d=int(rng.integers(6,80)); k=int(rng.integers(1,d)); L=rng.uniform(0.05,1.5)
    mode=t%3
    if mode==0: ang=rng.uniform(0,2*math.pi,d)
    elif mode==1: ang=rng.normal(0,rng.uniform(0.001,0.5),d)
    else: ang=np.concatenate([rng.normal(0,0.01,d//2),rng.uniform(0,2*math.pi,d-d//2)]); rng.shuffle(ang)
    wout=rng.uniform(0,1,d-k)**rng.choice([0.2,1,3])*L/d
    if rng.random()<0.5: wout[:]=L/d
    win=rng.uniform(0.001,1.0,k)
    out=np.exp(wout+1j*ang[:d-k]); ins=np.exp(-win+1j*ang[d-k:])
    if len(out)==0: continue
    N=float(rng.choice([1,2,5,d/4,d,3*d]))
    lhs,a,b,x=sums(out,ins,N,L,d)
    w=min(w,a-lhs); rr=max(rr,lhs/a)
print("random configs: min slack (a)",w,"max ratio",rr)
# Theorem L threshold: Boyd if for all x in [log theta, L_B]:
#  kap*1.25293*[ sqrt(2 j d x) + j*sqrt(max_m<=j (m/j)^4 r1^-m * Omega(x,N)) ] <= R^j - theta^-1/2   (best N)
def ok(d,j):
    L=LB; kap=2*math.sinh(j*L/d)/j; thr=math.exp(j*L/d)-theta**-0.5
    best=1e9
    for N in [j*t for t in (0.5,0.75,1,1.5,2,3,4,6,8,12)]:
        r1=math.exp(-1/N-2*L/d); H=(1+4*L*N/d)*math.exp(4*L/d)
        mx=max((m/j)**4*r1**(-m) for m in range(1,j+1))
        worst=0
        for i in range(201):
            x=math.log(theta)+(L-math.log(theta))*i/200
            Om=2*L*L*H*(1+4*N*x/(math.e*d))-2*x*x
            worst=max(worst,kap*1.25293*(math.sqrt(2*j*d*x)+j*math.sqrt(mx*max(Om,0))))
        best=min(best,worst-thr)
    return best<=0
print("j : d0(j) [Theorem L] , d0/j")
for j in (1,2,3,4,5,6,8,10,20,30,50,100,300,1000,10000):
    lo,hi=3*j,400*j+400
    while lo<hi:
        mid=(lo+hi)//2
        if ok(mid,j): hi=mid
        else: lo=mid+1
    print(j,lo,round(lo/j,1))
