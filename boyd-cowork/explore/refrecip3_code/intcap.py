"""Referee: capacity of a finite union of real intervals (own code; method = hyperelliptic g' = q/sqrt(R))."""
import numpy as np
from scipy.integrate import quad
def cap_intervals(iv, M=600):
    iv = sorted((float(a), float(b)) for a, b in iv); m = [list(iv[0])]
    for a, b in iv[1:]:
        if a <= m[-1][1] + 1e-14: m[-1][1] = max(m[-1][1], b)
        else: m.append([a, b])
    n = len(m); ends = np.array(m).ravel(); c0 = ends.mean(); sc = (ends.max() - ends.min())/2
    e = (ends - c0)/sc; iv = e.reshape(n, 2)                      # normalised to about [-1,1]
    q = np.array([1.0])
    if n > 1:
        th = (np.arange(M) + 0.5)*np.pi/M; A = np.zeros((n-1, n)); 
        for i in range(n-1):
            lo, hi = iv[i][1], iv[i+1][0]; x = (lo+hi)/2 + (hi-lo)/2*np.cos(th)
            oth = np.ones(M)
            for v in e:
                if v != lo and v != hi: oth *= np.abs(x - v)
            w = (np.pi/M)/np.sqrt(oth)
            for k in range(n): A[i, k] = np.sum(w*x**k)
        q = np.concatenate((np.linalg.solve(A[:, :n-1], -A[:, n-1]), [1.0]))
    bN = e[-1]
    def f(u):
        x = bN + u*u; return 2*np.polyval(q[::-1], x)/np.sqrt(np.prod(np.abs(x - e[:-1]))) - 2*u/(u*u + 1)
    val = quad(f, 0, 1, epsabs=1e-13, epsrel=1e-13, limit=300)[0] + quad(f, 1, np.inf, epsabs=1e-13, epsrel=1e-13, limit=300)[0]
    # g(x) = log(x - bN + 1) + val + o(1)  => -log cap(normalised) = val
    return sc*np.exp(-val)
if __name__ == "__main__":
    print(cap_intervals([(0, 4)]), 1.0)
    a, b = 0.7, 2.3; print(cap_intervals([(-b, -a), (a, b)]), np.sqrt(b*b - a*a)/2)
    r = sorted(np.concatenate((np.roots([1, 0, -3, 0.5-2]).real, np.roots([1, 0, -3, 0.5+2]).real)))
    print(cap_intervals([(r[0], r[1]), (r[2], r[3]), (r[4], r[5])]), 1.0)
