import numpy as np, math, time
from lib import I, LB
t0=time.time()
for d in (32,41):
    x=LB*(1-4/d); tau=LB/d
    triv=np.array([ (x/tau)*2*math.sinh(n*tau) for n in range(1,9)])
    rng=np.random.default_rng(1)
    G=rng.uniform(-0.6,0.6,(6000,3))
    data=[]
    for s in (1.0,-1.0):
        for g in G:
            In,r=I(x,g,s)
            if np.max(np.abs(r))>=1: continue
            data.append((s,g,In))
    for om in (1.0,0.6,0.4):
      for s in (1.0,-1.0):
        mx=np.zeros(8); mn8=1e9; cnt=0; gmax=0; bad567=0; bad8=0
        for (s_,g,In) in data:
            if s_!=s: continue
            if np.any(np.abs(In[:3])>om*triv[:3]): continue
            if abs(In[3])<4-om*triv[3]: continue
            cnt+=1; mx=np.maximum(mx,np.abs(In)); gmax=max(gmax,np.max(np.abs(g))); mn8=min(mn8,In[7])
            if any(abs(In[n-1])+om*triv[n-1]>=n for n in (5,6,7)): bad567+=1
            if In[7]-om*triv[7] <= -12: bad8+=1
        print("d",d,"om",om,"s",s,"cnt",cnt,"gmax %.3f"%gmax,"max|I5,6,7|",np.round(mx[4:7],3),"minI8 %.3f"%mn8,"lam!=0 poss %.3f"%(bad567/max(cnt,1)),"m0>=3 poss %.3f"%(bad8/max(cnt,1)))
print(time.time()-t0)
