# Spec: Theorem F(k) final check on a stage d0 <= d <= d1 (BOYD-F345.md section 2.5; covering argument: README.md section 2).
# usage: python spec_region.py certs.json k d0 d1|inf [all]      ('all' = use certificates without a "proved" flag: NOT a proof)
import sys, os, json, time, hashlib
from fractions import Fraction as Fr
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, os.path.join(HERE, '..', 'f_code'))
from flp import L0, fromjson
from spec_schur import prove_remainder
def R(v): return Fr(int(v * 10**7) + 1, 10**7)                                   # rational >= v
def sinh_up(x): return x + x**3 / 6 + x**5 / 120 + x**7 / 5040 + 2 * x**9 / 362880  # 0 <= x < 1: tail <= twice the next term
def shc_up(y): return 1 + y**2 / 6 + y**4 / 120 + 2 * y**6 / 5040                  # sinh(y)/y, 0 <= y < 1
def cert_bound(c, s, x, k): return c['lam'] * x + L0 * max(Fr(0), c['a'] * (1 - k * s) + s * (k * c['w0'] + c['w1'] * x))
def cell_B(certs, k, s1, s2, x1, x2):    # B[(n,sig)] >= sig O_n on the cell: trivial bound or best certificate, max over corners
    return {(n, sg): R(min([2 * n * shc_up(n * L0 * s2) * x2] + [max(cert_bound(c, s, x, k) for s in (s1, s2) for x in (x1, x2))
            for c in certs if c['n'] == n and c['sig'] == sg and s2 * c['d0'] <= 1])) for n in range(1, k + 1) for sg in (1, -1)}
def crude(m, Bs):                        # m q_m^+ = m [z^m] exp(sum_{n<m} B_n z^n / n)  (BOYD-F Lemma 4)
    e = [Fr(1)] + [Fr(0)] * m
    for n in range(1, m + 1): e[n] = sum(Fr(Bs[j - 1]) * e[n - j] for j in range(1, min(n, m - 1) + 1)) / n
    return m * e[m]
def cell_ok(certs, k, s1, s2, x1, x2, st):
    B = cell_B(certs, k, s1, s2, x1, x2); sh = R(sinh_up(x2))
    if 4 * sh < 1: return True                                                    # Lemma S0: |S_m|/m <= 4 sinh x < 1
    Bmax = [max(B[(n, 1)], B[(n, -1)]) for n in range(1, k + 1)]
    for m in range(1, k + 1):
        for sg in (1, -1):
            T = m - B[(m, sg)] - 2 * m * sh                                        # need sig I_m - 2 m sinh x < T
            rem = Fr(0) if m == 1 or (m == 2 and sg == 1) else (x2 / 2 * Bmax[0] ** 2 if m == 2 else crude(m, Bmax[:m - 1]))
            if rem < T: continue                                                   # m = 2: tanh(x/2) <= x/2
            if m <= 2 or T <= 0: return False
            st['bb'] += 1
            if not prove_remainder(m, sg, x1, x2, [-B[(n, 1)] for n in range(1, m)], [B[(n, -1)] for n in range(1, m)], T, stats=st): return False
    return True
def check(certs, k, s1, s2, x1, x2, depth, st, maxd=8):                           # adaptive: a failing x-cell is split in two
    if cell_ok(certs, k, s1, s2, x1, x2, st): return True
    if depth >= maxd: st['fail'] = [float(v) for v in (s1, s2, x1, x2)]; return False
    st['splits'] += 1; xm = (x1 + x2) / 2
    return check(certs, k, s1, s2, x1, xm, depth + 1, st, maxd) and check(certs, k, s1, s2, xm, x2, depth + 1, st, maxd)
def region(fn, k, d0, d1, use_all=False, nx=160, log=True):
    raw = json.load(open(fn)); certs = [fromjson(c) for c in raw if c.get('proved') or use_all]
    s_hi = Fr(1, d0); s_lo = Fr(0) if d1 == 'inf' else Fr(1, int(d1)); ns = 1 if d1 != 'inf' and int(d1) == d0 else (6 if d1 == 'inf' else 3)
    code = hashlib.sha256(b''.join(open(os.path.join(HERE, f), 'rb').read() for f in ('engine.py', 'spec_schur.py', 'spec_region.py'))
                          + open(os.path.join(HERE, '..', 'f345_code', 'schur_poly.py'), 'rb').read()).hexdigest()
    data = hashlib.sha256(json.dumps([raw[i] for i in range(len(raw)) if raw[i].get('proved') or use_all], sort_keys=True).encode()).hexdigest()
    cfile = os.path.join(HERE, 'cache', hashlib.sha256((code + data + repr((k, d0, d1, nx))).encode()).hexdigest()[:24] + '.json')
    os.makedirs(os.path.dirname(cfile), exist_ok=True); done = set(json.load(open(cfile))) if os.path.exists(cfile) else set()
    st = {'bb': 0, 'boxes': 0, 'splits': 0}; ok = True; t = time.time()
    for i in range(ns):
        s1 = s_lo + (s_hi - s_lo) * i / ns; s2 = s_lo + (s_hi - s_lo) * (i + 1) / ns; xtop = L0 * (1 - k * s1)
        for j in range(nx):
            if '%d,%d' % (i, j) in done: continue
            if not check(certs, k, s1, s2, xtop * j / nx, xtop * (j + 1) / nx, 0, st): ok = False; break
            done.add('%d,%d' % (i, j)); json.dump(sorted(done), open(cfile + '.tmp', 'w')); os.replace(cfile + '.tmp', cfile)
        if not ok: break
    msg = 'k %d degrees %d..%s certs %d of %d (%s) | adaptive nx=%d, splits %d, B&B calls %d, boxes %d, code %s | %s  %.0fs' % (
        k, d0, d1, len(certs), len(raw), 'ALL, incl. unproved' if use_all else 'Arb-proved only', nx, st['splits'], st['bb'], st['boxes'], code[:10],
        'PROOF OK' if ok else 'NOT proved, fail at %s' % st.get('fail'), time.time() - t)
    if log: open(os.path.join(HERE, 'region.log'), 'a').write(time.strftime('%Y-%m-%d %H:%M ') + os.path.basename(fn) + ' | ' + msg + '\n')
    return ok, msg
if __name__ == "__main__":
    a = sys.argv; print(region(a[1], int(a[2]), int(a[3]), a[4] if a[4] == 'inf' else int(a[4]), 'all' in a[5:])[1], flush=True)
