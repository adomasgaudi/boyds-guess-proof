# Confinement fork: region check for one degree range with adaptive x-cells (as f7_region.py) where the top condition
# m = k uses prove_box_ann (annulus-dependent threshold, Lemmas A and B of fc_NOTE.md).  Conditions m < k: exactly as
# f7_region / pipe.region.  Single process.
# usage: python fc_region.py std_certs.json conf_certs.json k d0 d1|inf [all] [nx] [maxd]
#        python fc_region.py design k D            (float design of the annulus certificates for degree D -> certs/fc_k{k}_d{D}.json)
#        python fc_region.py verify file [tmax]     (Arb proof of Lemma B for each certificate; resumable)
import sys, os, json, time
from fractions import Fraction as Fr
import numpy as np
from pipe import cell_B, qplus_m, sinh_up, R, L0, fromjson, bound, shc_up, HERE
from schur_rig3 import prove_box
from fc_core import prove_box_ann, design_conf, tojson_c, fromjson_c, verify_conf, keyset, LB, code_hash
ANN = [(0.03, 0.165), (0.022, 0.168), (0.015, 0.172), (0.008, 0.175), (0.0, 0.18)]
def conf_bound(cs, k, s1, s2, x1, x2, sig):
    """[(rho_out, rho_in, B)]: for each annulus, the best certified bound of sig*O_k over the cell (corner max)"""
    best = {}
    for c in cs:
        if c['n'] != k or c['sig'] != sig or s2 * c['d0'] > 1: continue
        v = max(bound(c, s, x, k) for s in (s1, s2) for x in (x1, x2))
        key = tuple(c['ann'])
        if key not in best or v < best[key]: best[key] = v
    return [(ro, ri, R(v)) for (ro, ri), v in best.items()]
def check(std, cs, k, s1, s2, x1, x2, depth, maxd, st):
    B = cell_B(std, k, s1, s2, x1, x2); sh = R(sinh_up(x2)); ok = True
    if 4 * sh < 1: return True
    Bmax = [max(B[(n, 1)], B[(n, -1)]) for n in range(1, k + 1)]
    for m in range(1, k + 1):
        for sig in (1, -1):
            T = m - B[(m, sig)] - 2 * m * sh
            cands = []
            if m == k:
                cands = sorted([(ro, ri, m - Bc - 2 * m * sh) for ro, ri, Bc in conf_bound(cs, k, s1, s2, x1, x2, sig)], key=lambda t: -t[2])
                cands = [c for c in cands if c[2] > T]
            if m == 1: rem = Fr(0)
            elif m == 2: rem = Fr(0) if sig == 1 else x2 / 2 * Bmax[0] ** 2
            else: rem = qplus_m(m, Bmax[:m - 1])
            if rem < T: continue
            if m <= 2: ok = False; break
            Bp = [B[(n, 1)] for n in range(1, m)]; Bm = [B[(n, -1)] for n in range(1, m)]
            st['calls'] += 1; s = {}
            if cands:
                good = prove_box_ann(m, sig, x1, x2, [-b for b in Bp], Bm, cands, T, maxboxes=60000, stats=s)
                st['ann'] += s.get('ann', 0)
            else:
                good = T > 0 and prove_box(m, sig, x1, x2, [-b for b in Bp], Bm, T, sub=True, maxboxes=60000, stats=s, cap=True)
            st['boxes'] += s.get('boxes', 0)
            if not good: ok = False; break
        if not ok: break
    if ok: return True
    if depth >= maxd:
        st['fail'] = (float(s1), float(s2), float(x1), float(x2), m, sig); return False
    xm = (x1 + x2) / 2; st['splits'] += 1
    return check(std, cs, k, s1, s2, x1, xm, depth + 1, maxd, st) and check(std, cs, k, s1, s2, xm, x2, depth + 1, maxd, st)
def design(k, D):
    fn = os.path.join(HERE, 'certs', 'fc_k%d_d%d.json' % (k, D))
    out = json.load(open(fn)) if os.path.exists(fn) else []
    have = {(c['sig'], c['ann'][0], round(c['x0'], 6)) for c in out}
    s = 1.0 / D; top = LB * (1 - k * s)
    for u1, u2 in ANN:
        ro = Fr(1) if u1 == 0 else Fr(float(np.exp(-u1))).limit_denominator(10**6); ri = Fr(float(np.exp(-u2))).limit_denominator(10**6)
        for xf in (1.0, 0.95):
            for sig in (1, -1):
                if (sig, str(ro), round(xf * top, 6)) in have: continue
                c = design_conf(k, sig, D, k, s, xf * top, ro, ri, keyset(k))
                if c is None: print('LP failed', u1, u2, xf, sig); continue
                out.append(tojson_c(c)); json.dump(out, open(fn, 'w'))
                print('ann u in [%.3f,%.3f] x0 %.2f top sig %+d: LP %.5f' % (u1, u2, xf, sig, c['val']), flush=True)
    return fn
if __name__ == "__main__":
    if sys.argv[1] == 'design':
        design(int(sys.argv[2]), int(sys.argv[3])); sys.exit()
    if sys.argv[1] == 'verify':
        fn = sys.argv[2]; tmax = float(sys.argv[3]) if len(sys.argv) > 3 else 500; t0 = time.time()
        raw = json.load(open(fn))
        for i, c in enumerate(raw):
            if 'proved' in c: continue
            if time.time() - t0 > tmax: break
            st = {}; t = time.time(); ok = verify_conf(fromjson_c(c), stats=st)
            raw[i]['proved'] = bool(ok); json.dump(raw, open(fn + '.tmp', 'w')); os.replace(fn + '.tmp', fn)
            print(i, 'sig', c['sig'], 'ann', c['ann'], 'PROVED' if ok else 'FAILED', st, '%.0fs' % (time.time() - t), flush=True)
        print('proved', sum(1 for c in raw if c.get('proved')), 'failed', sum(1 for c in raw if c.get('proved') is False), 'of', len(raw)); sys.exit()
    fs, fc, k, d0, d1 = sys.argv[1], sys.argv[2], int(sys.argv[3]), int(sys.argv[4]), sys.argv[5]
    allm = 'all' in sys.argv[6:7]
    nx = int(sys.argv[7]) if len(sys.argv) > 7 else 160; maxd = int(sys.argv[8]) if len(sys.argv) > 8 else 8
    rs = json.load(open(fs)); rc = json.load(open(fc))
    std = [fromjson(c) for c in rs if c.get('proved') or allm]; cs = [fromjson_c(c) for c in rc if c.get('proved') or allm]
    s_hi = Fr(1, d0); s_lo = Fr(0) if d1 == 'inf' else Fr(1, int(d1))
    ns = 1 if d1 != 'inf' and int(d1) == d0 else (6 if d1 == 'inf' else 3)
    # resume cache: a top-level x-cell that was PROVED is recorded under sha256(code + certificate data (only the
    # certificates actually used) + cell data); a record is reused only with identical code and data.
    import hashlib
    base = hashlib.sha256((code_hash() + json.dumps([c for c in rs if c.get('proved') or allm], sort_keys=True) +
                           json.dumps([c for c in rc if c.get('proved') or allm], sort_keys=True) + repr((k, nx, maxd, allm))).encode()).hexdigest()
    cfile = os.path.join(HERE, 'certs', 'fc_cache_%s.json' % base[:16])
    done = set(json.load(open(cfile))) if os.path.exists(cfile) else set()
    tmax = float(os.environ.get('FC_TMAX', '540'))
    t = time.time(); st = {'calls': 0, 'boxes': 0, 'splits': 0, 'ann': 0}; ok = True; incomplete = False; reused = 0
    for i in range(ns):
        s1 = s_lo + (s_hi - s_lo) * i / ns; s2 = s_lo + (s_hi - s_lo) * (i + 1) / ns; xtop = L0 * (1 - k * s1)
        for j in range(nx - 1, -1, -1):           # top cells first: they decide
            key = hashlib.sha256((base + repr((s1, s2, j))).encode()).hexdigest()
            if key in done: reused += 1; continue
            if time.time() - t > tmax: incomplete = True; break
            if not check(std, cs, k, s1, s2, xtop * j / nx, xtop * (j + 1) / nx, 0, maxd, st): ok = False; break
            done.add(key); json.dump(sorted(done), open(cfile + '.tmp', 'w')); os.replace(cfile + '.tmp', cfile)
        if not ok or incomplete: break
    if incomplete:
        print('INCOMPLETE (time limit): %d cells done (%d from cache); rerun the same command to resume' % (len(done), reused), flush=True); sys.exit(0)
    msg = 'k %d degrees %d..%s std certs %d of %d, annulus certs %d of %d (%s) [fc confinement, code %s, adaptive nx=%d maxdepth=%d, splits %d, B&B calls %d, boxes %d, boxes with annulus %d, cells from cache %d] : %s  %.0fs' % (
        k, d0, d1, len(std), len(rs), len(cs), len(rc), 'ALL, incl. unproved' if allm else 'Arb-proved only', code_hash(), nx, maxd, st['splits'], st['calls'], st['boxes'], st['ann'], reused,
        'PROOF OK' if ok else 'NOT proved (fail at %s)' % (st.get('fail'),), time.time() - t)
    print(msg, flush=True)
    open(os.path.join(HERE, 'region.log'), 'a').write(time.strftime('%Y-%m-%d %H:%M ') + os.path.basename(fs) + ' + ' + os.path.basename(fc) + ' | ' + msg + '\n')
