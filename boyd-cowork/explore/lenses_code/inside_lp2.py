import numpy as np
from inside_lp import LP, Omega, c, S
for tau,t,x in ((0.10,0.10,0.3796),(0.10,0.10,0.30),(0.20,0.20,0.3374),(0.20,0.20,0.30),(0.25,0.25,0.3163)):
    Om=Omega(tau,x); m=np.exp(-c*tau)-S
    print("tau=%.2f t=%.2f x=%.4f Omega=%.3f margin=%.4f :"%(tau,t,x,Om,m), " ".join("Y=%.1f:%.3f"%(Y,LP(tau,t,x,Y,Om)) for Y in (0.45,0.6,0.8,1.0,1.3,1.6,2.0,2.5,3.0)))
    print("    with Omega/2:", " ".join("Y=%.1f:%.3f"%(Y,LP(tau,t,x,Y,Om/2)) for Y in (0.45,0.6,0.8,1.0,1.3,1.6,2.0)))
    print("    with Omega=0:", " ".join("Y=%.1f:%.3f"%(Y,LP(tau,t,x,Y,0)) for Y in (0.45,0.6,0.8,1.0,1.3,1.6,2.0)))
