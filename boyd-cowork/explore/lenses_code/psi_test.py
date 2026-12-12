# Twisted Blaschke function Psi(z) = eps P(Rz)/P*(z/R); checks on search data.
import csv, sys, numpy as np
def series_div(A,B,N):
    # A/B power series to order N, B[0]=1
    out=np.zeros(N+1)
    A=list(A)+[0]*(N+1); B=list(B)+[0]*(N+1)
    for n in range(N+1):
        s=A[n]-sum(B[i]*out[n-i] for i in range(1,min(n,len(B)-1)+1))
        out[n]=s
    return out
def main():
  pass
rows=[]
for r in csv.DictReader(open('../../search/small_G.csv')):
    if r['reciprocal']!='0' or r['k_on']!='0': continue
    co=[int(x) for x in r['coefficients_leading_first'].split()]
    d=len(co)-1
    if abs(co[-1])!=1: continue
    p=co[::-1]  # p[n] coefficient of x^n
    eps=p[0]
    rts=np.roots(co); R=max(abs(rts)); G=R**d
    k=sum(abs(rts)<1)
    N=40*d
    A=[eps*p[n]*R**n for n in range(d+1)]
    B=[p[d-n]*R**(-n) for n in range(d+1)]
    Psi=series_div(A,B,N)
    f=series_div([eps*p[n] for n in range(d+1)],[p[d-n] for n in range(d+1)],d)
    j=next(n for n in range(1,d+1) if abs(f[n])>0.5)
    par=sum(Psi[1:]**2); n_arg=int(np.argmax(abs(Psi[1:])))+1
    sup=abs(Psi[n_arg])
    rows.append((d,k,j,G,par-(G*G-1),sup/(G-1/G),n_arg,abs(Psi[j])/(G-1/G),f[j]))
rows.sort(key=lambda t:t[3])
print("d k j G parseval_err sup/(G-1/G) argmax |Psi_j|/(G-1/G) c_j")
for t in rows[:45]: print("%2d %2d %2d %.5f %.1e %.4f %3d %.4f %+d"%t)
print("max parseval err",max(abs(t[4]) for t in rows),"max ratio",max(t[5] for t in rows), "count",len(rows))
import collections
print("argmax==j fraction", sum(t[6]==t[2] for t in rows)/len(rows))
print("min ratio at j", min(t[7] for t in rows))
