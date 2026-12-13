import numpy as np, flint, time
from k4KEYS_lp import *
lp = LP(4, 4, 41, -1, nt=1001); lp.solve()
for (j,D) in ((1,60),(1,100),(1,160),(4,25),(4,40),(2,60)):
    t=time.time(); out=[]
    for v in lll_candidates(lp,D,j, scale=2.0**50):
        co=[0]*(j*(len(v)-1)+1)
        for i,c in enumerate(v): co[i*j]=c
        nz=np.polynomial.polynomial.polyval(lp.mpts, np.array(co,float))
        l2=np.sum(lp.mm*np.abs(nz)**2)/lp.mm.sum()
        out.append((lp.J(co), l2, co))
    out.sort(key=lambda t:t[0])
    print('j',j,'D',D,'%.0fs'%(time.time()-t), 'minL2 %.4f'%min(o[1] for o in out))
    for o in out[:3]:
        fs=flint.fmpz_poly(o[2]).factor()[1]
        print('   J %.5f  L2 %.4f height %d'%(o[0],o[1],max(abs(c) for c in o[2])), [(f.degree(),e,f.is_cyclotomic(), round(lp.J([int(c) for c in f.coeffs()]),4)) for f,e in fs][:6])
