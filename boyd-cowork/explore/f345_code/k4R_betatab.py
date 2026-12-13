# K4R pre-check table: best certified-form bound beta_n^{+-}/n (max over sig) from a certificate file at degree d, and the
# FABLE-B 6.1(d) kill test B_4/4 >= 1 - 2.04 sinh x.  Float evaluation of the exact affine forms.  usage: file d...
import sys, json, numpy as np
from fractions import Fraction as Fr
sys.path.insert(0, '../f_code'); from flp import fromjson, L0
C = [fromjson(c) for c in json.load(open(sys.argv[1]))]
def b(c, s, x): return float(c['lam'] * x + L0 * max(Fr(0), c['a'] * (1 - 4 * s) + s * (4 * c['w0'] + c['w1'] * x)))
for d in map(int, sys.argv[2:]):
    top = float(L0) * (1 - 4 / d); s = Fr(1, d)
    for x in (0.2475, 0.75 * top, 0.8 * top, 0.9 * top, 0.96 * top, top):
        xr = Fr(x).limit_denominator(10**8); row = []
        for n in range(1, 9):
            v = max(min([b(c, s, xr) for c in C if c['n'] == n and c['sig'] == sg] + [2 * n * x * np.sinh(n * float(L0) / d) / (n * float(L0) / d)]) for sg in (1, -1))
            row.append(v / n)
        kill = row[3] >= 1 - 2.04 * np.sinh(x)
        print('d %d x %.4f (%.2f top): beta_n/n %s | B4/4 %.4f vs 1-2.04 sinh x = %.4f%s' % (d, x, x / top, ' '.join('%.3f' % v for v in row), row[3], 1 - 2.04 * np.sinh(x), '  KILL-RULE (region may be non-empty)' if kill else ''))
