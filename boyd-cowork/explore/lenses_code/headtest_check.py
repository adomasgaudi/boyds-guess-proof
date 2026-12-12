import csv, numpy as np
from headtest import *
mx=-1e9; mn=1e9; n=0; margins=[]
for r in csv.DictReader(open('../../search/small_G.csv')):
    if r['reciprocal']!='0' or r['k_on']!='0': continue
    co=[int(x) for x in r['coefficients_leading_first'].split()]
    if abs(co[-1])!=1: continue
    p=co[::-1]; d=len(p)-1
    R=max(abs(np.roots(co))); c=d*np.log(R)
    v=certify(p,cgrid=[c])           # must be <= 0 at the true house
    mx=max(mx,v); n+=1
    w=certify(p)                      # margin over c in [0.30, log B]
    margins.append((w,d,int(r['k_inside']),float(r['G']),r['coefficients_leading_first']))
print("n",n,"max (lhs-rhs) at true R (theorem says <=0):",mx)
margins.sort()
for m in margins[:22]: print("margin %.4f d=%d k=%d G=%.4f [%s]"%m)
