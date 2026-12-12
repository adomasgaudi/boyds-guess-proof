# House-radius prefix tree: node = (d; u_1..u_N; v_1..v_N), u_n = eps p_n, v_n = p_(d-n).  Psi = U(Rz)/V(z/R) mod z^(N+1).
# Node alive iff some c in (0, log B) has || T_N(Psi) || <= e^c  (R = e^(c/d)).  Count the children of a few nodes.
import numpy as np, itertools, sys
LB=np.log(1.5247027); CS=np.linspace(0.02,LB-1e-6,40)
def alive(u,v,d):
    N=len(u)
    for c in CS:
        R=np.exp(c/d); num=np.array([1]+[u[n]*R**(n+1) for n in range(N)]); den=np.array([1]+[v[n]*R**-(n+1) for n in range(N)])
        psi=np.zeros(N+1)
        for n in range(N+1): psi[n]=num[n]-sum(den[i]*psi[n-i] for i in range(1,n+1))
        T=sum(psi[n]*np.eye(N+1,k=-n) for n in range(N+1))
        if np.linalg.norm(T,2)<=np.exp(c)+1e-12: return True
    return False
def children(u,v,d,box):
    out=[]
    for a in range(-box,box+1):
        for cc in (-2,-1,0,1,2):
            if alive(u+[a+cc],v+[a],d): out.append((a+cc,a))
    return out
for d in (34,60):
    u=[];v=[]
    print("d=%d"%d)
    # level 1 (symmetric head, j=2): h
    hs=[h for h in range(-2*d,2*d+1) if alive([h],[h],d)]
    print("  level 1: admissible h in [%d, %d] (%d values; 2d = %d)"%(min(hs),max(hs),len(hs),2*d))
    for h in (0,2):
        ch=children([h],[h],d,2*d)
        cs=sorted({a-b for a,b in ch})
        print("  h=%d, level 2: %d children, c_2 in %s, v_2 from %d to %d"%(h,len(ch),cs,min(b for a,b in ch),max(b for a,b in ch)))
        if ch:
            a,b=[x for x in ch if x[0]-x[1]==1][len([x for x in ch if x[0]-x[1]==1])//2]
            ch3=children([h,a],[h,b],d,2*d)
            print("     node (u2,v2)=(%d,%d), level 3: %d children, c_3 in %s"%(a,b,len(ch3),sorted({x-y for x,y in ch3})))
    sys.stdout.flush()
