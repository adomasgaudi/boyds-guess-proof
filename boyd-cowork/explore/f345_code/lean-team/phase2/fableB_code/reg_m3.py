# m=3 row, k=4: c_in params (e^-x, g1, g2, t, s). Region: |I_1|<=om1, |I_2|<=2 om2, |I_3|>=3-3 om3. What do S_4,S_5,S_6 need?
import numpy as np, math
from lib import LB
def roots(x,g1,g2,t,s):
    p=np.array([s],float); q=np.array([1.0])
    for gam in [t,g2,g1,math.exp(-x)]:
        zp=np.concatenate(([0.0],p)); qq=np.concatenate((q,[0.0]))
        p,q = gam*qq+zp, qq+gam*zp
    return np.roots(p[::-1])
for d in (32,36,41):
  for frac in (1.0,0.95):
    x=frac*LB*(1-4/d); rng=np.random.default_rng(3)
    for om in ((0.15,0.15,0.22),(0.25,0.25,0.30)):
        for s in (1.0,-1.0):
            mx4=mx5=0; lo6=1e9; hi6=-1e9; cnt=0; tmin=9
            for _ in range(6000):
                g1,g2=rng.uniform(-0.5,0.5,2); t=rng.uniform(-1,1)
                if rng.random()<0.5: t=math.copysign(1-abs(rng.uniform(0,0.3))**2, t)
                r=roots(x,g1,g2,t,s)
                if np.max(np.abs(r))>=1: continue
                In=[np.sum(r**n-r**(-n)).real for n in range(1,7)]
                if abs(In[0])>om[0] or abs(In[1])>2*om[1] or abs(In[2])<3-3*om[2]: continue
                cnt+=1; mx4=max(mx4,abs(In[3])); mx5=max(mx5,abs(In[4])); lo6=min(lo6,In[5]); hi6=max(hi6,In[5]); tmin=min(tmin,abs(t))
            if cnt==0: print("d",d,"x/top",frac,"om",om,"s",s,"EMPTY"); continue
            print("d",d,"x/top",frac,"om",om,"s",s,"cnt",cnt,"|t|min %.2f"%tmin,"max|I4| %.2f max|I5| %.2f"%(mx4,mx5),"I6 in [%.2f,%.2f]"%(lo6,hi6),
                  "=> need |O4|/4<%.3f |O5|/5<%.3f ; S6=-3 forced if O6/6 in (%.3f, %.3f)"%((4-mx4)/4,(5-mx5)/5,(-9-lo6)/6,(3-hi6)/6))
