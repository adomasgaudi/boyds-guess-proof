# BOYD-N2: Boyd's bound for two (and three) inside conjugates — N(2) = 1 400, N(3) = 5 750; 41 ≤ n ≤ 1 399 still open

> 2026-12-10, late morning, Vilnius time. Continuation of `BOYD-F-EFFECTIVE.md` (same session), at the coordinating session's request. Task: lower N(2) with a stronger integrality lemma and a better cross-term bound; build a structured search over the start of g = P/P\* that covers all degrees at once; then j = 3.
> **Scripts** (math venv, run from `explore/`):
> - Analytic bound: `boyd-n2-bound.py` (case split, certified; `python boyd-n2-bound.py 2 23/25`).
> - Structured search: `boyd-n2-search.py` (floating-point search; `TSPLIT=19/20 JJ=2 python boyd-n2-search.py N1 A|B KMAX TLIMIT`) and `boyd-n2-certify.py` (the certified re-run; `TSPLIT=19/20 JJ=2 python boyd-n2-certify.py N1 A 80`).
> - Checks: `boyd-n2-check.py`, `boyd-n2-search-check.py`, `boyd-n2-schur-check.py`. Floors: `boyd-n2-floor.py`.
> - §7 (Schur–Toeplitz prune) is part of `boyd-n2-certify.py`. Resumable chunk driver: `TSPLIT=19/20 JJ=2 python boyd-n2-run-chunks.py N1 A|B PER_CHUNK_S TOTAL_S` (state in `boyd-n2-chunks-N1-CASE-jJ.json`, log in `.log`). Superseded runs are in `boyd-n2-runs-old/`.
> - Logs: `boyd-n2-bound-j2.log`, `boyd-n2-certify-2389.log`, `boyd-n2-certify-j3-5750.log`, `boyd-n2-certify-j3-6000.log`, `boyd-n2-check.log`, `boyd-n2-floor.log`.
> **Labels:** **[Proved]** · **[CAP]** computer-assisted proof: exact rationals + Arb balls · **[Computed]** floating point · **[Cited]** · **[Heuristic]** · **[Opinion]** · **[Corrected]**. Notation as in BOYD-F-EFFECTIVE (g = P/P\*, T_k = Σ_out α^{−k}, X = Σ|T_k|²/k, W = X/n, Λ_n(r), Lemma E, L(r, ρ)).
> **Referee status (`BOYD-REFEREE.md`):** Theorem F, the Smyth-class and the reduction results are "correct". "Boyd for n ≤ 40" was **restored after a repair of the n = 37–39 runs, with a floating-point-pruning caveat**. BOYD-F-EFFECTIVE and this file have **not** been refereed.

## Final state (work paused, 2026-12-10)

- **Proved + CAP:** Boyd's bound n·log house(α) ≥ B₀ holds for non-reciprocal α with exactly 2 inside conjugates when **n ≥ 1 400**, and with exactly 3 when **n ≥ 5 750**. Certificates: `boyd-n2-chunks-1000-A-j2.log`, `boyd-n2-certify-1400B.log`, `boyd-n2-certify-j3-5750.log`. Every prune is re-proved in Arb.
- **Computed** (BOYD-VERIFY, with the referee's floating-point caveat): every degree n ≤ 40.
- **Open:** j = 2 for 41 ≤ n ≤ 1 399; j = 3 for 41 ≤ n ≤ 5 749; j ≥ 4 below BOYD-F-EFFECTIVE's N(j).
- **Binding obstruction:** Boyd's cubic (the j = 1 extremal) with a second inside root tending to the unit circle (case B, §7.5).
- **Not refereed:** BOYD-F-EFFECTIVE, this file.
- **No computations running.** The chunk state files can resume a run (`boyd-n2-run-chunks.py`).

## Verdict

1. **j = 2 is not closed, but the gap is down to 41 ≤ n ≤ 1 399.** Boyd's bound for non-reciprocal α with exactly two inside conjugates holds for n ≤ 40 ([Computed], with the referee's caveat) and for **n ≥ 1 400** ([Proved + CAP], §5 and §8). Tonight's sequence: 9 353 → 3 162 → 2 389 → **1 400**.
2. **j = 3: n ≥ 5 750** ([Proved + CAP], §5; unchanged by §7). j ≥ 4: BOYD-F-EFFECTIVE's values stand.
3. **New in §7, a local gap lemma (Schur–Toeplitz) [Proved].** Write F = g = P(0)·P/P\*, and let f be the Blaschke product of the inside roots, so that g_S = f/F is a Schur function (BOYD-S-SMYTH F2). Then for every K and every vector u, ‖T_K(f)u‖ ≤ ‖T_K(G)u‖, where T_K is the lower-triangular Toeplitz section and G is g's prefix. Consequences:
   - (i) **ℓ ≤ j**: the first non-zero coefficient of F − 1 has index ≤ j. For j = 2, g₁ = g₂ = 0 is impossible.
   - (ii) A certified violation of the inequality, for every position of the inside roots allowed by Rouché localisation, prunes the node.
   This kills the "Boyd-core" prefixes (1 − z⁴ − z⁶, 1 − z² − z¹⁰, 1 + z² + z⁹, …) that blocked §5. Case A (both inside roots < 0.95) now closes at N1 = 1 000.
4. **What blocks going lower now [Computed + Heuristic, §7.4]:** case B (one inside root ≥ 0.95). The surviving prefixes there are 1 − z − z⁵ = (1 − z² − z³)(1 − z + z²) and 1 − z² − z³: **Boyd's cubic (the j = 1 extremal) plus a second inside root tending to the unit circle.** In that limit f tends to a degree-1 Blaschke product, the Schur inequality holds (no violation), and only the budgets exclude it: from n ≈ 1 300–1 400.
5. **Search mechanics, unchanged from §5:** radius budgets, Lemma E, Rouché zero counts with the product window (e^{−B₀}, 1/θ₀]. The runs are chunked and resumable (`boyd-n2-run-chunks.py`). Every prune is re-proved in Arb, and a prune that cannot be re-proved is not used.
6. **[Corrected]** The earlier "floor 693 from Q = 1 − z² − z⁴" was wrong (§3): Q violates the product window.

## 1. What changed in the proof [Proved]

Everything in BOYD-F-EFFECTIVE §2–§3 stands. Three changes:

**(a) Case split on the inside moduli.** Fix t with t^j·θ₀ > 1 (so not all j inside roots can have modulus ≥ t). Let m ∈ {0, …, j−1} be the number of inside roots with |β| ≥ t. The other j − m roots have product ≤ 1/(θ₀·t^m), because ∏|β| = 1/M ≤ 1/θ₀ (Smyth [Cited]) and the m big ones have modulus ≥ t. So **min|β| ≤ ρ_m := min(θ₀^{−1/j}, (θ₀t^m)^{−1/(j−m)})**. For j = 2, t = 0.92: ρ₀ = 0.86884 and ρ₁ = 0.82052.

**(b) Cross terms in the resultant identity (Step A).** Every inside root with |β| < t (so tR < 1) gets the self-improving bound |Σ_out log|1 − αᵢβ̄|| ≤ ℓ(ρ)√X + κ(ρ), with ℓ(ρ) = √(−log(1−ρ²)) and κ(ρ) = n·log[(1−ρe^{−c/n})/(1−ρe^{c/n})]. Use ρ = ρ_m for the smallest root and ρ = t for the others. Only the m big roots keep the crude log(1+R). So
  X ≤ a + 2L√X, with L = ℓ(ρ_m) + (j−m−1)ℓ(t) and a = 2nc + 2κ(ρ_m) + 2(j−m−1)κ(t) + 2nm·log(1+R),
  hence **nW := (L + √(L² + a))²**. In case m = 0 this gives W ≈ 2c + O(n^{−1/2}): W = 0.941 at n = 3 162, against 2.27 before. The earlier all-crude bound is also valid, and the smaller of the two is used.

**(c) Damped Poisson comparison (replaces the Minkowski step).** For |z| = r and ρᵢ = |αᵢ| ≤ e^{c/n}, P(z, φ) ≤ (1+ε)²·P(z/ρᵢ, φ) with ε = r(1 − e^{−c/n})/(1−r).
*Proof.* (1−r²)/(1−r²/ρᵢ²) ≤ 1, and |e^{iφ} − z/ρᵢ| ≤ |e^{iφ} − z| + r(1 − 1/ρᵢ) ≤ |e^{iφ} − z|·(1+ε), since |e^{iφ} − z| ≥ 1 − r. ∎
Then Σᵢ P(z/ρᵢ, φᵢ) = k + 2Re Σ_k z^k T_k exactly, so the moments are the damped T_k themselves and the |A_k − T_k| ≤ kc correction disappears. Lebedev–Milin then gives
  **log Σ g_m² r^{2m} ≤ 2c(1+ε)² + 2n·E₁(c/n, r) + 4c²(1+ε)⁴·μ(r)·W/n.**
The old Minkowski bound remains valid; the script uses the minimum. Both are non-increasing in n and non-decreasing in c.

Lemma E is unchanged but is applied with ρ_m. Each case m gives its own N_m(r); **N(j) = max_m N_m**, each N_m minimised over a 160-point r-grid and certified at the chosen r. L(r, ρ_m) is computed in exact rationals, and exp(Λ) as an Arb upper bound.

## 2. Results [CAP]

| j | t | case m | ρ_m | r | L(r, ρ_m) (extremal x) | N_m | W at N_m |
|---|---|---|---|---|---|---|---|
| 2 | 0.92 | 0 | 0.868837 | 0.979 | 2.510411 (1 + z + z¹⁴) | **3 162** | 0.941 |
| 2 | 0.92 | 1 | 0.820519 | 0.9663 | 2.511554 (1 + z + z⁸) | 2 752 | 2.294 |
| 3 | 0.985 | 0 | 0.910526 | 0.9875 | 2.508313 (1 + z + z²⁵) | **8 769** | 0.978 |
| 3 | 0.985 | 1 | 0.875427 | 0.9801 | 2.507753 (1 + z + z¹⁵) | 7 957 | 2.351 |
| 3 | 0.985 | 2 | 0.778044 | 0.9586 | 2.572821 (1 + z + z⁶ + z³⁵) | 2 170 | 3.699 |

Other thresholds tried: j = 2, t ∈ {0.90, 0.93, 0.94, 0.95, 0.96, 0.97} give 3 169–3 921. j = 3, t ∈ {0.95, 0.96, 0.97, 0.98, 0.99} give 8 854–11 848.

**Theorem F₂.** Every non-reciprocal α of degree n ≥ 3 162 with exactly two conjugates inside the unit circle satisfies n·log house(α) ≥ B₀. The same holds with three inside conjugates for n ≥ 8 769. [Proved + CAP]

**Checks [Computed, `boyd-n2-check.log`, 0 failures].** The damped-Poisson inequality holds on 20 000 random points (max ratio 0.999997). The case-split bound dominates the true Σ g_m² r^{2m} on the irreducible non-reciprocal factors of z^n + 1 − z² − z⁴ (j = 2) and z^n + 1 − z³ − z⁶ (j = 3), n ≈ 40–160, r = 0.9, 0.95, 0.979. These examples all fall in case m = 0. Case m ≥ 1 uses the same lemmas with other parameters but is not exercised by an example.

## 3. [Corrected] The "floor 693" claim

The first version of this section said that Q = 1 − z² − z⁴ meets every constraint at radius r < 1, giving a floor of 693 for this method. **That was wrong.** A violator has M = ∏_out|α| ≤ R^{n−2} < e^{B₀}, so its inside roots satisfy |β₁β₂| = 1/M > e^{−B₀} = 0.65587. Q's zeros ±0.786 have product 0.618, so Q is excluded. That is exactly what the zero-count search uses (§5). The numbers in `boyd-n2-floor.log` are right for Q, but Q is not a valid obstruction. The true obstruction is in §6.

## 4. Why a plain prefix search would not work, and what makes this one work [Proved where stated]

- P = g·P\* gives p_m = Σ_{i≤m} g_{m−i}·p_{n−i}. So a prefix of g never determines P, and one cannot "lift" prefixes to polynomials of each degree. **The search therefore never constructs P.** It shows that no integer series g at all has (i) budgets ≤ exp(Λ_{N1}(r_i)) for all listed r_i and (ii) the zero structure of a violator. Both are proved for every violator of degree n ≥ N1, because Λ_n is non-increasing in n. That covers all such degrees at once.
- Without (ii), the budgets alone allow huge trees at moderate N1, since coefficients at index ~50 may be as large as ±10. Without the product window, limit families like 1 − z² − z⁴ survive. With both, the trees die by depth 20–51.

## 5. The structured search [Proved + CAP]

**Facts about a violator** (non-reciprocal unit, degree n ≥ N1, j inside conjugates, c < B₀; normalise g(0) = 1):
- (B) Σ_m g_m² r_i^{2m} ≤ exp(Λ_{N1}(r_i)) for each radius r_i < e^{−B₀/N1}. This is §1–§2, with the case-dependent W and Λ non-increasing in n.
- (Z1) g has exactly j zeros in |z| < 1/R, namely the inside roots β (BOYD-S-J2 §3: g = B/(εh), and h's zeros lie at |ζ| ≥ 1/R).
- (Z2) e^{−B₀} < ∏|β| = 1/M ≤ 1/θ₀: M ≤ R^{n−j} < e^{B₀} on one side, Smyth [Cited] on the other.
- (Z3) Case m: exactly m inside roots have modulus ≥ t, and min|β| ≤ ρ_m (§1(a)).

**Pruning rules, each a proved implication.**
- Branching keeps only values with Σ ≤ budget at every r_i.
- *Lemma E:* if 1 − Σ_{k≤m}|g_k|ρ_m^k exceeds the Cauchy–Schwarz tail bound at |z| = ρ_m, then g has no zero in |z| ≤ ρ_m.
- *Rouché:* write τ_i = budget_i − cost_i. Then |Σ_{k>m} g_k z^k| ≤ E(s) := min_i √τ_i·(s/r_i)^{m+1}/√(1 − (s/r_i)²) on |z| = s. If |G| > E(s) on |z| = s, then g and the prefix polynomial G have the same number of zeros in |z| < s, and that number is the winding number of G.
- *Zero window:* the counts give interval constraints L_i ≤ |β_i| < U_i on the sorted moduli. The node is pruned if any interval is empty, or ∏L_i > 1/θ₀, or ∏U_i ≤ e^{−B₀}.

**Certification (`boyd-n2-certify.py`).** The tree is re-run in exact rationals: radii, budgets rounded up from Arb, costs, and the window logic. Each Rouché fact used for a prune is re-proved in Arb (§ docstring): on M = 512–8 192 arcs, |G(z_k)| − L·πs/M > E(s) and L·2πs/M < |G(z_k)|, and the summed argument increments are an Arb ball within 1/4 of the claimed winding number. A minimal inconsistent subset of ≤ 3 facts is certified per node. Any prune that cannot be re-proved is dropped, and the search continues below that node. Result: **0 unproved prunes, 0 survivors** in every run below.

| j | t | case | N1 | nodes | prunes (Lemma E / Rouché) | max depth | result |
|---|---|---|---|---|---|---|---|
| 2 | 0.95 | A (β₂ < t) | **2 389** | 579 | 127 / 42 | 28 | closed [CAP] |
| 2 | 0.95 | B (β₂ ≥ t) | 2 389 | 56 | 21 / 2 | — | closed [CAP] |
| 3 | 0.985 | m = 0 | **5 750** | 2 371 | 413 / 92 | 51 | closed [CAP] |
| 3 | 0.985 | m = 1 | 5 750 | 716 | 147 / 56 | 30 | closed [CAP] |
| 3 | 0.985 | m = 2 | 5 750 | 30 | 7 / 0 | 7 | closed [CAP] |

Float runs below these values (KMAX = 80) leave survivors. j = 2, case A: N1 = 2 387 leaves 2. j = 3, m = 0: N1 = 5 700 leaves 2. Thresholds were found by bisection [Computed].

**Theorem F₂′ [Proved + CAP].** If α is a non-reciprocal algebraic integer of degree n with exactly two conjugates inside the unit circle, and n ≥ 2 389, then n·log house(α) ≥ B₀. The same holds with three inside conjugates for n ≥ 5 750.

**Checks [Computed].** `boyd-n2-search-check.py`: the ten complex Pisot numbers of Garth's table give genuine units α with j = 2 and M in the window (θ₀ ≤ M ≤ 1.401). With their true tail energies, the zero rules of the search never exclude them (0 false exclusions; 51–61 Rouché facts each where the tail is small enough). The j = 2 certificate is unchanged after generalising the code to j zeros.

## 6. The obstruction: Boyd cores [Computed + Heuristic] — resolved in case A by §7

The survivors just below the thresholds are, up to z ↦ −z and z ↦ iz, prefixes 1 − z⁴ − z⁶ (j = 2) and 1 − z² − z¹⁰ = (1 − z⁴ − z⁶)(1 − z² + z⁴), plus similar ones (1 − z − z¹⁹, 1 − z³ − z¹⁵) for j = 3. The cores carry the zeros of Boyd's cubic at z²: ±θ₀^{−1/2} = ±0.8688, product exactly 1/θ₀. All their other zeros lie on |z| ≥ 1 (the factor 1 − z² + z⁴ is cyclotomic).
- These cores satisfy (Z1)–(Z3) as limits, at the closed end of the window. So no zero-count argument excludes them, at any depth.
- The budgets exclude 1 − z⁴ − z⁶ from n ≥ 1 920 and 1 − z² − z¹⁰ from n ≥ 2 365 (best radius ≈ 0.973–0.976; `boyd-n2-floor.py`, second part, case-A budgets with t = 0.92). That is what sets N(2) ≈ 2 389.
- **To go lower:** (a) a **gap theorem**: no non-reciprocal α with exactly two inside conjugates has θ₀ < M(α) < θ₀ + δ. Then the window's top becomes 1/(θ₀ + δ), the Boyd cores become excludable by zero counting, and the next obstruction decides. (BOYD-S-SMYTH's class data list the next non-reciprocal measures found: 1.3803, 1.4013 — none in (θ₀, 1.38) [Computed, restricted]. Whether a gap is known in the literature: [Not reached].) (b) Sharper budgets via low-frequency energy bounds: the error term 4c²μ(r)W/n of §1(c) is still the main analytic bottleneck.

## 7. A local gap lemma at the Boyd cores (Schur–Toeplitz) [Proved + CAP]

**7.1 Lemma S (Schur–Toeplitz) [Proved].** Let α be a non-reciprocal unit and F = P(0)P/P\* = g (g(0) = 1). Write F = f/g_S, where f = λ·∏_{inside} b_β (degree j) and g_S = λ·∏_{outside} b_{1/ᾱ}, with the same unimodular λ for both (BOYD-S-SMYTH F2, refereed correct). Any unimodular normalisation works, since only the quotient is fixed. g_S is a Schur function, so the compression of multiplication by g_S to polynomials of degree ≤ K has norm ≤ 1: ‖T_K(g_S)‖ ≤ 1. Since T_K is multiplicative on power series, T_K(g_S)·T_K(g) = T_K(f). Hence for every u ∈ ℝ^{K+1}:
  **‖T_K(f)u‖ ≤ ‖T_K(G)u‖**, where G = g mod z^{K+1}.
Equivalently ‖T_K(f·(1/G))‖ ≤ 1, and 1/G has integer coefficients. Only g's prefix and the inside roots enter.

**7.2 Corollary (ℓ ≤ j) [Proved].** If F = 1 + O(z^{j+1}), then g_S ≡ f mod z^{j+1}. The Schur parameters γ₀, …, γ_j depend only on the first j + 1 coefficients. f, a degree-j Blaschke product, has |γ_j| = 1 (Schur's algorithm). So g_S has |γ_j| = 1 too, which forces g_S = f by the maximum principle, and F ≡ 1: P reciprocal, a contradiction. For j = 2: (g₁, g₂) ≠ (0, 0). (Check: Boyd's x^{3m} + x^{2m} − 1 has ℓ = j = m.)

**7.3 Use in the search [CAP].** At a node with prefix G (depth m ≥ 8, every second level):
- (a) Localise the j inside roots. Around each of the j smallest roots of G, a small-disc Rouché certificate (Arb) shows that g has exactly one zero in |z − z₀| < d. The tail bound is valid there because |z| ≤ |z₀| + d < r_i, and the disc is shrunk as far as the certificate allows. These j zeros are then all of g's zeros in |z| < 1/R. A disc symmetric about ℝ holds a real zero; the mirror disc of a non-real one holds its conjugate.
- (b) j = 2 with only one localised (real) zero: the other zero is then real. Its modulus lies in (e^{−B₀}/|β₁|, (1/θ₀)/|β₁|] ∩ [0, 1), restricted by the case (A: < t; B: ≥ t). That range is scanned in boxes of width 0.002 and both signs.
- For each box of root positions, Lemma S is certified violated: a float SVD proposes v, or u = T(G)^{−1}v, and Arb proves ‖T_K(f/G)v‖² > ‖v‖² or ‖T_K(f)u‖² > ‖T_K(G)u‖² for K ∈ {8, 12, …, 96}, K ≤ m. The coefficients of f are enclosed twice: once with a mean-value (derivative) bound around the box centre, once with plain ball arithmetic on ∏(−β + (1−β²)Σβ^{k−1}z^k). The narrower enclosure is used. Boxes that fail are split by a quadtree (conjugate pair: β₁ ∈ box, β₂ = β̄₁; real pair: product of intervals).
- Any failure (numerical, budget of boxes) means no prune.
**Checks [Computed, `boyd-n2-schur-check.log`].**
- At the true inside roots of genuine units with j = 2 (Garth's ten, and factors of z^n + 1 − z² − z⁴ and z^n + 1 − z⁶ − z⁸), the Toeplitz test never fires: 48 cases, 0 fires.
- The full prune never fires on a genuine unit whose root product lies in the window: 120 triples, 0 false prunes. It does fire on units outside the window, which is correct for violators.

**7.4 Results with the final code [CAP]** (TSPLIT t = 0.95; logs `boyd-n2-chunks-1000-A-j2.log`, `boyd-n2-certify-1400B.log`):

| case | N1 | how | result |
|---|---|---|---|
| A (β₂ < 0.95) | **1 000** | 78 chunks (driver, splits on timeout) | **closed**, 0 unproved prunes |
| B (β₂ ≥ 0.95) | **1 400** | single run, 161 nodes | **closed** |
| B | 1 300 | chunks | 12/14 closed. The remaining chain is 1 − z − z⁵ + far tails (see verdict item 4) |

Since a violator of degree n ≥ 1 400 is also one of degree ≥ 1 000, **N(2) ≤ 1 400** [Proved + CAP].
Earlier intermediate runs (2 000, 1 750, 1 200 with older code versions) are superseded and are not used for the claim. One of them reported "1 200 B closed", which I could not reproduce with the final code, so I make no claim below 1 400.

**7.5 What would push further.**
- *Case B:* the obstruction is the j = 1 extremal (Boyd's cubic) with a second inside root at the circle. A stability version of BOYD-REDUCTION Theorem 2 (j ≤ 1), something like "if one inside root is within ε of the circle then c ≥ B₀ + κ(ε)", would remove it. Alternatively, a Toeplitz test that exploits that the near-circle root must be a zero of g. That is visible only with tail control near |z| → 1, which the budgets lack.
- *Case A* below 1 000 is running into tree size (resumable).
- *j = 3:* Lemma S path (a) needs all three roots localised. The j = 3 survivors are j = 2-type cores with a third root near the circle, the same obstruction one level up.

## 8. What remains, precisely

- **j = 2:** non-reciprocal units of degree 41 ≤ n ≤ 1 399 with exactly two inside conjugates and n·log house < B₀. **Open.**
- **j = 3:** 41 ≤ n ≤ 5 749. **j = 4, …:** BOYD-F-EFFECTIVE values (108 371 for j = 4; the search here would lower it too, not run).
- **Most promising next steps [Opinion]:** (0) a stability lemma for the j = 1 extremal (case B, §7.5); this is now the binding obstruction. (1) A measure-gap lemma above θ₀ for j = 2 (§6(a)); §7 already handles the Boyd cores in case A. (2) A low-frequency energy bound: the error term 4c²μ(r)W/n is the analytic bottleneck. Reaching n = 41 needs both, and probably more. At n = 41 the budgets are already ≈ 7 at r = 0.9, and the tree would have to be killed by zero structure alone.
