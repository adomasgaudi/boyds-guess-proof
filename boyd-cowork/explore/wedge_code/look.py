import json, numpy as np, flint
rows=json.load(open('frontier.json'))
cnt=0; cyc_ok=0; tot=0; notmonic=0
from collections import Counter
defect=Counter()
for G,d,k,M,j,c in sorted(rows):
    kk=min(k,d-k)
    if d<=40: defect[(kk-j)]+=1
    if j==k and d<=40:
        eps=c[0]; w=[c[i]-eps*c[d-i] for i in range(j,d-j+1)]
        tot+=1
        if abs(w[-1])!=1: notmonic+=1
        fac=flint.fmpz_poly(w).factor()
        # cyclotomic test: all roots modulus 1
        r=np.roots(w[::-1]) if len(w)>1 else np.array([1.0])
        if np.all(np.abs(np.abs(r)-1)<1e-6): cyc_ok+=1
        prim=not all((c[i]==0) or i%k==0 for i in range(d+1))
        if prim and cnt<8 and k>=2:
            cnt+=1; print('G=%.4f d=%d k=%d M=%.4f'%(G,d,k,M),'P=',c,'W factors=',fac)
print('j==k:',tot,'all W-roots on circle:',cyc_ok,'|c_j|!=1:',notmonic)
print('defect k-j histogram (min(k,d-k)-j):',sorted(defect.items()))
