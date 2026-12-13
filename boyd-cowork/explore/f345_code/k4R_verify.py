# K4R: Arb verification of Lemma 5 certificates with unified/spec_cert.check (unchanged).  Sets 'proved' in the file
# (True/False) only from this check.  Resumable; optional index list; nproc worker processes, no pool time limit.
# usage: python k4R_verify.py file.json nproc [i,j,...]
import os, sys, json, time
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, '..', 'unified')); sys.path.insert(0, os.path.join(HERE, '..', 'f_code'))
def work(c):
    from spec_cert import check
    from flp import fromjson
    st = {}; t = time.time(); ok = bool(check(fromjson(c), st)); return ok, st.get('boxes'), time.time() - t
if __name__ == "__main__":
    from multiprocessing import Pool
    fn, nproc = sys.argv[1], int(sys.argv[2]); idx = [int(v) for v in sys.argv[3].split(',')] if len(sys.argv) > 3 else None
    raw = json.load(open(fn)); todo = [i for i, c in enumerate(raw) if c.get('proved') is None and (idx is None or i in idx)]
    with Pool(nproc) as pool:
        for i, (ok, nb, dt) in zip(todo, pool.imap(work, [raw[i] for i in todo])):
            raw = json.load(open(fn)); raw[i]['proved'] = ok
            json.dump(raw, open(fn + '.tmp', 'w')); os.replace(fn + '.tmp', fn)
            c = raw[i]; print(os.path.basename(fn), i, 'n', c['n'], 'sig', c['sig'], 'x0 %.4f' % c['x0'], 'PROVED' if ok else 'FAILED', nb, '%.0fs' % dt, flush=True)
    raw = json.load(open(fn)); print('summary', fn, 'proved', sum(c.get('proved') is True for c in raw), 'failed', sum(c.get('proved') is False for c in raw), 'of', len(raw))
