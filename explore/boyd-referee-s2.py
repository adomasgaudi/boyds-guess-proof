from fractions import Fraction as Fr
import math
def phi(c,b,g):
    s=1-c*c; d=c/s
    L=(1+2*c*d)*g+c*d*d+b*d; R=2-g*g-(g+d)**2
    return R-abs(L)
def maxphi_float(c,b):
    s=1-c*c; d=c/s; lo,hi=-1.0,1-d
    if lo>hi: return -1e9
    for _ in range(200):
        m1=lo+(hi-lo)/3; m2=hi-(hi-lo)/3
        if phi(c,b,m1)<phi(c,b,m2): lo=m1
        else: hi=m2
    return max(phi(c,b,lo),phi(c,b,-1.0),phi(c,b,1-d))
def cstar(b):
    lo,hi=0.01,0.99
    for _ in range(100):
        m=(lo+hi)/2
        if maxphi_float(m,b)>=0: lo=m
        else: hi=m
    return lo
for b in range(-4,6): print('b',b,'c*',round(cstar(b),7),'M>',round(1/cstar(b),6))
# exact: candidates endpoints, vertices of R-L and R+L, zero of L
def maxphi_exact(c,b):
    s=1-c*c; d=c/s; A=1+2*c*d; B0=c*d*d+b*d
    lo,hi=Fr(-1),1-d
    if lo>hi: return None
    # R = 2 - g^2 - (g+d)^2 = -2g^2 -2dg + 2 - d^2 ; R -/+ L vertex: derivative -4g-2d -/+ A =0
    cands=[lo,hi,(-2*d-A)/4,(-2*d+A)/4,-B0/A]
    return max(phi(c,b,g) for g in cands if lo<=g<=hi)
for c0,bs in [(Fr('0.75488'),[0,1]),(Fr('0.68233'),[-1,2]),(Fr('0.57195'),[b for b in range(-60,61) if b not in (-1,0,1,2)])]:
    print(c0, 'max over bs of maxphi', float(max(maxphi_exact(c0,b) for b in bs)), 'all<0', all(maxphi_exact(c0,b)<0 for b in bs))
# |b|>60 bound at c0=0.57195
c=Fr('0.57195'); s=1-c*c; d=c/s; print('|b|=61 bound', float(61*d-(1+2*c*d)-c*d*d))
