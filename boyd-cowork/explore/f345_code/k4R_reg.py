# K4R: rigorous REG check of Theorem R (FABLE-B section 2 / 6.1(b)), k = m = 4, one degree d at a time.  AI-written, unrefereed.
#
# STATEMENT PROVED (for fixed d, s = 1/d, and both sigma = gamma_4 = +-1):
#   for every (x, g) in [x_lo, L0 (1 - 4/d)] x [-1, 1]^3 that lies in R (defined with the certified bounds beta), REG holds:
#     -n + beta_n^- < I_n < n - beta_n^+   (n = 5, 6, 7),     I_8 > -12 + beta_8^-.
#   R: -beta_n^+ <= I_n <= beta_n^- (n = 1, 2, 3) and (I_4 >= 4 - beta_4^+ or I_4 <= -4 + beta_4^-).
#   beta_n^{+-} on a box with x in [x1, x2]: min over Arb-proved certificates (n, sig = +-1, d0 <= d) of the max of the
#   certificate bound lam x + L0 max(0, a (1 - 4 s) + s (4 w0 + w1 x)) at x = x1, x2 (convex in x: max at an end point), and the
#   trivial bound 2 n x2 sinh(n L0 s)/(n L0 s); these bound sig O_n for every admissible P of degree d with log M = x.
#   x_lo = 2473/10000 < asinh(1/4) (checked in Arb): by Lemma S0, |a_4| = 1 forces x >= asinh(1/4).
#
# I_n(x, g, sigma) = sum over the 4 zeros a_i of p of (a_i^n - a_i^-n), p from the inverse Schur recursion with parameters
#   (e^-x, g1, g2, g3, sigma): p has leading coefficient sigma and constant term e^-x; Newton's identities on p and on its
#   reversal (divided by e^-x, i.e. multiplied by e^x) give the power sums; only +, -, * on balls (no division by a ball).
#
# LOOP INVARIANT (README of unified/, section 1; engine.prove is used unchanged): every point of the start box that lies in R
# is in a box on the stack or in a closed box.  A box is CLOSED only if
#   (a) Arb proves it disjoint from R: lo(I_n) > beta_n^- or hi(I_n) < -beta_n^+ for some n <= 3, or
#       hi(I_4) < 4 - beta_4^+ and lo(I_4) > -4 + beta_4^-  (every I-enclosure contains the true value at every point of the box); or
#   (b) Arb proves REG at every point of the box (a superset of its points in R).
# Before the tests the box is CONTRACTED (as unified/spec_schur.contract): I_n = C_n(g_<n; x) + Sl_n g_n with
#   Sl_n = 2 n sinh x prod_{j<n} (1 - g_j^2) >= 0 (C_n: schur_poly.CENTRE, same convention as I_vec, checked numerically), so
#   -beta_n^+ <= I_n <= beta_n^- forces g_n in [(-beta_n^+ - C_n)/Sl_n, (beta_n^- - C_n)/Sl_n] when Sl_n > 0 on the box
#   (interval division, outward rounding); the returned sub-box contains every point of the box that lies in R, or None
#   if there is none.  So the invariant is kept.
# Otherwise it is bisected (union = the box).  No pruning, no faces, no monotonicity.  Enclosures: the ball value and the
# mean-value form (unified/engine Jet), intersected; both contain the true range.
import os, sys, json, time, hashlib
from fractions import Fraction as Fr
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, '..', 'unified')); sys.path.insert(0, os.path.join(HERE, '..', 'f_code'))
from engine import arb, Q, ball, Jet, jets, prove, ipow
from spec_schur import poly, fr_out
from flp import L0, fromjson
XLO = Fr(2473, 10000)
NMAX = 8
def I_vec(v, sigma):
    """v = [x, g1, g2, g3] (Jet or arb); returns [I_1..I_8]"""
    x, g1, g2, g3 = v
    S, K = x.sinh(), x.cosh(); em, ep = K - S, K + S          # e^-x, e^x
    p = [arb(sigma)]; q = [arb(1)]
    for g in (g3, g2, g1, em):                                  # confine_explore.blaschke: p <- g q + z p, q <- q + g z p
        zp = [arb(0)] + p; qq = q + [arb(0)] * (len(zp) - len(q))
        p = [g * a + b for a, b in zip(qq, zp)]; q = [a + g * b for a, b in zip(qq, zp)]
    # monic p/sigma: z^4 + c3 z^3 + ... + c0, c_j = sigma p_j ; elementary symmetric e_k = (-1)^k c_{4-k}
    e = [None] + [(-1) ** k * sigma * p[4 - k] for k in range(1, 5)]
    # reversal / p_0: roots 1/a_i, monic coefficients c'_j = p_{4-j} e^x ; e'_k = (-1)^k c'_{4-k} = (-1)^k p_k e^x
    f = [None] + [(-1) ** k * p[k] * ep for k in range(1, 5)]
    def power_sums(e):
        P = [None]
        for n in range(1, NMAX + 1):
            t = 0
            for i in range(1, min(n - 1, 4) + 1): t = t + (-1) ** (i - 1) * e[i] * P[n - i]
            if n <= 4: t = t + (-1) ** (n - 1) * n * e[n]
            P.append(t)
        return P
    A, B = power_sums(e), power_sums(f)
    return [A[n] - B[n] for n in range(1, NMAX + 1)]
def enclose(lo, hi, sigma):
    """list of arb balls containing I_n over the box (ball value intersected with mean-value form)"""
    J = I_vec(jets(lo, hi), sigma)
    M = I_vec([arb(Q((a + b) / 2)) for a, b in zip(lo, hi)], sigma)
    out = []
    for j, m in zip(J, M):
        for g, a, b in zip(j.d, lo, hi):
            if b > a: m = m + g * arb(0, Q((b - a) / 2))
        l = max(j.v.lower(), m.lower()) if m.is_finite() else j.v.lower()
        u = min(j.v.upper(), m.upper()) if m.is_finite() else j.v.upper()
        out.append((arb(l), arb(u)))                            # (lower ball, upper ball): true values lie in [lower, upper]
    return out
def shc_up(y): return 1 + y**2 / 6 + y**4 / 120 + 2 * y**6 / 5040
def cert_bound(c, s, x): return c['lam'] * x + L0 * max(Fr(0), c['a'] * (1 - 4 * s) + s * (4 * c['w0'] + c['w1'] * x))
class Betas:
    def __init__(self, certs, d): self.certs, self.d, self.s, self.cache = certs, d, Fr(1, d), {}
    def __call__(self, x1, x2):
        key = (x1, x2)
        if key not in self.cache:
            B = {}
            for n in range(1, NMAX + 1):
                for sg in (1, -1):
                    v = [2 * n * shc_up(n * L0 * self.s) * x2] + [max(cert_bound(c, self.s, x1), cert_bound(c, self.s, x2))
                         for c in self.certs if c['n'] == n and c['sig'] == sg and c['d0'] <= self.d]
                    B[(n, sg)] = arb(Q(min(v)))
            self.cache[key] = B
        return self.cache[key]
def reg_check(certs, d, sigma, maxboxes=10**7, stats=None):
    beta = Betas(certs, d); xtop = L0 * (1 - Fr(4, d))
    st = stats if stats is not None else {}
    st.setdefault('discarded', 0); st.setdefault('accepted', 0)
    def enc(lo, hi):
        B = beta(lo[0], hi[0]); I = enclose(lo, hi, sigma)
        for n in (1, 2, 3):
            l, u = I[n - 1]
            if l > B[(n, -1)] or u < -B[(n, 1)]: st['discarded'] += 1; return True
        l, u = I[3]
        if u < 4 - B[(4, 1)] and l > -4 + B[(4, -1)]: st['discarded'] += 1; return True
        for n in (5, 6, 7):
            l, u = I[n - 1]
            if not (u < n - B[(n, 1)] and l > -n + B[(n, -1)]): return False
        if not (I[7][0] > -12 + B[(8, -1)]): return False
        st['accepted'] += 1; return True
    def contract(lo, hi):
        lo, hi = list(lo), list(hi); B = beta(lo[0], hi[0]); x = ball(lo[0], hi[0]); S, K = x.sinh(), x.cosh(); gb = []; pr = arb(1)
        for n in (1, 2, 3):
            C = poly(n, gb, S, K) if n > 1 else arb(0); Sl = 2 * n * S * pr
            if Sl > 0:
                hi[n] = min(hi[n], fr_out((B[(n, -1)] - C) / Sl, 1)); lo[n] = max(lo[n], fr_out((-B[(n, 1)] - C) / Sl, -1))
                if lo[n] > hi[n]: st['discarded'] += 1; return None
            g = ball(lo[n], hi[n]); gb.append(g); om = 1 - ipow(g, 2)
            pr = pr * (om if om >= 0 else arb(0).union(arb(om.upper())))
        return lo, hi
    weight = lambda lo, hi: [10 * (hi[0] - lo[0])] + [b - a for a, b in zip(lo[1:], hi[1:])]
    return prove(enc, [XLO, Fr(-1), Fr(-1), Fr(-1)], [xtop, Fr(1), Fr(1), Fr(1)], contract=contract, weight=weight, minw=Fr(1, 2**20), maxboxes=maxboxes, stats=st)
def code_hash():
    return hashlib.sha256(b''.join(open(os.path.join(HERE, f), 'rb').read() for f in ('k4R_reg.py', 'schur_poly.py'))
                          + open(os.path.join(HERE, '..', 'unified', 'spec_schur.py'), 'rb').read()
                          + open(os.path.join(HERE, '..', 'unified', 'engine.py'), 'rb').read()).hexdigest()
def xlo_ok():   # x_lo < asinh(1/4)  <=>  sinh(x_lo) < 1/4
    return bool(arb(Q(XLO)).sinh() < arb(Q(Fr(1, 4))))
def load(files, use_all):
    raw = [c for f in files for c in json.load(open(f))]
    return raw, [fromjson(c) for c in raw if c.get('proved') or use_all]
if __name__ == "__main__":
    # usage: python k4R_reg.py d certs1.json [certs2.json ...] [all]
    a = sys.argv; d = int(a[1]); use_all = 'all' in a[2:]; files = [f for f in a[2:] if f != 'all']
    raw, certs = load(files, use_all); assert xlo_ok()
    t = time.time(); res = {}; st = {}
    for sigma in (1, -1):
        s1 = {}; res[sigma] = reg_check(certs, d, sigma, stats=s1); st[sigma] = s1
        print('d %d sigma %+d: %s %s' % (d, sigma, 'REG PROVED' if res[sigma] else 'NOT proved', s1), flush=True)
    ok = res[1] and res[-1]
    msg = ('%s | k 4 degree %d row m=4 Theorem R REG, certs %d of %d (%s) [k4R_reg, code %s, x in [%s, L0(1-4/d)], boxes %d/%d, closed by region %d/%d, by REG %d/%d] : %s  %.0fs'
           % (' + '.join(os.path.basename(f) for f in files), d, len(certs), len(raw), 'ALL, incl. unproved' if use_all else 'Arb-proved only',
              code_hash()[:12], XLO, st[1]['boxes'], st[-1]['boxes'], st[1]['discarded'], st[-1]['discarded'], st[1]['accepted'], st[-1]['accepted'],
              'REG OK' if ok else 'REG NOT proved (stuck %s)' % (st[1].get('stuck') or st[-1].get('stuck')), time.time() - t))
    print(msg, flush=True)
    open(os.path.join(HERE, 'K4R.log'), 'a').write(time.strftime('%Y-%m-%d %H:%M ') + msg + '\n')
