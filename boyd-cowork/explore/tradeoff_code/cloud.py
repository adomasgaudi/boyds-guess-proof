# Cloud identity: f = f0 mod z^N, f/f0 = 1 + e z^N + ...  =>  e*x = [z^N](A/A0 - h/h0),  x = mu/mu0 = M0/M.
# Split: [z^N](A/A0 - h/h0) = (I_A - I_h) - R,  I = N-th Fourier coefficient on the unit circle (cloud part),
# R = sum of residues of z^(-N-1)(A/A0 - h/h0) at the zeros of A0 and h0 (displacement part).
import numpy as np, pickle, tlib
from tlib import *
def bl(zeros, z):
    out = np.ones_like(z)
    for a in zeros: out = out*(z-a)/(1-np.conj(a)*z)
    return out
def parts(p):
    r = np.roots(p[::-1]); ins = r[abs(r) < 1]; eta = 1/np.conj(r[abs(r) > 1])
    sA = np.sign(bl(ins, np.array([0j]))[0].real); sh = np.sign(bl(eta, np.array([0j]))[0].real)
    return (lambda z: sA*bl(ins, z)), (lambda z: sh*bl(eta, z)), ins, eta
def run(p, name):
    d, k, M, G, _ = stats(p)
    if k > d-k: p = rev(p); p = [c*p[-1] for c in p]; d, k, M, G, _ = stats(p)
    j, cj = first_index(series(p, 2*d))
    best = max(((agreement(p, q, 4*d), q) for nm, sg, q in models(j) if p != q), key=lambda t: t[0])
    N, q = best
    A, h, ins, eta = parts(p); A0, h0, ins0, eta0 = parts(q)
    K = 1 << 14; th = (np.arange(K)+0.5)*2*np.pi/K
    F = lambda z: A(z)/A0(z) - h(z)/h0(z)
    z = np.exp(1j*th); I = np.mean(F(z)*z**(-N)).real
    rr = 0.85*min(abs(ins0).min(), abs(eta0).min()); z = rr*np.exp(1j*th); tay = (np.mean(F(z)*z**(-N))).real
    a = series(p, N+1); b = series(q, N+1); e = a[N]-b[N]           # f - f0 = e z^N + ...  and f/f0 - 1 = e z^N + ...
    x = theta/M
    print('%s: d=%d k=%d j=%d N=%d  M=%.5f  x=theta/M=%.4f  e=%d | e*x=%.4f  Taylor coeff=%.4f | cloud part I_A-I_h=%+.4f  displacement part -R=%+.4f | 2(1-x^2)=%.4f' % (name, d, k, j, N, M, x, e, e*x, tay, I, tay-I, 2*(1-x*x)))
if __name__ == '__main__':
    p = [0]*31
    for ex, c in [(30, 1), (29, 1), (27, -1), (19, 1), (16, -1), (8, 1), (3, 1), (2, 1), (0, -1)]: p[ex] = c
    run(p, 'degree-30 example')
    run([1, -1, 0, 0, 0, 0, 0, 1], 'x^7-x+1')
    run([-1, -1, 0, 0, 1], 'x^4-x-1')
    run([1, 0, -1, 1, 0, -1, 1], 'sextic 1.3599')
    run([1, -1, 1, 0, -1, 1], 'quintic 1.3497')
    rows = pickle.load(open('stress_stage2.pkl', 'rb'))
    done = set()
    for r in sorted(rows, key=lambda r: (-r[8]/r[5], r[2])):
        if r[8] >= 10**6 or r[5] > 4: continue
        key = round(r[8]/r[5], 2)
        if key in done: continue
        done.add(key)
        run(list(r[10]), 'stress N/j=%.2f' % key)
        if len(done) >= 6: break
