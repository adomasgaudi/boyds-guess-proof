import numpy as np, math
LB=1.5*math.log(1.3247179572447460)
def inside_roots(x,g,s):
    p=np.array([s],float); q=np.array([1.0])
    for gam in [g[2],g[1],g[0],math.exp(-x)]:
        zp=np.concatenate(([0.0],p)); qq=np.concatenate((q,[0.0]))
        p,q = gam*qq+zp, qq+gam*zp
    return np.roots(p[::-1])
def I(x,g,s,nmax=8):
    r=inside_roots(x,g,s)
    return np.array([np.sum(r**n - r**(-n)).real for n in range(1,nmax+1)]), r
