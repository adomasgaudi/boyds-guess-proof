r"""BOYD-N2 structured search (math venv python, run from explore/).

Claim to certify: for every n >= N1, no non-reciprocal unit alpha of degree n with exactly two inside conjugates has
n log house(alpha) < B0.  Write g = P/P* in Z[[z]] (g(0) = +-1, normalise g(0) = 1). BOYD-N2.md section 5 proves that a
violator's g satisfies:
  (B) budgets: for each radius r_i,  sum_m g_m^2 r_i^{2m} <= B_i := exp(Lambda_{N1}(r_i))   (case-dependent W);
  (Z) zeros: g has exactly two zeros beta1, beta2 in |z| < 1/R (R = house), with
        e^{-B0} < |beta1 beta2| <= 1/theta0,  |beta1| <= |beta2| < 1,
        case A: |beta2| < t;   case B: |beta2| >= t.
Depth-first search over the coefficients g_1, g_2, ...  A node (prefix G = 1 + g_1 z + ... + g_m z^m) is pruned when
  - a budget is exceeded, or
  - Lemma E fails: 1 - sum_{k<=m} |g_k| rho^k > tail bound at |z| = rho  (rho = upper bound for |beta1|), or
  - Rouche + argument principle on circles |z| = s give zero counts of g that contradict (Z).
The tail sum_{k>m} g_k z^k is bounded on |z| = s by min_i sqrt(B_i - cost_i) (s/r_i)^{m+1} / sqrt(1 - (s/r_i)^2).
If every branch dies before depth KMAX, the case is closed for all n >= N1.  Floating point with explicit error
margins (see the functions below); budgets are Arb upper bounds.
Usage: python boyd-n2-search.py N1 case(A|B) [KMAX]
"""
import sys, math, time, json
import numpy as np
from fractions import Fraction as Fr
import importlib.util

spec = importlib.util.spec_from_file_location("n2", "boyd-n2-bound.py")
n2 = importlib.util.module_from_spec(spec); spec.loader.exec_module(n2)
arb, B0, TH0 = n2.arb, n2.B0, n2.TH0

T_SPLIT = Fr(__import__("os").environ.get("TSPLIT", "23/25"))
PMIN = float((-B0).exp().lower())          # |beta1 beta2| > e^{-B0}  (M <= R^{n-2} < e^{B0})
PMAX = float((1 / TH0).upper())             # |beta1 beta2| <= 1/theta0 (Smyth)
RADII = [Fr(x) for x in ("0.6", "0.7", "0.75", "0.8", "0.84", "0.87", "0.9", "0.92", "0.94", "0.95", "0.96", "0.965", "0.97", "0.973", "0.975", "0.976", "0.977", "0.978", "0.98", "0.985")]
SGRID = np.round(np.arange(0.600, 0.9801, 0.004), 4)
MSAMP = 1024
ANG = np.exp(2j * np.pi * np.arange(MSAMP) / MSAMP)


JJ = int(__import__("os").environ.get("JJ", "2"))


def case_m(case):
    return {"A": 0, "B": 1}.get(case, None) if case in ("A", "B") else int(case)


def budgets(N1, case):
    m = case_m(case)
    rho = n2.rho_case(JJ, m, T_SPLIT)
    out = []
    for r in RADII:
        v = n2.logS_case(N1, r, JJ, m, rho, T_SPLIT)
        if v is None:
            continue
        out.append((float(r), float(v[0].exp().upper()) * (1 + 1e-12)))
    return out, float(rho)


def zero_facts(G, s_list, E):
    """certified (s, count) pairs: count = #zeros of G (hence of g) in |z| < s, where Rouche holds."""
    facts = []
    deg = len(G) - 1
    absG = np.abs(G)
    k = np.arange(deg + 1)
    for s, e in zip(s_list, E):
        if not np.isfinite(e):
            continue
        z = s * ANG
        vals = np.polyval(G[::-1], z)
        av = np.abs(vals)
        mn = av.min()
        lip = float(np.sum(k[1:] * absG[1:] * s ** (k[1:] - 1)))
        h = 2 * math.pi * s / MSAMP
        err = 8 * (deg + 2) * 2.3e-16 * float(np.sum(absG * s ** k)) + 1e-14
        lower = mn - lip * h / 2 - err
        if not (lower > e and lip * h + err < mn):
            continue
        d = np.angle(np.roll(vals, -1) / vals)
        wind = int(round(float(np.sum(d)) / (2 * math.pi)))
        facts.append((s, wind))
    return facts


def consistent(facts, case, tval):
    """is there beta_1 <= ... <= beta_J compatible with the counts, the case and the product window?"""
    J, m = JJ, case_m(case)
    L, U = [0.0] * J, [1.0] * J
    if m > 0:
        L[J - m] = max(L[J - m], tval)
    if J - m - 1 >= 0:
        U[J - m - 1] = min(U[J - m - 1], tval)
    for s, cnt in facts:
        if cnt > J:
            return False
        for i in range(J):
            if i < cnt:
                U[i] = min(U[i], s)
            else:
                L[i] = max(L[i], s)
    for i in range(1, J):
        L[i] = max(L[i], L[i - 1])
    for i in range(J - 2, -1, -1):
        U[i] = min(U[i], U[i + 1])
    if any(L[i] >= U[i] for i in range(J)):
        return False
    pl = float(np.prod(L)); pu = float(np.prod(U))
    if pl > PMAX * (1 + 1e-12) or pu <= PMIN * (1 - 1e-12):
        return False
    return True


class Search:
    def __init__(self, N1, case, kmax, rouche_from=6):
        self.case = case
        self.B, self.rho = budgets(N1, case)
        self.rs = np.array([b[0] for b in self.B])
        self.Bv = np.array([b[1] for b in self.B])
        self.kmax = kmax
        self.rouche_from = rouche_from
        self.tval = float(T_SPLIT)
        self.nodes = 0
        self.survivors = []
        self.maxdepth_seen = 0
        self.t0 = time.time()
        self.tlimit = 1e9

    def tailE(self, s, m, tau):
        best = np.inf
        for r, ta in zip(self.rs, tau):
            if r > s + 1e-9 and ta > 0:
                q = s / r
                best = min(best, math.sqrt(ta) * q ** (m + 1) / math.sqrt(1 - q * q))
        return best

    def run(self):
        G = [1]
        cost = np.ones_like(self.Bv)
        self.dfs(G, cost)
        return self

    def dfs(self, G, cost):
        self.nodes += 1
        if self.nodes % 20000 == 0:
            print(f"   .. nodes={self.nodes} depth={len(G)-1} G[:12]={G[:12]} t={time.time()-self.t0:.0f}s", flush=True)
            if time.time() - self.t0 > self.tlimit:
                raise TimeoutError
        m = len(G) - 1
        self.maxdepth_seen = max(self.maxdepth_seen, m)
        tau = self.Bv - cost
        if np.any(tau < 0):
            return
        # Lemma E prune: |G(beta)| >= 1 - sum_{1<=k<=m} |g_k| rho^k for |beta| <= rho
        rho = self.rho
        val = 1 - sum(abs(G[k]) * rho ** k for k in range(1, m + 1))
        if val > 0 and val > self.tailE(rho, m, tau) * (1 + 1e-9) + 1e-12:
            return
        if m >= self.rouche_from:
            E = [self.tailE(s, m, tau) for s in SGRID]
            facts = zero_facts(np.array(G, dtype=float), SGRID, E)
            if not consistent(facts, self.case, self.tval):
                return
        if m >= self.kmax:
            self.survivors.append(list(G))
            return
        # branch on g_{m+1}
        w = self.rs ** (2 * (m + 1))
        xmax = int(math.floor(min(math.sqrt(max(t, 0) / ww) for t, ww in zip(tau, w)) + 1e-9))
        for x in sorted(range(-xmax, xmax + 1), key=abs):
            self.dfs(G + [x], cost + x * x * w)


def main():
    N1 = int(sys.argv[1]); case = sys.argv[2]; kmax = int(sys.argv[3]) if len(sys.argv) > 3 else 40
    t0 = time.time()
    S = Search(N1, case, kmax)
    S.tlimit = float(sys.argv[4]) if len(sys.argv) > 4 else 500
    print(f"N1={N1} case={case} kmax={kmax} rho={S.rho:.6f} budgets:", [(r, round(b, 4)) for r, b in S.B], flush=True)
    try:
        S.run()
    except TimeoutError:
        print("TIME LIMIT: search incomplete")
    print(f"nodes={S.nodes} survivors={len(S.survivors)} maxdepth={S.maxdepth_seen} time={time.time() - t0:.1f}s")
    for g in S.survivors[:15]:
        nz = [(k, v) for k, v in enumerate(g) if v]
        print("  survivor:", nz)
    json.dump({"N1": N1, "case": case, "kmax": kmax, "nodes": S.nodes, "survivors": S.survivors[:2000]},
              open(f"boyd-n2-search-{N1}-{case}-{kmax}.json", "w"))


if __name__ == "__main__":
    main()
