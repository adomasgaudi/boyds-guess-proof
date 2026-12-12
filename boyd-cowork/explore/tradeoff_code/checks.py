# small checks for WEDGE-TRADEOFF.md
import tlib, math, numpy as np
from tlib import *
from numpy.polynomial import polynomial as Po
def ident(p, name):
    d, k, M, G, _ = stats(p); eps = p[0]
    ps = [eps*c for c in rev(p)]
    s = series(p, 2*d+4); j, cj = first_index(s)
    diff = [a-b for a, b in zip(p, ps)]; W = diff[j:len(diff)-j]; V = [a+b for a, b in zip(p, ps)]
    th = (np.arange(200000)+0.5)*2*np.pi/200000; z = np.exp(1j*th)
    Pz = Po.polyval(z, p); Wz = Po.polyval(z, W); Vz = Po.polyval(z, V); g = Po.polyval(z, ps)/Pz
    wr = np.roots(W[::-1]) if len(W) > 1 else np.array([])
    MW = abs(W[-1])*np.prod(np.maximum(1, np.abs(wr))) if len(wr) else abs(W[0])
    lhs = math.log(M); rhs = math.log(MW) - np.mean(np.log(np.abs(1-g)))
    e2 = np.max(np.abs(4*np.abs(Pz)**2 - np.abs(Vz)**2 - np.abs(Wz)**2))
    wind = round(float(np.sum(np.angle(g[np.r_[1:len(g), 0]]/g))/(2*np.pi)))
    MV = np.exp(np.mean(np.log(np.abs(Vz))))
    print('%s: d=%d k=%d j=%d M=%.6f | logM=%.6f, logM(W)-mean log|1-g|=%.6f | max|4|P|^2-|V|^2-|W|^2|=%.1e | wind(g)=%d (d-2k=%d) | superadd bound sqrt((M(V)^2+M(W)^2)/4)=%.4f' % (name, d, k, j, M, lhs, rhs, e2, wind, d-2*k, math.sqrt((MV**2+MW**2)/4)))
ident([-1, 0, 1, 1], 'Boyd cubic x^3+x^2-1')
ident(subst([-1, 0, 1, 1], 4), 'Boyd x^12+x^8-1')
ident([1, 1, 0, 0, -1][::-1] if False else [-1, 0, 0, 1, 1], 'x^4+x^3-1 (reverse of x^4-x-1 up to sign)')
ident([1, 1, 0, 0, 0, 0, 0, -1][::-1], 'reverse of x^7-x+1 type')
# (T) at k=1: Pisot units below B
print('k=1, Pisot units below theta^(3/2): (T) ratio log M/((1-1/d) log B)')
for nm, pol in [('x^3-x-1', [-1, -1, 0, 1]), ('x^4-x^3-1', [-1, 0, 0, -1, 1]), ('x^5-x^4-x^3+x^2-1', [-1, 0, 1, -1, -1, 1]), ('x^3-x^2-1', [-1, 0, -1, 1]), ('x^6-x^5-x^4+x^2-1', [-1, 0, 1, 0, -1, -1, 1])]:
    r = np.roots(pol[::-1]); M = max(abs(r)); d = len(pol)-1
    print('  %s: M=%.6f d=%d ratio=%.4f' % (nm, M, d, math.log(M)/((1-1/d)*math.log(B))))
# polygon lemma: data polys whose inside roots are invariant under rotation by 2pi/m (m>1) but P is not a polynomial in x^m
polys = {}
for rec in load_exact(): polys[tuple(rec['poly'][::-1])] = 1
for c in load_smallG(): polys[tuple(c)] = 1
cnt = 0; exc = 0
for p in polys:
    p = list(p); d, k, M, G, _ = stats(p)
    if k > d-k: p = rev(p); d, k, M, G, _ = stats(p)
    r = np.roots(p[::-1]); ins = r[np.abs(r) < 1]
    for m in range(2, k+1):
        if k % m: continue
        rot = ins*np.exp(2j*np.pi/m)
        if max(np.min(np.abs(rot[:, None]-ins[None, :]), axis=1)) < 1e-7:
            cnt += 1
            if any(c != 0 and i % m for i, c in enumerate(p)): exc += 1; print('exception', p, m, M)
print('polys with rotation-invariant inside roots (m>1):', cnt, ' not of the form R(x^m):', exc)
# list of distinct M < 1.3795 with all (t) values
seen = {}
for p in polys:
    p = list(p); d, k, M, G, _ = stats(p); k = min(k, d-k)
    if M < 1.3795: seen.setdefault(round(M, 7), set()).add(round(k/d, 4))
for M in sorted(seen): print('  M=%.7f t=%s' % (M, sorted(seen[M])))
