# Common tools for WEDGE-SCHUR experiments. Float (numpy/mpmath) only: label [N].
import numpy as np, csv, math
from fractions import Fraction
theta = 1.3247179572447460
LB = 1.5*math.log(theta)
PHI = (1+5**0.5)/2

def load(path="../../search/small_G.csv"):
    out=[]
    for r in csv.DictReader(open(path)):
        c=[int(t) for t in r['coefficients_leading_first'].split()]
        out.append(dict(d=int(r['d']),G=float(r['G']),k=int(r['k_inside']),kon=int(r['k_on']),rec=int(r['reciprocal']),c=c))
    return out

def fseries(c, N):
    """integer Taylor coefficients of eps*P/P*, c leading first, up to z^N"""
    d=len(c)-1; eps=c[-1]            # P(0)
    asc=c[::-1]                      # P ascending: asc[j]=coef z^j
    num=[eps*a for a in asc]         # eps*P ascending
    den=c[:]                         # P* ascending = coefficients leading first; den[0]=1
    f=[0]*(N+1)
    for j in range(N+1):
        s=num[j] if j<=d else 0
        for i in range(1,min(j,d)+1): s-=den[i]*f[j-i]
        f[j]=s
    return f

def roots_split(c):
    r=np.roots(c)
    # polish
    p=np.poly1d(c); dp=p.deriv()
    for _ in range(3): r=r-p(r)/dp(r)
    out=r[np.abs(r)>1]; ins=r[np.abs(r)<1]
    return out,ins

def data(c, N):
    out,ins=roots_split(c)
    x=float(np.sum(np.log(np.abs(out))))
    O=[0.0]+[float(np.real(np.sum(out**n-np.conj(out)**(-n)))) for n in range(1,N+1)]
    I=[0.0]+[float(np.real(np.sum(ins**n-np.conj(ins)**(-n)))) for n in range(1,N+1)]
    return x,O,I,out,ins

def expser(a, N):
    """coefficients of exp(sum_{n>=1} a[n] z^n) up to N; a[0] ignored"""
    b=[1.0]+[0.0]*N
    for j in range(1,N+1):
        b[j]=sum(n*a[n]*b[j-n] for n in range(1,j+1))/j
    return b

def toep_lower(coef, N):
    T=np.zeros((N+1,N+1))
    for i in range(N+1):
        for j in range(i+1): T[i,j]=coef[i-j]
    return T

def Lam(x,O,N):
    """Lambda_N = || T_N(1/B_out) ||, 1/B_out = e^x exp(sum O_n z^n/n)"""
    e=expser([0]+[O[n]/n for n in range(1,N+1)],N)
    return math.exp(x)*np.linalg.norm(toep_lower(e,N),2)

def Mtoe(x,O,N):
    """lambda_max of symmetric Toeplitz (x, O_n/(2n))"""
    T=np.zeros((N+1,N+1))
    for i in range(N+1):
        for j in range(N+1):
            n=abs(i-j); T[i,j]= x if n==0 else O[n]/(2*n)
    return float(np.linalg.eigvalsh(T)[-1])
