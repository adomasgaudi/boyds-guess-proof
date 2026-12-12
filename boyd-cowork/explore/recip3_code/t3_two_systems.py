"""Task 3: evaluate BOTH cut systems on LOCAL's adversarial exp2 configurations at the Boyd radius.
RECIP2's claimed bound (c >= pi/(3s+sqrt(20 s(2-s)))) would force at least one system to have
n log t_w < 0 at c = B0 whenever s < ~0.99.  Output: A_short, A_long for N = 24, 48, 64."""
import re, glob, os, sys, numpy as np
sys.path.insert(0, os.path.dirname(__file__))
from common import nlogtw, B0, ROOT
for f in sorted(glob.glob(os.path.join(ROOT, 'explore', 'boyd-recip-out', 'exp2-*.log'))):
    txt = open(f).read()
    n, u = map(int, re.search(r'n=(\d+) u=(\d+)', txt).groups())
    a = np.array(eval(re.search(r'psi/pi = (\[.*\])', txt).group(1))) * np.pi
    b = np.array(eval(re.search(r'phi/pi = (\[.*\])', txt).group(1))) * np.pi
    psis = list(a) + list(-a); phis = list(b) + list(-b)
    s = 2 * len(psis) / n
    rec2 = np.pi / (3 * s + np.sqrt(20 * s * (2 - s)))
    out = []
    for sysname in ('short', 'long'):
        vals = [nlogtw(psis, phis, n, B0, sysname, N)[0] for N in (24, 48, 64)]
        out.append((sysname, vals))
    print('%s n=%d u=%d s=%.3f RECIP2 claim c>=%.4f (Boyd %.4f)' % (os.path.basename(f), n, u, s, rec2, B0))
    for sysname, vals in out:
        print('   %-5s A(N=24,48,64) = %s' % (sysname, ', '.join('%+.5f' % v for v in vals)))
    sys.stdout.flush()
