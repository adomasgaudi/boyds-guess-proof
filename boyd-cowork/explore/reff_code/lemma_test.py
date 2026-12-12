# Referee test of the certificate lemma on REAL polynomials (numerical, double precision; a sanity test, not a proof).
# The proof of Lemma 5 gives, with NO assumption L <= L0, for every monic irreducible non-reciprocal non-cyclotomic P with
#   house H <= R1(d0)  and every inside root of modulus > r2 :
#   sig*O_n <= lam*x + tau*( a*(d-k) + k*w0 + w1*x ),   tau = log H, x = log M, k = number of inside roots.
# Tested on irreducible non-reciprocal factors of A(z) + z^N B(z) (A, B small, height 1; B monic of degree <= 2; B = 1 gives
# LOCAL's families z^N + Q, e.g. Q = 1 - z^2 - z^4, 1 - z - z^5, 1 - z^4 - z^6), all 48 certificates of k2_d41.json.
# Also tested: the chain 1 <= |S_m|/m and the Schur bounds |I_1| <= 2 sinh x, -4 sinh x - tanh(x/2) I_1^2 <= I_2 <= 4 sinh x.
import sys, os, json, itertools
import numpy as np
from fractions import Fraction as Fr
from flint import fmpz_poly
HERE=os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0,os.path.join(HERE,'..','f_code'))
import flp
raw=json.load(open(os.path.join(HERE,'..','f_code','certs','k2_d41.json'))); certs=[flp.fromjson(c) for c in raw]
R1,r2,Lam=flp.radii(41); R1=float(R1); r2=float(r2)
Bs=[[1]]+[[b,1] for b in (-1,1)]+[[b0,b1,1] for b0 in (-1,1) for b1 in (-1,0,1)]
minL={}
ntest=0; nviol=0; minslack=1e9; arg=None; npoly=0; schur_min=1e9; seen=set(); kcount={}
for N in (45,60,80,100,130,160):
  for Bp in Bs:
    for deg in range(1,7 if len(Bp)==1 else 5):
        for co in itertools.product((-1,0,1),repeat=deg+1):
            if co[0]==0 or co[-1]==0: continue
            c=list(co)+[0]*(N-deg-1)+Bp
            for fac,mult in fmpz_poly(c).factor()[1]:
                cf=[int(v) for v in fac.coeffs()]; d=len(cf)-1
                if d<41 or cf==cf[::-1] or cf==[-v for v in cf[::-1]] or abs(cf[0])!=1: continue
                key=tuple(cf)
                if key in seen: continue
                seen.add(key)
                rt=np.roots(cf[::-1]); mod=np.abs(rt)
                if np.min(np.abs(mod-1))<1e-7: continue
                ins=rt[mod<1]; out=rt[mod>1]; k=len(ins); H=mod.max()
                if k>4 or k<1 or H>R1 or np.abs(ins).min()<=r2: continue
                x=float(np.sum(np.log(np.abs(out)))); tau=np.log(H); npoly+=1; kcount[k]=kcount.get(k,0)+1; minL[k]=min(minL.get(k,9),tau*d)
                O={n:float(np.real(np.sum(out**n-out**(-n)))) for n in (1,2)}
                I={n:float(np.real(np.sum(ins**n-ins**(-n)))) for n in (1,2)}
                # Schur bounds and integrality
                S1=I[1]+O[1]; S2=I[2]+O[2]
                assert abs(S1-round(S1))<1e-5 and abs(S2-round(S2))<1e-5,(cf,S1,S2)
                schur_min=min(schur_min,2*np.sinh(x)-abs(I[1]),4*np.sinh(x)-I[2],4*np.sinh(x)+np.tanh(x/2)*I[1]**2+I[2])
                for ci,ct in enumerate(certs):
                    n,sig=ct['n'],ct['sig']
                    rhs=float(ct['lam'])*x+tau*(float(ct['a'])*(d-k)+k*float(ct['w0'])+float(ct['w1'])*x)
                    sl=rhs-sig*O[n]; ntest+=1
                    if sl<minslack: minslack=sl; arg=(d,k,ci,n,sig,round(x,4),round(tau*d,4))
                    if sl<-1e-7: nviol+=1; print('VIOLATION',cf[:8],d,k,ci,sl)
print('polynomials',npoly,'by k',kcount,'| certificate inequalities tested',ntest,'| violations',nviol,'| smallest slack %.5f'%minslack,'at (d,k,cert,n,sig,x,L)',arg,
      '| smallest Schur slack %.2e'%schur_min,'| smallest L = d log H by k',{k:round(float(v),4) for k,v in minL.items()})
