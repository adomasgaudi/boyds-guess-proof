# Referee: logarithmic capacity and Green function of a finite union of real intervals (own code).
# E = U [a_i,b_i], R(x) = prod (x-a_i)(x-b_i).  g'(z) = q(z)/sqrt(R(z)), q monic of degree N-1 with
# int over each gap of q/sqrt|R| = 0.   -log cap = int_{b_N}^inf ( q/sqrt R - 1/(x-b_N+1) ) dx.
import numpy as np
from scipy.integrate import quad
_th = (np.arange(400)+0.5)*np.pi/400           # Gauss-Chebyshev nodes
def _setup(iv):
    iv = sorted((float(a), float(b)) for a, b in iv)
    # merge touching/overlapping
    m = [list(iv[0])]
    for a, b in iv[1:]:
        if a <= m[-1][1] + 1e-15: m[-1][1] = max(m[-1][1], b)
        else: m.append([a, b])
    return m
def _q(iv):
    N = len(iv); ends = np.array(iv).ravel()
    if N == 1: return np.array([1.0]), ends
    A = np.zeros((N-1, N-1)); rhs = np.zeros(N-1)
    for i in range(N-1):
        lo, hi = iv[i][1], iv[i+1][0]; mid, h = (lo+hi)/2, (hi-lo)/2
        x = mid + h*np.cos(_th)
        other = np.ones_like(x)
        for e in ends:
            if e != lo and e != hi: other *= np.abs(x-e)
        w = (np.pi/len(_th))/np.sqrt(other)        # dx/sqrt((x-lo)(hi-x)) = dtheta
        for k in range(N-1): A[i, k] = np.sum(w*x**k)
        rhs[i] = -np.sum(w*x**(N-1))
    c = np.linalg.solve(A, rhs)
    return np.concatenate((c, [1.0])), ends        # ascending powers
def cap(iv):
    iv = _setup(iv); q, ends = _q(iv); bN = iv[-1][1]
    def f(u):                                       # x = bN + u^2
        x = bN + u*u
        qq = np.polyval(q[::-1], x)
        rest = np.prod(np.abs(x-ends[:-1]))
        return 2*qq/np.sqrt(rest) - 2*u/(u*u+1)
    val = quad(f, 0, 1, epsabs=1e-13, epsrel=1e-13, limit=200)[0] + quad(f, 1, np.inf, epsabs=1e-13, epsrel=1e-13, limit=400)[0]
    return float(np.exp(-val))
def green_at(iv, x0):
    """g(x0, inf) for real x0 outside E (in a gap or outside)."""
    iv = _setup(iv); q, ends = _q(iv)
    # integrate g' from nearest endpoint of E to x0 along the real axis: g' = +- q/sqrt|R| (real in gaps)
    pts = np.array(iv).ravel(); e0 = pts[np.argmin(np.abs(pts-x0))]
    sgn = 1.0 if x0 > e0 else -1.0
    def f(u):
        x = e0 + sgn*u*u
        rest = np.prod(np.abs(x-ends[ends != e0]))
        return 2*np.polyval(q[::-1], x)/np.sqrt(rest)
    return abs(quad(f, 0, np.sqrt(abs(x0-e0)), epsabs=1e-13, epsrel=1e-13, limit=200)[0])
if __name__ == "__main__":
    print("one interval [0,4]: cap", cap([(0,4)]), "(exact 1)")
    a, b = 0.7, 2.3
    print("[-b,-a]U[a,b]: cap", cap([(-b,-a),(a,b)]), "exact", np.sqrt(b*b-a*a)/2)
    # preimage of [-2,2] under x^3-3x+0.5: three intervals, cap exactly 1
    r = sorted(np.concatenate((np.roots([1,0,-3,0.5-2]).real, np.roots([1,0,-3,0.5+2]).real)))
    print("preimage of [-2,2] under x^3-3x+1/2:", [round(v,4) for v in r], "cap", cap([(r[0],r[1]),(r[2],r[3]),(r[4],r[5])]), "(exact 1)")
    print("green of [-1,1] at 3:", green_at([(-1,1)],3.0), "exact", np.log(3+np.sqrt(8)))
    # R3 identity on an asymmetric inversion-invariant real set E = [-3,-1/3] U [1/2,2]
    E = [(-3,-1/3),(0.5,2)]; JE = [(-5/3,-1),(1,1.25)]
    print("R3 test: cap(E) exp(-g_G(0,inf)) =", cap(E)*np.exp(-green_at(E,0.0)), "  2 cap(J(E)) =", 2*cap(JE))
    E = [(-4,-2),(-0.5,-0.25),(1/3,3)]; JE = [(-(4+0.25)/2,-(2+0.5)/2),(1,(3+1/3)/2)]
    print("R3 test 2:", cap(E)*np.exp(-green_at(E,0.0)), 2*cap(JE))
