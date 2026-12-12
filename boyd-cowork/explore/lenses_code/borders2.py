# Borders from Theorem H*:  Boyd holds if  kap_j |s_j| + 0.75488 E <= 0.13116  (G < B assumed for contradiction).
# (a) with Lemma E here (|disc|>=1):        1.06048 sqrt( j e^{2.8436 j/d} (log d + 1.4218)/d ) <= 0.13116
# (b) with WEDGE-SCHUR's energy identity (sum sigma_K^2/K <= 2 d x, x <= c) and |O_m| <= 2.0066 c m:
#       (0.8464/d) [ sqrt(1.56984 * 2 c j d) + 2.0066 c j + 0.75488 * 2.0066 c j^1.5/sqrt 5 ] <= 0.13116
import numpy as np
c=0.4217994
def okA(j,d): return 1.06048*np.sqrt(j*np.exp(2.8436*j/d)*(np.log(d)+1.4218)/d)<=0.13116
def okB(j,d): return (0.8464/d)*(np.sqrt(1.56984*2*c*j*d)+2.0066*c*j+0.75488*2.0066*c*j**1.5/np.sqrt(5))<=0.13116
def border(ok,j):
    lo,hi=3*j,10**12
    while hi-lo>1:
        mid=(lo+hi)//2
        if ok(j,mid): hi=mid
        else: lo=mid
    return hi
print("  k   (a) disc only   (b) with Schur energy   WEDGE-SCHUR Thm R")
ref={1:110,2:241,3:416,4:633,5:892,6:1195,8:1927,10:2830,20:9895,30:21213,50:56606,100:219498}
for k in (1,2,3,4,5,6,8,10,20,30,50,100,300,1000,10000,100000):
    print("%6d %12d %14d %18s"%(k,border(okA,k),border(okB,k),ref.get(k,'-')))
