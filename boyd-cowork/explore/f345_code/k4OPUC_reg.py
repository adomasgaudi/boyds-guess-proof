# k4OPUC: design of coupled certificates (float) and the RIGOROUS region check for k = 4, single degree d.
# usage:
#   python k4OPUC_reg.py design d sig [keyfiles]        float design -> certs/k4OPUC_d{d}_s{sig}.json
#   python k4OPUC_reg.py verify d sig nproc [tmax]      Arb proof of the circle conditions (sets 'proved')
#   python k4OPUC_reg.py region d [all] [nproc]         final check: m = 1, 2, 3 standard (pipe), m = 4 coupled
import os; os.environ.setdefault('OMP_NUM_THREADS', '1')
import sys, json, time, itertools, hashlib
from fractions import Fraction as Fr
import numpy as np
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
from k4OPUC_rig import (L0, Q, A, up, dn, lemmaA, verify_circles, cert_line, inside_sup, code_hash, arb, check_cert)
LEVELS = [(1.0, 0.97), (0.97, 0.94), (0.94, 0.90), (0.90, 0.85), (0.85, 0.78), (0.78, 0.70), (0.70, 0.58)]
def certfile(d, sig): return os.path.join(HERE, 'certs', 'k4OPUC_d%d_s%+d.json' % (d, sig))
# ------------------------------------------------------------------ float design
def design(d, sig, keyfiles, target=0.990, minw=1/32, tmax=3000):
    if keyfiles: os.environ['K4OPUC_KEYS'] = ','.join(keyfiles)
    from k4OPUC_box import BoxLP
    from k4OPUC_lp import cin_data
    ext = []
    for f in keyfiles: ext += json.load(open(f))['keys']
    top = float(L0) * (1 - 4 / d); out = []; T0 = time.time()
    R1 = up(np.exp(float(L0) / d) + 1e-9, 10**8)
    TH = None
    for hi_f, lo_f in LEVELS:
        B = BoxLP(d, sig, hi_f)
        nkc = len([q for q in B.keys if not isinstance(q, str)])
        def box_multi(lo, hi):
            us = []
            for xf in (lo_f, 0.5 * (lo_f + hi_f), hi_f):
                x = xf * top
                dep = lambda g: -np.log(np.abs(cin_data(x, g, sig, 4)[0]))
                a, _ = B.maxbox(lambda g: -dep(g).min(), lo, hi); b, _ = B.maxbox(lambda g: dep(g).max(), lo, hi)
                us += [-a, b]
            u1 = max(1e-4, min(us) - 0.002); u2 = max(us) + 0.002
            pts = B.samples(lo, hi, 60)
            for it in range(8):
                v, _, beta, cert = B._box(pts, u1, u2)
                if v is None: return None, None
                f = lambda g: float(sig * cin_data(B.x, g, sig, 4)[1][3] + np.dot(beta, cin_data(B.x, g, sig, 4)[1][:3]))
                smax, arg = B.maxbox(f, lo, hi); vt = (smax + cert) / 4
                if vt <= v + 1e-6: break
                pts.append(arg)
            return vt, (u1, u2, beta, B._last_c.copy())
        stack = [([-1.0] * 3, [1.0] * 3)]; nl = 0
        while stack:
            lo, hi = stack.pop()
            # cap rule (S0): 4 sinh x prod (1 - g_j^2) < 1 on the whole box -> nothing to do
            pm = np.prod([1 - min(abs(l), abs(h)) ** 2 if l * h > 0 else 1.0 for l, h in zip(lo, hi)])   # UPPER bound of prod
            if 4 * np.sinh(hi_f * top) * pm < 0.995: continue
            v, data = box_multi(lo, hi)
            w = max(h - l for l, h in zip(lo, hi))
            if v is not None and (v < target or w <= minw or time.time() - T0 > tmax):
                u1, u2, beta, c = data
                cq = {str(q): str(Fr(int(cv * 10**6), 10**6)) for q, cv in zip(B.keys[:nkc], c[:nkc]) if int(cv * 10**6) > 0}
                ce = [[ext[i], str(Fr(int(cv * 10**6), 10**6))] for i, cv in enumerate(c[nkc:]) if int(cv * 10**6) > 0]
                out.append(dict(d=d, sig=sig, level=[hi_f, lo_f], box=[lo, hi], lp=v, c=cq, ext=ce,
                                beta=[str(Fr(round(b * 10**5), 10**5)) for b in beta], R1=str(R1),
                                rho_out=str(min(Fr(1), up(np.exp(-u1), 10**5))), rho_in=str(dn(np.exp(-u2), 10**5))))
                nl += 1; continue
            j = int(np.argmax([h - l for l, h in zip(lo, hi)])); mid = 0.5 * (lo[j] + hi[j])
            a = list(hi); a[j] = mid; b = list(lo); b[j] = mid; stack += [(lo, a), (b, hi)]
        print('level', hi_f, lo_f, 'leaves', nl, 'worst lp %.5f' % max(c['lp'] for c in out if c['level'] == [hi_f, lo_f]), '%.0fs' % (time.time() - T0), flush=True)
    # universal certificate (no confinement needed): rho_out = 1, rho_in < e^-L0, beta = 0, designed on the whole cube at the top
    B = BoxLP(d, sig, 1.0); nkc = len([q for q in B.keys if not isinstance(q, str)])
    import k4OPUC_box; bm = k4OPUC_box.BMAX; k4OPUC_box.BMAX = 0.0
    v, _, beta, cert = B._box(B.samples([-0.3] * 3, [0.3] * 3, 20), 1e-4, float(L0)); c = B._last_c.copy(); k4OPUC_box.BMAX = bm
    out.append(dict(d=d, sig=sig, level=[1.0, 0.0], box=[[-1] * 3, [1] * 3], lp=v, universal=True,
                    c={str(q): str(Fr(int(cv * 10**6), 10**6)) for q, cv in zip(B.keys[:nkc], c[:nkc]) if int(cv * 10**6) > 0},
                    ext=[[ext[i], str(Fr(int(cv * 10**6), 10**6))] for i, cv in enumerate(c[nkc:]) if int(cv * 10**6) > 0],
                    beta=['0', '0', '0'], R1=str(R1), rho_out='1', rho_in=str(Fr(6558, 10**4))))
    for c in out: constants(c)
    json.dump(out, open(certfile(d, sig), 'w'))
    print('designed', len(out), 'certificates ->', certfile(d, sig), flush=True)
def constants(c, nt=80000, margin=3e-5):
    """float sups on a fine grid + margin -> rational constants Bn, M1, So, Si (to be PROVED by verify)."""
    from k4OPUC_lp import logPhi
    TH = (np.arange(nt) + 0.5) * np.pi / nt
    def W(r):
        out = np.zeros(nt)
        for q, cq in c['c'].items(): out += float(Fr(cq)) * np.maximum(logPhi(int(q), r, TH), -1e3)
        z = r * np.exp(1j * TH)
        for co, w in c['ext']:
            out += float(Fr(w)) * np.log(np.maximum(np.abs(np.polynomial.polynomial.polyval(z, np.array(co, float))), 1e-300))
        return out
    R1 = float(Fr(c['R1'])); b = [float(Fr(v)) for v in c['beta']] + [c['sig']]
    H = sum(b[n - 1] * (R1 ** n - R1 ** (-n)) * np.cos(n * TH) for n in range(1, 5))
    c['Bn'] = str(up(W(1.0).max() + margin)); c['M1'] = str(up((W(R1) + H).max() + margin))
    ro = float(Fr(c['rho_out'])); ri = float(Fr(c['rho_in']))
    c['So'] = str(up(W(ro).max() + margin)) if ro < 1 else c['Bn']; c['Si'] = str(up(W(ri).max() + margin))
def loadc(c):
    c = dict(c)
    for k in ('R1', 'rho_out', 'rho_in', 'Bn', 'M1', 'So', 'Si'): c[k] = Fr(c[k])
    c['beta'] = [Fr(v) for v in c['beta']]
    return c
def _ver(a):
    i, c = a; t = time.time(); st = {}
    ok = verify_circles(loadc(c), stats=st)      # asserts the Lemma C input hypotheses first (check_cert)
    return i, bool(ok), st, time.time() - t
def verify(d, sig, nproc=2, tmax=1e9):
    fn = certfile(d, sig); raw = json.load(open(fn)); todo = [(i, c) for i, c in enumerate(raw) if 'proved' not in c]
    from multiprocessing import Pool
    t0 = time.time()
    with Pool(nproc) as p:
        for i, ok, st, dt in p.imap_unordered(_ver, todo):
            raw[i]['proved'] = ok; json.dump(raw, open(fn + '.tmp', 'w')); os.replace(fn + '.tmp', fn)
            print(i, 'PROVED' if ok else 'FAILED', st, '%.0fs' % dt, flush=True)
            if time.time() - t0 > tmax: p.terminate(); break
    print('proved', sum(1 for c in raw if c.get('proved')), 'failed', sum(1 for c in raw if c.get('proved') is False), 'of', len(raw), flush=True)
# ------------------------------------------------------------------ rigorous m = 4 check on one x-cell
def contains(outer_lo, outer_hi, lo, hi): return all(a <= l and h <= b for a, b, l, h in zip(outer_lo, outer_hi, lo, hi))
def m4_cell(certs, x1, x2, sig, s, minw=Fr(1, 256), st=None):
    """PROVED (True): for every x in [x1,x2], every g in [-1,1]^3 and gamma_4(c_in) = s:  sig S_4 >= 4 cannot happen."""
    from k4OPUC_rig import arb
    S2 = A(x2).sinh()
    stack = [([Fr(-1)] * 3, [Fr(1)] * 3)]
    while stack:
        lo, hi = stack.pop(); st['boxes'] = st.get('boxes', 0) + 1
        pm = arb(1)
        for l, h in zip(lo, hi):
            mn = Fr(0) if l <= 0 <= h else min(abs(l), abs(h))
            pm *= 1 - A(mn) ** 2
        if 4 * S2 * pm < 1: continue                          # Lemma S0 (cap)
        mid = [float((l + h) / 2) for l, h in zip(lo, hi)]
        cand = [c for c in certs if c.get('universal') or contains(c['box'][0], c['box'][1], mid, mid)]
        cand.sort(key=lambda c: (c.get('universal', False), -c['level'][0]))
        done = False
        for c in cand:
            if not (c['level'][1] * 0.97 <= float(x2) / c['top'] <= c['level'][0] * 1.03 or c.get('universal')): continue
            thr = arb(4)
            if not lemmaA(x1, x2, lo, hi, s, c['rho_out'], c['rho_in']): continue
            st['tries'] = st.get('tries', 0) + 1
            if inside_sup(c, s, x1, x2, lo, hi, thr):
                done = True; break
        if done: continue
        if max(h - l for l, h in zip(lo, hi)) <= minw:
            st['fail'] = (float(x1), float(x2), [float(v) for v in lo], [float(v) for v in hi]); return False
        j = max(range(3), key=lambda i: hi[i] - lo[i]); m = (lo[j] + hi[j]) / 2
        a = list(hi); a[j] = m; b = list(lo); b[j] = m; stack += [(lo, a), (b, hi)]
    return True
def _m4task(a):
    certs, x1, x2, sig, s = a; st = {}; t = time.time()
    ok = m4_cell(certs, x1, x2, sig, s, st=st)
    return (x1, x2, sig, s), ok, st, time.time() - t
# ------------------------------------------------------------------ region (one degree)
def region(d, use_all=False, nproc=3, nx=96, nxs=160, log=lambda *a: print(*a, flush=True)):
    from pipe import cell_B, qplus_m, sinh_up, R
    from schur_rig3 import prove_box
    from flp import fromjson
    k = 4; s1 = s2 = Fr(1, d); top = L0 * (1 - k * s1)
    std = [fromjson(c) for c in json.load(open(os.path.join(HERE, 'certs', 'k4OPUC_d%d_std.json' % d))) if use_all or c.get('proved')]
    certs = {}
    for sig in (1, -1):
        raw = json.load(open(certfile(d, sig)))
        certs[sig] = [dict(loadc(c), top=float(top)) for c in raw if use_all or c.get('proved')]
        for c in certs[sig]: check_cert(c, d=d, sig=sig)
    # cache (sha256 of code + task)
    ch = code_hash(); cache_fn = os.path.join(HERE, 'certs', 'k4OPUC_d%d%s.cache.json' % (d, '_all' if use_all else ''))
    cache = set(json.load(open(cache_fn))) if os.path.exists(cache_fn) else set()
    def key(*a): return hashlib.sha256((ch + repr(a)).encode()).hexdigest()
    ok = True; tasks = []
    for j in range(nxs):
        x1 = top * j / nxs; x2 = top * (j + 1) / nxs
        sh = R(sinh_up(x2))
        if 4 * sh < 1: continue
        B = cell_B(std, k, s1, s2, x1, x2); Bmax = [max(B[(n, 1)], B[(n, -1)]) for n in range(1, k + 1)]
        for m in (1, 2, 3):
            for sig in (1, -1):
                T = m - B[(m, sig)] - 2 * m * sh
                if m == 1: rem = Fr(0)
                elif m == 2: rem = Fr(0) if sig == 1 else x2 / 2 * Bmax[0] ** 2
                else: rem = qplus_m(m, Bmax[:m - 1])
                if rem < T: continue
                if m <= 2: log('FAIL m=%d sig=%d x in [%.4f,%.4f]' % (m, sig, x1, x2)); return False
                kk = key('m3', x1, x2, sig, [B[(n, s)] for n in (1, 2) for s in (1, -1)], T)
                if kk in cache: continue
                Bp = [B[(n, 1)] for n in range(1, m)]; Bm = [B[(n, -1)] for n in range(1, m)]
                if not (T > 0 and prove_box(m, sig, x1, x2, [-b for b in Bp], Bm, T, sub=True, maxboxes=60000, stats={}, cap=True)):
                    log('NOT PROVED m=3 sig=%d x in [%.5f,%.5f] T=%.5f' % (sig, x1, x2, T)); return False
                cache.add(kk)
    ntot = 0
    for j in range(nx):
        x1 = top * j / nx; x2 = top * (j + 1) / nx
        if 4 * R(sinh_up(x2)) < 1: continue
        for sig in (1, -1):
            # [referee F7] S_4/4 = 2 sinh x prod_{j<4}(1 - g_j^2)(s - gamma_4(c_out)) with |gamma_4(c_out)| < 1 (c_out has
            # degree d - 4 > 4), so sign(S_4) = s: the condition sig S_4 >= 4 is impossible when s != sig.
            s = sig
            kk = key('m4', x1, x2, sig, s, [c for c in json.load(open(certfile(d, sig))) if use_all or c.get('proved')])
            ntot += 1
            if kk not in cache: tasks.append((kk, (certs[sig], x1, x2, sig, s)))
    json.dump(sorted(cache), open(cache_fn, 'w'))
    log('  m <= 3 done; m = 4 tasks: %d of %d to run (%d cached)' % (len(tasks), ntot, ntot - len(tasks)))
    from multiprocessing import Pool
    t0 = time.time(); keys = {t[1][1:]: t[0] for t in tasks}
    with Pool(nproc) as p:
        for cell, good, st, dt in p.imap_unordered(_m4task, [t[1] for t in tasks]):
            x1, x2, sig, s = cell
            log('  m=4 x [%.5f, %.5f] sig %+d s %+d: %s boxes %d tries %d %.0fs %s' % (x1, x2, sig, s, 'ok' if good else 'NOT PROVED', st.get('boxes', 0), st.get('tries', 0), dt, st.get('fail', '')))
            if good: cache.add(keys[cell]); json.dump(sorted(cache), open(cache_fn, 'w'))
            else: ok = False
    return ok
if __name__ == "__main__":
    cmd = sys.argv[1]
    if cmd == 'design':
        design(int(sys.argv[2]), int(sys.argv[3]), sys.argv[4:])
    elif cmd == 'recon':          # recompute the float constants of an existing certificate file
        d, sig = int(sys.argv[2]), int(sys.argv[3]); fn = certfile(d, sig); raw = json.load(open(fn))
        for c in raw: c.pop('proved', None); constants(c)
        json.dump(raw, open(fn, 'w')); print('recon', fn, len(raw))
    elif cmd == 'verify':
        verify(int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4]), float(sys.argv[5]) if len(sys.argv) > 5 else 1e9)
    elif cmd == 'region':
        d = int(sys.argv[2]); use_all = 'all' in sys.argv; nproc = int(sys.argv[-1]) if sys.argv[-1].isdigit() else 3
        t = time.time(); ok = region(d, use_all, nproc)
        msg = 'k 4 degree %d coupled m=4 [k4OPUC, code %s] std m<=3 certs k4OPUC_d%d_std (%s) : %s  %.0fs' % (
            d, code_hash(), d, 'ALL, incl. unproved' if use_all else 'Arb-proved only', 'PROOF OK' if ok else 'NOT proved', time.time() - t)
        print(msg, flush=True)
        open(os.path.join(HERE, 'region.log'), 'a').write(time.strftime('%Y-%m-%d %H:%M ') + 'k4OPUC_d%d | ' % d + msg + '\n')
