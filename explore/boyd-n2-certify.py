r"""BOYD-N2: certified re-run of the structured search (boyd-n2-search.py) [CAP].

Same tree, same rules, but every pruning decision is re-proved:
  - budgets and branching in exact rationals (r_i, B_i rational; B_i >= exp(Lambda_{N1}(r_i)) checked in Arb);
  - Lemma E prune: 1 - sum|g_k| rho^k (exact) > Arb upper bound of the tail at |z| = rho;
  - Rouche/zero-count prune: the float search proposes zero facts (s, count); a minimal inconsistent subset is chosen
    and each fact is re-proved in Arb: on |z| = s (s rational), |G| >= |G(z_k)| - L*pi*s/M on each arc (L = sum k|g_k|
    s^{k-1}), this lower bound exceeds the Arb tail bound E(s), L*2*pi*s/M < |G(z_k)| (so each arc image avoids 0 and
    its argument increment is the principal value), and the summed increments, an Arb ball, contain exactly one
    multiple of 2*pi.  The zero-window logic is done in exact rationals.
A node whose float prune cannot be re-proved is NOT pruned: the search continues below it.
Usage: TSPLIT=19/20 python boyd-n2-certify.py N1 case KMAX
"""
import sys, os, math, time, itertools
from fractions import Fraction as Fr
import numpy as np
import flint
import importlib.util
T0 = 0.0

spec = importlib.util.spec_from_file_location("srch", "boyd-n2-search.py")
S = importlib.util.module_from_spec(spec); spec.loader.exec_module(S)
n2 = S.n2
arb, acb = flint.arb, flint.acb
PI = arb.pi()
LISTD = int(os.environ.get("LISTD", "0"))
SCHUR_EVERY = int(os.environ.get("SCHUR_EVERY", "2"))


def A(f):
    return arb(f.numerator) / f.denominator


def rat_upper(b):
    """rational F >= arb b."""
    F = Fr(float(b.upper().mid())) * (1 + Fr(1, 10 ** 12)) + Fr(1, 10 ** 30)
    assert not (A(F) < b), (F, b)
    return F


def rat_lower(b):
    F = Fr(float(b.lower().mid())) * (1 - Fr(1, 10 ** 12))
    assert not (A(F) > b)
    return F


T = Fr(os.environ.get("TSPLIT", "23/25"))
PMIN = rat_lower((-n2.B0).exp())
PMAX = rat_upper(1 / n2.TH0)


JJ = int(__import__("os").environ.get("JJ", "2"))


def case_m(case):
    return {"A": 0, "B": 1}.get(case, None) if case in ("A", "B") else int(case)


def budgets(N1, case):
    m = case_m(case)
    rho = n2.rho_case(JJ, m, T)
    out = []
    for r in S.RADII:
        v = n2.logS_case(N1, r, JJ, m, rho, T)
        if v is None:
            continue
        out.append((r, rat_upper(v[0].exp())))
    return out, rho


def tail_upper(s, m, taus, rs):
    """Arb upper bound of sup_{|z|=s} |sum_{k>m} g_k z^k| given sum_{k>m} g_k^2 r_i^{2k} <= tau_i."""
    best = None
    for r, ta in zip(rs, taus):
        if r > s and ta > 0:
            q = A(s) / A(r)
            e = (A(ta)).sqrt() * q ** (m + 1) / (1 - q * q).sqrt()
            u = e.upper()
            if best is None or u < best:
                best = u
    return best


def cert_fact(G, s, E, want):
    """prove: |G| > E on |z| = s and #zeros(G, |z|<s) == want."""
    if E is None:
        return False
    sA = A(s)
    L = sum(arb(k * abs(g)) * sA ** (k - 1) for k, g in enumerate(G) if k >= 1 and g)
    poly = flint.acb_poly([acb(g) for g in G])
    for M in (512, 2048, 8192):
        h = 2 * PI * sA / M
        vals, ok = [], True
        for k in range(M):
            z = sA * acb(0, 2 * PI * k / M).exp()
            v = poly(z)
            lo = v.abs_lower()
            if not (lo - L * h / 2 > E) or not (L * h < lo):
                ok = False
                break
            vals.append(v)
        if not ok:
            continue
        tot = arb(0)
        for k in range(M):
            tot += (vals[(k + 1) % M] / vals[k]).arg()
        w = tot / (2 * PI)
        if (w - want).abs_upper() < arb("0.25"):
            return True
        return False
    return False


def cert_small_disc(G, z0, d, E):
    """prove: |G| > E on |z - z0| = d (E = tail bound valid there) and G has exactly one zero in |z - z0| < d."""
    if E is None:
        return False
    c0 = acb(arb(repr(float(z0.real))), arb(repr(float(z0.imag))))
    dA = arb(repr(float(d)))
    rmax = abs(c0).upper() + dA
    L = sum(arb(k * abs(g)) * rmax ** (k - 1) for k, g in enumerate(G) if k >= 1 and g)
    poly = flint.acb_poly([acb(g) for g in G])
    for M in (256, 1024, 4096):
        h = 2 * PI * dA / M
        vals, ok = [], True
        for k in range(M):
            v = poly(c0 + dA * acb(0, 2 * PI * k / M).exp())
            lo = v.abs_lower()
            if not (lo - L * h / 2 > E) or not (L * h < lo):
                ok = False
                break
            vals.append(v)
        if not ok:
            continue
        tot = arb(0)
        for k in range(M):
            tot += (vals[(k + 1) % M] / vals[k]).arg()
        return bool((tot / (2 * PI) - 1).abs_upper() < arb("0.25"))
    return False


def inv_int_series(G, K):
    h = [0] * (K + 1); h[0] = 1                      # G[0] = 1
    for m in range(1, K + 1):
        h[m] = -sum(G[i] * h[m - i] for i in range(1, min(m, len(G) - 1) + 1))
    return h


def toeplitz_violation(G, balls, m):
    """certify ||T_K(f/g)|| > 1 for every choice of the inside zeros in the given complex balls (f = their Blaschke
    product with f(0) > 0); g's prefix G (integers) fixes f/g mod z^{K+1}."""
    J = len(balls)
    KMAXT = min(m, 96)
    # f = eps * prod_b b_beta(z),  b_beta(z) = (z - beta)/(1 - conj(beta) z) = -beta + (1-|beta|^2) sum_k conj(beta)^{k-1} beta^0 ...
    # For a conjugation-closed set the product has real coefficients; we use b_beta(z) = (z-beta)/(1-beta z) for real-
    # coefficient pairing (the denominators prod(1 - beta z) and prod(1 - conj(beta) z) agree as polynomials).
    # mean-value bound instead of ball wrapping: centre series exactly (point arithmetic) + derivative error terms
    series, errs = None, None
    for bb in balls:
        c = acb(bb.real.mid(), bb.imag.mid())
        dl = (bb.real.rad() ** 2 + bb.imag.rad() ** 2).sqrt() * (1 + arb("1e-12"))
        rho = abs(c).upper() + dl
        if not (rho < 1):
            return False
        sb = [-c] + [(1 - c * c) * c ** (k - 1) for k in range(1, KMAXT + 1)]
        eb = [dl] + [dl * ((k - 1) * rho ** (k - 2) + (k + 1) * rho ** k) if k >= 2 else dl * 2 * rho for k in range(1, KMAXT + 1)]
        if series is None:
            series, errs = sb, eb
        else:
            ns, ne = [], []
            for k in range(KMAXT + 1):
                ns.append(sum((series[i] * sb[k - i] for i in range(k + 1)), acb(0)))
                ne.append(sum((errs[i] * (abs(sb[k - i]) + eb[k - i]) + abs(series[i]) * eb[k - i] for i in range(k + 1)), arb(0)))
            series, errs = ns, ne
    series = [acb(series[k].real + arb(0, float(errs[k].upper().mid()) * (1 + 1e-9) + 1e-300), 0) for k in range(KMAXT + 1)]
    # second enclosure: plain ball arithmetic on the product form; keep the narrower of the two (both are valid)
    s2 = None
    for bb in balls:
        sb = [-bb] + [(1 - bb * bb) * bb ** (k - 1) for k in range(1, KMAXT + 1)]
        s2 = sb if s2 is None else [sum((s2[i] * sb[k - i] for i in range(k + 1)), acb(0)) for k in range(KMAXT + 1)]
    series = [series[k] if series[k].real.rad() <= s2[k].real.rad() else acb(s2[k].real, 0) for k in range(KMAXT + 1)]
    c0 = series[0].real
    if not (c0 > 0 or c0 < 0):
        return False
    eps = 1 if c0 > 0 else -1
    for K in (8, 12, 16, 24, 32, 48, 64, 80, 96):
        if K > m:
            break
        f = [series[k].real for k in range(K + 1)]
        f = [eps * v for v in f]
        # Schur => ||T_K(f) u|| <= ||T_K(G) u|| for all u  (T_K(g_S) T_K(g) = T_K(f), ||T_K(g_S)|| <= 1)
        h = inv_int_series(G, K)
        fm = np.array([float(x.mid()) for x in f])
        y = np.convolve(fm, np.array(h, dtype=float))[:K + 1]
        Tm = np.zeros((K + 1, K + 1)); TG = np.zeros((K + 1, K + 1))
        for i in range(K + 1):
            for jj in range(i + 1):
                Tm[i, jj] = y[i - jj]
                TG[i, jj] = G[i - jj] if i - jj < len(G) else 0
        try:
            u_, sv, vt = np.linalg.svd(Tm)
        except np.linalg.LinAlgError:
            continue
        if not np.isfinite(sv[0]) or sv[0] < 1.0005:
            continue
        # certificate 1: ||T_K(y) v|| > ||v||, y = f * (1/G) (1/G has integer coefficients)
        va = [arb(repr(float(x))) for x in vt[0]]
        ya = [sum((f[i] * h[k - i] for i in range(k + 1) if h[k - i]), arb(0)) for k in range(K + 1)]
        nv = sum((x * x for x in va), arb(0))
        w2 = arb(0)
        for i in range(K + 1):
            wi = sum((ya[i - jj] * va[jj] for jj in range(i + 1)), arb(0))
            w2 += wi * wi
        if w2 > nv:
            return True
        # certificate 2: ||T_K(f) u|| > ||T_K(G) u||
        uvec = np.linalg.solve(TG, vt[0])
        uvec = uvec / np.max(np.abs(uvec))
        ua = [arb(repr(float(x))) for x in uvec]
        lhs = arb(0); rhs = arb(0)
        for i in range(K + 1):
            fi = sum((f[i - jj] * ua[jj] for jj in range(i + 1)), arb(0))
            gi = sum((arb(G[i - jj]) * ua[jj] for jj in range(i + 1) if i - jj < len(G) and G[i - jj]), arb(0))
            lhs += fi * fi; rhs += gi * gi
        if lhs > rhs:
            return True
    return False


def refine_pair(G, z0, z1, balls, m, hmin=2e-6, budget=int(os.environ.get("QT_BUDGET", "4000"))):
    """J = 2: adaptive quadtree over the localisation discs.  Conjugate pair: parameter beta1 = x + iy, beta2 = conj;
    real pair: parameters (beta1, beta2).  Every leaf box must be certified by toeplitz_violation."""
    d0 = float(balls[0].real.rad()); d1 = float(balls[1].real.rad())
    conj = abs(z0.imag) > 1e-9 and abs(z0 - np.conj(z1)) < 1e-9
    real = abs(z0.imag) < 1e-9 and abs(z1.imag) < 1e-9
    if not (conj or real):
        return False
    if conj:
        stack = [(float(z0.real), float(z0.imag), d0, d0)]
    else:
        stack = [(float(z0.real), float(z1.real), d0, d1)]
    used = 0
    while stack:
        cx, cy, hx, hy = stack.pop()
        used += 1
        if used > budget:
            return False
        if conj:
            b1 = acb(arb(repr(cx), repr(hx * (1 + 1e-9))), arb(repr(cy), repr(hy * (1 + 1e-9))))
            b2 = acb(arb(repr(cx), repr(hx * (1 + 1e-9))), arb(repr(-cy), repr(hy * (1 + 1e-9))))
        else:
            b1 = acb(arb(repr(cx), repr(hx * (1 + 1e-9))))
            b2 = acb(arb(repr(cy), repr(hy * (1 + 1e-9))))
        if toeplitz_violation(G, [b1, b2], m):
            continue
        if max(hx, hy) < hmin:
            return False
        for sx in (-0.5, 0.5):
            for sy in (-0.5, 0.5):
                stack.append((cx + sx * hx, cy + sy * hy, hx / 2, hy / 2))
    return True


def localise(G, z0, others, m, taus, rs):
    """smallest certified d such that exactly one zero of g lies in |z - z0| < d (or None)."""
    d0 = min(0.25 * min(others), 0.03) if others else 0.03
    best = None
    for fac in (1, 0.3, 0.1, 0.03, 0.01, 0.003):
        d = d0 * fac
        if abs(z0) + d >= 0.99 or d < 1e-7:
            continue
        E = tail_upper_float_s(abs(z0) + d, m, taus, rs)
        if E is not None and cert_small_disc(G, z0, d, E):
            best = d
        else:
            break
    return best


def schur_prune(G, m, taus, rs, J, case=None):
    """Local gap lemma (BOYD-N2 section 8). Any numerical failure -> no prune (conservative)."""
    try:
        return _schur_prune(G, m, taus, rs, J, case)
    except (ValueError, ZeroDivisionError, np.linalg.LinAlgError, OverflowError):
        return False


def _schur_prune(G, m, taus, rs, J, case=None):
    if m < 8:
        return False
    Gf = np.array(G, dtype=float)
    rts = sorted(np.roots(Gf[::-1]), key=abs)
    if len(rts) < 1:
        return False
    # (a) all J inside zeros localised in small discs around the J smallest roots of G
    if len(rts) >= J and abs(rts[J - 1]) < 0.985:
        balls = []
        for i in range(J):
            z0 = rts[i]
            d = localise(G, z0, [abs(z0 - w) for k, w in enumerate(rts) if k != i], m, taus, rs)
            if d is None:
                balls = None
                break
            balls.append(acb(arb(repr(float(z0.real)), repr(float(d))), arb(repr(float(z0.imag)), repr(float(d)))))
        if balls and toeplitz_violation(G, balls, m):
            return True
        if balls and J == 2:
            if refine_pair(G, rts[0], rts[1], balls, m):
                return True
    # (b) j = 2: beta1 real, localised; beta2 then real (conjugation), scanned over its admissible range
    if J == 2 and abs(rts[0].imag) < 1e-9 and abs(rts[0]) < 0.985:
        z0 = complex(rts[0].real, 0.0)
        d = localise(G, z0, [abs(z0 - w) for w in rts[1:]], m, taus, rs)
        if d is None:
            return False
        b1 = acb(arb(repr(float(z0.real)), repr(float(d))))
        a1lo, a1hi = abs(z0.real) - d, abs(z0.real) + d
        # the other inside zero is real (conjugation) with modulus in (PMIN/a1hi, PMAX/a1lo] and < 1
        lo = float(PMIN) / a1hi * (1 - 1e-12)
        hi = min(float(PMAX) / a1lo * (1 + 1e-12), 1.0)
        tf = float(T)
        if case == "A":            # both < t
            if a1lo >= tf:
                return True
            hi = min(hi, tf)
        elif case == "B":          # exactly one >= t
            if a1hi < tf:
                lo = max(lo, tf)
            elif a1lo >= tf:
                hi = min(hi, tf)
            else:
                return False
        if lo >= hi:
            return True   # no admissible beta2 at all (product window / case) -- also a valid prune
        nbox = max(1, int(math.ceil((hi - lo) / 0.002)))
        for sgn in (1, -1):
            for k in range(nbox):
                l = lo + (hi - lo) * k / nbox
                u = lo + (hi - lo) * (k + 1) / nbox
                b2 = acb(arb(repr(sgn * (l + u) / 2), repr((u - l) / 2 + 1e-15)))
                if not toeplitz_violation(G, [b1, b2], m):
                    return False
        return True
    return False


def tail_upper_float_s(s, m, taus, rs):
    return tail_upper(Fr(repr(float(s))) if not isinstance(s, Fr) else s, m, taus, rs)


def consistent_exact(facts, case):
    """exact version of consistent(): J zeros beta_1 <= ... <= beta_J in |z| < 1/R, case m = #{|beta| >= t}."""
    J, m = JJ, case_m(case)
    L, U = [Fr(0)] * J, [Fr(1)] * J
    if m > 0:
        L[J - m] = max(L[J - m], T)
    if J - m - 1 >= 0:
        U[J - m - 1] = min(U[J - m - 1], T)
    for s, c in facts:
        if c > J:
            return False
        for i in range(J):
            if i < c:
                U[i] = min(U[i], s)
            else:
                L[i] = max(L[i], s)
    for i in range(1, J):
        L[i] = max(L[i], L[i - 1])
    for i in range(J - 2, -1, -1):
        U[i] = min(U[i], U[i + 1])
    if any(L[i] >= U[i] for i in range(J)):
        return False
    pl, pu = Fr(1), Fr(1)
    for i in range(J):
        pl *= L[i]; pu *= U[i]
    if pl > PMAX or pu <= PMIN:
        return False
    return True


class Cert:
    def __init__(self, N1, case, kmax):
        self.case, self.kmax = case, kmax
        self.B, self.rho = budgets(N1, case)
        self.rs = [b[0] for b in self.B]
        self.Bv = [b[1] for b in self.B]
        self.fs = S.Search.__new__(S.Search)          # float helper for proposing facts
        self.fs.rs = np.array([float(r) for r in self.rs]); self.fs.Bv = np.array([float(b) for b in self.Bv])
        self.nodes = self.cert_rouche = self.cert_lemE = self.cert_budget = self.unproved = 0
        self.cert_schur = self.cert_ell = 0
        self.use_schur = os.environ.get("SCHUR", "1") == "1"
        self.survivors = []

    def dfs(self, G, cost):
        self.nodes += 1
        if self.nodes % 500 == 0:
            print(f"   .. nodes={self.nodes} depth={len(G)-1} prefix={[(k, v) for k, v in enumerate(G[:16]) if v]} t={time.time()-T0:.0f}s", flush=True)
        m = len(G) - 1
        taus = [b - c for b, c in zip(self.Bv, cost)]
        if any(t < 0 for t in taus):
            self.cert_budget += 1
            return
        if self.use_schur and m >= JJ and all(G[k] == 0 for k in range(1, JJ + 1)):
            self.cert_ell += 1                        # lemma: ell <= j  (section 8)
            return
        rho = self.rho
        val = 1 - sum(abs(G[k]) * rho ** k for k in range(1, m + 1))
        if val > 0:
            e = tail_upper(rho, m, taus, self.rs)
            if e is not None and A(val) > e:
                self.cert_lemE += 1
                return
        if m >= 6:
            ftaus = np.array([float(t) for t in taus])
            E = [self.fs.tailE(s, m, ftaus) for s in S.SGRID]
            facts = S.zero_facts(np.array(G, dtype=float), S.SGRID, E)
            facts = [(Fr(str(s)), c) for s, c in facts]
            if facts and not consistent_exact(facts, self.case):
                sub = self.minimal(facts)
                if sub is not None and all(cert_fact(G, s, tail_upper(s, m, taus, self.rs), c) for s, c in sub):
                    self.cert_rouche += 1
                    return
                self.unproved += 1
        if self.use_schur and m >= 8 and m % SCHUR_EVERY == 0 and schur_prune(G, m, taus, self.rs, JJ, self.case):
            self.cert_schur += 1
            return
        if m >= self.kmax or (LISTD and m >= LISTD):
            self.survivors.append(list(G))
            return
        w = [r ** (2 * (m + 1)) for r in self.rs]
        xmax = min(int(math.isqrt(int(t / ww)) if t >= 0 else -1) for t, ww in zip(taus, w))
        while all((xmax + 1) ** 2 * ww <= t for t, ww in zip(taus, w)):
            xmax += 1
        for x in sorted(range(-xmax, xmax + 1), key=abs):
            if all(x * x * ww <= t for t, ww in zip(taus, w)):
                self.dfs(G + [x], [c + x * x * ww for c, ww in zip(cost, w)])

    def minimal(self, facts):
        for k in (1, 2, 3):
            for sub in itertools.combinations(facts, k):
                if not consistent_exact(list(sub), self.case):
                    return list(sub)
        return facts


def main():
    N1, case, kmax = int(sys.argv[1]), sys.argv[2], int(sys.argv[3])
    global T0
    t0 = T0 = time.time()
    C = Cert(N1, case, kmax)
    print(f"N1={N1} case={case} t={T} kmax={kmax} rho={float(C.rho):.6f} PMIN={float(PMIN):.9f} PMAX={float(PMAX):.9f}")
    pre = [int(x) for x in os.environ.get("PREFIX", "").split(",") if x != ""]
    G0 = [1] + pre
    cost0 = [sum(Fr(g * g) * r ** (2 * k) for k, g in enumerate(G0)) for r in C.rs]
    print("start prefix:", G0, flush=True)
    C.dfs(G0, cost0)
    print(f"nodes={C.nodes} pruned: budget={C.cert_budget} lemmaE={C.cert_lemE} rouche={C.cert_rouche} ell<=j={C.cert_ell} schur={C.cert_schur}; "
          f"float-prunes not re-proved={C.unproved}; survivors={len(C.survivors)}; time={time.time() - t0:.1f}s")
    for g in C.survivors[:10]:
        print("  survivor:", [(k, v) for k, v in enumerate(g) if v])
    if LISTD:
        with open(f"boyd-n2-chunks-{N1}-{case}.txt", "w") as fh:
            for g in C.survivors:
                fh.write(",".join(str(x) for x in g[1:]) + chr(10))
        print(f"listed {len(C.survivors)} chunk prefixes of depth {LISTD}")
        return
    print("CLOSED (certified)" if not C.survivors else "NOT CLOSED")


if __name__ == "__main__":
    main()
