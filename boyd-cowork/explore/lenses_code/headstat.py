import csv, numpy as np
def series_div(A,B,N):
    out=np.zeros(N+1); A=list(A)+[0]*(N+1); B=list(B)+[0]*(N+1)
    for n in range(N+1):
        out[n]=A[n]-sum(B[i]*out[n-i] for i in range(1,min(n,len(B)-1)+1))
    return out
rows=[]
for r in csv.DictReader(open('../../search/small_G.csv')):
    if r['reciprocal']!='0' or r['k_on']!='0': continue
    co=[int(x) for x in r['coefficients_leading_first'].split()]
    if abs(co[-1])!=1: continue
    p=co[::-1]; d=len(p)-1; eps=p[0]
    R=max(abs(np.roots(co))); G=R**d
    Psi=series_div([eps*p[n]*R**n for n in range(d+1)],[p[d-n]*R**(-n) for n in range(d+1)],4*d)
    j=next(n for n in range(1,d+1) if eps*p[n]!=p[d-n])
    S=sum(Psi[1:j]**2)
    rows.append((S,d,int(r['k_inside']),j,G,Psi[j]**2,sum(Psi[j+1:]**2),G*G-1,r['coefficients_leading_first']))
rows.sort(reverse=True)
print("largest head energies S_tau = sum_{0<n<j} Psi_n^2:")
for t in rows[:12]: print("S=%.4f d=%d k=%d j=%d G=%.4f Psi_j^2=%.4f tail=%.4f G^2-1=%.4f [%s]"%t)
print("count with S>1e-9:",sum(t[0]>1e-9 for t in rows),"of",len(rows))
