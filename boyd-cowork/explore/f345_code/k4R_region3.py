# K4R: Theorem F(k) final check restricted to the rows m = 1..mmax (FABLE-B 6.2 / 6.3: rows m <= 3 for k = 4, the row m = 4
# being Theorem R).  Copy of unified/spec_region.py (imports its spec_schur.prove_remainder unchanged); the only changes:
# rows m > mmax are skipped, the stage is one degree, the line goes to K4R.log.  Covering argument: unified/README.md section 2.
# usage: python k4R_region3.py certs.json d mmax [all] [nx]
import sys, os, json, time, hashlib
from fractions import Fraction as Fr
HERE = os.path.dirname(os.path.abspath(__file__)); U = os.path.join(HERE, '..', 'unified')
sys.path.insert(0, U); sys.path.insert(0, os.path.join(HERE, '..', 'f_code'))
from flp import L0, fromjson
from spec_schur import prove_remainder
def R(v): return Fr(int(v * 10**7) + 1, 10**7)
def sinh_up(x): return x + x**3 / 6 + x**5 / 120 + x**7 / 5040 + 2 * x**9 / 362880
def shc_up(y): return 1 + y**2 / 6 + y**4 / 120 + 2 * y**6 / 5040
def cert_bound(c, s, x, k): return c['lam'] * x + L0 * max(Fr(0), c['a'] * (1 - k * s) + s * (k * c['w0'] + c['w1'] * x))
def cell_B(certs, k, s1, s2, x1, x2, nmax):
    return {(n, sg): R(min([2 * n * shc_up(n * L0 * s2) * x2] + [max(cert_bound(c, s, x, k) for s in (s1, s2) for x in (x1, x2))
            for c in certs if c['n'] == n and c['sig'] == sg and s2 * c['d0'] <= 1])) for n in range(1, nmax + 1) for sg in (1, -1)}
def crude(m, Bs):
    e = [Fr(1)] + [Fr(0)] * m
    for n in range(1, m + 1): e[n] = sum(Fr(Bs[j - 1]) * e[n - j] for j in range(1, min(n, m - 1) + 1)) / n
    return m * e[m]
def cell_ok(certs, k, mmax, s1, s2, x1, x2, st):
    B = cell_B(certs, k, s1, s2, x1, x2, mmax); sh = R(sinh_up(x2))
    if 4 * sh < 1: return True
    Bmax = [max(B[(n, 1)], B[(n, -1)]) for n in range(1, mmax + 1)]
    for m in range(1, mmax + 1):
        for sg in (1, -1):
            T = m - B[(m, sg)] - 2 * m * sh
            rem = Fr(0) if m == 1 or (m == 2 and sg == 1) else (x2 / 2 * Bmax[0] ** 2 if m == 2 else crude(m, Bmax[:m - 1]))
            if rem < T: continue
            if m <= 2 or T <= 0: st['failrow'] = (m, sg); return False
            st['bb'] += 1
            if not prove_remainder(m, sg, x1, x2, [-B[(n, 1)] for n in range(1, m)], [B[(n, -1)] for n in range(1, m)], T, stats=st):
                st['failrow'] = (m, sg); return False
    return True
def check(certs, k, mmax, s1, s2, x1, x2, depth, st, maxd):
    if cell_ok(certs, k, mmax, s1, s2, x1, x2, st): return True
    if depth >= maxd: st['fail'] = [float(v) for v in (s1, s2, x1, x2)] + [st.get('failrow')]; return False
    st['splits'] += 1; xm = (x1 + x2) / 2
    return check(certs, k, mmax, s1, s2, x1, xm, depth + 1, st, maxd) and check(certs, k, mmax, s1, s2, xm, x2, depth + 1, st, maxd)
def region(fn, k, d, mmax, use_all=False, nx=160, maxd=8, log=True):
    raw = json.load(open(fn)); certs = [fromjson(c) for c in raw if c.get('proved') or use_all]
    s1 = s2 = Fr(1, d); xtop = L0 * (1 - k * s1)
    code = hashlib.sha256(b''.join(open(os.path.join(U, f), 'rb').read() for f in ('engine.py', 'spec_schur.py'))
                          + open(os.path.join(HERE, 'k4R_region3.py'), 'rb').read() + open(os.path.join(HERE, 'schur_poly.py'), 'rb').read()).hexdigest()
    st = {'bb': 0, 'boxes': 0, 'splits': 0}; ok = True; t = time.time()
    for j in range(nx):
        if not check(certs, k, mmax, s1, s2, xtop * j / nx, xtop * (j + 1) / nx, 0, st, maxd): ok = False; break
    msg = '%s | k %d degree %d rows m=1..%d (row m=%d not checked here: Theorem R), certs %d of %d (%s) [k4R_region3 = unified spec_region restricted, code %s, adaptive nx=%d maxdepth=%d, splits %d, B&B calls %d, boxes %d] : %s  %.0fs' % (
        os.path.basename(fn), k, d, mmax, k, len(certs), len(raw), 'ALL, incl. unproved' if use_all else 'Arb-proved only', code[:12], nx, maxd,
        st['splits'], st['bb'], st['boxes'], 'PROOF OK (rows m<=%d)' % mmax if ok else 'NOT proved, fail at %s' % st.get('fail'), time.time() - t)
    if log: open(os.path.join(HERE, 'K4R.log'), 'a').write(time.strftime('%Y-%m-%d %H:%M ') + msg + '\n')
    return ok, msg
if __name__ == "__main__":
    a = sys.argv; nx = int(a[5]) if len(a) > 5 and a[5] != 'all' else 160
    print(region(a[1], 4, int(a[2]), int(a[3]), 'all' in a[4:], nx=nx)[1], flush=True)
