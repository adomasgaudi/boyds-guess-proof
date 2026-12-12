# Lemma Z (zero-free trick): for r <= r0 = min|a_i|/R,
#   |Psi_j - X| <= r^-j * I1(c) * ||l_r||_2           (first order),  I1 = int_0^1 sqrt(G^{2s}-1) ds
#   |Psi_j - X| <= r^-j * C2(c) * ||l_r||_2^2         (second order), C2 = 1 + (e^c - 1 - c)/c^2
# l_m = kap_m s_m (m<j), ||l_r||^2 = sum l_m^2 r^{2m}.  Data: search/small_G.csv + random integer polynomials with heads.
import csv, numpy as np, itertools
from headtest import power_sums
def series_div(A,B,N):
    out=np.zeros(N+1); A=list(A)+[0]*(N+1); B=list(B)+[0]*(N+1)
    for n in range(N+1):
        out[n]=A[n]-sum(B[i]*out[n-i] for i in range(1,min(n,len(B)-1)+1))
    return out
def check(co):
    p=co[::-1]; d=len(p)-1; eps=p[0]
    rts=np.roots(co); R=max(abs(rts)); G=R**d; c=np.log(G); r0=min(abs(rts))/R
    j=next((n for n in range(1,d+1) if eps*p[n]!=p[d-n]),None)
    if j is None or j<2: return None
    cj=eps*p[j]-p[d-j]; s=power_sums(p,j)
    kap=[0]+[(R**m-R**-m)/m for m in range(1,j+1)]
    Psi=series_div([eps*p[n]*R**n for n in range(d+1)],[p[d-n]*R**(-n) for n in range(d+1)],j)
    X=cj*R**j-kap[j]*s[j]; N=Psi[j]-X
    l2=sum((kap[m]*s[m])**2*r0**(2*m) for m in range(1,j))
    if l2==0: return (0.0,0.0,abs(N))
    I1=(np.sqrt(G*G-1)-np.arctan(np.sqrt(G*G-1)))/c; C2=1+(np.exp(c)-1-c)/c**2
    return (abs(N)/(r0**-j*I1*np.sqrt(l2)), abs(N)/(r0**-j*C2*l2), abs(N))
m1=m2=0; n=0; zero=0
for r in csv.DictReader(open('../../search/small_G.csv')):
    if r['reciprocal']!='0' or r['k_on']!='0': continue
    co=[int(x) for x in r['coefficients_leading_first'].split()]
    if abs(co[-1])!=1: continue
    t=check(co)
    if t is None: continue
    if t[0]==0: zero=max(zero,t[2]); continue
    m1=max(m1,t[0]); m2=max(m2,t[1]); n+=1
print("search data, nonzero heads:",n," max ratio first-order:",m1," second-order:",m2," (gap heads: max |N| =",zero,")")
rng=np.random.default_rng(3); m1=m2=0; n=0
for trial in range(40000):
    d=int(rng.integers(5,16)); mid=rng.integers(-2,3,d-1)
    for eps in (1,-1):
        co=[1]+list(mid)+[eps]
        t=check([int(x) for x in co])
        if t is None or t[0]==0: continue
        m1=max(m1,t[0]); m2=max(m2,t[1]); n+=1
print("random height-2 polys:",n," max ratio first-order:",m1," second-order:",m2)
