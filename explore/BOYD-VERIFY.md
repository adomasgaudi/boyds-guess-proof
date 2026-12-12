# BOYD-VERIFY: exhaustive search for the smallest house, and Boyd's bound checked through degree 40

> 2026-12-10, 03:35–(running) Vilnius time. Session "Boyd - Verify", job 2 of two (job 1 is `explore/BOYD-LITERATURE.md`).
> **Labels:** [Computed] output of the scripts below, exact or ball arithmetic where stated · [Cited] literature (see BOYD-LITERATURE) · [Proved here] · [Opinion].
> **Status line (updated as runs finish): Boyd's bound house(α)^n ≥ θ₀^{3/2} is verified for every non-cyclotomic algebraic integer of degree n ≤ 40 (literature: n ≤ 28). The exact minimum m(n) is now known for every n ≤ 37 (literature: n ≤ 28): new values m(29) … m(37). Surprise: m(31) = 2^{1/31} and m(37) = 2^{1/37}, attained only by x³¹ ∓ 2 and x³⁷ ∓ 2, non-units.**

## Verdict

1. **Boyd's bound holds for all degrees n ≤ 40.** [Computed] For each n ≤ 40 an exhaustive search found every monic integer polynomial of degree n with all roots in the disc |z| ≤ θ₀^{3/(2n)}·(1 + 10⁻¹²). After exact factorisation, the only non-cyclotomic irreducible factors among them are Boyd's own family ±Q(±x^k), Q = x³ + x² − 1 (house^{3k} = θ₀^{3/2} exactly). So no non-cyclotomic α of degree n ≤ 40 has house^n < θ₀^{3/2}, and for 3 ∣ n ≤ 39 the minimum is exactly θ₀^{3/2} (Boyd's conjecture (ii) holds there: the extremal α are the roots of x^{3k} + x^{2k} − 1 and its image under x ↦ −x, no others). Literature: Rhin–Wu 2007, n ≤ 28. **This extends the verified range by 12 degrees.**
2. **All 28 of Rhin–Wu's minima m(n) are reproduced** to the 8 printed decimals, with the same extremal polynomials (§2). [Computed; Cited for the comparison]
3. **New exact minima** [Computed]:

| n | m(n) | m(n)^n | extremal minimal polynomial (up to x ↦ −x) | expected by |
|---|---|---|---|---|
| 29 | 1.0233830035 | 1.9548246 | (x³¹ − x² − 1)/(x² − x + 1) (Lind–Boyd form) | Wu 2010 ("we expect"), Stankov Conj. 2.5 |
| 30 | 1.0141592851 | 1.5247026 = θ₀^{3/2} | x³⁰ + x²⁰ − 1 | Boyd (ii) |
| **31** | **1.0226114356 = 2^{1/31}** | **2** | **x³¹ − 2** (unique; not a unit) | no source found |
| 32 | 1.0183914990 | 1.7917297 | x³² + x²⁸ + x¹⁶ − x⁸ + 1 = P₈(x⁴) | Stankov Conj. 2.3 |
| 33 | 1.0128638352 = θ₀^{1/22} | 1.5247026 | x³³ + x²² − 1 | Boyd (ii) |
| 34 | 1.0194616797 | 1.9257983 | P₁₇(x²) | Stankov Conj. 2.3 |
| 35 | 1.0165347124 | 1.7753234 | P₅(x⁷), P₅ = x⁵ − x³ − x² + x + 1 | Stankov Conj. 2.3 |
| 36 | 1.0117855577 | 1.5247026 | x³⁶ + x²⁴ − 1 | Boyd (ii) |
| **37** | **1.0189102844 = 2^{1/37}** | **2** | **x³⁷ − 2** (unique; not a unit) | no source found |
| 39 | 1.0108740658 | 1.5247026 | x³⁹ + x²⁶ − 1 | Boyd (ii) |

   (n = 38, 40: Boyd's bound proved; the exact minimum is not computed, see §6.)
4. **Degrees 31 and 37 (both prime, ≡ 1 mod 6) are the first degrees where no unit beats x^n − 2.** [Computed] Every α of degree 31 other than the roots of x³¹ ∓ 2 has house^31 > 2 (strictly; the search at radius 2^{1/31}(1 + 10⁻⁹) found no other degree-31 factor at or below it). The best unit we know has house^31 ≈ 2.0203 (x³¹ + x − 1, from the sparse search); whether some unit lies between 2 and 2.0203 is not settled here. This matches Rhin–Wu's remark (as summarised by a search engine; not read first-hand) that "up to degree 30" each degree has an α with house < 2^{1/d}. The same holds at n = 37 [Computed: the run at radius 2^{1/37}(1 + 10⁻⁹) found x³⁷ ∓ 2 and no other degree-37 factor]. Stankov 2018 (§2, before Lemma 2.6) asks "is there any prime d ≠ 2 such that m_d(d) = 2?" — **d = 31 and d = 37 answer yes** [Computed]. I found no source that states this; it needs a check of Rhin–Wu's paper (not reachable, AMS bot wall) before it is called new.
5. **Sparse subclass** [Computed]: every α whose minimal polynomial divides a height-1 trinomial x^D ± x^k ± 1 with D ≤ 166, or a height-1 quadrinomial with D ≤ 54, satisfies Boyd's bound (certified balls; equality only in Boyd's family). This class also contains every Rhin–Wu extremal for n ≤ 28 and our new ones for n = 29, 30, 32–36, 39 — but **not** the degree-31 and degree-37 extremals x^n − 2 (height 2), so "≤ 4 monomials of height 1" **fails at n = 31, 37** if one insists on height 1; Rhin–Wu's conjecture as Smyth states it ("at most four monomials") survives, since x^n − 2 has two.
6. **What this does not do.** It does not prove Boyd's guess for all n; nothing here touches large n. [Opinion] The search cost grows by ≈ 1.6× per degree, so degree 45 is about a CPU-week with this method.

## 1. Method (scripts in `explore/`)

| Script | Role |
|---|---|
| `boyd-verify-search.js` | depth-first search over a₁, …, a_n (Node; resumable; optional W-way split) |
| `boyd-verify-certify.py` | exact factorisation + cyclotomic test (FLINT) + certified house enclosures (Arb balls) of the survivors |
| `boyd-verify-driver.js`, `boyd-verify-pdriver.js` | run search + certify over a range of n within a ≤ 10-minute budget; parallel version uses W workers |
| `boyd-verify-brute.js` | independent brute-force completeness check for small n |
| `boyd-verify-sparse.py` | the trinomial/quadrinomial subclass |
| runs, states, summaries | `explore/boyd-verify-runs/v3/` (survivor lists gzip-compressed); `results-*.json` hold the per-degree records |

Python: the venv `%USERPROFILE%\.claude\math-venv` with python-flint 0.9.0 (logged in `tooling/INSTALLS.md`).

**The search** (what must hold if P is monic of degree n with every root in |z| ≤ R):
- |a_n| = ∏|z_i| ≤ R^n, so a_n = ±1 when R^n < 2 (a_n = ±2 allowed in the R^n = 2 run for n = 31).
- z ↦ −z: we may take a₁ ≥ 0.
- **Toeplitz (Carathéodory) test, the main pruning.** The power sums s_k = Σ z_i^k are integers, computed exactly from the coefficients by Newton's identities. With t_k = s_k/(n·R^k), the numbers t₀ = 1, t₁, t₂, … are the Fourier coefficients of a probability measure on the unit circle (replace each point z/R by its Poisson measure, which has the same analytic moments). So the Toeplitz matrix [t_{|j−k|}] is positive semidefinite. Levinson's recursion turns this into an interval for t_k given t₁ … t_{k−1}, hence an interval of a few integers for a_k. Leaves must also pass the test for s_{n+1}, …, s_{3n}.
- **Floating point.** The recursion is run on T + δI with δ = 10⁻⁴. If T is PSD, every Levinson prediction error of T + δI is ≥ δ exactly (it is ≥ the smallest eigenvalue). So the condition number stays ≤ ~n/δ, the rounding error stays around 10⁻⁸, and we prune only when the error would fall below 0.9·δ (margin 10⁻⁵), with a further 10⁻⁹ relative widening of every interval. R is inflated by 10⁻¹². This is a floating-point argument with generous margins, not interval arithmetic; the cross-checks below are what back it.
- Survivors (all coefficients chosen and all tests passed) are factored exactly; cyclotomic factors are recognised exactly; every other factor's roots are isolated with Arb balls (53–120-bit), giving a certified enclosure of house^d.

**Cross-checks of completeness.** [Computed]
- Brute force over the whole coefficient box |a_k| ≤ C(n,k)·R^k with numerical roots (`boyd-verify-brute.js`): n = 4, R = 1.3 (4,284 polynomials, 32 with roots in the disc); n = 5, R = 1.2 (298,410; 51); n = 6, R = 1.1 (22,429,918; 50). **Every one of them is among the search's survivors.** Log: `boyd-verify-runs/v3/brute-check.log`.
- Two earlier versions of the pruning (one with the Toeplitz test switched off on ill-conditioned branches, so strictly weaker) produced **identical survivor sets** for every n ≤ 20 that both completed.
- The W-way split reproduces the single-process survivor set exactly (n = 20, 26, 27; md5 of the sorted list for n = 20).
- Reproduction of all of Rhin–Wu's m(n), n ≤ 28 (§2), and of Boyd's family at every 3 ∣ n.

## 2. Rhin–Wu reproduced (radius m(n)·(1 + 2·10⁻⁸), n ≤ 28, 3 ∤ n) [Computed]

For 3 ∣ n ≤ 27 the Boyd-radius run (§3) already gives m(n) = θ₀^{3/(2n)}. Extremal polynomials (coefficients low → high, canonical sign under x ↦ −x):

| n | m(n) found | m(n)^n | Rhin–Wu m(n) | nodes | search s |
|---|---|---|---|---|---|
| 4 | 1.1837518186 | 1.9635530 | 1.18375181 | 75 | 0.0 |
| 5 | 1.1216451786 | 1.7753234 | 1.12164517 | 227 | 0.0 |
| 7 | 1.0928455996 | 1.8617084 | 1.09284559 | 2,185 | 0.0 |
| 8 | 1.0756204773 | 1.7917297 | 1.07562047 | 5,306 | 0.0 |
| 10 | 1.0590775130 | 1.7753234 | 1.05907751 | 30,173 | 0.0 |
| 11 | 1.0571248570 | 1.8424221 | 1.05712485 | 77,322 | 0.0 |
| 13 | 1.0537200174 | 1.9743675 | 1.05372001 | 476,165 | 0.0 |
| 14 | 1.0453925576 | 1.8617084 | 1.04539255 | 766,065 | 0.1 |
| 16 | 1.0371212452 | 1.7917297 | 1.03712124 | 2,476,569 | 0.2 |
| 17 | 1.0393021163 | 1.9257983 | 1.03930211 | 6,693,888 | 0.5 |
| 19 | 1.0364103283 | 1.9728902 | 1.03641032 | 26,353,710 | 1.8 |
| 20 | 1.0291149173 | 1.7753234 | 1.02911491 | 26,757,297 | 1.8 |
| 22 | 1.0281657731 | 1.8424221 | 1.02816577 | 100,767,011 | 6.8 |
| 23 | 1.0293201426 | 1.9438415 | 1.02932014 | 238,316,208 | 16.7 |
| 25 | 1.0232248969 | 1.7753234 | 1.02322489 | 404,969,017 | 28.0 |
| 26 | 1.0265086543 | 1.9743675 | 1.02650865 | 1,285,495,104 | 94.5 |
| 28 | 1.0224444032 | 1.8617084 | 1.02244440 | 2,454,000,180 | 182.9 |

All extremal polynomials agree with Rhin–Wu's Table 2 as reprinted by Stankov (single process, one core). One correction to the reprint: the n = 7 extremal is x⁷ + x⁶ + x³ − x − 1 (the PDF text drops a zero).

## 3. Boyd's bound, degree by degree (radius θ₀^{3/(2n)}) [Computed]

"Survivors": polynomials passing all tests (almost all are products of cyclotomic polynomials). "Non-cyclotomic factors": all lie in Boyd's family. CPU seconds are summed over workers (W = 10–12 for n ≥ 33, one core before).

| n | nodes | survivors | search CPU s | certify s | min house^n over degree-n α |
|---|---|---|---|---|---|
| 1–12 | ≤ 85,395 | ≤ 813 | < 0.1 | < 0.1 | θ₀^{3/2} at n = 3, 6, 9, 12; none below the bound otherwise |
| 15 | 648,298 | 2,525 | 0.1 | 0.13 | θ₀^{3/2} |
| 18 | 4,046,061 | 8,374 | 0.3 | 0.5 | θ₀^{3/2} |
| 20 | 12,683,417 | 16,942 | 0.9 | 1.2 | none ≤ bound |
| 24 | 108,861,186 | 63,804 | 7.3 | 6.1 | θ₀^{3/2} |
| 27 | 499,182,547 | 154,819 | 35 | 18 | θ₀^{3/2} |
| 28 | 818,073,061 | 219,283 | 56 | 27 | none ≤ bound |
| 29 | 1,332,488,542 | 282,273 | 92 | 38 | none ≤ bound |
| 30 | 2,158,028,100 | 395,010 | 149 | 55 | θ₀^{3/2} |
| 31 | 3,476,127,145 | 505,364 | 257 | 76 | none ≤ bound |
| 32 | 5,570,398,771 | 699,728 | 434 | 148 | none ≤ bound |
| 33 | 8,883,093,651 | 890,199 | 977 | 21 (×10) | θ₀^{3/2} |
| 34 | 14,099,038,063 | 1,220,402 | 1,758 | 31 (×10) | none ≤ bound |
| 35 | 22,278,022,911 | 1,544,477 | 2,935 | 40 (×10) | none ≤ bound |
| 36 | 35,049,729,286 | 2,098,606 | 4,907 | 57 (×10) | θ₀^{3/2} |
| 37 | 58,934,220,582 | 2,856,128 | 8,827 | 73 (×12) | none ≤ bound |
| 38 | 79,732,466,411 | 3,299,893 | 13,074 | 102 (×11) | none ≤ bound |
| 39 | 135,189,482,157 | 4,540,586 | 23,445 | 133 (×13) | θ₀^{3/2} |
| 40 | 206,331,690,475 | 5,970,762 | 38,185 | 186 (×14) | none ≤ bound |

Every degree 1–40 is in `boyd-verify-runs/v3/results-boyd.json` (n ≤ 32, single process) or `results-boyd-p.json` (n = 26, 27, 33–40, parallel). In every degree: 0 factors certified below θ₀^{3/2}, 0 undecided (every non-family factor certified strictly above). Growth: ≈ 1.6× nodes per degree.

## 4. New minima n = 29–37 (radius = best known candidate × (1 + 3·10⁻⁸); 2^{1/31}(1 + 10⁻⁹) for n = 31) [Computed]

| n | radius^n | nodes | search CPU s | result |
|---|---|---|---|---|
| 29 | 1.9548246 | 5,464,363,500 | 628 | m(29)^29 = 1.9548246015, Lind–Boyd polynomial, unique |
| 31 | 2 | 16,794,744,347 | 2,510 | m(31) = 2^{1/31}, x³¹ ∓ 2 only |
| 32 | 1.7917297 | 13,542,396,876 | 1,982 | m(32)^32 = 1.7917296995 = m(8)^8, P₈(x⁴) |
| 34 | 1.9257983 | 54,063,297,579 | 9,216 | m(34)^34 = 1.9257982952 = m(17)^17, P₁₇(x²) |
| 35 | 1.7753234 | 51,826,520,887 | 8,544 | m(35)^35 = 1.7753233670 = m(5)^5, P₅(x⁷) |
| 37 | 2 | 274,078,243,628 | 44,042 (14 workers, 72 min wall) | m(37) = 2^{1/37}, x³⁷ ∓ 2 only |

Candidates came from the sparse search (§5). For n = 30, 33, 36, 39 the Boyd-radius run is itself the exact computation.

## 5. Sparse subclass [Computed]

`boyd-verify-sparse.py`: all x^D + ε₁x^k + ε₀ (D ≤ 166) and x^D + ε₂x^j + ε₁x^k + ε₀ (D ≤ 54), ε = ±1. Every non-cyclotomic irreducible factor is certified to have house^d ≥ θ₀^{3/2}, with equality only for Boyd's family; 0 exceptions. The smallest non-family value of house^d seen is 1.7118463, from a degree-6 factor of a trinomial of degree 8 (and its compositions, e.g. the degree-24 factor x²⁴ − x²⁰ + x¹² − x⁸ + 1). Best value per degree d ≤ 28 equals Rhin–Wu's m(d) in every case. For d = 31 and d = 37 the best sparse unit has house^d ≈ 2.020 and 2.017, above x^d − 2.
Records: `boyd-verify-runs/sparse/{tri,quad}.jsonl`.

## 6. Not done (finished 2026-12-10 ≈ 09:15 Vilnius time)

- m(38) (candidate P₁₉(x²), house^38 = 1.9728902; estimated ≈ 70,000 CPU s), m(40) (best sparse candidate 1.7919064 vs P₈(x⁵) = 1.7917297), and Boyd's bound for n ≥ 41 (≈ 60,000 CPU s for n = 41, ×1.6 per degree). All resumable with `boyd-verify-pdriver.js`.
- Whether m(n) = 2^{1/n} for further primes n ≡ 1 (mod 6) (43, …). The sparse search gives best units with house^43 ≈ 2.015 there, so x⁴³ − 2 is the candidate.
- A proof of Boyd's bound for all trinomials (any degree): not attempted; only the finite range D ≤ 166 is checked.
- `FINDINGS.md` was not updated (the brief limited this session to its own new files).

## 7. Gaps, stated plainly

- The pruning uses floating point with wide margins (§1), not interval arithmetic. The brute-force and cross-version checks are the evidence it loses nothing; a fully exact version would redo the Levinson recursion in rational arithmetic.
- Certification is rigorous (exact factorisation, Arb balls). Equality cases are recognised structurally (membership in ±Q(±x^k)); their house^n is not "certified equal", only certified to lie in a 10⁻¹⁶-wide ball around θ₀^{3/2}, which is all the statement needs.
- Rhin–Wu's own paper was not read (AMS bot wall). The comparison uses Stankov's reprint of their Table 2.
- Novelty of m(29)–m(34), in particular m(31) = 2^{1/31}: no source found that states them (searches 2026-12-10), but Rhin–Wu 2007 and Wu 2010 were not read first-hand.
