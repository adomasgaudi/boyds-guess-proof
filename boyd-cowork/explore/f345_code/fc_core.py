# Confinement fork (AI-only, unrefereed).  Lemma A (root annulus by Schur-Cohn in Arb), Lemma B (certificate lemma with an
# annulus: design in floats, proof in Arb), and the B&B for the top condition m = k with a per-box threshold.
# Paper: fc_NOTE.md.  Uses schur_rig3 (contract, capped, enclose, setup) and fverify (check_constants) unchanged.
import sys, os, json, hashlib, time
from math import gcd
from fractions import Fraction as Fr
import numpy as np
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, '..', 'f_code'))
from flint import arb
from flp import L0, LB, radii, kappa, logPhi, keyset, tojson, fromjson, up
from fverify import check_constants
from schur_rig import Q
from schur_rig3 import contract, capped, enclose, setup
# ------------------------------------------------------------------ Lemma A
def p_coeffs(xb, gb, sigma):
    """coefficients (ascending, arb balls) of the numerator p of the degree-k Blaschke product with parameters
    gamma_0 = e^-x (x in ball xb), gamma_1.. = gb (balls), gamma_k = sigma (+-1).  Recursion of confine_explore.blaschke."""
    gam = [(-xb).exp()] + list(gb)
    p = [arb(sigma)]; q = [arb(1)]
    for g in reversed(gam):
        zp = [arb(0)] + p; qq = q + [arb(0)] * (len(zp) - len(q))
        p = [g * a + b for a, b in zip(qq, zp)]
        q = [a + g * b for a, b in zip(qq, zp)]
    return p
def schur_cohn_inside(c):
    """True only if PROVED: the real polynomial sum c_i z^i (arb balls, degree len-1) has all zeros in |z| < 1."""
    c = list(c)
    while len(c) > 1:
        c0 = c[0]; ck = c[-1]; k = len(c) - 1
        if not (c0 * c0 < ck * ck): return False
        c = [ck * c[j + 1] - c0 * c[k - j - 1] for j in range(k)]
    return True
def annulus_ok(xb, gi, rho_out, rho_in, depth=7):
    """gi: list of (lo, hi) Fraction intervals for gamma_1..gamma_{k-1}.  PROVED (True) if annulus_ok_1 holds on every piece
    of a bisection (widest interval first) of depth <= depth; the pieces cover the box."""
    gb = [arb(Q((l + h) / 2), Q((h - l) / 2)) for l, h in gi]
    if annulus_ok_1(xb, gb, rho_out, rho_in): return True
    if depth == 0: return False
    i = max(range(len(gi)), key=lambda j: gi[j][1] - gi[j][0])
    l, h = gi[i]; m = (l + h) / 2
    if m.denominator > 10**12:
        m2 = Fr(m).limit_denominator(10**12)
        if l < m2 < h: m = m2
    return all(annulus_ok(xb, gi[:i] + [piece] + gi[i + 1:], rho_out, rho_in, depth - 1) for piece in ((l, m), (m, h)))
def annulus_ok_1(xb, gb, rho_out, rho_in):
    """PROVED (True): for every parameter point in the balls and both sigma, all zeros of p lie in rho_in <= |z| < rho_out.
    rho_out = 1 needs no test (the zeros of a Blaschke product are in the open disc)."""
    for sigma in (1, -1):
        p = p_coeffs(xb, gb, sigma)
        if rho_out < 1:
            ro = arb(Q(rho_out))
            if not schur_cohn_inside([a * ro ** i for i, a in enumerate(p)]): return False
        ri = arb(Q(rho_in))
        if not schur_cohn_inside([a * ri ** i for i, a in enumerate(p)][::-1]): return False
    return True
# ------------------------------------------------------------------ Lemma B: design (float) and proof (Arb)
def design_conf(n, sig, d0, k, sstar, x0, rho_out, rho_in, keys, nt=None):
    from scipy.optimize import linprog
    nt = nt or max(2399, 601 * n)
    R1, r2, Lam = radii(d0); kap = float(kappa(n, d0)); L = float(L0)
    TH = (np.arange(nt) + 0.5) * np.pi / nt
    F0 = np.maximum(np.array([logPhi(q, 1.0, TH) for q in keys]).T, -60.0)
    F1 = np.array([logPhi(q, float(R1), TH) for q in keys]).T
    Fo = np.maximum(np.array([logPhi(q, float(rho_out), TH) for q in keys]).T, -60.0)
    Fi = np.array([logPhi(q, float(rho_in), TH) for q in keys]).T
    lo_, li_ = -np.log(float(rho_out)), -np.log(float(rho_in))
    c = sig * np.cos(n * TH); t1 = 2 * n * (kap * np.maximum(c, 0) + np.minimum(c, 0))
    nN = len(keys); one = np.ones((nt, 1)); zer = np.zeros((nt, 1))
    A = np.vstack([np.hstack([F0, -one, zer, zer, zer]), np.hstack([F1, -one, -one, zer, zer]),
                   np.hstack([Fo, zer, zer, -one, -lo_ * one]), np.hstack([Fi, zer, zer, -one, -li_ * one])])
    b = np.r_[np.zeros(nt), -t1, np.zeros(2 * nt)]
    obj = np.r_[np.zeros(nN), L * (1 - k * sstar), x0, L * sstar * k, L * sstar * x0]
    res = linprog(obj, A_ub=A, b_ub=b, bounds=[(0, None)] * nN + [(None, None)] * 4, method='highs')
    if res.status != 0: return None
    den = 10**5; cc = res.x[:nN]; a, lam, w0, w1 = res.x[nN:]
    cq = {int(q): Fr(int(round(v * den)), den) for q, v in zip(keys, cc) if round(v * den) > 0}
    cert = dict(n=n, sig=sig, d0=d0, k=k, sstar=sstar, x0=x0, c=cq, lam=Fr(int(round(lam * den)), den),
                w1=Fr(int(round(w1 * den)), den), ann=[Fr(rho_out), Fr(rho_in)], val=res.fun)
    # finalize a, w0 from float suprema of the rationalised weights, with margin
    TH2 = np.linspace(0, np.pi, 40001)
    def W(r):
        out = np.zeros(TH2.shape)
        for q, v in cq.items(): out += float(v) * np.maximum(logPhi(q, r, TH2), -60.0)
        return out
    c2 = sig * np.cos(n * TH2); t2 = 2 * n * (kap * np.maximum(c2, 0) + np.minimum(c2, 0))
    m = 3e-4; w1f = float(cert['w1'])
    cert['a'] = up(max(np.max(W(1.0)), np.max(W(float(R1)) + t2) - float(cert['lam'])) + m, 10**5)
    cert['w0'] = up(max(np.max(W(float(rho_out))) - w1f * lo_, np.max(W(float(rho_in))) - w1f * li_) + m, 10**5)
    return cert
def tojson_c(c):
    d = tojson({kk: v for kk, v in c.items() if kk != 'ann'}); d['ann'] = [str(v) for v in c['ann']]; return d
def fromjson_c(d):
    c = fromjson({kk: v for kk, v in d.items() if kk != 'ann'})
    if 'ann' in d: c['ann'] = [Fr(v) for v in d['ann']]
    return c
def verify_conf(cert, minw=Fr(1, 2**26), init=256, stats=None):
    """True iff (C0'), (C1), (C2') of Lemma B are PROVED for every theta in [0, pi] (evenness), with Arb."""
    n, sig, d0 = cert['n'], cert['sig'], cert['d0']; R1, r2, Lam = radii(d0); kap = arb(Q(kappa(n, d0)))
    if not check_constants(cert): return False
    if any(v < 0 for v in cert['c'].values()): return False
    rho_out, rho_in = cert['ann']
    if not (0 < rho_in < rho_out <= 1): return False
    a, lam, w0, w1 = cert['a'], cert['lam'], cert['w0'], cert['w1']
    roots = []
    for q, cq in cert['c'].items():
        for j in range(1, q + 1):
            if gcd(j, q) == 1: roots.append((arb(Q(cq)) / 2, Fr(2 * j, q)))
    def Wup(r, u):
        rr = arb(Q(r)); base = rr * rr + 1; out = arb(0)
        for wt, al in roots:
            v = base - 2 * rr * (u - Q(al)).cos_pi(); vu = arb(v.upper())
            if not (vu > 0): vu = arb(2) ** (-200)
            out += wt * vu.log()
        return arb(out.upper())
    T0 = arb(Q(a)); T1 = arb(Q(a + lam))
    To = arb(Q(w0)) + arb(Q(w1)) * (1 / arb(Q(rho_out))).log(); Ti = arb(Q(w0)) + arb(Q(w1)) * (1 / arb(Q(rho_in))).log()
    To = arb(To.lower()); Ti = arb(Ti.lower())
    def cell_ok(lo, hi):
        u = arb(Q((lo + hi) / 2), Q((hi - lo) / 2))
        if not (Wup(1, u) < T0): return False
        cu = arb(((n * u).cos_pi() * sig).upper())
        if cu > 0: t1 = 2 * n * kap * cu
        elif cu < 0: t1 = 2 * n * cu
        else: t1 = 2 * n * kap * abs(cu)
        if not (Wup(R1, u) + t1 < T1): return False
        if not (Wup(rho_out, u) < To): return False
        if not (Wup(rho_in, u) < Ti): return False
        return True
    stack = [(Fr(i, init), Fr(i + 1, init)) for i in range(init)]; nc = 0
    while stack:
        lo, hi = stack.pop(); nc += 1
        if cell_ok(lo, hi): continue
        if hi - lo < minw:
            if stats is not None: stats['fail'] = (float(lo), float(hi))
            return False
        mid = (lo + hi) / 2; stack.append((lo, mid)); stack.append((mid, hi))
    if stats is not None: stats['ncell'] = nc
    return True
# ------------------------------------------------------------------ B&B with per-box threshold (m = k)
def gamma_last_hull(m, sig, lo, hi, Ll, Lh):
    """arb ball containing gamma_{m-1} for every feasible point of the box (hull of J(v)), intersected with [-1,1]."""
    xb = arb(Q((lo[0] + hi[0]) / 2), Q((hi[0] - lo[0]) / 2))
    gb = [arb(Q((a + b) / 2), Q((b - a) / 2)) for a, b in zip(lo[1:], hi[1:])]
    A, B, D, C, Sl = setup(m, sig, xb, gb, arb(0), arb(1), False)
    from schur_rig3 import fr_lo, fr_up
    full = (Fr(-1), Fr(1))
    if not (Sl > 0): return full
    g1 = (arb(Ll) - C) / Sl; g2 = (arb(Lh) - C) / Sl
    h = g1.union(g2)
    if not h.is_finite(): return full
    lo_ = max(Fr(-1), fr_lo(h)); hi_ = min(Fr(1), fr_up(h))
    if lo_ > hi_: return full
    return (lo_, hi_)
def prove_box_ann(m, sig, x1, x2, Ilo, Ihi, cands, Tstd, maxboxes=100000, stats=None):
    """Like schur_rig3.prove_box(sub=True, cap=True), but the threshold depends on the box: cands = [(rho_out, rho_in, T)]
    sorted by T descending; on a box R the threshold is the T of the first annulus PROVED on R (annulus_ok on the
    parameter box (x, gamma_1..gamma_{m-2}, hull J)), else Tstd.  See fc_NOTE.md for the invariant."""
    if any(a > b for a, b in zip(Ilo, Ihi)) or x1 > x2: return True
    n = m - 1
    Ll = Q(Fr(Ilo[m - 2])); Lh = Q(Fr(Ihi[m - 2]))
    Ilo = [Fr(v) for v in Ilo]; Ihi = [Fr(v) for v in Ihi]
    stack = [([Fr(x1)] + [Fr(-1)] * (m - 2), [Fr(x2)] + [Fr(1)] * (m - 2))]
    nb = 0; nann = 0
    while stack:
        lo, hi = stack.pop(); nb += 1
        if nb > maxboxes:
            if stats is not None: stats['boxes'] = nb
            return False
        r = contract(m, lo, hi, Ilo, Ihi)
        if r is None: continue
        lo, hi = r
        if capped(m, lo, hi): continue
        up_, exact, signs, smear = enclose(m, sig, lo, hi, Ll, Lh, True)
        if up_ is None: continue
        # threshold for this box
        Tq = Tstd
        if not (up_ < arb(Q(Tq))):
            xb = arb(Q((lo[0] + hi[0]) / 2), Q((hi[0] - lo[0]) / 2))
            gi = list(zip(lo[1:], hi[1:])) + [gamma_last_hull(m, sig, lo, hi, Ll, Lh)]
            for ro, ri, Tc in cands:
                if Tc <= Tq: break
                if annulus_ok(xb, gi, ro, ri): Tq = Tc; nann += 1; break
        T = arb(Q(Tq))
        if up_ < T: continue
        flo = list(lo); fhi = list(hi); done = False; frozen = [False] * n
        while exact:
            ch = False
            for i in range(n):
                if flo[i] < fhi[i]:
                    if signs[i] == 1: flo[i] = fhi[i]; ch = True; frozen[i] = True
                    elif signs[i] == -1: fhi[i] = flo[i]; ch = True; frozen[i] = True
            if not ch: break
            nb += 1
            up2, exact, signs, smear2 = enclose(m, sig, flo, fhi, Ll, Lh, True)
            if up2 is None: break
            smear = smear2
            if up2 < T: done = True; break
        if done: continue
        w = [b - a for a, b in zip(lo, hi)]
        free = [t for t in range(n) if w[t] > 0 and not frozen[t]]
        i = max(free, key=lambda t: smear[t]) if free else max(range(n), key=lambda t: w[t])
        if w[i] < Fr(1, 10**8):
            if stats is not None: stats['boxes'] = nb; stats['stuck'] = ([float(v) for v in lo], str(up_), float(Tq))
            return False
        mid = (lo[i] + hi[i]) / 2
        if mid.denominator > 10**12:
            m2 = Fr(mid).limit_denominator(10**12)
            if lo[i] < m2 < hi[i]: mid = m2
        l2 = list(lo); h2 = list(hi); h2[i] = mid; l2[i] = mid
        stack.append((lo, h2)); stack.append((l2, hi))
    if stats is not None: stats['boxes'] = nb; stats['ann'] = nann
    return True
def code_hash():
    h = hashlib.sha256()
    for f in ('fc_core.py', 'fc_region.py', 'schur_rig3.py', 'schur_rig.py', 'schur_rig2.py', 'schur_poly.py', 'pipe.py'):
        h.update(open(os.path.join(HERE, f), 'rb').read())
    return h.hexdigest()[:12]
if __name__ == "__main__":
    # tests: (1) Lemma A against numpy roots at random points; (2) Boyd's family (all gamma_j = 0): roots on |z| = e^{-x/k}
    import random
    from confine_explore import blaschke
    rng = np.random.default_rng(3); bad = 0; tested = 0
    for t in range(300):
        k = int(rng.integers(3, 6)); x = float(rng.uniform(0.25, 0.42)); g = list(rng.uniform(-0.3, 0.3, k - 1))
        rts = []
        for s in (1, -1):
            p, q = blaschke([np.exp(-x)] + g, s); rts += list(abs(np.roots(p[::-1])))
        lo_, hi_ = min(rts), max(rts)
        for ro, ri in ((hi_ * 1.002, lo_ * 0.998), (hi_ * 0.998, lo_ * 0.998), (hi_ * 1.002, lo_ * 1.002)):
            ok = annulus_ok(arb(Q(Fr(x))), [(Fr(v), Fr(v)) for v in g], Fr(ro).limit_denominator(10**9), Fr(ri).limit_denominator(10**9))
            truth = (ri <= lo_) and (hi_ < ro)
            tested += 1
            if ok and not truth: bad += 1
            if truth and not ok: print('   not decided (should be true):', k, x, ro, ri)
    print('Lemma A test: %d cases, %d wrong positives' % (tested, bad))
    for k in (3, 4, 5):
        x = 0.38; r0 = np.exp(-x / k)
        print('Boyd family k=%d: annulus [r0*0.999, r0*1.001] proved:' % k, annulus_ok(arb(Q(Fr(x))), [(Fr(0), Fr(0))] * (k - 1), Fr(r0 * 1.001).limit_denominator(10**9), Fr(r0 * 0.999).limit_denominator(10**9)),
              '| [r0*1.001, ..] (wrong side) proved:', annulus_ok(arb(Q(Fr(x))), [(Fr(0), Fr(0))] * (k - 1), Fr(r0 * 1.002).limit_denominator(10**9), Fr(r0 * 1.001).limit_denominator(10**9)))
