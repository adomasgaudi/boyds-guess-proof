import json, random, time, sys
sys.path.insert(0, '../f_code'); from flp import fromjson
from spec_cert import check
from run import A, B
random.seed(20261212)
pool = [(fn, i) for fn, k, a, b in A + B for i, c in enumerate(json.load(open(fn))) if c.get('proved')]
for fn, i in random.sample(pool, 20):
    c = json.load(open(fn))[i]; t = time.time(); st = {}
    print('SAMPLE', fn.split('/')[-1], i, 'n', c['n'], 'old flag proved, spec_cert:', 'PROVED' if check(fromjson(c), st) else 'NOT PROVED', st.get('boxes'), '%.0fs' % (time.time() - t), flush=True)
print('SAMPLE DONE')
