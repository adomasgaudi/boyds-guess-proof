# Head test: does the twisted-Schur inequality at index j certify house^d >= B = theta^(3/2)?
# Inequality (exact): (c_j R^-j - e_j)^2 <= (G-1/G)^2 + S (G^2-1), G = R^deg,
#   e(z) = exp( sum_{m<j} kap_m s_m z^m + kap_j s_{-j} z^j ), kap_m=(R^m-R^-m)/m, S = sum_{0<n<j} e_n^2.
import csv, numpy as np, itertools, sys
theta=1.3247179572447460; B=theta**1.5; LB=np.log(B)
def power_sums(p, N):
    # p[n] coeff of x^n, monic degree d; returns s_1..s_N (Newton), integers
    d=len(p)-1; e=[0]*(N+1)   # e_i elementary: p[d-i] = (-1)^i e_i
    for i in range(1,min(N,d)+1): e[i]=(-1)**i*p[d-i]
    s=[0]*(N+1)
    for m in range(1,N+1):
        acc=0
        for i in range(1,m): acc+=(-1)**(i-1)*e[i]*s[m-i]
        acc+=(-1)**(m-1)*m*e[m] if m<=d else 0
        s[m]=acc
    return s
def exp_series(l, N):
    # exp(sum_{m>=1} l[m] z^m) to order N
    e=[1.0]+[0.0]*N
    for n in range(1,N+1):
        e[n]=sum(m*l[m]*e[n-m] for m in range(1,n+1))/n
    return e
def polymul(a,b): return [int(x) for x in np.convolve(a,b)]
def head_data(p):
    d=len(p)-1; eps=p[0]
    pr=[eps*x for x in p[::-1]]   # eps * reversed poly: roots 1/a, monic, const 1? reversed monic -> leading eps*p0=1
    # P*(x)=x^d P(1/x) has coeffs p[d-n]; eps P* is monic? leading coeff of P* is p[0]=eps -> eps*P* monic with roots 1/a
    prs=[eps*p[d-n] for n in range(d+1)]  # coeff of x^n of eps P*
    # find j
    j=next(n for n in range(1,d+1) if eps*p[n]!=p[d-n])
    cj=eps*p[j]-p[d-j]
    s=power_sums(p,j); sm=power_sums(prs,j)
    return d,j,cj,s,sm
def certify(p, d0=None, cgrid=None):
    """True if inequality is violated (hence impossible) for every R with R^d0 < B. d0 = degree of the irreducible target."""
    d,j,cj,s,sm=head_data(p)
    if d0 is None: d0=d
    worst=1e9
    for c in (cgrid if cgrid is not None else np.linspace(0.30,LB,25)):
        R=np.exp(c/d0); G=R**d
        l=[0.0]*(j+1)
        for m in range(1,j): l[m]=(R**m-R**-m)/m*sm[m]
        l[j]=(R**j-R**-j)/j*sm[j]
        e=exp_series(l,j)
        S=sum(x*x for x in e[1:j])
        lhs=(cj*R**-j-e[j])**2; rhs=(G-1/G)**2+S*(G*G-1)
        worst=min(worst,lhs-rhs)
    return worst
if __name__=="__main__":
    cyc=[[1,1],[-1,1],[1,1,1],[1,0,1],[1,-1,1],[1,1,1,1,1],[1,0,0,0,1],[1,-1,1,-1,1],[1,0,-1,0,1]]
    mults=[[1]]+cyc+[polymul(a,b) for a,b in itertools.combinations_with_replacement(cyc[:5],2)]
    tot=0; direct=0; withmult=0; gap=0; fails=[]
    seen=set()
    for r in csv.DictReader(open('../../search/small_G.csv')):
        if r['reciprocal']!='0' or r['k_on']!='0': continue
        co=[int(x) for x in r['coefficients_leading_first'].split()]
        if abs(co[-1])!=1: continue
        p=co[::-1]; d=len(p)-1; k=int(r['k_inside'])
        if float(r['G'])<B+1e-6: continue
        tot+=1
        w=certify(p)
        ok=w>0
        direct+=ok
        if not ok:
            best=max(certify(polymul(p,c),d0=d) for c in mults[1:])
            if best>0: withmult+=1
            else: fails.append((d,k,float(r['G']),w,best,r['coefficients_leading_first']))
    print("total",tot,"direct",direct,"with multiplier",withmult,"uncertified",len(fails))
    for f in sorted(fails,key=lambda t:t[2])[:40]: print("d=%d k=%d G=%.4f direct=%.3f best=%.3f [%s]"%f)
