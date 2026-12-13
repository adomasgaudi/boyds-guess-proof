# Fork 3: keep exactly the certificates that attain the minimum in pipe.cell_B on some cell of the region check with the
# given nx, ns (so the pruned file gives identical B-bounds on those cells).  Proved flags are copied from the source file.
# usage: python f3_prune.py file k d0 d1 nx ns   -> file with suffix _p{nx}.json
import sys, json
from fractions import Fraction as Fr
from pipe import fromjson, L0, bound, shc_up
fn, k, d0, d1, nx, ns = sys.argv[1], int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4]), int(sys.argv[5]), int(sys.argv[6])
raw = json.load(open(fn)); certs = [fromjson(c) for c in raw]
s_lo, s_hi = Fr(1, d1), Fr(1, d0); act = set()
for i in range(ns):
    s1 = s_lo + (s_hi - s_lo) * i / ns; s2 = s_lo + (s_hi - s_lo) * (i + 1) / ns; xtop = L0 * (1 - k * s1)
    for j in range(nx):
        x1 = xtop * j / nx; x2 = xtop * (j + 1) / nx
        for n in range(1, k + 1):
            for sig in (1, -1):
                best = 2 * n * shc_up(n * L0 * s2) * x2; arg = None
                for ci, c in enumerate(certs):
                    if c['n'] != n or c['sig'] != sig or s2 * c['d0'] > 1: continue
                    v = max(bound(c, s, x, k) for s in (s1, s2) for x in (x1, x2))
                    if v < best: best = v; arg = ci
                if arg is not None: act.add(arg)
out = fn.replace('.json', '_p%d.json' % nx); json.dump([raw[j] for j in sorted(act)], open(out, 'w'))
print(out, 'kept', len(act), 'of', len(raw), 'already proved', sum(1 for j in act if raw[j].get('proved')))
