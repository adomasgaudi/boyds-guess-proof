# BOYD-SUMMARY: everything on Boyd's guess so far, in one place

> 2026-12-10, early afternoon, Vilnius time. Written after the user paused the Boyd proof work ("we need to organise what we have so far").
> **Sources:** all 11 `explore/BOYD-*.md` files, `RESULTS.md`, `ACHIEVEMENTS.md`, `board/METRICS.md`, and the hand-over notes of the Boyd sessions. `BOYD-N2.md` was read last (version of 11:23) and re-read before finishing. No source file was edited.
> **Where files disagree, the newer file wins.** Each such case is listed in §6.3.
> **Nobody has checked any of this except AI sessions. No human mathematician has read any of it.** Nothing about Boyd is in Lean.

**Top line.** Boyd's guess is **not proved**. The best constant proved for all α is still (log 2)/2 = 0.3466. That number comes from He Qijun's unrefereed preprint, whose argument we checked in Lean. A computer check shows the guess holds for every degree n ≤ 40. Proofs cover many classes of α. What is left falls into two open regions:
- **R1:** non-reciprocal α with 2 ≤ j < n/3 conjugates inside the unit circle;
- **R2:** reciprocal α with 0.374 < κ < ½.

## 1. The question

**In plain words.** Take an algebraic integer α that is not 0 and not a root of unity. Its *house* is the largest absolute value among its conjugates. Kronecker's theorem says the house is > 1. Schinzel and Zassenhaus asked how close to 1 it can be in degree n. Dimitrov proved (2019) that it is at least 1 + c/n for some fixed c > 0. **Boyd's guess names the best c.** It is the value that x³ + x² − 1 attains.

**Exact statement (the form we work with, called (B)):**

  **n·log house(α) ≥ (3/2)·log θ₀ = 0.4217994…  for every non-cyclotomic algebraic integer α of degree n,**

Here θ₀ = 1.3247179572 is the real root of x³ − x − 1 (the smallest Pisot number). Equivalently, house(α)ⁿ ≥ θ₀^{3/2} = 1.524703.
- **Equality:** the roots of x^{3k} + x^{2k} − 1 and their x ↦ −x images. The computer search finds no other equality cases for n ≤ 40.
- **Notation used below:** B₀ = 0.4218 · M = Mahler measure · k / j / u = number of conjugates outside / inside / on the unit circle · κ = k/n · "reciprocal" = α and 1/α are conjugate · θ₀^{3/2} = "the Boyd radius".
- **Provenance** [BOYD-LITERATURE §1]. Boyd 1985 (Math. Comp. 45) conjectured three things: extremal α are non-reciprocal; x^{3k} ± x^{2k} − 1 are extremal when 3 ∣ n; extremal α have about 2n/3 conjugates outside the circle. Smyth's survey §7.2 says this would make (3/2)·log θ₀ the best constant. **Boyd's paper itself was not read** (AMS bot wall). So (B) is the natural reading of his conjectures, and no one has confirmed it is his wording.
- **Smyth 1971 already showed that c cannot be larger**, using the same family.

## 2. The map of all α

### 2.1 Table

**Legend:**
- **P-ref** = proved on paper, AI-refereed (no error found)
- **P** = proved on paper, not refereed
- **P+CAP** = paper proof plus a computer-assisted certificate (exact rationals / Arb balls), not refereed
- **Cond(X)** = proved assuming X
- **Comp** = exhaustive computer search (floating-point pruning with margins, exact factorisation, certified roots)
- **Lit** = proved in the literature (cited)
- **Open**

| Region of α | Status | Who / where |
|---|---|---|
| **Any α, degree n ≤ 40** | **Comp** (literature: n ≤ 28) | BOYD-VERIFY §3; gap at n = 37–39 found and re-run by the referee (BOYD-REFEREE) |
| Any α, degree n ≤ 6 | P-ref (non-reciprocal) + Lit (reciprocal, Stankov's minima) | BOYD-REDUCTION Cor. 2.1–2.2 |
| **Non-units** (\|N(α)\| ≥ 2), any α | P-ref (trivial: n·log house ≥ log 2) | BOYD-REDUCTION Lemma 2 |
| **Non-reciprocal α** (never have a conjugate on the circle) | | |
| · k ≤ 2n/3 (j ≥ n/3), all n | P-ref, given Smyth 1971 [cited] | BOYD-REDUCTION Thm A |
| · j = 1, all n | P-ref, given the Dufresnoy–Pisot list (cited via Wikipedia) | BOYD-REDUCTION Thm 2 |
| · j = 2, n ≤ 40 | Comp | BOYD-VERIFY |
| · j = 2, **41 ≤ n ≤ 2 388** | **Open** | BOYD-N2 §7 |
| · j = 2, n ≥ 2 389 | P+CAP | BOYD-N2 Thm F₂′ |
| · j = 3, 41 ≤ n ≤ 5 749 | **Open** | BOYD-N2 §7 |
| · j = 3, n ≥ 5 750 | P+CAP | BOYD-N2 Thm F₂′ |
| · fixed j ≥ 4, n ≥ N(j) (108 371 for j = 4; 234 226 for j = 5; …) | P+CAP | BOYD-F-EFFECTIVE table |
| · fixed j, n large (no explicit N) | P-ref | BOYD-S-J2 Thm F |
| · first coefficient \|a_ℓ\| ≥ 2 of P/P\* (includes P ≡ ±P\* mod p) | P-ref (t ≥ 0.4812) | BOYD-S-SMYTH S1 |
| · class S2 with b ∉ {−1, 0, 1, 2} | P-ref (t ≥ 0.5587) | BOYD-S-SMYTH S2 |
| · class S2 with b ∈ {−1, 2} and k ≤ 0.906n | P-ref (t ≥ 0.3822 for every k) | BOYD-S-SMYTH S2 |
| · **R1: 2 ≤ j < n/3, n > 40, not covered by a row above** | **Open** (no example found in any search) | BOYD-REDUCTION §6, BOYD-S-SMYTH §6 |
| · all non-reciprocal α: uniform constant | 0.3466 (He, unrefereed preprint; our Lean check of his argument) | `lean/HE-LEG.md`, BOYD-HE-PUSH |
| **Reciprocal α** (k ≤ n/2, so κ ≤ ½) | | |
| · no conjugate on the circle (κ = ½) | **Lit** (Pritsker 2021, constant 0.4407) | BOYD-LITERATURE §2 |
| · all off-circle conjugates real (any κ) | Cond(Theorem J), certificate computed | BOYD-REDUCTION §4 (Theorem K-real, KAPPA-BOUND) |
| · M(α) ≥ θ₀^{3/4} = 1.2348 | P-ref (but vacuous: every counterexample has M < 1.2348) | BOYD-REDUCTION Thm A′; BOYD-RECIPROCAL Lemma 1.1 |
| · κ ≤ 0.3518 | Cond(Theorem J), via Theorem K | KAPPA-BOUND; superseded by the next row |
| · **κ ≤ 0.374** | Cond(chart lemma C + Dimitrov reduction D) + Theorem J_G (P, not refereed) + Arb certificate | BOYD-CONJ-H Thm 3.2 |
| · **0.374 < κ < 0.4717**, n > 40, u ≥ 1 | **Open.** Would follow from Conjecture H | BOYD-CONJ-H §5 |
| · 0.4717 ≤ κ < ½, u ≥ 1 | Cond(Conjecture A) | BOYD-RECIPROCAL Thm 3.1 |
| · all reciprocal α: uniform constant | 0.38795 (Cond C + D, J_G, Arb) | BOYD-CONJ-H Thm 3.3 |

### 2.2 Diagram

```
                         ALL non-cyclotomic α
                                  │
        degree n ≤ 40 ─────────── COMPUTED (exhaustive; float pruning)
        non-units ─────────────── PROVED (trivial)
                                  │  (units, n > 40)
          ┌───────────────────────┴──────────────────────────┐
   NON-RECIPROCAL (u = 0)                           RECIPROCAL (κ = k/n ≤ ½)
          │                                                    │
 j = #inside ─────────────────────────────        κ:  0 ── 0.374 ── 0.4717 ── ½
  j ≥ n/3   PROVED (Thm A, Smyth)                      [ PROVED* ][ OPEN  ][ COND A ][Pritsker:
  j = 1     PROVED (Thm 2, Pisot list)                  (J_G+Arb)  (Conj H   (Thm 3.1)  PROVED,
  j = 2     n ≥ 2 389 PROVED+CAP;                                  closes it)             u = 0]
            41–2 388 OPEN                          * given chart lemma C + Dimitrov's reduction D;
  j = 3     n ≥ 5 750 PROVED+CAP; 41–5 749 OPEN      all-real off-circle conjugates: any κ, given J
  j ≥ 4     n ≥ N(j) PROVED+CAP; below OPEN
  2 ≤ j < n/3 growing with n:  OPEN  (= R1)
     except Smyth classes S1, S2  PROVED
                                                  Uniform constants proved:
 Uniform: 0.3466 (He, preprint; Lean-checked)       non-recip 0.3466 · recip 0.38795 · all α 0.3466
                                                  Boyd needs 0.4218 everywhere.
```

## 3. Every result, numbered

Proof levels follow `board/METRICS.md` §3 (Idea · Conjecture · Numerical evidence · Proved on paper · Lean). "AI-ref" means `BOYD-REFEREE.md` checked the result and found no error. **No result here has had a human check.**

| # | Result | Proof level | Novelty check | Where the proof is |
|---|---|---|---|---|
| 1 | Boyd's bound for every α of degree n ≤ 40 | Numerical evidence (exhaustive search: Toeplitz pruning in floating point with margins, then exact factorisation and Arb). Brute-force checks for n ≤ 6. Independent rigorous re-search for n ≤ 13 agrees. Gap at n = 37–39 repaired by the referee | Unchecked. Rhin–Wu 2007 (n ≤ 28) read only through Stankov's reprint; no later extension found | BOYD-VERIFY §1, §3; BOYD-REFEREE (BOYD-VERIFY table) |
| 2 | All 28 Rhin–Wu minima m(n) reproduced; one misprint in the reprint (n = 7) | Numerical evidence | Comparison with the literature (secondary) | BOYD-VERIFY §2 |
| 3 | New exact minima m(29)–m(37) and m(39); Boyd's (ii) holds for 3 ∣ n ≤ 39 | Numerical evidence | Unchecked (Rhin–Wu, Wu 2010 unread) | BOYD-VERIFY §4 |
| 4 | **m(31) = 2^{1/31}, m(37) = 2^{1/37}, attained only by xⁿ ∓ 2.** Answers Stankov 2018's question | Numerical evidence. The referee checked that the n = 31 run is complete but did not re-search it | **Unchecked**; needs Rhin–Wu 2007 | BOYD-VERIFY Verdict 4, §4; BOYD-REFEREE |
| 5 | Sparse class: trinomials with D ≤ 166, quadrinomials with D ≤ 54 satisfy Boyd. Rhin–Wu's "≤ 4 monomials, height 1" fails at n = 31, 37 if height 1 is insisted on | Numerical evidence (certified balls) | Not searched | BOYD-VERIFY §5 |
| 6 | Lemmas 1–3: k·log R ≥ log M; non-units trivial; non-reciprocal ⇒ u = 0 | Proved on paper, AI-ref | Known / elementary | BOYD-REDUCTION §2 |
| 7 | Theorem A: non-reciprocal and k ≤ 2n/3 ⇒ Boyd. Sharp at the cubic | Proved on paper, AI-ref (given Smyth 1971, cited) | Known in spirit (one line from Smyth) | BOYD-REDUCTION §2 |
| 8 | Theorem A′: M ≥ θ₀^{3k/(2n)} ⇒ Boyd | Proved on paper, AI-ref | Elementary | BOYD-REDUCTION §2 |
| 9 | Theorem 2: non-reciprocal with j ≤ 1 ⇒ Boyd, equality only for the cubic; Cor.: every α of degree ≤ 6 | Proved on paper, AI-ref, given the Pisot list (cited from Wikipedia, not from Dufresnoy–Pisot) | Unchecked; may be folklore | BOYD-REDUCTION §3 |
| 10 | Theorem F: fixed j ⇒ liminf n·log house ≥ ½·log 3 (Bilu + compactness) | Proved on paper, AI-ref ("no gap") | One web search, nothing found; may be folklore | BOYD-S-J2 §3 |
| 11 | Effective Theorem F: N(1) = 967, N(2) = 9 353, N(3) = 38 162, … (resultant energy + Lebedev–Milin) | Proved on paper + CAP, **not refereed** | Unchecked | BOYD-F-EFFECTIVE §2–3 |
| 12 | **Theorem F₂′: N(2) = 2 389, N(3) = 5 750** (case split, damped Poisson, certified zero-structure search) | Proved on paper + CAP, **not refereed** | Unchecked | BOYD-N2 §1, §5 |
| 13 | Complex subcase of Conjecture S at j = 2 for n ≤ 7; Garth's 10 complex Pisot numbers all satisfy S, with equality at 1 − z² + z⁶ | Cited (Garth 2003) + CAP, AI-ref | — | BOYD-S-J2 §2 |
| 14 | Limit constant: among Q with coefficients in {−1, 0, 1} and degree ≤ 9 the floor is log √5 | Numerical evidence (restricted search) | — | BOYD-S-J2 §4 |
| 15 | Smyth's M ≥ θ₀ rebuilt from Schur conditions (F = f/g) | Proved on paper, AI-ref | Reconstruction of a known proof (Smyth 1971 unread) | BOYD-S-SMYTH §1, §3 |
| 16 | Lemma S1: \|a_ℓ\| = A ⇒ M ≥ (A + √(A² + 16))/4; Boyd when A ≥ 2 (t ≥ 0.4812) | Proved on paper, AI-ref | Unchecked | BOYD-S-SMYTH §2 |
| 17 | Theorem S2: in the class b ∈ {−1, 2}, n·log house ≥ 0.38224 for every k; in the other classes (b outside {−1, 0, 1, 2}), ≥ 0.55870 | Proved on paper + exact check, AI-ref (constants re-derived; the file rounds them up to 0.38226 / 0.55871, see §6) | Unchecked | BOYD-S-SMYTH §3 |
| 18 | Third-order Smyth classes: most classes would give M ≥ 1.53 | Numerical evidence (grid, **not certified**) | — | BOYD-S-SMYTH §4 |
| 19 | Obstruction: no finite-prefix (Smyth-type) argument can prove Conjecture S (degree-30 example) | Proved on paper, AI-ref | Ours | BOYD-S-SMYTH §5 |
| 20 | He's bound is 43% loose at the cubic (θ₀²(1 − θ₀⁻⁶) = 1.43016); the model Z_n shows that He-type ingredients cannot beat 0.3466 | Computed + argument, AI-ref | Ours | BOYD-HE-PUSH §2, §4 |
| 21 | R1–R5 refinements of He (Smyth by σ; He + Jensen; He at exponent N; mod-p resultant: P ≡ ±P\* mod p ⇒ t > 0.5493; r = 1 case) | Proved on paper, AI-ref (R3 rests on the Lean lemma, not re-checked) | R4 "probably known" | BOYD-HE-PUSH §3 |
| 22 | Reciprocal R2: the M-condition is vacuous; Lehmer-type bounds cannot reach R2 | Proved on paper, not refereed | Ours | BOYD-RECIPROCAL §1 |
| 23 | Pritsker's method extended to circle conjugates (arc cuts, Prop. 2.2). The criterion is valid but fails numerically for some configurations | Proved on paper (given cited lemmas), not refereed + numerical | Ours | BOYD-RECIPROCAL §2 |
| 24 | Theorem 3.1: Conjecture A ⇒ n·log house ≥ 0.222846/(1 − κ) for reciprocal α ⇒ Boyd for κ ≥ 0.4717 | Proved on paper given Conjecture A, not refereed | Ours | BOYD-RECIPROCAL §3 |
| 25 | **Theorem J_G**: Theorem J holds for any analytic test function G (the best G is a linear programme) | Proved on paper given the chart lemma, **not refereed** | Unchecked | BOYD-CONJ-H §2 |
| 26 | **Theorem 3.2: Boyd for reciprocal α with κ ≤ 0.374** | Proved on paper + CAP-Arb (slack 0.00735), given C + D + J_G, not refereed | Unchecked | BOYD-CONJ-H §3 |
| 27 | **Theorem 3.3: n·log house ≥ 0.38795 for every reciprocal α** (was 0.3794; shou's unrefereed 0.3723) | Same as 26 (slack 0.0151) | Unchecked; it is the same method as row 2 of RESULTS with a better test function | BOYD-CONJ-H §3 |
| 28 | The J_G method's ceiling is κ ≈ 0.376; the natural n-free shape lemma is false; phase linking alone is vacuous; mixed Jensen identities reduce to the known two | Numerical (LP convergence) + short proofs, not refereed | Ours | BOYD-CONJ-H §4, §6–8 |
| 29 | Many-spike generalisation of DUBININ-EXERCISE certificates (Lemma C′, Sion converse): Conjecture H ⟺ a certificate exists for every configuration | Proved on paper (converse sketched), not refereed | Ours | BOYD-CONJ-H §7.1 |
| 30 | Literature table: known constants and verified ranges | Cited (several only secondary) | — | BOYD-LITERATURE §2–3 |

## 4. Conjectures introduced, and the evidence for them

| Conjecture | Statement | What it would give | Evidence (all numerical, none certified unless noted) |
|---|---|---|---|
| **S** (BOYD-REDUCTION §6) | Non-reciprocal α with k > 2n/3 ⇒ log M ≥ (3k/(2n))·log θ₀ | The whole non-reciprocal half of Boyd (via Lemma 1) | Proved for j = 1 (Thm 2) and in classes S1, S2. Searches: 387 million polynomials (coefficients ≤ 1, n ≤ 18; ≤ 2, n ≤ 10; ≤ 3, n ≤ 8) find **nothing** in the open part; the closest example is 0.0295 above the threshold. 529 256 polynomials (n ≤ 12) give 0 violations. Garth's 10 complex Pisot numbers give margins ≥ 0.0059, with equality only at the known extremal. Rouché-family search for counterexamples (178 A's): no admissible B. Caveat: S fails to be provable by finite-prefix arguments (result 19). |
| **S₂** | S at j = 2 | Boyd for j = 2, all n | Complex subcase proved for n ≤ 7 (Garth + CAP). Blocked above: no classification of complex Pisot numbers up to modulus 1.2348 exists (Garth stops at 1.17; Hare–Jankauskas found limit points missing from Garth's list). |
| **H** (BOYD-RECIPROCAL §4) | For 0.35 ≤ κ ≤ ½ at the Boyd radius, every hedgehog with k spikes ≤ R⁴, k ≤ R², 2(n − 2k) ≤ 1 has capacity < 1 | With Dimitrov's reduction, the whole reciprocal half of Boyd | Free-angle local search (~250 local maxima): n·log cap ≤ −0.13. Equally spaced thresholds 0.4457–0.5208 (all > 0.4218). Actual coupled root configurations: ≤ −0.16. Exact LP test (BOYD-CONJ-H §8.2): δ ≥ 0.17 for κ ≤ 0.45, n ≤ 20; it reproduces Conjecture A's value at n = 2. Contains Conjecture A's difficulty: it is not easier, only sufficient. |
| **A** (project's, DIMITROV-CONSTANT §2; = Dubinin's Exercise 4.4(7) for n = 2), **new role** | Two-length hedgehog bound cap ≤ ((aᴺ + bᴺ)/4)^{1/N} | Previously: constant 0.2228 for all α. **Now also: Boyd for reciprocal α with κ ≥ 0.4717** (Theorem 3.1) | As before (two failed proof attempts; a third was stopped when the night switched to Boyd). The n = 2 value is reproduced by the exact LP. |
| Measure gap (BOYD-N2 §6, a needed lemma rather than a conjecture) | No non-reciprocal α with j = 2 has θ₀ < M < θ₀ + δ | Would let the certified search remove the "Boyd cores" and lower N(2) below 1 920 | The next measures found are 1.3803 and 1.4013; there is nothing in (θ₀, 1.38) in the restricted data. Whether the literature has such a gap: not reached. |

## 5. What is open, ranked from most to least tractable

1. **Make the degree ≤ 40 check rigorous.** Redo the Levinson pruning in rationals or Arb, and fix the parallel driver (store W, refuse to resume under a different W). This is engineering; it removes caveat 6.1. Extending to m(38), m(40) and n = 41 costs ≈ 60 000+ CPU s per degree.
2. **Novelty of results 3–4** (m(29)–m(37), m(31) = 2^{1/31}). Needs Rhin–Wu 2007 and Wu 2010 read first-hand. The AMS site blocked automated access, so the user's own access may be needed.
3. **AI-referee the unrefereed proofs:** BOYD-F-EFFECTIVE, BOYD-N2 (F₂′ and its certified search), BOYD-RECIPROCAL (Thm 3.1, Prop. 2.2), BOYD-CONJ-H (Theorem J_G, Thms 3.2–3.3).
4. **Certify the third-order Smyth classes** (BOYD-S-SMYTH §4). If the grid values hold, Boyd follows in several more classes.
5. **Lower N(2) and N(3).** Two routes: the measure-gap lemma above θ₀, or a low-frequency energy bound (BOYD-N2 §6–7). Reaching n = 41 this way looks unlikely; the file's own estimate is "needs both, and probably more".
6. **Conjecture S₂ for n ≥ 8:** a rigorous complex Pisot classification up to modulus 1.2348. Thesis-sized (BOYD-S-J2 §2).
7. **Reciprocal 0.374 < κ < 0.4717.** Needs a chart lemma that sees the spike angles (endpoint weights q), or Conjecture H. The current method is provably at its ceiling (κ ≈ 0.376).
8. **Conjecture A for general n.** Would give 0.4717 ≤ κ < ½. Open after two attempts.
9. **R1 in general:** non-reciprocal units with 2 ≤ j < n/3, with j growing with n. This is the core of Boyd's guess. Boyd's own extremal family sits on its boundary (j = n/3). No method so far touches it uniformly.

## 6. Known errors, caveats and contradictions

### 6.1 Caveats on the computations
- **Floating-point pruning.** BOYD-VERIFY's Toeplitz/Levinson pruning is floating point with generous margins (10⁻⁵ against ~10⁻⁸ error), not interval arithmetic. It is backed by brute force for n ≤ 6, by identical results from two code versions for n ≤ 20, and by the referee's rigorous search for n ≤ 13. Results 1–4 rest on this pruning. Factorisation and root enclosures are rigorous.
- **Worker-count bug (fixed for these runs only).** The n = 37, 38 and 39 parallel runs left subtrees unsearched. The referee re-ran a superset, and every survivor was cyclotomic, so "n ≤ 40" stands. The driver itself is not fixed.
- **m(31), m(37) not independently re-searched** (a 1.7·10¹⁰-node run was too large to repeat).
- **Grid results are uncertified:** BOYD-S-SMYTH §4 (third order). Also numerical only: BOYD-RECIPROCAL §2 and §4, and BOYD-CONJ-H §4 and §8.

### 6.2 Uncited or unread sources
- **Not read first-hand:** Boyd 1985 (so Conjectures A–D are not quoted, and the letters A, B, D are unverified); **Rhin–Wu 2007**; Wu 2010; Wu–Zhang 2017; **Smyth 1971** (used as a black box everywhere; BOYD-S-SMYTH rebuilds it); Dufresnoy–Pisot 1955 (the Pisot list comes via Wikipedia); Dubickas 1997; Chamfy 1958; Garth's dissertation; Dubickas–Smyth on annuli (may bear on R1); Borwein–Hare–Mossinghoff 2004 (TLS error); Schur 1917.
- **Cited from memory:** Bilu 1997, used in the non-effective Theorem F. The effective version does not need it.
- **Inputs taken on trust in the reciprocal results:** Dimitrov's reduction (D), Robinson 1968, and Pritsker's Lemmas 5 and 8. The chart lemma (C) is classical Schwarz–Christoffel, with its converse written in SN-ATTEMPT-PRELIM.
- **Novelty unchecked:**
  - m(29)–m(37), in particular the **degree-31 and degree-37 surprise**;
  - Theorem 2;
  - Theorem F and its effective forms;
  - S1 and S2;
  - J_G.
  Each has had at most one web search; several "may be folklore".

### 6.3 Contradictions between files (the newer file wins)
| Older claim | Newer claim (used here) | Files |
|---|---|---|
| j = 2 covered by computer for n ≤ 38 | n ≤ 40 (after the referee's repair) | BOYD-S-J2 → BOYD-VERIFY + BOYD-REFEREE |
| N(2) "10⁹ or more" → 9 353 → 3 162 | **2 389** (and N(3): 38 162 → 8 769 → **5 750**) | BOYD-S-J2 → BOYD-F-EFFECTIVE → BOYD-N2 (Thm F₂ → F₂′ within the same file) |
| "floor 693 from Q = 1 − z² − z⁴" | Withdrawn; Q violates the product window. The real obstruction is the Boyd cores | BOYD-N2 §3 (self-correction) |
| R2 = reciprocal, degree ≥ 36, 0.3518 < κ < ½, M < 1.2348 | Degree > 40; M-condition vacuous; **0.374 < κ < ½** (0.374–0.4717 given Conjecture A) | BOYD-REDUCTION → BOYD-RECIPROCAL → BOYD-CONJ-H |
| Uniform reciprocal constant 0.3794 | **0.38795** (with 0.38607 as an intermediate value) | RESULTS row 2 / KAPPA-BOUND → BOYD-CONJ-H |
| Reciprocal κ certified to 0.37 (first certificate) | 0.374 (Arb) | BOYD-CONJ-H §3 (later update in the same file) |
| θ₀²(1 − θ₀⁻⁶) = 1.4304 | **1.43016** | BOYD-HE-PUSH → BOYD-REFEREE |
| S2 constants 0.38226, 0.55871 | **0.38224, 0.55870** (what is certified); the conclusions are unchanged | BOYD-S-SMYTH → BOYD-REFEREE |
| HE-PUSH: "only case where 0.3466 is not beaten: 2 ≤ r < 0.189n" | Not a contradiction with R1 (2 ≤ j < n/3): HE-PUSH's range is where *He's* constant is not beaten uniformly, R1 is where *Boyd's* is open | BOYD-HE-PUSH vs BOYD-REDUCTION; wording nit per the referee |
| BOYD-LITERATURE: "m(n) for all n ≤ 37" | m(n) for n ≤ 37 **and** n = 39; m(38), m(40) not computed | BOYD-LITERATURE vs BOYD-VERIFY §6 (no conflict, only incomplete) |
| BOYD-LITERATURE quotes Boyd's (ii) as "x^{3k} − x^{2k} − 1" | That form has a root 1.4656, so it cannot be extremal; the family is ±Q(±x^k), Q = x³ + x² − 1 | BOYD-LITERATURE §1 (caught there) |

## 7. File index

| File | What it holds |
|---|---|
| `explore/BOYD-LITERATURE.md` | Statement of Boyd's conjectures, known constants, verified ranges, Rhin–Wu table (secondary) |
| `explore/BOYD-VERIFY.md` | Exhaustive search, n ≤ 40; m(29)–m(37), m(39); m(31), m(37) = 2^{1/n}; sparse class. Scripts `boyd-verify-*`, runs `boyd-verify-runs/v3/` |
| `explore/BOYD-REDUCTION.md` | Lemmas 1–3, Theorems A, A′, 2; regions R1, R2; Conjecture S |
| `explore/BOYD-HE-PUSH.md` | Where He's proof loses; R1–R5; the obstruction at 0.3466 |
| `explore/BOYD-S-J2.md` | Conjecture S at j = 2; Garth table; Theorem F (non-effective) |
| `explore/BOYD-S-SMYTH.md` | Smyth's method rebuilt; S1, S2; third order; prefix obstruction |
| `explore/BOYD-F-EFFECTIVE.md` | Effective Theorem F, N(j) table (superseded for j = 2, 3) |
| `explore/BOYD-N2.md` | N(2) = 2 389, N(3) = 5 750; certified structured search; Boyd cores |
| `explore/BOYD-REFEREE.md` | AI referee report on REDUCTION, S-J2, S-SMYTH, HE-PUSH, VERIFY; the 37–39 repair |
| `explore/BOYD-RECIPROCAL.md` | R2 analysis; Pritsker with circle roots; Conjecture A ⇒ κ ≥ 0.4717; Conjecture H |
| `explore/BOYD-CONJ-H.md` | Theorem J_G; Boyd for κ ≤ 0.374; 0.38795; ceilings and failed routes; exact LP test |
| `explore/KAPPA-BOUND.md`, `SN-ATTEMPT.md`, `DIMITROV-CONSTANT.md`, `lean/HE-LEG.md` | Inputs: Theorems K, J, Conjecture A, He's bound in Lean |
| `RESULTS.md` (Boyd section B1–B6), `ACHIEVEMENTS.md` rows 27–30 | Project-level summaries, **out of date** (below) |

## 8. Board frames, decks and summary files now out of date

The board was last updated with Boyd work at 09:07 (rows B1–B6). The deck was built at 09:45. Both predate `BOYD-RECIPROCAL` (10:32), `BOYD-N2` (11:23) and `BOYD-CONJ-H` (12:01). Two board sessions ([board-map-rebuild](#local_c906f06d-0ddd-4b60-af20-88538ab8ac26) and [board-timeline-update](#local_3f2bb360-2b95-45b1-bf5d-fb267628f287)) are working on Map and Timeline now and may fix part of this. Their results were not checked here.

| Item | What it lacks or gets wrong relative to this summary |
|---|---|
| **Map** frame | N(2) = 2 389, N(3) = 5 750; effective F (if not added); reciprocal κ ≤ 0.374; Conjecture A ⇒ κ ≥ 0.4717; Conjecture H; R2 = (0.374, ½) |
| **Timeline** frame | Events after 09:07: referee, effective F, RECIPROCAL, CONJ-H (four rounds), N2 |
| **Findings** frame | Rows after B1–B6 / F372–F386: N2, J_G, κ ≤ 0.374, 0.38795, Conjecture H, Conj. A ⇒ 0.4717, the "floor 693" correction |
| **ResultsExplained** (rows 11–16) | Same new results; the reciprocal constant 0.3794 → 0.38795 |
| **Boyd deck** https://claude.ai/artifact/YDbPTWD1assoJs1PF3JVaJ | Shows N(2) = 9 353 (now 2 389); no N(3); nothing from RECIPROCAL or CONJ-H (κ ≤ 0.374, 0.38795, Conjecture H, Conjecture A's new role) |
| `RESULTS.md` (not a frame) | B3 says N(2) = 9 353 and "41 ≤ n ≤ 9 352 open"; "left open" says reciprocal degree ≥ 36 and 0.3518 < κ < ½; row 2 says 0.3794 |
| `ACHIEVEMENTS.md` row 28 (not a frame) | N(2) = 9 353 |
