# E5: threshold table for Theorem R (sqrt-d range), pure paper bound.
# Condition (assume L < LB): for all m<=k:  LB*exp(4 m LB/d)*(1+(m+1)*sqrt(LB*(1-k/d)/d)) <= log(phi)
import math
theta=1.3247179572447460; LB=1.5*math.log(theta); LP=math.log((1+5**0.5)/2)
def ok(k,d,cF=1.0):
    return all(LB*math.exp(4*m*LB/d)*(1+cF*(m+1)*math.sqrt(LB*(1-k/d)/d))<LP for m in range(1,k+1))
def d0(k,cF=1.0):
    d=3*k
    while not ok(k,d,cF): d+=1
    # monotone check
    assert all(ok(k,dd,cF) for dd in range(d,d+2000,7))
    return d
print("LB=",LB,"log phi=",LP,"ratio-1=",LP/LB-1, " asymptotic (k+1)/sqrt(d) <",(LP/LB-1)/math.sqrt(LB))
print("k : d0(k) Frobenius constant 1 | with constant sqrt(2/3) (conjectural C_N)")
for k in [1,2,3,4,5,6,7,8,10,12,15,20,30,50,100]:
    print(k, d0(k), d0(k,math.sqrt(2/3)), " d0/(k+1)^2=%.2f"%(d0(k)/(k+1)**2))
