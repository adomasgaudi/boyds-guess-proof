"""Cross-check of t3_two_systems.py with an independent solver (Cowork comb): A = (n/2) * gamma."""
import re, glob, os, sys, numpy as np
sys.path.insert(0, os.path.dirname(__file__))
from common import B0, ROOT
from combsys import gam
for f in sorted(glob.glob(os.path.join(ROOT, 'explore', 'boyd-recip-out', 'exp2-*.log'))):
    txt = open(f).read()
    n, u = map(int, re.search(r'n=(\d+) u=(\d+)', txt).groups())
    a = np.array(eval(re.search(r'psi/pi = (\[.*\])', txt).group(1)))*np.pi
    b = np.array(eval(re.search(r'phi/pi = (\[.*\])', txt).group(1)))*np.pi
    for m in (16, 32):
        r = gam(a, b, n, B0, m)
        X = lambda o: -2*np.log(np.cos(np.pi*o/2))
        print('%s m=%d: A_short %+.5f  A_long %+.5f | chain (a): gamma_i <= gD - sum X: slack %.2e, %.2e | n*gD %.4f omN %.4f' % (
            os.path.basename(f), m, n/2*r['short'], n/2*r['long'],
            r['gD'] - sum(X(o) for o in r['gaps_short']) - r['short'], r['gD'] - sum(X(o) for o in r['gaps_long']) - r['long'], n*r['gD'], r['omN']), flush=True)
