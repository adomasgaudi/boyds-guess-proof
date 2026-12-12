# Mass-monotonicity test: class j=k (W all simple roots on circle). C = V/(z^k W) = C_pol + sum m_z (z0+z)/(z0-z).
# Scale masses by s; M_s = prod 1/|inside roots of 1 + C_pol + s H|.  Is M_s increasing in s?
import tlib, math, numpy as np
from tlib import *
from numpy.polynomial import polynomial as Po
polys = {}
for rec in load_exact(): polys[tuple(rec['poly'][::-1])] = 1
for c in load_smallG(): polys[tuple(c)] = 1
tested = 0; bad = 0; negmass = 0; mins = []
for p in polys:
    p = list(p)
    d, k, M, G, marg = stats(p)
    if k > d-k: p = rev(p); p = [c*p[-1] for c in p]; d, k, M, G, marg = stats(p)
    if 2*k == d or d > 22: continue
    eps = p[0]
    s = series(p, 2*d+4); j, cj = first_index(s)
    if j != k: continue
    ps = [eps*c for c in rev(p)]                     # eps P*
    diff = [a-b for a, b in zip(p, ps)]
    W = diff[j:len(diff)-j] if j > 0 else diff
    V = [a+b for a, b in zip(p, ps)]
    wr = np.roots(W[::-1])
    if len(wr) == 0 or np.max(np.abs(np.abs(wr)-1)) > 1e-6: continue
    if len(wr) > 1 and np.min(np.abs(wr[:, None]-wr[None, :]) + np.eye(len(wr))) < 1e-5: continue
    Wp = Po.polyder(np.array(W, float))
    m = np.array([-Po.polyval(z, np.array(p, float))/(z**(k+1)*Po.polyval(z, Wp)) for z in wr])
    if np.max(np.abs(m.imag)) > 1e-6: print('complex mass?', p); continue
    m = m.real
    if m.min() < -1e-9: negmass += 1; continue
    # z^k W H = z^k * sum m (z0+z) W/(z0-z)
    WH = np.zeros(len(W), complex)
    for z0, mm in zip(wr, m):
        quo = Po.polydiv(np.array(W, complex), np.array([z0, -1.0]))[0]   # W/(z0 - z)
        WH[:len(quo)+1] += mm*Po.polymul(quo, np.array([z0, 1.0]))
    WHz = np.concatenate([np.zeros(k), WH.real])
    zkW = np.concatenate([np.zeros(k), np.array(W, float)])
    Ms = []
    for sc in np.linspace(0, 2, 21):
        num = Po.polyadd(Po.polyadd(zkW, np.array(V, float)), -(1-sc)*WHz)
        r = np.roots(num[::-1]); a = np.abs(r); ins = a[a < 1-1e-9]
        Ms.append((len(ins), float(np.prod(1/ins))))
    tested += 1
    vals = [x[1] for x in Ms]
    ok = all(vals[i+1] >= vals[i]-1e-9 for i in range(20)) and all(x[0] == k for x in Ms[1:])
    if abs(vals[10]-M) > 1e-6: print('recon mismatch', p, vals[10], M)
    if not ok: bad += 1; print('NOT monotone', p, k, [(a, round(b, 4)) for a, b in Ms[::2]])
    mins.append((vals[0], M, d, k, float(m.sum())))
print('tested', tested, 'non-monotone', bad, 'skipped(neg mass)', negmass)
mins.sort(key=lambda x: x[1])
for x in mins[:12]: print('M0=%.4f  M=%.4f d=%d k=%d total mass=%.3f' % x)
print('min M0 over tested:', min(x[0] for x in mins))
