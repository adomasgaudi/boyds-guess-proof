# C5 (lean-team/AUDIT.md): re-run of the adaptive region stages WITH the split tree logged.  AI-only, 13 Dec 2026.
# This is a NEW copy of the drivers of f7_region.py, fc_region.py and unified/spec_region.py; those files are not
# edited.  The cell test and the recursive split are the ORIGINAL functions: their module-level `check` is wrapped by
# a recorder (the original `check` recurses through the module global `check`, so every call, at every depth, goes
# through the recorder and then runs the original code unchanged).  Differences from the original drivers:
#   * no cache is read or written (every grid cell is computed: a complete run), no time limit (FC_TMAX ignored);
#   * nothing is appended to region.log; the summary line goes to lean-team/trees/trees_region.log;
#   * the split tree of every grid cell and every accepted leaf (i, j, x1, x2) are written to lean-team/trees/<tag>.json.
# usage: python tree_region.py f7   certs.json k d0 d1 [nx] [maxd]                 (as: f7_region.py certs k d0 d1 proved nx maxd)
#        python tree_region.py fc   std.json conf.json k d0 d1 [nx] [maxd]         (as: fc_region.py std conf k d0 d1)
#        python tree_region.py spec certs.json k d0 d1                             (as: unified/spec_region.py certs k d0 d1)
# Arb-proved certificates only (no 'all' option).
import sys, os, json, time, hashlib
from fractions import Fraction as Fr
HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(HERE, 'lean-team', 'trees')
STACK = []

def install(mod, xi):
    """wrap mod.check; positional args xi, xi+1 are x1, x2"""
    orig = mod.check
    def rec(*a, **kw):
        node = {'x1': a[xi], 'x2': a[xi + 1], 'ch': [], 'ok': None}
        if STACK: STACK[-1]['ch'].append(node)
        STACK.append(node)
        try: r = orig(*a, **kw)
        finally: STACK.pop()
        node['ok'] = bool(r); return r
    mod.check = rec
    return rec

def run_cell(fn, *a):
    root = {'x1': None, 'x2': None, 'ch': [], 'ok': None}
    STACK.append(root)
    try: r = fn(*a)
    finally: STACK.pop()
    assert len(root['ch']) == 1
    return r, root['ch'][0]

def tree_str(n):
    """'L' leaf, 'N' l r (prefix)"""
    if not n['ch']: return 'L'
    assert len(n['ch']) == 2
    return 'N' + tree_str(n['ch'][0]) + tree_str(n['ch'][1])

def leaves(n, out):
    """accepted leaves; checks the midpoint split structure exactly (Fractions)"""
    if not n['ch']:
        assert n['ok'] is True, 'leaf not accepted'
        out.append((n['x1'], n['x2'])); return
    l, r = n['ch']; xm = (n['x1'] + n['x2']) / 2
    assert l['x1'] == n['x1'] and l['x2'] == xm and r['x1'] == xm and r['x2'] == n['x2'], 'not a midpoint split'
    leaves(l, out); leaves(r, out)

def nsplits(n): return 0 if not n['ch'] else 1 + nsplits(n['ch'][0]) + nsplits(n['ch'][1])

def grid(d0, d1):
    s_hi = Fr(1, d0); s_lo = Fr(0) if d1 == 'inf' else Fr(1, int(d1))
    ns = 1 if d1 != 'inf' and int(d1) == d0 else (6 if d1 == 'inf' else 3)
    return s_lo, s_hi, ns

def sha(fn): return hashlib.sha256(open(fn, 'rb').read()).hexdigest()

def main():
    mode = sys.argv[1]; a = sys.argv[2:]
    if mode == 'f7':
        import f7_region as M
        fn, k, d0, d1 = a[0], int(a[1]), int(a[2]), a[3]
        nx = int(a[4]) if len(a) > 4 else 160; maxd = int(a[5]) if len(a) > 5 else 6
        raw = json.load(open(fn)); certs = [M.fromjson(c) for c in raw if c.get('proved')]
        files = [fn]; L0 = M.L0
        st = {'calls': 0, 'boxes': 0, 'splits': 0}; install(M, 4)
        cell = lambda s1, s2, x1, x2: M.check(certs, k, s1, s2, x1, x2, 0, maxd, st)
        tag = 'k%d_d%d_%s_f7' % (k, d0, d1); prog = 'f7_region.py'
        head = 'certs used %d of %d (Arb-proved only)' % (len(certs), len(raw))
    elif mode == 'fc':
        import fc_region as M
        fs, fc, k, d0, d1 = a[0], a[1], int(a[2]), int(a[3]), a[4]
        nx = int(a[5]) if len(a) > 5 else 160; maxd = int(a[6]) if len(a) > 6 else 8
        rs = json.load(open(fs)); rc = json.load(open(fc))
        std = [M.fromjson(c) for c in rs if c.get('proved')]; cs = [M.fromjson_c(c) for c in rc if c.get('proved')]
        files = [fs, fc]; L0 = M.L0
        st = {'calls': 0, 'boxes': 0, 'splits': 0, 'ann': 0}; install(M, 5)
        cell = lambda s1, s2, x1, x2: M.check(std, cs, k, s1, s2, x1, x2, 0, maxd, st)
        tag = 'k%d_d%d_%s_fc' % (k, d0, d1); prog = 'fc_region.py (code %s)' % M.code_hash()
        head = 'std certs %d of %d, annulus certs %d of %d (Arb-proved only)' % (len(std), len(rs), len(cs), len(rc))
    elif mode == 'spec':
        sys.path.insert(0, os.path.join(HERE, '..', 'unified'))
        import spec_region as M
        fn, k, d0, d1 = a[0], int(a[1]), int(a[2]), a[3]
        nx = 160; maxd = 8
        raw = json.load(open(fn)); certs = [M.fromjson(c) for c in raw if c.get('proved')]
        files = [fn]; L0 = M.L0
        st = {'bb': 0, 'boxes': 0, 'splits': 0}; install(M, 4)
        cell = lambda s1, s2, x1, x2: M.check(certs, k, s1, s2, x1, x2, 0, st)
        tag = 'k%d_d%d_%s_spec' % (k, d0, d1); prog = 'unified/spec_region.py'
        head = 'certs %d of %d (Arb-proved only)' % (len(certs), len(raw))
    elif mode == 'pipe':
        # pipe.region / f3_region.py: FIXED grid, no split path in the code; re-run with no cache, 1 process, no time
        # limit.  Every leaf is a grid cell (tree .leaf); recorded as such.
        import pipe as M
        fn, k, d0, d1 = a[0], int(a[1]), int(a[2]), a[3]; nx = int(a[4]); ns_arg = int(a[5])
        raw = json.load(open(fn)); certs = [M.fromjson(c) for c in raw if c.get('proved')]
        files = [fn]; L0 = M.L0; assert L0 == Fr(4218070, 10 ** 7)
        s_hi = Fr(1, d0); s_lo = Fr(0) if d1 == 'inf' else Fr(1, int(d1)); ns = ns_arg
        hashes = {os.path.basename(f): sha(f) for f in files}; t = time.time(); logs = []
        ok = M.region(certs, k, s_lo, s_hi, ns=ns, nx=nx, nproc=1, log=lambda s: (logs.append(s), print(s, flush=True)), cache=None, tmax=None)
        hashes2 = {os.path.basename(f): sha(f) for f in files}
        tag = 'k%d_d%d_%s_pipe' % (k, d0, d1)
        msg = '%s | k %d degrees %d..%s certs used %d of %d (Arb-proved only) [pipe.region fixed grid ns=%d nx=%d, no split path, %s, NO cache] : %s  %.0fs' % (
            tag, k, d0, d1, len(certs), len(raw), ns, nx, logs[-1].strip() if logs else '', 'PROOF OK' if ok else 'NOT proved', time.time() - t)
        print(msg, flush=True); os.makedirs(OUT, exist_ok=True)
        if ok:
            leafrows = [[i, j, str(L0 * (1 - k * (s_lo + (s_hi - s_lo) * i / ns)) * j / nx), str(L0 * (1 - k * (s_lo + (s_hi - s_lo) * i / ns)) * (j + 1) / nx)]
                        for i in range(ns) for j in range(nx)]
            json.dump({'tag': tag, 'program': 'pipe.region (fixed grid)', 'k': k, 'd0': d0, 'd1': d1, 'ns': ns, 'nx': nx, 'maxd': 0,
                       's_lo': str(s_lo), 's_hi': str(s_hi), 'L0': str(L0), 'splits': 0, 'cert_sha256_before': hashes,
                       'cert_sha256_after': hashes2, 'trees': {}, 'leaves': leafrows, 'summary': msg}, open(os.path.join(OUT, tag + '.json'), 'w'), indent=0)
        open(os.path.join(OUT, 'trees_region.log'), 'a').write(time.strftime('%Y-%m-%d %H:%M ') + msg + ' | sha256 ' + json.dumps(hashes) +
                                                               ('' if hashes == hashes2 else ' CHANGED DURING RUN ' + json.dumps(hashes2)) + '\n')
        return
    else: raise SystemExit('mode f7|fc|spec|pipe')
    assert L0 == Fr(4218070, 10 ** 7)
    hashes = {os.path.basename(f): sha(f) for f in files}
    s_lo, s_hi, ns = grid(d0, d1)
    t = time.time(); ok = True; trees = {}; leafrows = []; nspl = 0
    for i in range(ns):
        s1 = s_lo + (s_hi - s_lo) * i / ns; s2 = s_lo + (s_hi - s_lo) * (i + 1) / ns; xtop = L0 * (1 - k * s1)
        for j in range(nx):
            x1, x2 = xtop * j / nx, xtop * (j + 1) / nx
            r, node = run_cell(cell, s1, s2, x1, x2)
            assert node['x1'] == x1 and node['x2'] == x2
            if not r: ok = False; break
            ts = tree_str(node); lv = []; leaves(node, lv); nspl += nsplits(node)
            assert lv[0][0] == x1 and lv[-1][1] == x2 and all(lv[q][1] == lv[q + 1][0] for q in range(len(lv) - 1))
            if ts != 'L': trees['%d,%d' % (i, j)] = ts
            leafrows += [[i, j, str(u), str(v)] for u, v in lv]
        if not ok: break
    if ok: assert nspl == st['splits'], (nspl, st['splits'])
    hashes2 = {os.path.basename(f): sha(f) for f in files}
    msg = '%s | k %d degrees %d..%s %s [%s, nx=%d maxdepth=%d, splits %d, stats %s, NO cache, trees logged] : %s  %.0fs' % (
        tag, k, d0, d1, head, prog, nx, maxd, st['splits'], {q: v for q, v in st.items() if q != 'fail'},
        'PROOF OK' if ok else 'NOT proved (fail at %s)' % (st.get('fail'),), time.time() - t)
    print(msg, flush=True)
    os.makedirs(OUT, exist_ok=True)
    if ok:
        json.dump({'tag': tag, 'program': prog, 'k': k, 'd0': d0, 'd1': d1, 'ns': ns, 'nx': nx, 'maxd': maxd,
                   's_lo': str(s_lo), 's_hi': str(s_hi), 'L0': str(L0), 'splits': st['splits'],
                   'cert_sha256_before': hashes, 'cert_sha256_after': hashes2,
                   'trees': trees, 'leaves': leafrows, 'summary': msg}, open(os.path.join(OUT, tag + '.json'), 'w'), indent=0)
    open(os.path.join(OUT, 'trees_region.log'), 'a').write(time.strftime('%Y-%m-%d %H:%M ') + msg + ' | sha256 ' + json.dumps(hashes) +
                                                           ('' if hashes == hashes2 else ' CHANGED DURING RUN ' + json.dumps(hashes2)) + '\n')

if __name__ == "__main__":
    sys.path.insert(0, HERE); main()
