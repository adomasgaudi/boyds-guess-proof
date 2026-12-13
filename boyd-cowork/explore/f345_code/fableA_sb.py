import numpy as np, itertools, sys, time
th = np.real([r for r in np.roots([1,0,-1,-1]) if abs(r.imag)<1e-12][0])
L = 1.5*np.log(th)
DMAX = int(sys.argv[1])
best = {}   # (d,k) -> (min (x+k tau)/L, poly)
bestm = {}
t0=time.time()
for d in range(3, DMAX+1):
    for eps in (1,-1):
        for mid in itertools.product((-1,0,1), repeat=d-1):
            c = (1,)+mid[::-1]+(eps,)   # high to low: z^d ... const
            p = c[::-1]                # p[j] coefficient of z^j
            # first index
            m = None
            for j in range(1, d):
                if p[j] != eps*p[d-j]:
                    m = j; break
            if m is None: continue   # reciprocal
            r = np.roots(c)
            a = np.abs(r)
            if np.min(np.abs(a-1)) < 1e-7: continue
            k = int(np.sum(a<1))
            x = float(np.sum(np.log(a[a>1])))
            tau = float(np.log(a.max()))
            v = (x + k*tau)/L
            key=(d,k)
            if key not in best or v < best[key][0]: best[key]=(v, c, m, x, tau)
            vm = (x + m*tau)/L
            if key not in bestm or vm < bestm[key][0]: bestm[key]=(vm, c, m, x, tau)
    print('d',d,'done',round(time.time()-t0,1),flush=True)
print('L',L)
print('--- min (x + k tau)/L by (d,k)  [SB: >= 1]')
for key in sorted(best):
    v,c,m,x,tau = best[key]
    print(key, 'SB %.4f'%v, 'm',m,'x %.4f tau %.4f Boyd d*tau/L %.4f'%(x,tau,key[0]*tau/L), c)
print('--- min (x + m tau)/L by (d,k)')
for key in sorted(bestm):
    v,c,m,x,tau = bestm[key]
    if v<1.05: print(key, 'Zm %.4f'%v, 'm',m,'x %.4f tau %.4f'%(x,tau), c)
