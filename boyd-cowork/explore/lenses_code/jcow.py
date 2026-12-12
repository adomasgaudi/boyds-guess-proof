# Theorem J (hedgehog, each spike at its own length) applied to the wedge profile: what constant does it give?
# Spikes: outside roots x=c -> h = e^{2c}, e^{4c}; inside roots at best h = 1 (adversary's best case).
import numpy as np
from scipy.integrate import quad
from scipy.optimize import brentq
def m(rho):
    rho=min(rho,1.0)
    return 2*quad(lambda s: np.arcsin(s)/s if s>0 else 1.0,0,rho)[0]
def ok(c,t):
    # J satisfied for all lambda > e^{4c}?
    for lam in np.exp(4*c)*(1+np.logspace(-6,1.5,400)):
        lhs=(1-t)*(m(np.exp(2*c)/lam)+m(np.exp(4*c)/lam))+2*t*m(1/lam)
        if lhs<2*np.pi*np.log(lam/(lam-1)): return False
    return True
for t in (0,0.1,0.2,0.3,1/3):
    c=brentq(lambda c: (1 if ok(c,t) else -1),0.05,0.6,xtol=1e-4)
    print("t=%.3f  Theorem-J bound c >= %.4f   (Boyd needs 0.4218; Smyth-flat gives %.4f)"%(t,c,0.2812/(1-t)))
