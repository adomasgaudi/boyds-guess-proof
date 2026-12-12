import csv, numpy as np
def series_div(A,B,N):
    out=np.zeros(N+1); A=list(A)+[0]*(N+1); B=list(B)+[0]*(N+1)
    for n in range(N+1):
        out[n]=A[n]-sum(B[i]*out[n-i] for i in range(1,min(n,len(B)-1)+1))
    return out
res=[]
for r in csv.DictReader(open('../../search/small_G.csv')):
    if r['reciprocal']!='0' or r['k_on']!='0': continue
    co=[int(x) for x in r['coefficients_leading_first'].split()]
    d=len(co)-1
    if abs(co[-1])!=1: continue
    p=co[::-1]; eps=p[0]
    rts=np.roots(co); R=max(abs(rts)); G=R**d; k=int(sum(abs(rts)<1))
    Psi=series_div([eps*p[n]*R**n for n in range(d+1)],[p[d-n]*R**(-n) for n in range(d+1)],d)
    f=series_div([eps*p[n] for n in range(d+1)],[p[d-n] for n in range(d+1)],d)
    j=next(n for n in range(1,d+1) if abs(f[n])>0.5)
    s=[round(sum(rts**m).real) for m in range(1,j+1)]
    sm=[round(sum(rts**(-m)).real) for m in range(1,j+1)]
    res.append((abs(Psi[j]),d,k,j,G,int(f[j]),s,sm,r['coefficients_leading_first']))
res.sort()
print("theta^-1/2 =",1.3247179572447**-0.5)
for t in res[:25]: print("%.4f d=%d k=%d j=%d G=%.4f cj=%+d s=%s s-=%s  [%s]"%t)
print("wedge (k<d/3) min |Psi_j|:")
w=[t for t in res if 3*t[2]<t[1]]
for t in w[:15]: print("%.4f d=%d k=%d j=%d G=%.4f cj=%+d s=%s s-=%s  [%s]"%t)
print("fraction with all s_m=0 for m<j:", sum(all(x==0 for x in t[6][:-1]) for t in res)/len(res))
