# Theorem H* (Newton + Parseval, unconditional):
#   j Psi_j = sum_{m=1}^{j} D_m(R) Psi_{j-m},  D_m(R) = s_m R^-m - s_-m R^m  (= -s_m (R^m - R^-m) for m<j)
#   |Psi_j - X| <= (1/j) (sum_{m<j} D_m^2)^(1/2) (sum_{0<n<j} Psi_n^2)^(1/2),  X = D_j(R)/j
#   hence |X| <= (G - 1/G) + sqrt(1 - G^-2) * E,  E = (sum_{m<j} (m/j)^2 l_m^2)^(1/2), l_m = (R^m-R^-m) s_m / m.
# Also checks the inputs borrowed from WEDGE-SCHUR: s_n = sigma_n + O_n, sum sigma_K^2/K <= 2 d x, |O_n| <= 2 x sinh(n tau)/tau.
import csv, numpy as np
from headtest import power_sums
def series_div(A,B,N):
    out=np.zeros(N+1); A=list(A)+[0]*(N+1); B=list(B)+[0]*(N+1)
    for n in range(N+1):
        out[n]=A[n]-sum(B[i]*out[n-i] for i in range(1,min(n,len(B)-1)+1))
    return out
def one(co):
    p=co[::-1]; d=len(p)-1; eps=p[0]
    rts=np.roots(co); R=max(abs(rts)); G=R**d
    j=next((n for n in range(1,d+1) if eps*p[n]!=p[d-n]),None)
    if j is None: return None
    cj=eps*p[j]-p[d-j]; s=power_sums(p,j)
    pr=[eps*p[d-n] for n in range(d+1)]; sm=power_sums(pr,j)
    Psi=series_div([eps*p[n]*R**n for n in range(d+1)],[p[d-n]*R**(-n) for n in range(d+1)],j)
    D=[0]+[s[m]*R**-m-sm[m]*R**m for m in range(1,j+1)]
    newton=abs(j*Psi[j]-sum(D[m]*Psi[j-m] for m in range(1,j+1)))
    X=D[j]/j
    E=np.sqrt(sum((D[m]/j)**2 for m in range(1,j)))
    bound=(G-1/G)+np.sqrt(1-G**-2)*E if E*E<=1/(G*G-1) else np.sqrt((G*G-1)*(1+E*E))
    slack=bound-abs(X)
    # Schur-session inputs
    out=rts[abs(rts)>1]; ins=rts[abs(rts)<1]; x=np.sum(np.log(abs(out))); tau=np.log(R)
    b=np.concatenate([1/out.conj(),ins])
    en=sum(np.real(np.sum(b**K))**2/K for K in range(1,4000))
    worstO=0; dec=0
    for n in range(1,j+1):
        sig=np.real(np.sum(b**n)); O=np.real(np.sum(out**n-out.conj()**(-n)))
        dec=max(dec,abs(s[n]-sig-O)); worstO=max(worstO,abs(O)-2*x*np.sinh(n*tau)/tau)
    return newton,slack,2*d*x-en,dec,worstO
res=[]
for r in csv.DictReader(open('../../search/small_G.csv')):
    if r['reciprocal']!='0' or r['k_on']!='0': continue
    co=[int(v) for v in r['coefficients_leading_first'].split()]
    if abs(co[-1])!=1: continue
    t=one(co)
    if t: res.append(t)
a=np.array(res)
print("n=%d  Newton identity max err %.1e | H* min slack %.2e (>=0) | 2dx - energy min %.3f (>=0) | s=sigma+O max err %.1e | max(|O_n| - bound) %.2e (<=0)"%(len(a),a[:,0].max(),a[:,1].min(),a[:,2].min(),a[:,3].max(),a[:,4].max()))
rng=np.random.default_rng(2); r2=[]
for t in range(4000):
    d=int(rng.integers(4,15)); co=[1]+[int(v) for v in rng.integers(-2,3,d-1)]+[int(rng.choice([1,-1]))]
    rt=np.roots(co)
    if min(abs(abs(rt)-1))<1e-6: continue
    u=one(co)
    if u: r2.append(u[:2])
a=np.array(r2); print("random polys n=%d: Newton err %.1e, H* min slack %.2e"%(len(a),a[:,0].max(),a[:,1].min()))
