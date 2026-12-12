# KAPPA-BOUND: a Schinzel–Zassenhaus bound that grows as fewer conjugates leave the unit circle

> 2026-12-08, about 20:00 Vilnius time. Move 2 of `explore/NEXT-TARGET.md`.
> **Read for this file:** `AGENT-ONBOARDING.md`, `explore/NEXT-TARGET.md` (Move 2), `explore/SN-ATTEMPT.md` (all), `explore/REFEREE-SN.md` (κ parts), `explore/PREPRINTS-CHECK.md` (κ parts). Literature as listed in §5.
> **Scripts (Node, run from `explore/`):** `kappa-bound.js` (certificates, table, Salem rows; writes `kappa-bound.json`, log `kappa-bound.log`), `kappa-cert-table.js` (the rounded table of §3, log `kappa-cert-table.log`), `kappa-check.js` (independent checks and break attempts, log `kappa-check.log`; shares no code with `kappa-bound.js` except reading its JSON and calling its `Xstar` for the comparison value in check 4).
> **Labels:** **[Proved]** complete argument here · **[Proved, given J]** proved here from Theorem J of SN-ATTEMPT, which one AI referee checked and no human has · **[Cited]** with source · **[Computed]** a number from a script, with explicit error bounds where stated · **[Opinion]**.

## Verdict

1. **Proved (given Theorem J and Dimitrov's reduction):** if α is a reciprocal algebraic integer of degree n, not a root of unity, and exactly 2k of its conjugates lie off the unit circle (κ = k/n), then
   - **n·log house(α) ≥ ¼·log(n/k)** for every such α (closed form, Corollary K1), and
   - **n·log house(α) ≥ c(κ)** with the certified table of §3: for example c(½) = 0.379, c(0.1) = 0.629, c(0.01) = 1.170, c(10⁻⁴) = 2.333.
   - c(κ) ≥ 0.3794 for every κ, which slightly improves Theorem R's proved 0.37807 (SN-ATTEMPT wrote the larger number as computed only).
   - c(κ) = ¼·log((π − 2)/κ) + o(1) as κ → 0, and the method can give no more than that (§4).
2. **For Salem numbers (k = 1) it says τⁿ ≥ n^{1/4}, i.e. n·log τ ≥ ¼·log n. That is weak and not new in substance.** For a Salem number house = Mahler measure, so every Lehmer-type bound applies directly. Voutier's explicit bounds already beat ours for every degree n ≥ 40 [Computed: ours wins only for even 22 ≤ n ≤ 38], and for small degrees complete computer lists beat everything (Boyd, all degrees ≤ 20 [Cited in Voutier 1996]; Stankov's exact minimum house of reciprocal integers for degree ≤ 34 [Cited, abstract only]). **So the Salem case gives nothing useful.**
3. **Where it is new and best known (as far as I found):** reciprocal α where the share of conjugates off the circle stays bounded below. For fixed κ the bound is a constant above every published uniform constant (Dimitrov's 0.173, shou's 0.372 for reciprocal α) and grows like ¼·log(1/κ). The Lehmer-type route gives n·log house ≥ log M(α)/κ, which tends to 0 for fixed κ as n grows. Our bound is the better of the two for κ above roughly 2·10⁻² at n ≈ 100, and 10⁻³ at n = 10⁶ (table in §5.3).
4. **Novelty:** no κ-dependent or "share of conjugates off the circle" form of the Schinzel–Zassenhaus bound was found (§5). The ingredient is our Theorem J, so this is new exactly if Theorem J is. The search did not reach zbMATH, MathSciNet, Dubinin's book, Smyth's two surveys (PDF only) or Dubickas's 1997 "Algebraic conjugates outside the unit circle".
5. **Interest [Opinion]:** low. It is a three-line corollary of Theorem J plus a careful table. The qualitative statement, "the house bound grows like log(1/κ)", is clean, but it is far from the truth: the conjectured minimum of n·log house over all reciprocal α is about 1.25 [Stankov's Conjecture 1.2, Cited], and Lehmer's conjecture would give about 0.16/κ. It is worth one remark in a paper on Theorem J, not a result on its own.
6. **Checks:** every number in the tables was recomputed by an independent method (quadrature in place of power series, a different λ-search); a direct numerical attack on the hedgehog inequality, which does not use Theorem J's proof, never went below the threshold; 1161 actual reciprocal algebraic integers all satisfy both bounds, the closest at 2.48 times the bound. Details in §6. **Nothing failed.** The one gap is the one already known: Theorem J has been checked by one AI referee and no human.

---

## 1. Setting and what is reused

- α: an algebraic integer of degree n, not 0 and not a root of unity, with reciprocal minimal polynomial P (P(z) = zⁿP(1/z)). R = house(α) > 1 (Kronecker).
- The conjugates are closed under z ↦ 1/z̄. Let 2k be the number of conjugates off the unit circle (k ≥ 1 by Kronecker, k ≤ n/2), and **κ = k/n ∈ (0, ½]**. A Salem number has k = 1.
- x = R^{4n}. Dimitrov's set K = ⋃ⱼ [0, αⱼ²] ∪ [0, αⱼ⁴].
- m(ρ) = 2∫₀^ρ (arcsin s)/s ds on [0, 1], m(1) = π·log 2.

Reused results:
- **(D) Dimitrov's reduction [Cited: Dimitrov 2019, as checked in `explore/DIMITROV-CONSTANT-CHECK.md` §1, §3; restated by Pritsker 2021, Proposition 2].** If P₂ = ∏(z − αⱼ²) is not a perfect square and the capacity d(K) < 1, then α is a root of unity.
- **(J) Theorem J [Proved, given J: `explore/SN-ATTEMPT.md` §3.2, refereed in `explore/REFEREE-SN.md`].** For a capacity-1 hedgehog in the chart, with arc maxima h_k, for every λ > max h_k: (1/n)·Σ_k m(h_k/λ) ≥ 2π·log(λ/(λ − 1)).
- **(S) The spike structure [Proved in SN-ATTEMPT §3.5 and REFEREE-SN; re-derived here].** If d(K) ≥ 1, scale K to capacity 1. Then every arc maximum is h = (spike length/d(K))ⁿ ≤ (spike length)ⁿ, and the distinct spike directions carry at most:
  - k spikes of length ≤ R⁴ (the fourth powers of the k conjugates outside the circle),
  - k spikes of length ≤ R² (their squares),
  - 2(n − 2k) spikes of length 1 (squares and fourth powers of the circle conjugates).
  - The k inside conjugates add nothing: 1/ᾱⱼ is a conjugate on the same ray as αⱼ, so its spikes lie inside the outer ones.
  - Where two spikes share a direction, the arc gets the longer one. So the arcs map injectively into this list, each arc to a spike at least as long as its own. Since m ≥ 0 and m is increasing, Σ_k m(h_k/λ) is at most the same sum over the list.

## 2. The theorem

Define, for X > 1, λ ≥ X and κ ∈ (0, ½],

**Φ(X, λ, κ) = 2π·log(λ/(λ − 1)) − κ·[m(X/λ) + m(√X/λ)] − 2(1 − 2κ)·m(1/λ).**

**Theorem K [Proved, given J and D].** Let α be reciprocal, of degree n, not a root of unity, with κ = k/n. If Φ(X, λ, κ) ≥ 0 for some λ ≥ X, then R^{4n} ≥ X, i.e. **n·log house(α) ≥ ¼·log X.** Define X(κ) as the supremum of such X and **c(κ) = ¼·log X(κ)**.

*Proof.*
1. Suppose x = R^{4n} < X. (If x ≥ X we are done.)
2. Suppose d(K) ≥ 1. Scale to capacity 1. By (S), max h ≤ x < X ≤ λ, so (J) applies with this λ, and by (S) and m increasing:
   2π·log(λ/(λ − 1)) ≤ (1/n)·Σ_k m(h_k/λ) ≤ κ·[m(x/λ) + m(√x/λ)] + 2(1 − 2κ)·m(1/λ).
3. m is strictly increasing and x < X, so the right side is strictly less than κ·[m(X/λ) + m(√X/λ)] + 2(1 − 2κ)·m(1/λ). Hence Φ(X, λ, κ) < 0, a contradiction. So d(K) < 1.
4. If P₂ is not a perfect square, (D) says α is a root of unity: contradiction.
5. If P₂ is a perfect square, then −α is a conjugate of α, and β = α² has degree n/2 with house(β)^{n/2} = Rⁿ. β is reciprocal (1/β is a conjugate) and not a root of unity. The map αⱼ ↦ αⱼ² is two-to-one from the conjugates of α onto those of β (each βᵢ is hit by ±√βᵢ, both conjugates of α), and it preserves being on or off the circle. So β has k off-circle conjugates out of n/2, that is k/2 pairs, and **κ(β) = (k/2)/(n/2) = κ**. By induction on the degree, (n/2)·log house(β) ≥ ¼·log X, which is the claim for α. ∎

(Step 5 is Dimitrov's induction; the only new point is that κ is unchanged, which is what lets a κ-dependent constant pass through it. The base of the induction is a degree where P₂ is not a square, which must occur because the degree halves each time and degree 1 would make α = ±1.)

**Monotonicity in κ [Proved].** For fixed X, λ, Φ is affine in κ with κ-coefficient −[m(X/λ) + m(√X/λ) − 4m(1/λ)]. m is convex with m(0) = 0, so m(tρ) ≥ t·m(ρ) for t ≥ 1; hence the bracket is ≥ (X + √X − 4)·m(1/λ) ≥ 0 when X ≥ 2.5616. **So a certificate (X, λ) at κ₀ with X ≥ 2.5616 is a certificate for every κ ≤ κ₀, and c is non-increasing.** All certificates below have X ≥ 4.55.

**Variant K-real [Proved, given J and D].** If every off-circle conjugate of α is real (Salem numbers, and more generally reciprocal α whose non-unimodular conjugates are real), the R²-spikes lie on the same ray as the R⁴-spikes (α² and α⁴ are both positive reals) and are absorbed. The same proof works with

Φ_real(X, λ, κ) = 2π·log(λ/(λ − 1)) − κ·m(X/λ) − 2(1 − 2κ)·m(1/λ),

and gives c_real(κ) ≥ c(κ). In step 5, squares of reals are real, so the property passes to β. Monotonicity in κ needs X ≥ 4 here; all certificates have X ≥ 10.

## 3. The function c(κ)

**Certified table [Computed, with explicit error bounds; `kappa-cert-table.js`].** c is rounded **down** to three decimals, X = e^{4c}, and one round λ ≥ X is given. The slack Φ(X, λ, κ) > 0 is evaluated twice: with an upper bound on m (power series plus a geometric tail bound, all terms inflated by a relative 10⁻¹²) and a lower bound on the logarithm, and independently by composite Simpson quadrature of 2∫θ·cot θ dθ. Both give the slacks shown, which are 10⁸ or more times larger than double-precision rounding.

| κ | c(κ) ≥ | X = e^{4c} | λ | slack Φ | c_real(κ) ≥ | λ (real) | slack |
|---|---|---|---|---|---|---|---|
| 0.5 | **0.379** | 4.554 | 5.13 | 2.2·10⁻³ | 0.466 | 10.51 | 1.6·10⁻⁴ |
| 0.45 | 0.391 | 4.778 | 5.388 | 2.0·10⁻³ | 0.476 | 10.71 | 5.4·10⁻⁴ |
| 0.4 | 0.405 | 5.053 | 5.705 | 2.3·10⁻³ | 0.488 | 11.09 | 6.5·10⁻⁴ |
| 1/3 | 0.428 | 5.540 | 6.273 | 3.1·10⁻³ | 0.508 | 11.82 | 9.2·10⁻⁴ |
| 0.25 | 0.469 | 6.527 | 7.595 | 1.4·10⁻³ | 0.544 | 14.01 | 2.3·10⁻⁴ |
| 0.2 | 0.504 | 7.508 | 9.021 | 5.6·10⁻⁴ | 0.575 | 16.35 | 5.8·10⁻⁵ |
| 1/6 | 0.534 | 8.466 | 10.39 | 1.1·10⁻³ | 0.602 | 18.43 | 3.0·10⁻⁴ |
| 0.125 | 0.586 | 10.42 | 13.71 | 4.7·10⁻⁴ | 0.649 | 24.22 | 5.1·10⁻⁵ |
| 0.1 | **0.629** | 12.38 | 17.33 | 4.2·10⁻⁴ | 0.688 | 29.84 | 1.3·10⁻⁴ |
| 0.05 | 0.777 | 22.38 | 41.32 | 2.3·10⁻⁴ | 0.824 | 68.15 | 6.8·10⁻⁵ |
| 0.02 | 0.996 | 53.73 | 168.8 | 4.1·10⁻⁵ | 1.028 | 243.7 | 1.9·10⁻⁵ |
| 0.01 | 1.170 | 107.8 | 660.8 | 2.6·10⁻⁶ | 1.193 | 872 | 1.5·10⁻⁶ |
| 0.005 | 1.345 | 217.0 | 1278 | 3.6·10⁻⁶ | 1.362 | 2975 | 1.8·10⁻⁷ |
| 0.001 | 1.753 | 1110 | 9133 | 3.6·10⁻⁷ | 1.760 | 7354 | 7.8·10⁻⁷ |
| 0.0001 | 2.333 | 11294 | 109200 | 2.5·10⁻⁸ | 2.335 | 83120 | 5.7·10⁻⁸ |

- The unrounded values (`kappa-bound.log`) reproduce SN-ATTEMPT §3.5's computed table to 4 decimals at every κ it lists (0.3794, 0.3914, 0.4056, 0.4289, 0.4696, 0.5043, 0.5347, 0.5865, 0.6296, 0.7780, 0.9968). Those values are now **proved** (given J), not only computed; REFEREE-SN item 6 asked for exactly this scan argument.
- **Uniform constant:** by monotonicity, the κ = ½ row covers every κ: **n·log house(α) ≥ 0.379 for every reciprocal non-cyclotomic α** [Proved, given J]. The unrounded certificate gives 0.37942. Theorem R's 0.378072 used λ ↓ x; the gain comes from λ = 1.13·X.
- **What these are not:** this is double-precision arithmetic with stated truncation bounds and margins, not formal interval arithmetic. The margins (≥ 2·10⁻⁸ against rounding of order 10⁻¹⁵) make a rounding failure implausible, but a Lean or interval-arithmetic check was not done.

**Corollary K1 (closed form) [Proved, given J and D].** **c(κ) ≥ ¼·log(1/κ) for all κ ∈ (0, ½], i.e. n·log house(α) ≥ ¼·log(n/k), i.e. house(α) ≥ (n/k)^{1/(4n)}.**

*Proof.*
- **κ ≤ 0.01, by hand.** Take X = 1/κ ≥ 100 and λ = 10X. Use: (arcsin s)/s is increasing, so m(ρ) ≤ 2·arcsin ρ and arcsin t ≤ t·(arcsin t₀)/t₀ for t ≤ t₀; and log(λ/(λ − 1)) > 1/λ.
  - κ·m(X/λ) = κ·m(0.1) ≤ κ·2 arcsin(0.1) = 0.2003348/X.
  - κ·m(√X/λ) with √X/λ = 1/(10√X) ≤ 0.01: ≤ κ·(0.2/√X)·1.0000167 ≤ 0.0200004/X.
  - 2(1 − 2κ)·m(1/λ) ≤ 4·arcsin(1/λ) ≤ (4/λ)·1.0000002 = 0.4000001/X, as 1/λ ≤ 0.001.
  - Right side: 2π·log(λ/(λ − 1)) > 2π/λ = 0.6283185/X.
  - Total left ≤ 0.6203353/X < 0.6283185/X, so Φ(1/κ, 10/κ, κ) > 0 and X(κ) ≥ 1/κ. ∎ (numerically, X·Φ ≥ 0.0165 over κ ∈ [10⁻¹², 10⁻²]; `kappa-check.js` §3a)
- **0.01 ≤ κ ≤ ½, by certificate [Computed, two ways].** On a geometric grid κ₀ = 0.0099 < κ₁ < … ≤ ½ (ratio 1.01 in `kappa-bound.js`, 1.005 in `kappa-check.js`), the point X = max(1/κᵢ, 2.6) is certified at κᵢ₊₁. By monotonicity it is then certified on the whole cell [κᵢ, κᵢ₊₁], where 1/κ ≤ 1/κᵢ. Worst cell: κ·X(κᵢ₊₁) = 1.066 at κ ≈ 0.015. (For κ ≥ 0.22 it also follows from the uniform 0.379 ≥ ¼·log(1/κ).) ∎

So numerically c(κ) ≥ ¼·log(1.066/κ) on all of (0, ½]; I state the clean ¼·log(1/κ).

**Corollary K2 (Salem numbers) [Proved, given J and D].** A Salem number τ of degree n satisfies n·log τ ≥ c_real(1/n) ≥ ¼·log n. Values: n = 10: 0.688; n = 44: 0.999; n = 100: 1.193; n = 1000: 1.761 (`kappa-bound.log`). See §5.2 for why this is not useful.

## 4. Asymptotics, and the ceiling of the method [Proved]

- **Lower:** with λ = sX and s → ∞, the argument of K1 gives X(κ) ≥ (π − 2 − ε)/κ for κ ≤ κ(ε). (The three terms become κX·s·m(1/s) → 2κX, 4/λ·λ, and 2π/λ·λ; the √X term is lower order.)
- **Upper (no choice of λ does better):** m(ρ) ≥ 2ρ, so Φ ≥ 0 at λ ≥ X needs 2κX/λ + 4(1 − 2κ)/λ ≤ 2π·log(λ/(λ − 1)) ≤ 2π/(λ − 1), i.e. κX ≤ πλ/(λ − 1) − 2 + 4κ ≤ π − 2 + 4κ + π/(X − 1).
- So **κ·X(κ) → π − 2 = 1.1416**, and c(κ) = ¼·log((π − 2)/κ) + o(1). The computed κ·X(κ) is 1.24 at κ = 0.1, 1.078 near κ = 0.015 (its minimum), 1.131 at 10⁻⁴, below the ceiling at every row (`kappa-check.log` §3d).
- Reading: the 2π − 4 = 2.28 in the numerator is the gap between Jensen's 2π/λ and the 4/λ charged by the unit spikes. Theorem J cannot see where the unit spikes are, only how many there are.

## 5. What is known (prior-art check)

### 5.1 Searches done (2026-12-08)
- Web searches (6 queries: Schinzel–Zassenhaus with Salem numbers; house versus the number of conjugates outside the circle; Mahler measure versus the number of roots outside; Salem degree bounds; reciprocal SZ with a proportion of conjugates; 2025–2026 preprints).
- Read: abstracts of Pritsker 2021, Voutier 1996, Stankov 2018, Chervonyi–Gukov–Luong 2026, Sac-Épée 2024; the introductions of Pritsker 2021, Voutier 1996 and Stankov 2018 (arXiv HTML).
- Plus REFEREE-SN §6 and PRIOR-ART-2/3, which searched arXiv and MathOverflow for multi-length Dubinin inequalities and found none.
- **Not reached:** zbMATH, MathSciNet, Google Scholar "cited by" for Dimitrov; Smyth's surveys *The Mahler measure of algebraic numbers* (2008) and *Seventy years of Salem numbers* (2015), PDF only (a browser fetch produced download prompts, so I stopped); Dubickas, "Algebraic conjugates outside the unit circle" (1997); Dubinin's 2014 book.

### 5.2 What exists
| Result | What it gives for reciprocal α with share κ off the circle | Source |
|---|---|---|
| Schinzel–Zassenhaus 1965 | house > 1 + 4^{−(s+2)}, s = number of complex-conjugate pairs. Depends on conjugate structure, but on non-real conjugates, not on off-circle ones | [Cited, Voutier 1996 intro](https://arxiv.org/abs/1211.3110) |
| Dimitrov 2019 | n·log house ≥ (log 2)/4 = 0.173; (log 2)/2 = 0.347 when no conjugate is on the circle (κ = ½) | [Cited, Pritsker 2021 §1](https://arxiv.org/abs/2101.06710) |
| Pritsker 2021 | 0.4407 when no conjugate is on the circle (κ = ½ only) | [Pritsker 2021, Thm 1](https://arxiv.org/abs/2101.06710) |
| shou, November 2026 (unrefereed) | 0.372 for all reciprocal α, flat in κ | `explore/PREPRINTS-CHECK.md` |
| Matveev | house ≥ exp(3·log(n/2)/n²) for reciprocal α, n ≥ 6, so n·log house ≥ 3·log(n/2)/n → 0 | [Cited, Stankov 2018 Thm 1.3](https://arxiv.org/abs/1806.06424) |
| Voutier 1996 | log M(α) > ¼(log log n/log n)³ (n ≥ 2); > 2/(log 3n)³; constant 0.56 in place of ¼ for 22 ≤ n ≤ 190. Since log M ≤ k·log R: **n·log house ≥ log M/κ** | [Voutier, Acta Arith. 74](https://arxiv.org/abs/1211.3110) |
| Dubickas 1993 | house > 1 + (64/π² − ε)(log log n/log n)³/n for n ≥ n(ε) | [Cited, Voutier 1996 intro] |
| Boyd; Stankov 2018 | all α of degree ≤ 20 with M ≤ 1.3 (none below Lehmer's 1.17628); exact minimum house of reciprocal α for degree ≤ 34; conjecture: the minimum of n·log house over reciprocal α is 8·log σ = 1.2511 for n = 2^j ≥ 8 | [Cited, Voutier 1996; Stankov 2018 abstract and §1](https://arxiv.org/abs/1806.06424) |
| Lists of small Salem numbers | complete below 1.3 up to degree 44 (reported by a search summary; not read) | [Cited at second hand](https://arxiv.org/abs/2409.11159) |

**No source found states a Schinzel–Zassenhaus bound that depends on the share of conjugates off the unit circle, or one that grows as that share shrinks.** The nearest relatives are Schinzel–Zassenhaus 1965 (non-real conjugates) and the trivial route through Mahler measure (house^k ≥ M).

### 5.3 Comparison [Computed, `kappa-check.log` §6]
- **Against the uniform constants:** c(κ) ≥ 0.379 > 0.372 (shou) > 0.173 (Dimitrov) for every κ, and the gap grows as κ shrinks.
- **Against Lehmer-type bounds** (log M/κ with Voutier's explicit bounds): Theorem K is larger once κ exceeds about
  - 3.2·10⁻² at n = 22 (so already for k = 1),
  - 2.2·10⁻² at n = 100 (k ≥ 3),
  - 1.8·10⁻² at n = 190 (k ≥ 4),
  - 4.0·10⁻³ at n = 1000 (k ≥ 4),
  - 1.0·10⁻³ at n = 10⁶,
  - 4·10⁻⁴ at n = 10⁹.
  - For fixed κ it wins for all large n, since log M/κ → 0 there. For fixed k (bounded number of off-circle conjugates) Lehmer-type bounds win for large n.
  - These thresholds use only the closed form c ≥ ¼·log(1/κ) (or 0.379), so they are conservative.
- **Salem numbers (k = 1):** ours beats Voutier's explicit bounds only for even 22 ≤ n ≤ 38. For n ≤ 34, Stankov's exact minima (and for n ≤ 20 Boyd's lists) are stronger; the second-hand "complete to degree 44" lists would cover the rest of the window. **So for Salem numbers the bound is never the best available, if the degree-44 claim holds; at most it covers degrees 36–38 [Opinion on the lists I did not read].**
- **Against the truth:** the smallest n·log house found among 1161 actual reciprocal integers was 1.248 (x¹⁰ + x⁹ − x⁵ + x + 1, κ = 0.2, where c = 0.504); Stankov's conjectured minimum over all reciprocal α is 1.2511 (x⁸ + x⁵ + x⁴ + x³ + 1, κ = 0.25, where c = 0.469, computed here). The bound is a factor 2.5–2.7 below the truth in the cases that can be checked.

## 6. Independent checks and break attempts (`kappa-check.js`)

| # | Check | Method (independent of `kappa-bound.js`) | Result |
|---|---|---|---|
| 1 | m: value, convexity, the elementary bounds 2ρ ≤ m(ρ) ≤ min(ρπ log 2, 2 arcsin ρ) used in §3–§4 | 20-point Gauss–Legendre on 32 panels of θ·cot θ | m(1) = π log 2 to 2·10⁻¹⁵; series bound is ≥ quadrature everywhere on (0, 1]; convex; both bounds hold ✔ |
| 2 | X(κ) at 14 values of κ | the "for all x < X some λ > x works" form, quadrature m, cubic λ grid, bisection | agrees within 6·10⁻⁶ relative (the independent value is always slightly lower, as a coarser λ grid should give) ✔ |
| 3 | SN-ATTEMPT §3.5 table | compare | all 9 values to 4 decimals ✔ |
| 4 | Corollary K1, κ ≤ 0.01 | the hand certificate evaluated at κ = 10⁻² … 10⁻¹² | min X·Φ = 0.0165 > 0 (hand bound 0.0080) ✔ |
| 5 | Corollary K1, 0.0099 ≤ κ ≤ ½ | 787 cells of ratio 1.005, quadrature m | all certified, min slack 7.7·10⁻⁴ ✔ |
| 6 | κ-coefficient ≥ 0 (monotonicity) | 20 000 random (X ≥ 2.57, λ ≥ X) | never negative ✔ |
| 7 | The ceiling κX ≤ π − 2 + 4κ + π/(X − 1) | all table rows | holds ✔ |
| 8 | **Break attempt: the inequality itself, without Theorem J's proof.** Capacity-1 charts (atoms and weights free, Σq = 2n) with the reciprocal spike pattern: minimise x = max(h₍₁₎, h₍ₖ₊₁₎²) subject to h₍₂ₖ₊₁₎ ≤ 1 (and x = h₍₁₎ subject to h₍ₖ₊₁₎ ≤ 1 for the real variant) | Nelder–Mead, 25 restarts × 3000 steps, 10 (n, k) pairs with n ≤ 10, both variants | smallest x found is always above X(k/n): ratios 1.30–12.0 (see log). At (n, k) = (2, 1) it finds x = 5.946, i.e. ¼·log x = 0.4457, the Conjecture A value, as REFEREE-SN also saw. No counterexample ✔. Local search only; supporting evidence |
| 9 | **Break attempt: actual algebraic integers.** Random palindromic monic polynomials, degree 4–20, coefficients in [−2, 2], kept if irreducible mod some prime ≤ 97 (Rabin's test; proves irreducibility over ℚ) and house > 1 + 10⁻⁶; plus Lehmer's polynomial and x⁴ − x³ − x² − x + 1 | Aberth root-finder; κ counted from |root| ≠ 1 (tolerance 10⁻⁷) | 1161 polynomials; every one satisfies n·log house ≥ c(κ) (using the certified c at the next table κ above) and ≥ ¼·log(n/k). Closest: ratio 2.475 ✔ |
| 10 | Salem crossover with Voutier | c_real(1/n) versus n·max(Voutier forms) for even n ≤ 400 | ours larger exactly for 22 ≤ n ≤ 38 |

A bug found and fixed during the loop (not a mathematical failure): the first run of check 5 used X = 1/κ for κ > 0.39, where X < 2.56 and the monotonicity lemma does not apply; the check now uses X = max(1/κ, 2.6), legitimate because X(κ) ≥ 4.55 everywhere. The first run of check 8 also mishandled the case with no unit arcs (n = 2k); fixed.

## 7. Gaps, stated plainly
1. **Theorem J** (SN-ATTEMPT §3.2) is proved by one AI agent and checked by one AI referee. Everything here is conditional on it. No human has read it.
2. **Dimitrov's reduction** is cited, as in SN-ATTEMPT; the κ-preservation in the induction step is new here and written out in §2 step 5.
3. The table is careful floating point, not interval arithmetic or Lean. The closed form K1 for κ ≤ 0.01 is by hand; for 0.01 ≤ κ ≤ ½ it rests on the computed grid.
4. Prior art: the sources in §5.1 marked "not reached".

## 8. What would make it worth more [Opinion]
- Nothing here changes the picture for Lehmer or Salem numbers. The honest use is a remark in a write-up of Theorem J: "the reciprocal constant is not flat: it grows like ¼·log(1/κ)".
- A sharper version would need a Jensen test function that sees where the unit spikes sit (they have length exactly 1, and Theorem J only uses their number), which is the same obstacle as SN-ATTEMPT §6.
