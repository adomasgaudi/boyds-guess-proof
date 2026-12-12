# Lexicographic limit, first block: f = 1 + w phi_1(xi) + .., phi_1 known up to degree p-1, free beyond.
# cost = inf over psi = O(xi^p) of exp mean log X(|phi + psi|), X - 1/X = c/2.
import numpy as np, sys
from scipy.optimize import minimize
xi = np.exp(2j*np.pi*(np.arange(2048)+0.5)/2048)
X = lambda c: c/4 + np.sqrt(1+c*c/16)
def cost(phi, K=14):
    p = len(phi); base = np.polyval(list(phi)[::-1], xi)
    def G(co):
        psi = sum((co[i]+1j*co[K+i])*xi**(p+i) for i in range(K))
        return float(np.mean(np.log(X(np.abs(base+psi)))))
    r = minimize(G, np.zeros(2*K), method='BFGS')
    return float(np.exp(r.fun))
if __name__ == '__main__':
    print('zeros after -1 + xi:')
    for p in range(2, 13): print('  known up to degree %2d: %.6f' % (p-1, cost((-1, 1)+(0,)*(p-2))), flush=True)
    print('one more nonzero coefficient e\' at degree p:')
    for p in range(2, 9):
        print('  p=%d  e\'=+1: %.6f  e\'=-1: %.6f' % (p, cost((-1, 1)+(0,)*(p-2)+(1,)), cost((-1, 1)+(0,)*(p-2)+(-1,))), flush=True)
