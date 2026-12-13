# k4OPUC rigorous coupled bound for the condition m = k = 4 (AI-written, unrefereed).  See K4-OPUC.md section 7.
#
# Certificate (single degree d, sign sig):  rationals c_q >= 0 (cyclotomic keys), w_F >= 0 (integer keys F, coefficient
# lists), beta_1..beta_3, radii R1 >= e^{L0/d}, 1 >= rho_out > rho_in > 0, and upper bounds
#   Bn >= sup W on |z| = 1,  M1 >= sup (H + W) on |z| = R1,  So >= sup W on |z| = rho_out,  Si >= sup W on |z| = rho_in,
# where W = sum c_q log|Phi_q| + sum w_F log|F|,  H = sig h_4 + sum_{n<4} beta_n h_n,  h_n(z) = Re(z^n - conj(z)^-n).
# LEMMA C (coupled, single degree) [P, K4-OPUC.md s.7]: for P monic irreducible non-reciprocal, degree d, k = 4 inside
# roots, log G < L0, x = log M, Res(P, F) != 0 for every key, and all inside roots in rho_in <= |z| <= rho_out:
#   sig O_4 + sum beta_n O_n <= Cert(x) := M1 x/tau + Bn (N - x/tau) + 4 C + D x,   tau = log R1, N = d - 4,
#   u_o = -log rho_out, u_i = -log rho_in, D = (Si - So)/(u_i - u_o), C = So - D u_o.
# If moreover S_1 = S_2 = S_3 = 0 (first index m = 4), then O_n = -I_n(g) and
#   sig S_4 <= sig I_4(x, g, s) + sum beta_n I_n(x, g) + Cert(x),
# with g = (gamma_1, gamma_2, gamma_3) the common Schur parameters and s = gamma_4(c_in) in {+1, -1}.
import os, sys, json, time, hashlib
from fractions import Fraction as Fr
from math import gcd
from flint import arb, fmpq, fmpz_poly, acb, ctx
ctx.prec = 80
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE); sys.path.insert(0, os.path.join(HERE, '..', 'f_code'))
from schur_rig2 import poly_eval, _FULL
ctx.prec = 80          # schur_rig sets 64 on import
L0 = Fr(4218070, 10**7)
def Q(x): x = Fr(x); return fmpq(x.numerator, x.denominator)
def A(x): return arb(Q(x))
def up(v, den=10**6): return Fr(int(v * den) + 1, den) if v >= 0 else -Fr(int(-v * den), den)
def dn(v, den=10**6): return -up(-v, den)
HASH_FILES = ('k4OPUC_rig.py', 'k4OPUC_reg.py', 'k4OPUC_keycheck.py', 'schur_rig.py', 'schur_rig2.py', 'schur_rig3.py',
              'schur_poly.py', 'pipe.py', os.path.join('..', 'f_code', 'flp.py'), os.path.join('..', 'f_code', 'fverify.py'),
              'k4KEYS_pool.json', 'k4KEYS_enum_d41_s-1d.json')
def code_hash():
    """sha256 over every file the proof depends on (code, imported proof modules, key files) [referee F1]."""
    h = hashlib.sha256()
    for f in HASH_FILES:
        h.update(f.encode()); h.update(open(os.path.join(HERE, f), 'rb').read())
    return h.hexdigest()[:16]
# ------------------------------------------------------------------ the inside Blaschke product
def I_vals(S, K, g, s, zero, one):
    """I_1..I_4 of the degree-4 Blaschke product with parameters e^-x, g1, g2, g3, s (s = +-1); S = sinh x, K = cosh x.
    I_n = C_n(g_1..g_{n-1}) + 2 n S prod_{j<n}(1 - g_j^2) g_n  (g_4 = s).  Generic arithmetic (float or arb)."""
    out = []; prod = one
    for n in range(1, 5):
        gn = g[n - 1] if n < 4 else s
        Cn = poly_eval(_FULL[n], list(g[:n - 1]), S, K, zero) if n > 1 else zero
        out.append(Cn + 2 * n * S * prod * gn)
        if n < 4: prod = prod * (1 - g[n - 1] * g[n - 1])
    return out
def blaschke_p(g0, g, s, zero):
    """numerator p (ascending coefficients) of the Blaschke product: zeros of p = zeros of c_in."""
    p = [zero + s]; q = [zero + 1]
    for gg in reversed([g0] + list(g)):
        zp = [zero] + p; qq = q + [zero] * (len(zp) - len(q))
        p, q = [gg * a + b for a, b in zip(qq, zp)], [a + gg * b for a, b in zip(qq, zp)]
    return p
def schur_cohn_inside(c):
    """True only if it is PROVED that all zeros of sum c_j z^j (arb coefficients, degree len(c)-1) lie in |z| < 1."""
    c = list(c)
    while len(c) > 1:
        c0, cn = c[0], c[-1]
        if not (abs(c0) < abs(cn)): return False
        n = len(c) - 1
        c = [cn * c[j + 1] - c0 * c[n - 1 - j] for j in range(n)]
    return True
def _chain_mv(cbox, cpt, rad):
    """Schur-Cohn chain with mean value enclosures.  cbox: Jet coefficients over the box (value + gradient enclosures),
    cpt: arb coefficients at the centre, rad: radii.  PROVED True iff every step has c_n^2 - c_0^2 > 0 on the whole box
    (equivalently |c_0| < |c_n|), which is the Schur-Cohn criterion for all zeros in |z| < 1."""
    cb = list(cbox); cp = list(cpt)
    while len(cb) > 1:
        qb = cb[-1] * cb[-1] - cb[0] * cb[0]; qp = cp[-1] * cp[-1] - cp[0] * cp[0]
        lo = qp
        for dd, r in zip(qb.d, rad): lo = lo - abs(dd) * r
        if not (lo > 0 or qb.v > 0): return False
        n = len(cb) - 1
        cb = [cb[-1] * cb[j + 1] - cb[0] * cb[n - 1 - j] for j in range(n)]
        cp = [cp[-1] * cp[j + 1] - cp[0] * cp[n - 1 - j] for j in range(n)]
    return True
def lemmaA(x1, x2, glo, ghi, s, rho_out, rho_in):
    """PROVED: for all x in [x1,x2], g in box: the 4 zeros of c_in lie in rho_in < |z| < rho_out."""
    X = arb(Q((x1 + x2) / 2), Q((x2 - x1) / 2))
    if rho_out >= 1 and A(rho_in) < (-A(x2)).exp():
        return True        # always: every inside root has |a| >= prod |a_i| = e^-x >= e^-x2 > rho_in, and |a| < 1
    from schur_rig import Jet
    G = [arb(Q((l + h) / 2), Q((h - l) / 2)) for l, h in zip(glo, ghi)]
    pb = blaschke_p((-Jet.var(X, 0, 4)).exp(), [Jet.var(G[i], i + 1, 4) for i in range(3)], s, Jet.const(0, 4))
    pp = blaschke_p((-A((x1 + x2) / 2)).exp(), [A((l + h) / 2) for l, h in zip(glo, ghi)], s, arb(0))
    rad = [A((x2 - x1) / 2)] + [A((h - l) / 2) for l, h in zip(glo, ghi)]
    if rho_out < 1:
        ro = A(rho_out)
        if not _chain_mv([pb[j] * ro ** j for j in range(5)], [pp[j] * ro ** j for j in range(5)], rad): return False
    ri = A(rho_in)
    return _chain_mv([pb[4 - j] * ri ** (4 - j) for j in range(5)], [pp[4 - j] * ri ** (4 - j) for j in range(5)], rad)
# ------------------------------------------------------------------ certificates: sups on circles in Arb
def key_roots(cert):
    """list of (weight, |root| arb, arg/pi arb or exact Fraction, log|lead| arb)"""
    rts = []; extra = 0
    for q, cq in cert['c'].items():
        q = int(q); w = A(cq)
        for j in range(1, q + 1):
            if gcd(j, q) == 1: rts.append((w, arb(1), Fr(2 * j, q)))
    for co, wF in cert['ext']:
        w = A(wF); f = fmpz_poly([int(v) for v in co])
        extra = extra + w * arb(abs(int(co[-1]))).log()
        for r, mlt in f.complex_roots():
            for _ in range(mlt): rts.append((w, abs(r), r.arg() / arb.pi()))
    return rts, extra
def Wup(rts, extra, r, u):
    """upper bound of W(r e^{i pi u}) over the arb ball u"""
    rr = r; out = extra
    for w, m, al in rts:
        v = rr * rr + m * m - 2 * rr * m * (u - (Q(al) if isinstance(al, Fr) else al)).cos_pi()
        vu = arb(v.upper())
        if not vu.is_finite(): return arb('inf')          # NaN/inf: NOT proved [referee F2]
        if not (vu > 0): vu = arb(2) ** (-200)            # finite upper end <= 0 forces v = 0: log -> -inf, any value is an upper bound
        out += w * vu.log() / 2
    return arb(out.upper())
def Hup(cert, r, u):
    """upper bound of H(r e^{i pi u}) = sum_n b_n (r^n - r^-n) cos(n pi u), b_4 = sig, b_n = beta_n"""
    b = [A(v) for v in cert['beta']] + [arb(cert['sig'])]
    out = arb(0)
    for n in range(1, 5):
        out += b[n - 1] * (r ** n - r ** (-n)) * (n * u).cos_pi()
    return out
def check_cert(cert, d=None, sig=None):
    """Lemma C input hypotheses [referee F3]: weights >= 0, 0 < rho_in < rho_out <= 1, R1 > 1, sig and d as expected."""
    assert all(Fr(v) >= 0 for v in cert['c'].values()), 'negative cyclotomic weight'
    assert all(Fr(w) >= 0 for _, w in cert['ext']), 'negative key weight'
    assert all(int(co[-1]) != 0 for co, _ in cert['ext']), 'key with zero leading coefficient'
    assert 0 < Fr(cert['rho_in']) < Fr(cert['rho_out']) <= 1, 'bad annulus'
    assert Fr(cert['R1']) > 1, 'bad R1'
    assert cert['sig'] in (1, -1) and (sig is None or cert['sig'] == sig), 'certificate sign mismatch'
    assert d is None or cert['d'] == d, 'certificate degree mismatch'
    return True
def verify_circles(cert, minw=Fr(1, 2**24), init=512, stats=None):
    """PROVE the four sup conditions of the certificate for all theta in [0, pi] (everything is even in theta)."""
    check_cert(cert)
    rts, extra = key_roots(cert)
    R1 = A(cert['R1']); ro = A(cert['rho_out']); ri = A(cert['rho_in'])
    T = {'Bn': A(cert['Bn']), 'M1': A(cert['M1']), 'So': A(cert['So']), 'Si': A(cert['Si'])}
    if not (R1.log() > A(L0) / cert['d']): return False
    def ok(lo, hi):
        u = arb(Q((lo + hi) / 2), Q((hi - lo) / 2))
        if not (Wup(rts, extra, arb(1), u) < T['Bn']): return False
        if not (Wup(rts, extra, R1, u) + Hup(cert, R1, u) < T['M1']): return False
        if cert['rho_out'] < 1 and not (Wup(rts, extra, ro, u) < T['So']): return False
        if not (Wup(rts, extra, ri, u) < T['Si']): return False
        return True
    stack = [(Fr(i, init), Fr(i + 1, init)) for i in range(init)]; n = 0
    while stack:
        lo, hi = stack.pop(); n += 1
        if ok(lo, hi): continue
        if hi - lo < minw:
            if stats is not None: stats['fail'] = (float(lo), float(hi))
            return False
        mid = (lo + hi) / 2; stack += [(lo, mid), (mid, hi)]
    if stats is not None: stats['ncell'] = n; stats['nroots'] = len(rts)
    return cert['rho_out'] < 1 or cert['So'] >= cert['Bn']
def cert_affine(cert):
    """Cert(x) = a0 + a1 x (arb)."""
    tau = A(cert['R1']).log(); N = cert['d'] - 4
    uo = -A(cert['rho_out']).log() if cert['rho_out'] < 1 else arb(0); ui = -A(cert['rho_in']).log()
    So = A(cert['So']) if cert['rho_out'] < 1 else A(cert['Bn'])
    D = (A(cert['Si']) - So) / (ui - uo); C = So - D * uo
    return A(cert['Bn']) * N + 4 * C, (A(cert['M1']) - A(cert['Bn'])) / tau + D
def cert_line(cert, X1, X2):
    """upper bound (arb) of Cert(x) over x in [X1, X2] (affine in x: max at an end point)."""
    tau = A(cert['R1']).log(); N = cert['d'] - 4
    uo = -A(cert['rho_out']).log() if cert['rho_out'] < 1 else arb(0); ui = -A(cert['rho_in']).log()
    So = A(cert['So']) if cert['rho_out'] < 1 else A(cert['Bn'])
    D = (A(cert['Si']) - So) / (ui - uo); C = So - D * uo
    def f(x): x = A(x); return A(cert['M1']) * x / tau + A(cert['Bn']) * (N - x / tau) + 4 * C + D * x
    return max(f(X1).upper(), f(X2).upper())
# ------------------------------------------------------------------ the inside term over a box (Arb)
def inside_sup(cert, s, x1, x2, glo, ghi, thresh, depth=0, maxdepth=16):
    """PROVE sup over x in [x1,x2], g in box of  sig I_4 + sum beta_n I_n + Cert(x)  < thresh
    (Cert(x) = a0 + a1 x is included jointly: its x-slope nearly cancels that of sig I_4).  Bisection, interval and
    mean value forms."""
    sig = cert['sig']; b = [A(v) for v in cert['beta']]
    if 'aff' not in cert: cert['aff'] = cert_affine(cert)
    a0, a1 = cert['aff']
    X = arb(Q((x1 + x2) / 2), Q((x2 - x1) / 2)); S = X.sinh(); K = X.cosh()
    G = [arb(Q((l + h) / 2), Q((h - l) / 2)) for l, h in zip(glo, ghi)]
    I = I_vals(S, K, G, s, arb(0), arb(1))
    v = sig * I[3] + b[0] * I[0] + b[1] * I[1] + b[2] * I[2] + a0 + a1 * X
    if v < thresh: return True
    # mean value form: f(box) <= f(centre) + sum_i |df/dv_i (box)| r_i   (gradient by forward-mode AD over balls)
    from schur_rig import Jet
    def F(X, G, zero, one):
        S = X.sinh(); K = X.cosh(); I = I_vals(S, K, G, s, zero, one)
        return I[3] * sig + I[0] * b[0] + I[1] * b[1] + I[2] * b[2] + X * a1 + a0
    xc = arb(Q((x1 + x2) / 2)); gc = [arb(Q((l + h) / 2)) for l, h in zip(glo, ghi)]
    fc = F(xc, gc, arb(0), arb(1))
    J = F(Jet.var(X, 0, 4), [Jet.var(G[i], i + 1, 4) for i in range(3)], Jet.const(0, 4), Jet.const(1, 4))
    rad = [Q((x2 - x1) / 2)] + [Q((h - l) / 2) for l, h in zip(glo, ghi)]
    mv = fc
    for dd, r in zip(J.d, rad): mv = mv + abs(dd) * arb(r)
    if mv < thresh: return True
    if depth >= maxdepth: return False
    w = [h - l for l, h in zip(glo, ghi)] + [x2 - x1]
    j = max(range(4), key=lambda i: w[i] * (1 if i < 3 else 8))
    if j == 3:
        xm = (x1 + x2) / 2
        return inside_sup(cert, s, x1, xm, glo, ghi, thresh, depth + 1, maxdepth) and inside_sup(cert, s, xm, x2, glo, ghi, thresh, depth + 1, maxdepth)
    m = (glo[j] + ghi[j]) / 2; a = list(ghi); a[j] = m; bb = list(glo); bb[j] = m
    return inside_sup(cert, s, x1, x2, glo, a, thresh, depth + 1, maxdepth) and inside_sup(cert, s, x1, x2, bb, ghi, thresh, depth + 1, maxdepth)
