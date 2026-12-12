
import numpy as np, itertools, math
from scipy.optimize import brentq
theta = brentq(lambda x: x**3-x-1, 1, 2)
B = theta**1.5
phi=(1+5**.5)/2
def Mstar(r):
    # root of M - 1/M = 1/(1+M^-r) in (1.28, phi]
    return brentq(lambda M: M-1/M-1/(1+M**(-r)), 1.2, 1.7)
def batch_stats(C, tol=1e-3):
    """C: (m, d+1) int array, leading first, monic. Returns M, k_in, k_on, house."""
    m, d1 = C.shape; d = d1-1
    A = np.zeros((m,d,d))
    A[:,0,:] = -C[:,1:]
    idx = np.arange(d-1)
    A[:,idx+1,idx] = 1
    ev = np.abs(np.linalg.eigvals(A))
    kin = (ev < 1-tol).sum(1); kon = (np.abs(ev-1) <= tol).sum(1)
    M = np.prod(np.where(ev>1+tol, ev, 1.0), axis=1)
    return M, kin, kon, ev.max(1)
def update(best, C, keep=4, Mmax=1.75):
    M,kin,kon,H = batch_stats(C)
    d = C.shape[1]-1
    deff = d-kon
    ok = (M>1.0001)&(M<Mmax)&(2*kin!=deff)
    for i in np.nonzero(ok)[0]:
        k = int(min(kin[i], deff[i]-kin[i])); key=(int(deff[i]),k)
        lst = best.setdefault(key, [])
        Mi=float(M[i])
        if len(lst)<keep or Mi<lst[-1][0]-1e-10:
            if all(abs(Mi-x[0])>1e-9 for x in lst):
                lst.append((Mi, C[i].tolist())); lst.sort(); del lst[keep:]

def enum_height(best, d, h, chunk=250000):
    nmid=d-1; b=2*h+1; tot=b**nmid
    for start in range(0,tot,chunk):
        n=np.arange(start,min(tot,start+chunk))
        digs=np.zeros((len(n),nmid),dtype=np.int64); xx=n.copy()
        for j in range(nmid):
            digs[:,j]=xx%b-h; xx//=b
        for e in (1,-1):
            C=np.concatenate([np.ones((len(n),1),dtype=np.int64),digs,np.full((len(n),1),e)],axis=1)
            update(best,C,keep=6)
