import numpy as np, flint
from k4KEYS_lp import *
lp = LP(4, 4, 41, -1, nt=1001); lp.solve()
print('total mass', lp.mm.sum(), 'npts', len(lp.mm))
# mass per block
nt=lp.nt
for b,r in enumerate(lp.blocks): print('block r=%.4f mass %.4f'%(r, lp.mass[b*nt:(b+1)*nt].sum()))
mu1 = sum(lp.mass[b*nt:(b+1)*nt] for b in range(3,len(lp.blocks)))
idx=np.where(mu1>1e-6)[0]; print('outer atoms (deg):', [(round(float(lp.TH[i])*180/np.pi,2), round(float(mu1[i]),4)) for i in idx])
for (j,D) in ((1,24),(2,14),(4,8),(1,40)):
    res=[]
    for v in lll_candidates(lp, D, j):
        res.append((lp.J([c if i%j==0 else 0 for i,c in enumerate(np.repeat(v,1))]) if False else None, v))
    # compute J of Q(z^j)
    out=[]
    for v in lll_candidates(lp,D,j):
        co=[0]*(j*(len(v)-1)+1)
        for i,c in enumerate(v): co[i*j]=c
        nz=np.polynomial.polynomial.polyval(lp.mpts, np.array(co,float))
        l2=np.sum(lp.mm*np.abs(nz)**2)/lp.mm.sum()
        out.append((lp.J(co), l2, flint.fmpz_poly(co).factor()[1]))
    out.sort(key=lambda t:t[0])
    print('j',j,'D',D)
    for o in out[:5]: print('   J %.5f  L2 %.4f'%(o[0],o[1]), [ (str(f),e) for f,e in o[2]][:4])
