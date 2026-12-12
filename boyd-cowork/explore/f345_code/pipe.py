# Pipeline for k = 3, 4, 5 (AI-written, unrefereed).  Reuses f_code/flp.py (float LP design) and f_code/fverify.py
# (Arb proof of (C0),(C1),(C2) for all theta; refereed by an AI in BOYD-REFEREE-F.md), unchanged.
#   python pipe.py design k d0 d1|inf            float LP -> certs/k{k}_d{d0}_{d1}.json   (rational certificates, unproved)
#   python pipe.py fcheck k d0 d1|inf            float check of the stage (NOT rigorous; design aid)
#   python pipe.py verify file [nproc]           Arb proof of every certificate in the file (resumable)
#   python pipe.py region file k d0 d1|inf [nproc]   RIGOROUS final check for all degrees d0 <= d <= d1
import sys, os, json, time
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, '..', 'f_code'))
from fractions import Fraction as Fr
from flp import design, finalize, tojson, fromjson, keyset, L0, LB
RND = 10**7
def R(v): return Fr(int(v * RND) + 1, RND)                     # round up (v >= 0 or not: int() truncates toward 0, +1 keeps >= v)
def sinh_up(x): return x + x**3 / 6 + x**5 / 120 + x**7 / 5040 + 2 * x**9 / 362880      # 0 <= x < 1
def shc_up(y): return 1 + y**2 / 6 + y**4 / 120 + 2 * y**6 / 5040                        # sinh(y)/y, 0 <= y < 1
def bound(c, s, x, k):
    """Lemma 5': sig*O_n <= lam x + L0 max(0, a (1 - k s) + s (k w0 + w1 x)), degree 1/s >= d0, log M = x"""
    return c['lam'] * x + L0 * max(Fr(0), c['a'] * (1 - k * s) + s * (k * c['w0'] + c['w1'] * x))
def cell_B(certs, k, s1, s2, x1, x2):
    """B[(n,sig)] >= sig*O_n for all degrees with s in [s1,s2] and x in [x1,x2]; exact rationals, rounded up.
    Each certified bound is convex in s and in x separately, so its maximum over the cell is at a corner."""
    B = {}
    for n in range(1, k + 1):
        triv = 2 * n * shc_up(n * L0 * s2) * x2
        for sig in (1, -1):
            best = triv
            for c in certs:
                if c['n'] != n or c['sig'] != sig or s2 * c['d0'] > 1: continue
                v = max(bound(c, s, x, k) for s in (s1, s2) for x in (x1, x2))
                if v < best: best = v
            B[(n, sig)] = R(best)
    return B
def qplus_m(m, Bs):
    """m q_m^+ = m [z^m] exp(sum_{n<m} B_n z^n/n): the crude remainder of BOYD-F Lemma 4 (exact rationals)"""
    g = [Fr(0)] * (m + 1)
    for n in range(1, m): g[n] = Fr(Bs[n - 1]) / n
    e = [Fr(1)] + [Fr(0)] * m
    for n in range(1, m + 1): e[n] = sum(j * g[j] * e[n - j] for j in range(1, n + 1)) / n
    return m * e[m]
# ---------------------------------------------------------------- rigorous region check
def _task(args):
    """one (s-cell, m, sig): returns (ok, ncalls, nboxes, info)"""
    from schur_rig3 import prove_box
    m, sig, cells, chunk, maxboxes = args
    # cells: list of (x1, x2, Bp[1..m-1], Bm[1..m-1], T) for the cells where the crude remainder fails
    calls = 0; boxes = 0
    stack = [cells[i:i + chunk] for i in range(0, len(cells), chunk)]
    while stack:
        grp = stack.pop()
        x1 = min(c[0] for c in grp); x2 = max(c[1] for c in grp)
        Bp = [max(c[2][n] for c in grp) for n in range(m - 1)]; Bm = [max(c[3][n] for c in grp) for n in range(m - 1)]
        T = min(c[4] for c in grp)
        st = {}; calls += 1
        ok = T > 0 and prove_box(m, sig, x1, x2, [-b for b in Bp], Bm, T, sub=True, maxboxes=maxboxes, stats=st, cap=True)
        boxes += st.get('boxes', 0)
        if ok: continue
        if len(grp) == 1: return False, calls, boxes, (float(x1), float(x2), float(T), st.get('stuck'))
        h = len(grp) // 2; stack.append(grp[:h]); stack.append(grp[h:])
    return True, calls, boxes, None
def region(certs, k, s_lo, s_hi, ns=4, nx=160, chunk=8, maxboxes=60000, nproc=4, log=print, cache=None, tmax=None):
    """RIGOROUS.  True iff for every s in [s_lo, s_hi] (degree d = 1/s) and every x in (0, L0 (1 - k s)]:
         for all m <= k and both signs:   sup sig*I_m + B_m^sig < m,
    where the sup is over real Schur functions e^{-x} exp(sum I_n z^n/n) with -B_n^+ <= I_n <= B_n^- (n < m).
    m = 1: 2 sinh x.  m = 2: closed forms (4 sinh x; 4 sinh x + tanh(x/2) I_1^2).  m >= 3: crude remainder first,
    then schur_rig3.prove_box on groups of x-cells.  Cells with 4 sinh x < 1 need nothing (Lemma S0)."""
    tasks = []; worst_crude = {}
    for i in range(ns):
        s1 = s_lo + (s_hi - s_lo) * i / ns; s2 = s_lo + (s_hi - s_lo) * (i + 1) / ns
        xtop = L0 * (1 - k * s1)
        need = {}
        for j in range(nx):
            x1 = xtop * j / nx; x2 = xtop * (j + 1) / nx
            B = cell_B(certs, k, s1, s2, x1, x2); sh = R(sinh_up(x2))
            Bmax = [max(B[(n, 1)], B[(n, -1)]) for n in range(1, k + 1)]
            if 4 * sh < 1: continue            # |S_m|/m <= 4 sinh x for every m (BOYD-F345.md Lemma S0)
            for m in range(1, k + 1):
                for sig in (1, -1):
                    T = m - B[(m, sig)] - 2 * m * sh                   # need: (sig I_m - 2 m sinh x) < T
                    if m == 1: rem = Fr(0)
                    elif m == 2: rem = Fr(0) if sig == 1 else x2 / 2 * Bmax[0] ** 2
                    else: rem = qplus_m(m, Bmax[:m - 1])
                    if rem < T: continue
                    if m <= 2:
                        log('FAIL m=%d sig=%d at s in [%s,%s] x in [%.4f,%.4f]: T=%.5f' % (m, sig, s1, s2, x1, x2, T)); return False
                    need.setdefault((m, sig), []).append((x1, x2, [B[(n, 1)] for n in range(1, m)], [B[(n, -1)] for n in range(1, m)], T))
        for (m, sig), cells in need.items(): tasks.append((m, sig, cells, chunk, maxboxes))
    log('  crude remainder fails on %d (s-cell, m, sig) groups, %d x-cells in all; running Schur branch and bound' % (len(tasks), sum(len(t[2]) for t in tasks)))
    # one task per chunk of x-cells; results are cached on disk (key = hash of the exact rational task data), so that
    # an interrupted run can be resumed.  prove_box is deterministic, so a cached True is the same proof.
    import hashlib
    small = []
    for m, sig, cells, ch, mb in tasks:
        c2 = max(1, ch // 2) if m >= 5 else ch
        for i in range(0, len(cells), c2): small.append((m, sig, cells[i:i + c2], c2, mb))
    tasks = sorted(small, key=lambda t: -t[0])
    if nproc == 0: return tasks
    keys = [hashlib.sha1(repr(t).encode()).hexdigest() for t in tasks]
    done = set()
    if cache and os.path.exists(cache): done = set(json.load(open(cache)))
    todo = [(kk, t) for kk, t in zip(keys, tasks) if kk not in done]
    log('  %d chunks, %d already proved (cache)' % (len(tasks), len(tasks) - len(todo)))
    t0 = time.time(); ok = True; ncall = 0; nbox = 0; incomplete = False
    def save():
        if cache: json.dump(sorted(done), open(cache + '.tmp', 'w')); os.replace(cache + '.tmp', cache)
    if nproc > 1 and len(todo) > 1:
        from multiprocessing import Pool
        with Pool(nproc) as p:
            for kk, r in p.imap_unordered(_task_k, todo, chunksize=1):
                ncall += r[1]; nbox += r[2]
                if r[0]: done.add(kk); save()
                else: ok = False; log('  NOT PROVED: %s' % (r[3],))
                if tmax and time.time() - t0 > tmax: incomplete = True; p.terminate(); break
    else:
        for kk, t in todo:
            r = _task(t); ncall += r[1]; nbox += r[2]
            if r[0]: done.add(kk); save()
            else: ok = False; log('  NOT PROVED m=%d sig=%d: %s' % (t[0], t[1], r[3]))
            if tmax and time.time() - t0 > tmax: incomplete = True; break
    log('  B&B calls %d, boxes %d%s' % (ncall, nbox, '  (INCOMPLETE: time limit, rerun to resume)' if incomplete else ''))
    return ok and not incomplete and all(kk in done for kk in keys)
def _task_k(a): return a[0], _task(a[1])
# ---------------------------------------------------------------- float design aid (NOT rigorous)
def fscan(certs, k, d, nx=40, xmin=0.25):
    import numpy as np
    from schurf import box_sup
    s = 1.0 / d; L = float(L0); xtop = L * (1 - k * s); worst = [0.0] * (k + 1)
    xs = np.linspace(xmin, xtop, nx + 1)
    for j in range(nx):
        x1, x2 = xs[j], xs[j + 1]; B = {}
        for n in range(1, k + 1):
            y = n * L * s; triv = 2 * n * x2 * np.sinh(y) / y
            for sig in (1, -1):
                best = triv
                for c in certs:
                    if c['n'] != n or c['sig'] != sig or s * c['d0'] > 1 + 1e-12: continue
                    a, lam, w0, w1 = float(c['a']), float(c['lam']), float(c['w0']), float(c['w1'])
                    best = min(best, max(lam * x + L * max(0.0, a * (1 - k * s) + s * (k * w0 + w1 * x)) for x in (x1, x2)))
                B[(n, sig)] = best
        for m in range(1, k + 1):
            Bp = [B[(n, 1)] for n in range(1, m)]; Bm = [B[(n, -1)] for n in range(1, m)]
            g = max((box_sup(m, x2, Bp, Bm, sg, refine=False)[0] + B[(m, sg)]) / m for sg in (1, -1))
            worst[m] = max(worst[m], g)
    return worst[1:]
def do_design(k, d0, d1, xfs=(1.0, 0.97, 0.93, 0.85, 0.7), N=80, mult=60, lean=False):
    fn = os.path.join(HERE, 'certs', 'k%d_d%d_%s%s.json' % (k, d0, d1, ('_L' if lean is True else '_M') if lean else ''))
    if os.path.exists(fn): return fn
    out = []
    sst = [1.0 / d0] + ([] if d1 == d0 else [0.0 if d1 == 'inf' else 1.0 / d1])
    if lean: sst = sst[-1:]; xfs = (1.0, 0.93, 0.7) if lean is True else (1.0, 0.97, 0.93, 0.85, 0.7)
    for n in range(1, k + 1):
        for sig in (1, -1):
            for sstar in sst:
                for xf in xfs:
                    c = design(n, sig, d0, k, sstar, xf * LB * (1 - k * sstar), keyset(n, N, mult), nt=max(2399, 601 * n))
                    if c is not None: out.append(tojson(finalize(c)))
    json.dump(out, open(fn, 'w')); return fn
def _ver(args):
    from fverify import verify_cert
    i, c = args; t = time.time(); st = {}
    ok = verify_cert(fromjson(c), stats=st)
    return i, bool(ok), st, time.time() - t
if __name__ == "__main__":
    cmd = sys.argv[1]
    if cmd == 'design':
        k = int(sys.argv[2]); d0 = int(sys.argv[3]); d1 = sys.argv[4] if sys.argv[4] == 'inf' else int(sys.argv[4])
        t = time.time(); fn = do_design(k, d0, d1, lean=True if 'lean' in sys.argv else ('mid' if 'mid' in sys.argv else False)); print(fn, len(json.load(open(fn))), 'certificates %.0fs' % (time.time() - t))
    elif cmd == 'fcheck':
        k = int(sys.argv[2]); d0 = int(sys.argv[3]); d1 = sys.argv[4] if sys.argv[4] == 'inf' else int(sys.argv[4])
        certs = [fromjson(c) for c in json.load(open(do_design(k, d0, d1)))]
        ds = [d0, 4 * d0, 40 * d0, 4000 * d0] if d1 == 'inf' else sorted({d0, (d0 + d1) // 2, d1})
        for d in ds: print('k', k, 'stage', d0, d1, 'd', d, 'float worst g_m:', ' '.join('%.4f' % v for v in fscan(certs, k, d)), flush=True)
    elif cmd == 'verify':
        fn = sys.argv[2]; nproc = int(sys.argv[3]) if len(sys.argv) > 3 else 4; tmax = float(sys.argv[4]) if len(sys.argv) > 4 else 480
        raw = json.load(open(fn)); todo = [(i, c) for i, c in enumerate(raw) if 'proved' not in c]
        from multiprocessing import Pool
        t0 = time.time()
        with Pool(nproc) as p:
            for i, ok, st, dt in p.imap_unordered(_ver, todo):
                raw[i]['proved'] = ok; json.dump(raw, open(fn + '.tmp', 'w')); os.replace(fn + '.tmp', fn)
                print(i, 'n', raw[i]['n'], 'sig', raw[i]['sig'], 'PROVED' if ok else 'FAILED', st, '%.0fs' % dt, flush=True)
                if time.time() - t0 > tmax: p.terminate(); break
        print('proved', sum(1 for c in raw if c.get('proved')), 'failed', sum(1 for c in raw if c.get('proved') is False), 'of', len(raw))
    elif cmd == 'prune':
        # keep exactly the certificates that attain the minimum in cell_B on some cell of the region check
        # (same cells as 'region', so the pruned file gives identical bounds).  Output: file with suffix _p.json
        fn = sys.argv[2]; k = int(sys.argv[3]); d0 = int(sys.argv[4]); d1 = sys.argv[5]
        raw = json.load(open(fn)); certs = [fromjson(c) for c in raw]
        s_hi = Fr(1, d0); s_lo = Fr(0) if d1 == 'inf' else Fr(1, int(d1))
        ns = 1 if d1 != 'inf' and int(d1) == d0 else (6 if d1 == 'inf' else 3); nx = 160; act = set()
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
        out = fn.replace('.json', '_p.json'); json.dump([raw[j] for j in sorted(act)], open(out, 'w'))
        print(out, 'kept', len(act), 'of', len(raw), flush=True)
    elif cmd == 'lean':
        # subset of a designed file: design point at the far end of the stage, x0/top in {1, 0.93, 0.7}
        fn = sys.argv[2]; raw = json.load(open(fn)); smin = min(c['sstar'] for c in raw)
        keep = [c for c in raw if c['sstar'] == smin and any(abs(c['x0'] / (LB * (1 - c['k'] * c['sstar'])) - t) < 1e-6 for t in (1.0, 0.93, 0.7))]
        out = fn.replace('.json', '_L.json'); json.dump(keep, open(out, 'w')); print(out, 'kept', len(keep), 'of', len(raw))
    elif cmd == 'region':
        fn = sys.argv[2]; k = int(sys.argv[3]); d0 = int(sys.argv[4]); d1 = sys.argv[5]
        nproc = int(sys.argv[6]) if len(sys.argv) > 6 else 4
        raw = json.load(open(fn)); certs = [fromjson(c) for c in raw if c.get('proved') or 'all' in sys.argv]
        s_hi = Fr(1, d0); s_lo = Fr(0) if d1 == 'inf' else Fr(1, int(d1))
        t = time.time()
        ns = 1 if d1 != 'inf' and int(d1) == d0 else (6 if d1 == 'inf' else 3)
        cache = fn.replace('.json', '.bbcache_all.json' if 'all' in sys.argv else '.bbcache.json')
        ok = region(certs, k, s_lo, s_hi, ns=ns, nproc=nproc, cache=cache, tmax=500)
        msg = 'k %d degrees %d..%s certs used %d of %d (%s) : %s  %.0fs' % (k, d0, d1, len(certs), len(raw), 'ALL, incl. unproved' if 'all' in sys.argv else 'Arb-proved only', 'PROOF OK' if ok else 'NOT proved', time.time() - t)
        print(msg, flush=True)
        open(os.path.join(HERE, 'region.log'), 'a').write(time.strftime('%Y-%m-%d %H:%M ') + os.path.basename(fn) + ' | ' + msg + '\n')
