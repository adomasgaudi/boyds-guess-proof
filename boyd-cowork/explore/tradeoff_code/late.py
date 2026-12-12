# Late Deviation inequality:  |e| x mu0^2 <= 2 (1 - sum_{i<N} S_i^2),  S = A h0,  x = M0/M   (star)
# and its closed form  sum_{i<N} S_i^2 >= (x - eps_N)^2,  eps_N = 2(1-c^2) c^(N-1)/kappa0 + t_N,  t_N = ||P_{>=N}(A0 h0)||.
import numpy as np, pickle, math, tlib
from tlib import *
from cloud import parts
c = 1/theta; kappa0 = c*(1+c)**2/(3-c*c)
K = 1 << 15; z = np.exp(2j*np.pi*np.arange(K)/K)
def taylor(F): return np.fft.fft(F(z))/K
A0, h0, _, _ = parts(CUBIC)
m0 = np.abs(taylor(lambda w: A0(w)*h0(w)))**2
def tN(N): return math.sqrt(max(0.0, 1-m0[:N].sum()))
def epsN(N): return 2*(1-c*c)*c**(N-1)/kappa0 + tN(N)
def Mbound(N, e=1):
    eps = epsN(N)
    # largest x in (eps,1] with e x c^2 <= 2(1-(x-eps)^2)
    xs = np.linspace(0, 1, 200001); ok = e*xs*c*c <= 2*(1-np.maximum(xs-eps, 0)**2)
    return theta/xs[ok].max()
if __name__ == '__main__':
    print('closed-form bound (l = 1; for general j read N as N/j):')
    for N in (5, 6, 8, 10, 12, 14, 16, 18, 20, 24, 28, 32, 40, 60):
        print('  N=%2d  t_N=%.5f eps_N=%.5f  M >= %.6f (|e|=1)   %.6f (|e|=2)' % (N, tN(N), epsN(N), Mbound(N), Mbound(N, 2)))
    X = (1/(4*theta**2) + math.sqrt(1/(16*theta**4)+1)); print('limit: theta*X, X-1/X = 1/(2 theta^2):', theta*X, ' |e|=2:', theta*theta)
    # check (star) on examples
    def chk(p, name):
        d, k, M, G, _ = stats(p)
        if k > d-k: p = rev(p); p = [v*p[-1] for v in p]; d, k, M, G, _ = stats(p)
        j, cj = first_index(series(p, 2*d))
        N, q = max(((agreement(p, q, 4*d), q) for nm, sg, q in models(j) if p != q), key=lambda t: t[0])
        A, h, _, _ = parts(p); a0, hh0, _, _ = parts(q)
        S = taylor(lambda w: A(w)*hh0(w)); T = taylor(lambda w: a0(w)*h(w))
        e = series(p, N+1)[N]-series(q, N+1)[N]; x = theta/M
        lhs = abs(e)*x*c*c; rhs = 2*(1-(np.abs(S[:N])**2).sum())
        print('  %-22s j=%d N=%2d e=%+d x=%.4f  lhs=%.4f <= rhs=%.4f %s | prefix mass %.4f vs x^2=%.4f | max|S_i-T_i|,i<N: %.1e  S_N-T_N=%.4f (e mu mu0=%.4f)' % (name, j, N, e, x, lhs, rhs, 'ok' if lhs <= rhs+1e-9 else 'VIOLATION', (np.abs(S[:N])**2).sum(), x*x, np.abs(S[:N]-T[:N]).max(), (S[N]-T[N]).real, e*c/M))
    p = [0]*31
    for ex, cc in [(30, 1), (29, 1), (27, -1), (19, 1), (16, -1), (8, 1), (3, 1), (2, 1), (0, -1)]: p[ex] = cc
    chk(p, 'degree-30 example'); chk([1, -1, 0, 0, 0, 0, 0, 1], 'x^7-x+1'); chk([-1, -1, 0, 0, 1], 'x^4-x-1'); chk([1, -1, 1, 0, -1, 1], 'quintic 1.3497')
    rows = pickle.load(open('stress_stage2.pkl', 'rb')); viol = 0; n = 0
    for r in rows:
        if r[8] >= 10**6 or r[3] > 40: continue
        p = list(r[10]); j = r[5]; N = r[8]
        q = max(((agreement(p, q, 4*r[3]), q) for nm, sg, q in models(j) if p != q), key=lambda t: t[0])[1]
        A, h, _, _ = parts(p); a0, hh0, _, _ = parts(q)
        S = taylor(lambda w: A(w)*hh0(w))
        e = series(p, N+1)[N]-series(q, N+1)[N]
        n += 1
        if abs(e)*(theta/r[2])*c*c > 2*(1-(np.abs(S[:N])**2).sum())+1e-7: viol += 1
        if n >= 3000: break
    print('(star) on', n, 'stress factors: violations', viol)
