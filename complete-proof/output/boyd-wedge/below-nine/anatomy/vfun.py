import numpy as np
def V(z, weights, gamma):
    z=np.asarray(z,dtype=complex)
    out=z.real.copy()
    for j,g in enumerate(gamma,2): out+=float(g)*(z**j).real
    for p,w in weights:
        out+=float(w)*np.log(np.abs(np.polyval([float(c) for c in p],z)))
    return out
def circle(r,n=8192):
    phi=(np.arange(n)+0.5)*np.pi/n
    return r*np.exp(1j*phi)
