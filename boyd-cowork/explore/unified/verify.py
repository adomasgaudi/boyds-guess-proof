# Re-prove certificates with spec_cert; writes a copy under unified/certs/ with "proved" set ONLY by this re-proof.
# usage: python verify.py file.json [seconds] [i,j,...]    (resumable; optional list of indices = sample)
import sys, os, json, time
from spec_cert import check
sys.path.insert(0, '../f_code'); from flp import fromjson
src = sys.argv[1]; budget = float(sys.argv[2]) if len(sys.argv) > 2 else 500
idx = [int(v) for v in sys.argv[3].split(',')] if len(sys.argv) > 3 else None
out = os.path.join('certs', os.path.basename(src)); os.makedirs('certs', exist_ok=True)
raw = json.load(open(out)) if os.path.exists(out) else [dict(c, proved=None) for c in json.load(open(src))]
t0 = time.time()
for i, c in enumerate(raw):
    if (idx is not None and i not in idx) or c.get('proved') is not None: continue
    if time.time() - t0 > budget: print('BUDGET'); break
    st = {}; t = time.time(); c['proved'] = bool(check(fromjson(c), st))
    json.dump(raw, open(out + '.tmp', 'w')); os.replace(out + '.tmp', out)
    print(os.path.basename(src), i, 'PROVED' if c['proved'] else 'FAILED', st.get('boxes'), '%.0fs' % (time.time() - t), flush=True)
print('COMPLETE' if all(c.get('proved') is not None for i, c in enumerate(raw) if idx is None or i in idx) else 'PARTIAL', os.path.basename(src), 'proved', sum(1 for c in raw if c.get('proved') is True), 'failed', sum(1 for c in raw if c.get('proved') is False), 'of', len(raw))
