# j2_exact.py: exact m=2 joint value in the limit model (closed form, see REPORT sec. 3) vs V1 and Lemma U.
import numpy as np
def J2(x, L):
    a = 2*np.sinh(x); psi = np.pi*x/L; b = 2*L/np.pi*np.sin(psi)
    return a + b + a*b/max(a, b)**2*max(0.0, abs(a*np.cos(psi) - b*np.cosh(x)) - a - b), a + b
th = max(np.real(np.roots([1,0,-1,-1]))); LB = 1.5*np.log(th)
for L in [LB, 1.0, 2.0]:
    xs = np.linspace(1e-4, L*(1-1e-6), 20001); v = np.array([J2(x, L) for x in xs])
    i = np.argmax(v[:,0]-v[:,1])
    print('L=%.4f  max_x (J2 - V1) = %.3e at x/L=%.4f ; max_x J2 = %.6f ; 2 sinh L = %.6f ; J2<=2sinhL everywhere: %s'
          % (L, (v[:,0]-v[:,1])[i], xs[i]/L, v[:,0].max(), 2*np.sinh(L), bool((v[:,0] <= 2*np.sinh(L)+1e-12).all())))
