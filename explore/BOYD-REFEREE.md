# BOYD-REFEREE: hostile referee report on tonight's Boyd results

> 2026-12-10, morning, Vilnius time. Session "Boyd - Referee". Brief: check every step labelled [Proved] in `BOYD-REDUCTION.md`, `BOYD-S-J2.md`, `BOYD-S-SMYTH.md`, `BOYD-HE-PUSH.md`, and the method and certificates of `BOYD-VERIFY.md`. Recompute the constants on my own, and spot-check the search with a different method. The other files were not edited.
> **My scripts** (in `explore/`, all new): `boyd-referee-consts.py` (constants, Pisot table, Garth table, x³¹ − 2), `boyd-referee-fser.py` (Smyth series F, the degree-30 obstruction example, zⁿ + z + 1), `boyd-referee-s2.py` (Theorem S2 from my own derivation: bisection, then an exact rational check), `boyd-referee-indep.js` + `boyd-referee-cmp.py` (independent exhaustive search, n ≤ 13), `boyd-referee-hashcheck.js`, `boyd-referee-prefixes.js`, `boyd-referee-gap.js`, `boyd-referee-gapsearch.js` (audit and re-run of the parallel searches), `boyd-referee-gaprerun.json` (the re-run record). Python = `%USERPROFILE%\.claude\math-venv` (python-flint, already logged). Nothing new installed.
> **Verdicts:** **correct** = I checked every step and found no error · **gap** = a real hole, fixable as stated · **wrong** = false, with a counterexample · **nit** = a typo or wording issue that does not change the claim.

## Summary

1. **No [Proved] mathematical claim is wrong.** Every one I checked holds. I re-derived the S2 extremal problem from scratch and got the same constants. Theorem F (BOYD-S-J2) survives a line-by-line check.
2. **One real defect, in the computation (BOYD-VERIFY): the degree-37, 38 and 39 searches were not exhaustive as run.** The parallel driver changed the number of workers W partway through each of these runs (37: 10 → 12; 38: 12 → 11; 39: 11 → 13). The state files do not record W, so the resumed workers split the work by a different hash. That left subtrees no worker searched: at least **1,215, 7,164 and 229** depth-4 prefixes. The degree-38 worker w11, which never finished, was also dropped from certification. **I re-ran those subtrees**, using a conservative superset of 1,232, 7,190 and 250 prefixes (10⁹, 7.6·10⁹ and 1.4·10⁹ nodes). Every one of the 436,279 survivors is a product of cyclotomic polynomials. **So "Boyd's bound for n ≤ 40" is restored**, with the same floating-point caveat as the other degrees. The other parallel runs (26, 27, 33–36, 40, and the m(n) runs for 29, 31, 32, 34, 35) are consistent.
3. **Independent search, n ≤ 13.** I used a different, fully rigorous pruning: integer power sums with |s_k| ≤ n·R^k for k ≤ 3n, then root isolation. It finds **exactly** the same set of polynomials with all roots in the Boyd disc, and the same non-cyclotomic factors (Boyd's family only). Nothing is missing.
4. **m(31) = 2^{1/31}, attained only by x³¹ ∓ 2: supported, not independently re-searched.** I checked that x³¹ − 2 is irreducible with house³¹ = 2, that the best unit known (x³¹ + x − 1) has house³¹ = 2.02026, and that the m31 run is complete (12 workers, all done, partition consistent, a₃₁ = ±2 allowed). The run found no other degree-31 factor with house³¹ ≤ 2. A 1.7·10¹⁰-node search was out of reach for an independent re-run, so the claim still rests on BOYD-VERIFY's floating-point pruning. Novelty is not checked.

## Verdict table

### BOYD-REDUCTION.md

| Claim | Verdict | Notes |
|---|---|---|
| Lemma 1: k·log R ≥ log M | correct | |
| Lemma 2: non-units give n·log R ≥ log 2 | correct | |
| Lemma 3: non-reciprocal ⇒ no conjugate on the circle; reciprocal ⇒ k ≤ n/2 | correct | |
| Theorem A: k ≤ 2n/3 ⇒ Boyd (given Smyth) | correct | Equality analysis correct: x³ + x² − 1 has k = 2, n = 3, log M = log θ₀, t = 0.4217994 (recomputed). |
| Theorem A′ | correct | θ₀^{3/4} = 1.234788, θ₀^{3/2} = 1.524703 recomputed. |
| Theorem 2: j ≤ 1 ⇒ Boyd, equality only for the cubic | **correct, given the cited classification** | Steps 1–4 and 7 checked: γ = ±1/β is a Pisot unit of degree n, and M(α) = γ. The list of five Pisot numbers below 1.5247 is standard (Dufresnoy–Pisot; Amara 1966), but it is cited through Wikipedia. I re-checked that all five and the sixth (1.534158, x⁵ − x³ − x² − x − 1) are irreducible Pisot polynomials. All margins recomputed: 0, 0.00594, 0.02947, 0.10105, 0.05503. |
| Corollary 2.1: every non-reciprocal α of degree ≤ 6 | correct | No integer k satisfies 2n/3 < k < n − 1 when n ≤ 6. |
| §5 "He + Smyth no synergy"; the cubic is a complex Pisot number | correct | |
| §6 search count 387,420,486 | correct | = 3¹⁸ − 3 (degrees 2–18). |

### BOYD-S-J2.md

| Claim | Verdict | Notes |
|---|---|---|
| §1 (S₂) thresholds table | correct | All entries recomputed. |
| §2 certified Garth table | correct | All 10 rows recomputed (irreducible, two roots outside, α has j = 2, margins and t). Equality at 1 − z² + z⁶; smallest positive margin 0.0059 at 1 − z⁶ − z⁸. |
| Complex subcase of (S₂) for n ≤ 7 | correct, given Garth | Relies on Garth's list below 1.17 being complete, as the file says. |
| **Theorem F** (fixed j ⇒ liminf n·log house ≥ ½·log 3) | **correct** | Checked every step. (1) f = P*/P = εh/B is right: the Blaschke factors and the unimodular constants check out. (2) A pole stays inside because ∏\|β\| = 1/M ≤ 1/θ₀. (3) The Cauchy bound on \|z\| = e^{−c}/2 is valid since \|z − β\| ≥ r₁, and a diagonal subsequence works. (4) The Poisson-sum error is O(c/n) in total: each of the ≤ n terms has relative error O(1/n), and Σx² ≤ max δ·Σδ. Bilu's theorem applies (h → 0, degree → ∞). Portmanteau gives λ ≤ (c/2π)dφ. (5) g = 1/f∞ = B∞/(εh∞) is holomorphic with \|g\| ≤ e^c and integer Taylor coefficients, so Parseval gives Σg_k² < 3. (6) Then Q = ±1 or ±1 ± z^d, and neither vanishes in the open disc. No gap. ½·log 3 − 0.12 = 0.4293 > B₀. Bilu is cited from memory, but the statement used is the standard one. |
| "Sharper constant" remark | correct | |
| Verdict 3: j = 2 covered for n ≤ 38 by BOYD-VERIFY | **gap → fixed here** | As run, BOYD-VERIFY's n = 37 and 38 were incomplete (see below). After my re-run it holds, with the floating-point caveat. |

### BOYD-S-SMYTH.md

| Claim | Verdict | Notes |
|---|---|---|
| F1–F3 (integrality, F = f/g, D_m = ℓa_ℓ) | correct | The constants (α/ᾱ) in F2 are absorbed when f and g are normalised. |
| F4 (Schur, two coefficients) | correct | I re-derived y₂ = s(h₁′(0) − c·h₁(0)²) and condition (ii). The converse and averaging over ℓ-th roots of unity are correct. |
| Lemma S1: M ≥ (A + √(A² + 16))/4; corollary t ≥ log φ = 0.48121 | correct | A = 1, 2, 3 give 1.28078, φ, 2. Containment of R4 is correct: P ≡ ±P* mod p ⇒ F ≡ 1 mod p. |
| **Theorem S2** (constants 0.5587, 0.3822, θ₀) | **correct** | Derived independently: the two Schur intervals for x₂ meet iff \|L\| ≤ R, with the same L and R. My own bisection (ternary search on the concave R − \|L\|) gives c*(0) = c*(1) = 0.7548777 = 1/θ₀, c*(−1) = c*(2) = 0.6823278 (1/1.465571), and c*(−2) = c*(3) = 0.5719461. An exact rational check at c₀ = 0.75488, 0.68233 and 0.57195 shows every candidate maximum < 0 (largest −2.9·10⁻⁵). The \|b\| > 60 bound at c₀ = 49.5 > 2. Downward closure is valid: multiplying both f and g by one Blaschke factor keeps f ≡ F̃g mod w³. **Nit (a slight overclaim):** what is certified is M > 1/c₀ = 1.4655665 and 1.7484046. The logs are 0.38224 and 0.55870, while the file states 0.38226 and 0.55871, which overstate them by 2·10⁻⁵ and 6·10⁻⁶. The conclusions do not change: k ≤ 0.906n still holds (0.38224/0.42180 = 0.9062), and both constants still exceed 0.3466 and B₀. |
| Class memberships | correct | Boyd's cubic: ℓ = 1, a = −1, b = 0. x^{3m} + x^{2m} − 1: ℓ = m, b = 0. x⁶ + x² − 1: ℓ = 2, a = −1, regular, b = −1. |
| §5 obstruction: degree-30 example | correct | Irreducible; k = 21; F ≡ F_cubic mod z⁸; log M = 0.66409. |
| §5 zⁿ + z + 1 | correct | k/n = 2/3 at n = 30, 60, 120; M = 1.38186, 1.38148, 1.38139 → 1.38135. |

### BOYD-HE-PUSH.md

| Claim | Verdict | Notes |
|---|---|---|
| §2 \|Res(P, P*)\| = 1 for the cubic | correct | Recomputed for k = 1, 2. |
| §2 θ₀²(1 − θ₀⁻⁶) = "1.4304" | **nit** | It is **1.43016** (log 0.35779, per degree 0.11926). BOYD-REDUCTION's 1.4302 is right. |
| R1 | correct | 2·log θ₀/log 2 = 0.81137. |
| R2 (He + Jensen), τ(σ) table | correct | Concavity and monotonicity in μ hold. Every τ value recomputed (0.48121, 0.37859, 0.35708, 0.35049, 0.34953, 0.34744, 0.34663, 0.34657); τ(0.9) − (log 2)/2 = 5.4·10⁻⁵. |
| R3 (I_N), Minkowski det ≥ qⁿ | correct, given He's Lemma 2.1 for \|dᵢ\| > 1 | V_N = V_nC_N, and the block structure gives Minkowski. The lemma for non-contractive D rests on the Lean file, which I did not re-check. A numerical test (20,000 random configurations with roots inside and outside, N ∈ [n, 3n]) gives max LHS/RHS = 0.99999995 ≤ 1. 0.4024 and 0.3573 recomputed. |
| R4 mod-p | correct (nit) | Res = pⁿ·Res(P, R) is right. The strict ">" needs s ≤ n − 1. A non-unit with all roots outside gives only "≥ log(1 + p)/2", which is irrelevant since Lemma 2 gives log 2 anyway. |
| R5 | correct | Weaker than BOYD-REDUCTION Theorem 2. |
| Verdict 5 "only case where 0.3466 is not beaten" | nit | R2 beats 0.3466 at every fixed n. The intended meaning is "not beaten uniformly". |

### BOYD-VERIFY.md (method and certificates)

| Item | Verdict | Notes |
|---|---|---|
| Toeplitz/Carathéodory pruning | correct as mathematics | The Poisson-smoothed measure has moments t_k. The t_k are real because the roots are closed under conjugation. The Levinson interval [c − E, c + E] is exact. Testing T + δI is sound, since a genuine branch has every error ≥ λ_min ≥ δ. |
| Floating-point execution of the pruning | **gap (acknowledged, fixable)** | This is not interval arithmetic. The margins are generous (10⁻⁵ against about 10⁻⁸). My independent search (next row) finds no loss for n ≤ 13. To fix it, redo the Levinson recursion in rationals or in Arb balls. |
| Independent re-computation n = 3…13 (different method) | **agrees** | Pruning by \|s_k\| ≤ nR^k only (k ≤ 3n), exact integers, then root balls. The in-disc sets are 7, 15, 22, 49, 68, 132, 190, 337, 475, 813, 1125: **all contained in BOYD-VERIFY's survivors, none missing.** Non-cyclotomic factors: only ±Q(±x^k) at n = 3, 6, 9, 12. (n = 14 did not finish in 10 minutes.) |
| Resume logic, a₁ ≥ 0 symmetry, a_n range, Newton recursion | correct | Power sums are exact small integers in doubles. |
| Certification (`boyd-verify-certify.py`) | correct | Uses FLINT for the factorisation, an exact cyclotomic test and Arb root balls. The house enclosure is [max lower, max upper]. |
| **Parallel runs n = 37, 38, 39** | **gap → fixed here** | Evidence: leaves whose prefix hash ≠ worker index mod W number 1,175,530 (n = 37), 2,557,745 (38) and 387,745 (39). Each fits exactly two values of W, with 0 leaves fitting neither. The audit (`boyd-referee-gap.js`) finds prefixes that no certified worker explored: certainly 1,215 / 7,164 / 229, possibly 1,232 / 7,190 / 250, out of 117,091 / 129,794 / 143,561. Re-run of the possible sets (`boyd-referee-gapsearch.js`, with a harness check that it reproduces the n = 20 survivor set byte for byte): 55,926 / 315,864 / 64,489 survivors, **all cyclotomic**, 0 below Boyd, 0 undecided. Record: `boyd-referee-gaprerun.json`. **Fix for the driver:** store W in each state file and refuse to resume under a different W. Also delete stale worker files such as `boyd-p-38.w11.*`. |
| Other parallel runs | consistent | 26, 27, 33, 34, 35, 36, 40, m29, m31, m32, m34, m35: 0 mismatched leaves, all workers done, node totals equal the result files (checked for n = 38). |
| **m(31) = 2^{1/31}, only x³¹ ∓ 2** | **supported, not independently re-searched** | x³¹ − 2 is irreducible (Eisenstein, FLINT), house³¹ = 2.0000000000. x³¹ + x − 1 has house³¹ = 2.02026. The run is complete and consistent. Its only degree-31 factors are x³¹ ∓ 2 and one at 2.0849 (survivors are a superset). Same floating-point caveat. Novelty: not checked (Rhin–Wu 2007 and Wu 2010 unread). |
| m(29) extremal | correct | (x³¹ − x² − 1)/(x² − x + 1) is exact, irreducible, house²⁹ = 1.9548246. |

## What survived, what broke

- **Survived:** every [Proved] lemma and theorem: Lemmas 1–3, Theorems A, A′ and 2 with Corollary 2.1, Theorem F, S1, S2 with its constants 0.4812, 0.5587 and 0.3822, the obstruction, and R1–R5. Theorem 2 depends on a secondarily cited Pisot classification. R3 depends on the Lean lemma.
- **Broke, then repaired:** BOYD-VERIFY's exhaustiveness at n = 37, 38 and 39, a worker-count bookkeeping bug. The repaired runs find nothing new, so the headline "Boyd's bound for every n ≤ 40" stands, still under the floating-point pruning caveat.
- **Nits:** 1.4304 → 1.43016 (HE-PUSH §2); rounding of 0.38226 and 0.55871; R4 strictness for non-units; HE-PUSH verdict 5 wording.
- **Not checked:** the Lean lemma itself; Garth's completeness below 1.17; the Pisot list at its primary source; Rhin–Wu's paper; S1's 529,256-polynomial data check; the third-order grid (§4 of SMYTH, labelled uncertified anyway).
