# K4R: rows m = 1..3 for k = 4 at one degree d, with confinement in the row m = 3 (FABLE-B 6.2).  Rows 1, 2 and the
# unconfined part are exactly k4R_region3.cell_ok; when row 3 fails there, k4R_schur3t.prove_remainder_t is run with the
# annulus certificates (Lemma B, fc_core.verify_conf; bound = same affine form, corner rule as fc_NOTE.md).
# usage: python k4R_region3c.py std.json ann.json d [all] [nx]
import sys, os, json, time, hashlib
from fractions import Fraction as Fr
HERE = os.path.dirname(os.path.abspath(__file__)); U = os.path.join(HERE, '..', 'unified')
sys.path.insert(0, U); sys.path.insert(0, os.path.join(HERE, '..', 'f_code'))
from flp import L0, fromjson
from spec_schur import prove_remainder
from k4R_region3 import R, sinh_up, cert_bound, cell_B, crude
from k4R_schur3t import prove_remainder_t
from fc_core import fromjson_c
def ann_bounds(acerts, k, s, x1, x2, sig, n=3):
    best = {}
    for c in acerts:
        if c['n'] != n or c['sig'] != sig or s * c['d0'] > 1: continue
        v = max(cert_bound(c, s, x, k) for x in (x1, x2)); key = tuple(c['ann'])
        if key not in best or v < best[key]: best[key] = v
    return [(ro, ri, R(v)) for (ro, ri), v in best.items()]
def cell_ok(std, acerts, k, s, x1, x2, st):
    B = cell_B(std, k, s, s, x1, x2, 3); sh = R(sinh_up(x2))
    if 4 * sh < 1: return True
    Bmax = [max(B[(n, 1)], B[(n, -1)]) for n in range(1, 4)]
    for m in (1, 2, 3):
        for sg in (1, -1):
            T = m - B[(m, sg)] - 2 * m * sh
            rem = Fr(0) if m == 1 or (m == 2 and sg == 1) else (x2 / 2 * Bmax[0] ** 2 if m == 2 else crude(m, Bmax[:m - 1]))
            if rem < T: continue
            if m <= 2: st['failrow'] = (m, sg); return False
            Ilo = [-B[(n, 1)] for n in range(1, m)]; Ihi = [B[(n, -1)] for n in range(1, m)]
            st['bb'] += 1
            if T > 0 and prove_remainder(m, sg, x1, x2, Ilo, Ihi, T, maxboxes=20000, stats=st): continue
            cands = sorted([(ro, ri, m - Bc - 2 * m * sh) for ro, ri, Bc in ann_bounds(acerts, k, s, x1, x2, sg)], key=lambda t: -t[2])
            cands = [c for c in cands if c[2] > T]
            st['bbc'] += 1
            if not prove_remainder_t(m, sg, x1, x2, Ilo, Ihi, T, cands, stats=st): st['failrow'] = (m, sg); return False
    return True
def check(std, ac, k, s, x1, x2, depth, st, maxd):
    if cell_ok(std, ac, k, s, x1, x2, st): return True
    if depth >= maxd: st['fail'] = [float(x1), float(x2), st.get('failrow')]; return False
    st['splits'] += 1; xm = (x1 + x2) / 2
    return check(std, ac, k, s, x1, xm, depth + 1, st, maxd) and check(std, ac, k, s, xm, x2, depth + 1, st, maxd)
def region(fs, fa, d, use_all=False, nx=160, maxd=8, log=True):
    rs, ra = json.load(open(fs)), json.load(open(fa))
    std = [fromjson(c) for c in rs if c.get('proved') or use_all]; ac = [fromjson_c(c) for c in ra if c.get('proved') or use_all]
    k = 4; s = Fr(1, d); xtop = L0 * (1 - k * s)
    code = hashlib.sha256(b''.join(open(p, 'rb').read() for p in [os.path.join(U, 'engine.py'), os.path.join(U, 'spec_schur.py')]
                          + [os.path.join(HERE, f) for f in ('k4R_region3.py', 'k4R_region3c.py', 'k4R_schur3t.py', 'fc_core.py', 'schur_poly.py')])).hexdigest()
    st = {'bb': 0, 'bbc': 0, 'boxes': 0, 'splits': 0, 'ann': 0}; ok = True; t = time.time()
    for j in range(nx):
        if not check(std, ac, k, s, xtop * j / nx, xtop * (j + 1) / nx, 0, st, maxd): ok = False; break
    msg = '%s + %s | k 4 degree %d rows m=1..3 with m=3 confinement (row m=4: Theorem R), std certs %d of %d, annulus certs %d of %d (%s) [k4R_region3c, code %s, nx=%d maxdepth=%d, splits %d, B&B calls %d (confined %d), boxes %d, boxes closed by annulus %d] : %s  %.0fs' % (
        os.path.basename(fs), os.path.basename(fa), d, len(std), len(rs), len(ac), len(ra), 'ALL, incl. unproved' if use_all else 'Arb-proved only',
        code[:12], nx, maxd, st['splits'], st['bb'], st['bbc'], st['boxes'], st['ann'], 'PROOF OK (rows m<=3)' if ok else 'NOT proved, fail at %s' % st.get('fail'), time.time() - t)
    if log: open(os.path.join(HERE, 'K4R.log'), 'a').write(time.strftime('%Y-%m-%d %H:%M ') + msg + '\n')
    return ok, msg
if __name__ == "__main__":
    a = sys.argv; nx = int(a[5]) if len(a) > 5 and a[5] != 'all' else 160
    print(region(a[1], a[2], int(a[3]), 'all' in a[4:], nx=nx)[1], flush=True)
