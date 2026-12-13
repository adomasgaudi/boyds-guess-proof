# sc_boyd.py: the Res(P,P*) split on Boyd's family x^{3k}+x^{2k}-1 (tightness check, rule of the task) and on its
# 'equidistributed' comparison.  E_ii = -sum |I_n|^2/n is checked against the direct double sum.
import numpy as np
def split(a):
    r = np.roots(a); inn = r[np.abs(r) < 1]; out = r[np.abs(r) > 1]
    E = lambda u, v: float(np.sum(np.log(np.abs(1 - np.outer(u, v)))))
    Eii, Eio, Eoo = E(inn, inn), 2 * E(inn, out), E(out, out)
    ser = -sum(abs(np.sum(inn ** n)) ** 2 / n for n in range(1, 4000))
    return len(inn), len(r), Eii, ser, Eio, Eoo, Eii + Eio + Eoo, np.log(np.max(np.abs(out))) * len(r)
print('k  d   E_ii   (series)   E_io    E_oo   total=log|Res|   d*log house  (theta^1.5 log = %.5f)' % (1.5 * np.log(1.3247179572447460)))
for k in range(1, 9):
    a = np.zeros(3 * k + 1); a[0] = 1; a[k] = 1; a[-1] = -1
    kk, d, ii, s, io, oo, t, L = split(a)
    print('%d %3d %7.3f %9.3f %8.3f %8.3f %10.2e %10.5f' % (kk, d, ii, s, io, oo, t, L))
