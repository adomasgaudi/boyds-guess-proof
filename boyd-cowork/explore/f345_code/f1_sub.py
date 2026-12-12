# fork 1 helper: subset of a certificate file with given design fractions x0/top (float selection only)
import sys, json
sys.path.insert(0, '../f_code')
from flp import LB
fn, tag = sys.argv[1], sys.argv[2]; fr = [float(t) for t in sys.argv[3:]]
raw = json.load(open(fn))
keep = [c for c in raw if any(abs(c['x0'] / (LB * (1 - c['k'] * c['sstar'])) - t) < 1e-6 for t in fr)]
out = fn.replace('.json', tag + '.json'); json.dump(keep, open(out, 'w')); print(out, len(keep), 'of', len(raw))
