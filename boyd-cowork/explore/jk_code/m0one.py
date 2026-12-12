# The m_0 = 1 subclass:  P = (z^N - c) A(z) - c' z^k,  A = sum_{i=1..k} lam_i (z^(k+i) - z^(k-i)), lam_k = 1 (sigma absorbed:
# P and the member with A -> -A differ by c -> ... we enumerate lam_k = +-1 through the sign s), c, c' = +-1.
import numpy as np, itertools, math
def build(N,k,lam,c,cp):
    """lam: list length k (lam[i-1] = lam_i), returns ascending int coefficient list of P (monic if lam_k=1)"""
    A=[0]*(2*k+1)
    for i,l in enumerate(lam,1):
        A[k+i]+=l; A[k-i]-=l
    P=[0]*(N+2*k+1)
    for i,a in enumerate(A):
        P[i+N]+=a; P[i]-=c*a
    P[k]-=cp
    return P
def gcd_exp(P):
    g=0
    for i,x in enumerate(P):
        if x: g=math.gcd(g,i)
    return g
def stats(P):
    r=np.roots(np.array(P[::-1],dtype=float)); a=np.abs(r)
    return a.max(), int((a<1-1e-9).sum()), int((np.abs(a-1)<=1e-9).sum()), float(np.prod(np.maximum(a,1)))
