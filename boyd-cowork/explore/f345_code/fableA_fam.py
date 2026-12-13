import numpy as np
th = np.real([r for r in np.roots([1,0,-1,-1]) if abs(r.imag)<1e-12][0]); L=1.5*np.log(th)
for N in [20,33,37,41,43,60,101]:
    for sgn in (1,-1):
        p=np.zeros(N+1); p[0]=1; p[4]=-1; p[8]=-1; p[N]+=sgn   # coefficient of z^j
        r=np.roots(p[::-1]); a=np.abs(r)
        k=int(np.sum(a<1-1e-9)); x=np.sum(np.log(a[a>1])); tau=np.log(a.max())
        # first index
        eps=p[0]*p[N]; m=[j for j in range(1,N) if p[j]!=eps*p[N-j]][0]
        print('N',N,'sgn',sgn,'k',k,'m',m,'M %.4f x %.4f  d*tau %.4f (log sqrt5=%.4f)  (x+4tau)/L %.3f  d*tau/L %.3f'%(np.exp(x),x,N*tau,np.log(5)/2,(x+4*tau)/L,N*tau/L))
