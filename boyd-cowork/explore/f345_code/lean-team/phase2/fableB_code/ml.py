import numpy as np, itertools
def mahler(c):  # c high->low
    r=np.roots(c); return np.prod(np.maximum(1,np.abs(r)))*abs(c[0])
res=[]
R=3
for l3,l2,l1 in itertools.product(range(-R,R+1),repeat=3):
    for s in (1,-1):
        c=[1,l3,l2,l1,s,-l1,-l2,-l3,-1]
        res.append((mahler(c),l3,l2,l1,s))
res.sort()
for r in res[:40]: print("%.5f"%r[0],r[1:])
