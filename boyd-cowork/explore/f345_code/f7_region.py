# Fork 7: rigorous region check with ADAPTIVE x-cells (a failing x-cell is split, up to depth MAXD).  Same mathematics as
# pipe.region (cell_B, crude remainder, schur_rig3.prove_box with sub=True, cap=True, Lemma S0 skip); only the cell
# subdivision differs.  Single process.   usage: python f7_region.py certs.json k d0 d1|inf [all] [nx] [maxd]
import sys, os, json, time
from fractions import Fraction as Fr
from pipe import cell_B, qplus_m, sinh_up, R, L0, fromjson, HERE
from schur_rig3 import prove_box
USED = set()
def record_used(certs, k, s1, s2, x1, x2):
    """indices of the certificates that attain the minimum in cell_B on this cell (same rule as pipe.cell_B)"""
    from pipe import bound, shc_up
    for n in range(1, k + 1):
        for sig in (1, -1):
            best = 2 * n * shc_up(n * L0 * s2) * x2; arg = None
            for ci, c in enumerate(certs):
                if c['n'] != n or c['sig'] != sig or s2 * c['d0'] > 1: continue
                v = max(bound(c, s, x, k) for s in (s1, s2) for x in (x1, x2))
                if v < best: best = v; arg = ci
            if arg is not None: USED.add(arg)
def cell_tasks(certs, k, s1, s2, x1, x2):
    """returns (failed_m<=2, list of (m, sig, Bp, Bm, T) needing B&B)"""
    if RECORD: record_used(certs, k, s1, s2, x1, x2)
    B = cell_B(certs, k, s1, s2, x1, x2); sh = R(sinh_up(x2))
    if 4 * sh < 1: return False, []
    Bmax = [max(B[(n, 1)], B[(n, -1)]) for n in range(1, k + 1)]; need = []
    for m in range(1, k + 1):
        for sig in (1, -1):
            T = m - B[(m, sig)] - 2 * m * sh
            if m == 1: rem = Fr(0)
            elif m == 2: rem = Fr(0) if sig == 1 else x2 / 2 * Bmax[0] ** 2
            else: rem = qplus_m(m, Bmax[:m - 1])
            if rem < T: continue
            if m <= 2: return True, None
            need.append((m, sig, [B[(n, 1)] for n in range(1, m)], [B[(n, -1)] for n in range(1, m)], T))
    return False, need
def check(certs, k, s1, s2, x1, x2, depth, maxd, st):
    bad, need = cell_tasks(certs, k, s1, s2, x1, x2)
    ok = not bad
    if ok:
        for m, sig, Bp, Bm, T in need:
            st['calls'] += 1; s = {}
            if not (T > 0 and prove_box(m, sig, x1, x2, [-b for b in Bp], Bm, T, sub=True, maxboxes=60000, stats=s, cap=True)):
                ok = False; break
            st['boxes'] += s.get('boxes', 0)
    if ok: return True
    if depth >= maxd:
        st['fail'] = (float(s1), float(s2), float(x1), float(x2)); return False
    xm = (x1 + x2) / 2; st['splits'] += 1
    return check(certs, k, s1, s2, x1, xm, depth + 1, maxd, st) and check(certs, k, s1, s2, xm, x2, depth + 1, maxd, st)
RECORD = False
if __name__ == "__main__":
    RECORD = 'record' in sys.argv
    fn = sys.argv[1]; k = int(sys.argv[2]); d0 = int(sys.argv[3]); d1 = sys.argv[4]
    nx = int(sys.argv[6]) if len(sys.argv) > 6 else 160; maxd = int(sys.argv[7]) if len(sys.argv) > 7 else 6
    raw = json.load(open(fn)); certs = [fromjson(c) for c in raw if c.get('proved') or 'all' in sys.argv[5:6]]
    s_hi = Fr(1, d0); s_lo = Fr(0) if d1 == 'inf' else Fr(1, int(d1))
    ns = 1 if d1 != 'inf' and int(d1) == d0 else (6 if d1 == 'inf' else 3)
    t = time.time(); st = {'calls': 0, 'boxes': 0, 'splits': 0}; ok = True
    for i in range(ns):
        s1 = s_lo + (s_hi - s_lo) * i / ns; s2 = s_lo + (s_hi - s_lo) * (i + 1) / ns; xtop = L0 * (1 - k * s1)
        for j in range(nx):
            if not check(certs, k, s1, s2, xtop * j / nx, xtop * (j + 1) / nx, 0, maxd, st): ok = False; break
        if not ok: break
    msg = 'k %d degrees %d..%s certs used %d of %d (%s) [f7 adaptive x-cells nx=%d maxdepth=%d, splits %d, B&B calls %d, boxes %d] : %s  %.0fs' % (
        k, d0, d1, len(certs), len(raw), 'ALL, incl. unproved' if 'all' in sys.argv[5:6] else 'Arb-proved only', nx, maxd, st['splits'], st['calls'], st['boxes'],
        'PROOF OK' if ok else 'NOT proved (fail at %s)' % (st.get('fail'),), time.time() - t)
    print(msg, flush=True)
    if RECORD and ok:
        out = fn.replace('.json', '_f7u.json'); json.dump([raw[i] for i in sorted(USED)], open(out, 'w'))
        print('used certificates written to', out, len(USED), 'of', len(raw), flush=True)
    open(os.path.join(HERE, 'region.log'), 'a').write(time.strftime('%Y-%m-%d %H:%M ') + os.path.basename(fn) + ' | ' + msg + '\n')
