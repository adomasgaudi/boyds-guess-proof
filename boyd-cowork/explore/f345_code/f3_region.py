# Fork 3 wrapper: pipe.region with a finer x-grid (nx) and chosen ns; resumable cache; appends to region.log.
# usage: python f3_region.py file k d0 d1 nx ns [all] [tmax]
import sys, os, json, time
from fractions import Fraction as Fr
from pipe import region, fromjson, HERE
fn, k, d0, d1, nx, ns = sys.argv[1], int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4]), int(sys.argv[5]), int(sys.argv[6])
use_all = 'all' in sys.argv; tmax = float(sys.argv[-1]) if sys.argv[-1].replace('.', '').isdigit() and len(sys.argv) > 8 else 480
raw = json.load(open(fn)); certs = [fromjson(c) for c in raw if c.get('proved') or use_all]
cache = fn.replace('.json', '.f3nx%d_ns%d%s.json' % (nx, ns, '_all' if use_all else ''))
t = time.time()
ok = region(certs, k, Fr(1, d1), Fr(1, d0), ns=ns, nx=nx, nproc=1, cache=cache, tmax=tmax)
msg = 'k %d degrees %d..%d certs used %d of %d (%s) [f3 nx=%d ns=%d, schur_rig3 fixed] : %s  %.0fs' % (k, d0, d1, len(certs), len(raw), 'ALL, incl. unproved' if use_all else 'Arb-proved only', nx, ns, 'PROOF OK' if ok else 'NOT proved', time.time() - t)
print(msg, flush=True)
open(os.path.join(HERE, 'region.log'), 'a').write(time.strftime('%Y-%m-%d %H:%M ') + os.path.basename(fn) + ' | ' + msg + '\n')
