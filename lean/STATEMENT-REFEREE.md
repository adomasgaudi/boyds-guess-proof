# STATEMENT-REFEREE: do the frozen Lean statements say what we claim in words?

> 2026-12-09 00:20 Vilnius time. Session "Referee - Lean Statements" (senior under "Orchestrator - Two"). Brief: `board/QUEUE.md`, "Referee - Lean Statements" (#2 plus the 23:30 additions).
> I did not write, freeze or prove any of these statements. I read only; nothing under `lean/` was edited except this file and `lean/statement-referee.js`.
> **Labels:** [Lean] checked by running Lean here · [Script] `node lean/statement-referee.js` (reruns, deterministic, prints `ALL CHECKS PASS`) · [Hand] my own reading · [Cited] from the named file.

## Flags (read first)

**No statement is wrong. None is vacuous. No flaw affects the assembly of `house_ge_doubled`.** Four caveats, none of which changes a verdict:

1. **`house_ge_doubled` is not proved yet** (`lean/ASSEMBLY.md`, status 00:10: IN PROGRESS). Its statement is faithful; nobody may say "the doubled constant is checked in Lean" until ASSEMBLY shows the passing check.
2. **`house_ge_doubled` does not imply lean-eval's `dimitrov`.** Lean-eval divides by d, the number of *distinct arguments* of the conjugates; ours divides by the degree n. For a totally positive α, d = 1, and 2^(1/4) beats 2^(1/(2n)) once n ≥ 3. Example [Script]: x³ − 6x² + 9x − 1 (roots 3.53, 2.35, 0.12), n = 3, d = 1: lean-eval's bound is 1.1892, ours 1.1225. So "we doubled the constant in the lean-eval statement" would be false. "Doubled the constant in Dimitrov's theorem as he states it (with the degree)" is true. Already recorded in `FREEZE-DOUBLED.md` §3 row 4; confirmed here.
3. **`he_product_ineq` (frozen) is a special case** of He's Theorem 1.1 (distinct points, no zⱼz̄ₖ = 1). The full, hypothesis-free form is also proved, as `GodelMonodromy.He.he_inequality`, but it is not in `comparator.json`. Say "a special case was frozen; the full form is proved too", not "Theorem 1.1 as frozen".
4. **The paper is stale or loose in two places** (`paper/main.tex`; I did not edit it):
   - line 76 says the machine check is work in progress and "Nothing of it is finished". He's leg and Theorem J are now proved in Lean; `house_ge_doubled` is not.
   - lines 94 and 288 state He's bound for "every non-reciprocal algebraic integer" without "α ≠ 0". With Lean's (and He's) definition, α = 0 counts as non-reciprocal (its minimal polynomial is x and the reverse of x is 1 ≠ ±x) and has house 0, so the sentence needs "nonzero". He's preprint and the Lean statement both have α ≠ 0. Trivial, but a number theorist would notice.

`theorem_J` was frozen by the session that proved it (the freezer-is-not-the-prover rule was not met). I checked it independently below: it says what SN-ATTEMPT (J) and the paper's Claimed result J say, in a slightly more general form, and it is the form Theorem R and the assembly need.

## Axioms [Lean]

`#print axioms`, run 2026-12-09 ~00:10 with `lake env lean` on a scratch file importing the built modules:

| Theorem | Axioms |
|---|---|
| `GodelMonodromy.SchinzelZassenhaus.he_product_ineq` | `propext`, `Classical.choice`, `Quot.sound` |
| `GodelMonodromy.SchinzelZassenhaus.house_ge_of_not_reciprocal` | same three |
| `GodelMonodromy.SchinzelZassenhaus.house_ge_of_not_unit` | same three |
| `GodelMonodromy.TheoremJ.theorem_J` | same three |
| `house_ge_doubled` | **not proved** in `GodelMonodromy` (only the `sorry` in `Challenge/DoubledSZ.lean`); no axiom check possible |

`He.lean` was edited at 23:29 (docstrings, per `ASSEMBLY.md`) after its build output (20:38), so I also compiled a copy of the current `He.lean` with the axiom prints appended: no errors, no `sorry`, same three axioms. `scripts/check_frozen.sh`: `FROZEN: OK (8 files unchanged)`. I did not rerun `lake comparator`; the `#check` output of the four proved theorems is identical to the frozen text (below), and HE-LEG / THEOREM-J-LEG report comparator PASS.

## Statement table

| Statement / definition | Lean, read back as | Source says | Differences | Verdict | How tested |
|---|---|---|---|---|---|
| **def** `NumberField.house α` | `‖canonicalEmbedding K α‖`, sup norm over all ring maps σ : K → ℂ, i.e. max_σ \|σ α\| [Lean `#print`] | house = max \|αᵢ\| over the conjugates | Each conjugate occurs [K:ℚ(α)] times among the σ; the max is unchanged. K arbitrary: no effect | faithful | Hand; Script computes house from roots |
| **def** `IsIntegral ℤ α` | α is a root of a monic integer polynomial | algebraic integer | none | faithful | Hand |
| **def** `(minpoly ℤ α).natDegree` | degree of the monic minimal polynomial over ℤ | degree n = [ℚ(α):ℚ] | equal for integral α (Gauss; `Assembly.lean` `natDegree_eq_card` uses it). Not lean-eval's d (caveat 2) | faithful | Hand |
| **def** `Polynomial.reverse` | reflect P in its natDegree; equals xⁿP(1/x) when P(0) ≠ 0, which holds for α ≠ 0 | P* = xⁿP(1/x) | for α = 0, reverse X = 1 (hence α ≠ 0 needed; it is a hypothesis) | faithful | Script: x−1 anti-reciprocal, x+1, x²+x+1, Lehmer reciprocal, golden non-reciprocal |
| **def** `IsOfFinOrder α` | ∃ k ≥ 1, αᵏ = 1 | root of unity ("cyclotomic" α) | none | faithful | Script: x−1, x+1, x²+x+1, x⁴+1 excluded, and the bound fails for them, so the hypothesis is needed |
| **def** `¬IsUnit ((minpoly ℤ α).coeff 0)` | constant term ∉ {1, −1} | \|N(α)\| ≥ 2 | constant term = ±N(α); nonzero since α ≠ 0 | faithful | Script: x²−2 |
| **def** `(2:ℝ) ^ ((1:ℝ)/(2*n))` | real power; elaborates as `2 ^ (1 / (2 * ↑natDegree))` in ℝ [Lean `#check`] | 2^(1/(2n)) ⇔ n·log house ≥ (log 2)/2 | n ≥ 1 for integral α, so no 1/0 junk | faithful | Lean `#check` |
| **def** m(ρ) in `theorem_J` | `∫ s in 0..ρ, 2 / s * arcsin s` | m(ρ) = 2∫₀^ρ arcsin(s)/s ds | Lean's 2/0 = 0 at the single point s = 0: measure zero. ρ = M k/λ ∈ [0, 1), since 0 = H(τ k) ≤ M k < λ | faithful | Script: m(1⁻) = π log 2 |
| `he_product_ineq` | n ≥ 1, distinct z₀…z_{n−1} ∈ ℂ, zⱼz̄ₖ ≠ 1 for all j, k (so also \|zⱼ\| ≠ 1): ∏_{j,k}\|1 − zⱼz̄ₖ\| ≤ ∏ⱼ \|1 − \|zⱼ\|^{2n}\| | He Thm 1.1: same inequality for **any** z₁…zₙ, diagonal included (`he-referee.md`) | special case: extra hypotheses (distinct, no zⱼz̄ₖ = 1, n ≥ 1); `ℕ` power 2n; product over all ordered pairs, diagonal included, as in He | **faithful, special case** (caveat 3); full form proved as `He.he_inequality` | Script: 20,000 random cases, max log(LHS/RHS) = 8.5·10⁻¹³ (rounding; equality at n = 1) |
| `house_ge_of_not_reciprocal` | number field K, α ∈ K algebraic integer, α ≠ 0, P = minpoly, P* ≠ P and P* ≠ −P ⇒ house α ≥ 2^(1/(2n)) | He Cor. 4.3: non-reciprocal algebraic integer α ≠ 0 of degree n ⇒ house ≥ 2^(1/(2n)) | none. "P* ≠ ±P" is the standard meaning of non-reciprocal for irreducible P (1/α conjugate ⇔ P* = ±P). Covers non-units too, as He's does | **faithful** | Script: plastic, x³+x²−1 (closest: n·log house 0.4218 vs 0.3466), golden, x²−2, x³−6x²+9x−1; both hypotheses needed (x−1 anti-reciprocal, x+1 reciprocal, both violate the bound) |
| `house_ge_of_not_unit` | α ≠ 0 algebraic integer, constant term of P not ±1 ⇒ house ≥ 2^(1/(2n)) | classical: \|N(α)\| ≥ 2 ⇒ houseⁿ ≥ 2 | deliberately weaker than the truth 2^(1/n) (docstring says so). Redundant: proved by reducing to the previous statement | **faithful, deliberately weak** | Script: x²−2 |
| `house_ge_doubled` | α ≠ 0 algebraic integer, not a root of unity ⇒ house ≥ 2^(1/(2n)), n the degree | Dimitrov 2019 with (log 2)/4 replaced by (log 2)/2; paper Remark `rem:combine` line 289 | not lean-eval's d-form (caveat 2). Hypotheses are exactly Dimitrov's; not vacuous (golden ratio satisfies them) | **faithful, NOT PROVED yet** (caveat 1) | Script: all 8 non-root-of-unity examples satisfy it; the 4 roots of unity and α = 0 violate it, so each hypothesis is needed |
| `theorem_J` | points w_j on \|w\| = 1 (repeats allowed), real weights q_j > 0, Σq = 2n (n real, hence > 0); H(θ) = ∏\|e^{iθ} − w_j\|^{q_j}; τ₀ < … < τ_m = τ₀ + 2π all zeros of H, no zero inside an arc; M_k ≥ H on arc k; λ > every M_k ⇒ 2π log(λ/(λ−1)) ≤ (1/n) Σ_{k<m} m(M_k/λ) | SN-ATTEMPT §3.2 (J) and paper Claimed result J: capacity-1 hedgehog in the chart, distinct points, arc maxima h_k, λ > max h_k ⇒ (1/n) Σ m(h_k/λ) ≥ 2π log(λ/(λ−1)) | Lean is **more general**: caps instead of maxima (equivalent, since m is increasing: take M_k = h_k); no capacity normalisation (the chart H is all the proof uses); repeated points allowed; n any positive real (paper: "normalization n is free"). Indexing arcs by τ : ℕ → ℝ with hzero for k ≤ m forces m = number of distinct points. λ > 1 is not a hypothesis but is automatic: mean of log H is 0, so max H > 1 | **faithful (slightly stronger than the paper's statement)** | Script: one point (n = 0.05, 0.5, 1, 3), two antipodal points, unequal weights, repeated points, λ < 2 (n = 0.2), λ from just above max H to 100·max H, 300 random configurations: min slack ≥ 0; equality cases at λ ↓ 2 for the regular 2n-gon reproduce Dubinin (slack 0.00000); control with caps below the true maximum gives slack −6.53, so the cap hypothesis matters |

## Is `theorem_J` what the assembly needs? (brief item 3)

Yes [Hand]. Theorem R (paper lines 264–270; SN-ATTEMPT §3.5) applies (J) in the chart with normalisation n = degree, caps x, √x, 1 for three groups of arcs, and λ just above x. `theorem_J` takes any real caps `M : ℕ → ℝ` and any λ above all of them, so caps exp(n·(L + w_k)) or exp(n(c + log T k)) (ASSEMBLY 2a) fit directly, with weights q = n·p. [Script] reproduces the Theorem R contradiction shape at x = 4.4 < x_r*, κ = ½: (1/n)Σm = 1.5720 < 2π log(λ/(λ−1)) = 1.6200.

Two things the prover must still build, neither a statement flaw: (a) the τ sequence (sorted distinct zero angles, one turn) from the vendored configuration; (b) the bridge from the chart's pot (weights summing to 2) to the product H (`PotBound.exp_pot_eq_prod`, named in ASSEMBLY 2a). Nothing is missing from the statement.

## Plain-English readings (for the paper and the post)

- **He's inequality (frozen form).** For distinct complex numbers z₁,…,zₙ, none with zⱼ·conj(zₖ) = 1, the product of |1 − zⱼ·conj(zₖ)| over all ordered pairs (j, k), the pairs with j = k included, is at most the product of |1 − |zⱼ|^{2n}|. Our Lean file also proves it with no hypotheses at all, as He states it.
- **Non-reciprocal leg.** If α ≠ 0 is an algebraic integer of degree n whose minimal polynomial P is not ± its own reverse xⁿP(1/x), then some conjugate of α has absolute value at least 2^{1/(2n)}; equivalently n·log house(α) ≥ (log 2)/2. This is He's Corollary 4.3, checked in Lean.
- **Non-unit leg.** If α ≠ 0 is an algebraic integer of degree n whose norm is not ±1, then house(α) ≥ 2^{1/(2n)} (the truth is 2^{1/n}; the weaker form is all the assembly needs).
- **Doubled Schinzel–Zassenhaus (not yet proved in Lean).** Every nonzero algebraic integer of degree n that is not a root of unity has house(α) ≥ 2^{1/(2n)}, twice Dimitrov's constant (log 2)/4 in n·log house. The n is the degree, as in Dimitrov's paper; it is not the stronger lean-eval form, which divides by the number of distinct arguments of the conjugates.
- **Theorem J.** Put points on the unit circle with positive weights summing to 2n, and let H(θ) be the weighted product of distances from e^{iθ} to the points. The points cut the circle into arcs; bound H on arc k by M_k. Then for every λ larger than all M_k, 2π·log(λ/(λ−1)) ≤ (1/n)·Σ_k m(M_k/λ), where m(ρ) = 2∫₀^ρ arcsin(s)/s ds. With 2n arcs all bounded by M and λ ↓ M it gives M ≥ 2, the Konyagin–Lev / Dubinin bound.

## What I did not do

- Did not reread He's PDF; the source wording is from `he-referee.md` (an AI referee's transcription) and `explore/PREPRINTS-CHECK.md`.
- Did not rerun `lake comparator` (it would rebuild modules while "Lean - Assemble Doubled Constant" is building; ASSEMBLY warns that parallel builds ran the PC out of memory).
- Did not check `Assembly.lean`'s conditional theorem: it does not compile yet (needs the port), and it is not a frozen statement.
