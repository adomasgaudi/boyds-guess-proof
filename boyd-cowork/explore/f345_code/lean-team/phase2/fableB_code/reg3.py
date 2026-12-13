import numpy as np, math
from lib import I, LB
for d in (32,36,41,43):
  for frac in (1.0,0.97,0.9):
    x=frac*LB*(1-4/d)
    rng=np.random.default_rng(2)
    G=rng.uniform(-0.6,0.6,(5000,3))
    for om in ((0.15,0.15,0.20,0.26),(0.25,0.25,0.28,0.30)):
        out=[]
        for s in (1.0,-1.0):
            mx=np.zeros(8); mn8=1e9; mx8=-1e9; cnt=0; gm=0
            for g in G:
                In,r=I(x,g,s)
                if np.max(np.abs(r))>=1: continue
                if any(abs(In[n])>om[n]*(n+1) for n in range(3)): continue
                if abs(In[3])<4-4*om[3]: continue
                cnt+=1; mx=np.maximum(mx,np.abs(In)); mn8=min(mn8,In[7]); mx8=max(mx8,In[7]); gm=max(gm,np.max(np.abs(g)))
            out.append((s,cnt,round(gm,3),np.round(mx[4:7],2),round(mn8,2),round(mx8,2)))
        print("d",d,"x/top",frac,"om",om)
        for o in out:
            s,cnt,gm,m,mn8,mx8=o
            if cnt==0: print("   s",s,"EMPTY region"); continue
            print("   s",s,"cnt",cnt,"gmax",gm,"max|I5,6,7|",m,"I8 in [",mn8,mx8,"]  => need |O_n|/n <",np.round([(n-m[n-5])/n for n in (5,6,7)],3)," |O_8|/8 <",round((12+mn8)/8,3))
