# k4OPUC adaptive box partition of the g-cube [-1,1]^3 (float, NOT rigorous).  python k4OPUC_bb.py d sig xf target minw tmax
import os; os.environ['OMP_NUM_THREADS'] = '1'
import sys; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np, time, heapq
from k4OPUC_box import BoxLP
d, sig, xf, T, minw, tmax = int(sys.argv[1]), int(sys.argv[2]), float(sys.argv[3]), float(sys.argv[4]), float(sys.argv[5]), float(sys.argv[6])
B = BoxLP(d, sig, xf); T0 = time.time()
stack = [([-1.0]*3, [1.0]*3)]; done = []; fails = 0; n = 0
while stack:
    lo, hi = stack.pop(); n += 1
    v, (u1, u2), beta = B.box(lo, hi)
    w = max(h - l for l, h in zip(lo, hi))
    if v is None: fails += 1
    if v is not None and v < T: done.append((v, lo, hi, 'ok', beta)); continue
    if w <= minw or time.time() - T0 > tmax:
        done.append((v if v is not None else 9.0, lo, hi, 'LEAF>T' if v is not None else 'LPFAIL', beta)); continue
    j = int(np.argmax([h - l for l, h in zip(lo, hi)])); mid = 0.5*(lo[j] + hi[j])
    a = list(hi); a[j] = mid; b = list(lo); b[j] = mid
    stack.append((lo, a)); stack.append((b, hi))
bad = [t for t in done if t[3] != 'ok']
print('d %d sig %+d xf %.2f target %.4f minw %.4f: %d LPs, %d leaves, %d leaves not below target, LP failures %d, time %.0fs'
      % (d, sig, xf, T, minw, n, len(done), len(bad), fails, time.time() - T0))
vals = sorted(done, key=lambda t: -t[0])
for v, lo, hi, s, beta in vals[:8]:
    print('  %.5f %s box %s..%s beta %s' % (v, s, np.round(lo, 4), np.round(hi, 4), None if beta is None else np.round(beta, 3)))
from collections import Counter
print('  leaf widths:', sorted(Counter(round(max(h - l for l, h in zip(lo, hi)), 5) for _, lo, hi, _, _ in done).items()))
