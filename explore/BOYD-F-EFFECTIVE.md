# BOYD-F-EFFECTIVE: an explicit threshold N(j) in Theorem F

> 2026-12-10, Vilnius time. Session started from the overnight Boyd session. Brief: make N(j) in Theorem F (`BOYD-S-J2.md` §3) effective, above all N(2); if N(2) ≤ 40, BOYD-VERIFY's range would close j = 2.
> **Scripts** (math venv: `%USERPROFILE%\.claude\math-venv\Scripts\python.exe`, run from `explore/`): `boyd-f-eff-bound.py` (Lemma E exactly, the analytic bound in Arb ball arithmetic, the search for N(j); `python boyd-f-eff-bound.py lm 2`); `boyd-f-eff-check.py` (sanity checks). Logs: `boyd-f-eff-bound-lm.log`, `boyd-f-eff-check.log`.
> **Labels:** **[Proved]** complete argument here (one author, no referee) · **[Cited]** · **[CAP]** computer-assisted proof (exact rationals + Arb balls) · **[Computed]** floating point · **[Conjecture]** · **[Opinion]**.
> Notation as in BOYD-REDUCTION / BOYD-S-J2: α a non-reciprocal algebraic integer of degree n, P its minimal polynomial, P\*(z) = zⁿP(1/z), j inside / k = n − j outside the circle, R = house(α), c = n·log R, M = M(α), θ₀ = 1.3247179572, **B₀ = (3/2)·log θ₀ = 0.4217994**.

## Verdict

1. **Theorem F is now effective [Proved + CAP].** Every non-reciprocal α with exactly j conjugates inside the unit circle and degree n ≥ N(j) satisfies Boyd's bound n·log house(α) ≥ B₀, where

| j | 1 | **2** | 3 | 4 | 5 | 6 | 8 |
|---|---|---|---|---|---|---|---|
| N(j) | 967 | **9 353** | 38 162 | 108 371 | 234 226 | 447 135 | 1 239 249 |
| radius r used | 0.948 | 0.977 | 0.987 | 0.991 | 0.993 | 0.995 | 0.996 |

   (each entry: one radius r from a 61-point grid, an exact rational Lemma-E value and an Arb-certified upper bound, `boyd-f-eff-bound-lm.log`). Growth is about j^3.5 over this range [Computed fit; no formula in j is proved].
2. **j = 2 is not closed.** Boyd's bound now holds for j = 2 when n ≤ 40 (BOYD-VERIFY [Computed]) and when n ≥ 9 353 (this file). **The range 41 ≤ n ≤ 9 352 is open.** N(2) ≤ 40 is out of reach of this method, and not by a small factor (§5).
3. **The key new ingredient [Proved]:** we do not need Bilu's theorem or the discriminant. The **resultant Res(P, P\*)** is a non-zero integer, because α is non-reciprocal. Expanding log|1 − αᵢᾱₗ| in powers of 1/(αᵢᾱₗ) gives an exact energy identity. It bounds Σₖ |Tₖ|²/k ≤ n·W, with Tₖ = Σ_out αᵢ^{−k} and W ≈ 2c + 2(j−1)·log 2 (§2, Step A). That is O(n) instead of Bilu's O(n log n), and every constant is explicit.
4. **Second ingredient [Proved, classical]:** the Lebedev–Milin inequality ‖e^f‖²_{H²} ≤ exp(Σ k|f̂ₖ|²) (proof included). It replaces "sup of the Poisson integral" by an L² quantity and lowers N(2) from 7.6·10⁵ (sup version, same file) to 9 353.
5. **Checks [Computed, 0 failures]:** Lebedev–Milin on 300 random series; Lemma E against brute force; every inequality of the chain on actual units (z^n + 1 − z² − z⁴, z^n + 1 + z − z², z^n + 1 − z⁶ − z⁸, z^n − z² − 1, x⁶ + x⁴ − 1; n up to 120). Each bound holds, with a lot of room at small n.

---

## 1. Statement

**Theorem F_eff.** Let j ≥ 1 and N = N(j) from the table. If α is a non-reciprocal algebraic integer of degree n ≥ N with exactly j conjugates in |z| < 1, then n·log house(α) ≥ B₀. [Proved (§2–§3) + CAP (the inequality L(r, ρ₀) > exp(Λ_N(r)) at one rational r, `boyd-f-eff-bound.py`).]

Non-units have n·log house ≥ log 2 > B₀ (BOYD-REDUCTION Lemma 2). So assume α is a unit. Then P(0) = ±1, no conjugate lies on |z| = 1 (Lemma 3 there), and we suppose c < B₀ to reach a contradiction. Write αᵢ = ρᵢuᵢ (|uᵢ| = 1), δᵢ = log ρᵢ ∈ (0, c/n] for the k outside roots, and β_b for the j inside roots. **Smyth [Cited]:** M ≥ θ₀. Hence ∏|β_b| = 1/M ≤ 1/θ₀, and **min|β_b| ≤ ρ₀ := θ₀^{−1/j}** (ρ₀ = 0.7549, 0.8688, 0.9105, 0.9321 for j = 1, …, 4).

## 2. The analytic upper bound [Proved]

**Step A (resultant energy).** P is irreducible and P\* ≠ ±P, so Res(P, P\*) = ∏ᵢ P\*(αᵢ) = ∏_{i,l}(1 − αᵢα_l) is a non-zero integer, and Σ_{i,l} log|1 − αᵢα_l| ≥ 0. Complex conjugation permutes the roots (preserving inside/outside), so this equals Σ_{i,l} log|1 − αᵢᾱ_l|. Split it:
- *out × out (exact):* for |x|, |y| > 1, log|1 − xȳ| = log|x| + log|y| − Re Σ_{k≥1} (xȳ)^{−k}/k. Summing gives **2k·log M − Σ_k |T_k|²/k**, with T_k := Σ_out αᵢ^{−k}.
- *in × in:* −Σ_k |Σ_b β_b^k|²/k ≤ 0.
- *cross terms:* 2Σ_b Σ_out log|1 − αᵢβ̄_b|. For β_b with R|β_b| < 1, the inner sum is −Re Σ_k β̄_b^k S_k/k with S_k = Σ_out αᵢ^k. Also |S_k − T_k| ≤ 2Σᵢ sinh(kδᵢ) ≤ 2n·sinh(kc/n), by convexity and Σδᵢ = log M ≤ c. With ℓ(ρ) = √(−log(1−ρ²)) and Cauchy–Schwarz, the sum is ≤ ℓ(ρ₀)·√X + κ, where X = Σ|T_k|²/k and κ = n·log[(1 − ρ₀e^{−c/n})/(1 − ρ₀e^{c/n})] (→ 2cρ₀/(1−ρ₀)). Apply this to the smallest inside root. For the other j − 1 roots use the crude bound log|1 − αᵢβ̄| ≤ log(1 + R).
  Hence X ≤ a + 2ℓ√X, with a = 2nc + 2κ + 2n(j−1)log(1+R). So **X ≤ (ℓ + √(ℓ² + a))² =: n·W**. Alternative, also valid: W ≤ 2c + 2[(j−1)log(1+R) + log(1 + R/θ₀)] (all cross terms crude, with ∏|β| ≤ 1/θ₀ and convexity). The script uses the smaller of the two.

**Step B (moments).** Put A_k = Σ_out ū_i^k. Then |A_k − T_k| ≤ Σ(1 − ρᵢ^{−k}) ≤ k·log M ≤ kc.

**Step C (the Blaschke factor).** g := P/P\* ∈ ℤ[[z]] (P\*(0) = 1), with g(0) = P(0) = ±1 and radius of convergence 1/R. As in BOYD-S-J2 §3, |g| = |B|/|h|. Here B is the Blaschke product over the β_b (|B| ≤ 1), and h is the Blaschke product with zeros ζᵢ = 1/ᾱᵢ. For |z| = r < 1/R the exact expansion is
  −log|b_ζᵢ(z)| = δᵢ + 2Re Σ_k (z ūᵢ)^k sinh(kδᵢ)/k ≤ δᵢ·P(z, φᵢ) + E₁(δᵢ, r),
  where P(z, φ) = 1 + 2Re Σ(zū)^k is the Poisson kernel and E₁(δ, r) = log[(1 − re^{−δ})/(1 − re^{δ})] − 2δr/(1−r). E₁ is convex with E₁(0) = 0, so Σᵢ E₁(δᵢ) ≤ n·E₁(c/n). Since P > 0 and δᵢ ≤ c/n,
  **log|g(z)| ≤ c + Re F(z) + n·E₁(c/n, r)**, with F(w) = (2c/n)Σ_k A_k w^k.

**Step D (Lebedev–Milin) [Proved; classical, Duren, *Univalent Functions* §5.1].** If f = Σ_{k≥1} a_k w^k and e^f = Σ b_k w^k, then Σ|b_k|² ≤ exp(Σ k|a_k|²). *Proof:* k·b_k = Σ_{m=1}^k m·a_m·b_{k−m}. Cauchy–Schwarz gives |b_k|² ≤ (1/k)Σ m·(m|a_m|²)·|b_{k−m}|². Let C_k be the coefficients of exp(Σ m|a_m|² w^m); they satisfy k·C_k = Σ m·(m|a_m|²)·C_{k−m}. By induction |b_k|² ≤ C_k, so Σ|b_k|² ≤ Σ C_k = exp(Σ m|a_m|²). ∎
  Apply it with f(w) = F(rw). Parseval then gives
  **Σ_m g_m² r^{2m} ≤ exp(Λ_n(r)),  Λ_n(r) = 2c + 2n·E₁(c/n, r) + (4c²/n²)·(√(μ(r)·n·W) + c·√(s₃(r)))²,**
  with μ(r) = max_k k²r^{2k} and s₃ = Σ k³r^{2k} = x(1+4x+x²)/(1−x)⁴ (x = r²). (Minkowski with Step B: Σ k r^{2k}|A_k|² ≤ (√(Σ k r^{2k}|T_k|²) + √(Σ k³r^{2k}c²))², and Σ k r^{2k}|T_k|² ≤ μ·X.)
  Every term of Λ_n is non-increasing in n and non-decreasing in c. So the bound at (N, c = B₀) covers all n ≥ N and all c < B₀.

## 3. The integrality lower bound (Lemma E) [Proved]

**Lemma E.** Let g ∈ ℤ[[z]] with g(0) = ±1, convergent at some β with g(β) = 0 and |β| ≤ ρ < r² < 1. Then Σ g_m² r^{2m} ≥ L(r, ρ) := 1 + min{Σ_{m≥1} x_m² r^{2m} : x_m ∈ ℤ_{≥0}, Σ x_m ρ^m ≥ 1}.
*Proof.* 1 = |Σ_{m≥1} g_m β^m| ≤ Σ|g_m|ρ^m. ∎
The minimum is computed exactly by depth-first search in exact rationals (ρ rounded up, which only lowers L). It is valid because x² ≥ x and the cost per unit of value at index ≥ m is ≥ (r²/ρ)^m, an increasing quantity. Brute force over ≤ 3 terms agrees [Computed]. Optimal shapes: 1 + z + z⁵ (j = 1, r = 0.948: L = 2.48495); **1 + z + z¹⁴ (j = 2, r = 0.977: L = 2.47578)**; 1 + z + z²⁵ (j = 3).
**Proof of Theorem F_eff.** g has the zero β_min, with |β_min| ≤ ρ₀ < 1/R. Combine Lemma E with Step D: L(r, ρ₀) ≤ exp(Λ_N(r)). For j = 2, N = 9 353, r = 977/1000 the script certifies exp(Λ_N) = 2.4757699 < L = 2.4757811, a contradiction. (At N − 1 the inequality fails, so N(2) is sharp *for this method at this r*.) ∎

## 4. Checks [Computed]

`boyd-f-eff-check.log`: (1) Lebedev–Milin: max lhs/rhs = 1.0000 over 300 random series, never above 1. (2) For units with j = 1, 2, 6, 14, 22, … the resultant is ≥ 1, X/n ≤ W, and the true Σ g_m² r^{2m} ≤ exp(Λ_n(r)) at r = 0.9, 0.95, 0.977 (31 cases OK, 0 FAIL; the bound is loose at small n, e.g. true log-value 1.02 against 289 at n = 118). (3) Lemma E against brute force: identical minima.

## 5. Why N(2) ≤ 40 is out of reach with this method [Opinion, backed by the numbers]

- Lemma E needs r² > ρ₀ = 0.869, i.e. r > 0.932, to have any force. There, μ(r) = max k²r^{2k} ≥ 17. With W ≥ 2c ≈ 0.84 (the out × out main term alone), the error term is about 4c²·W·μ/n ≥ 0.6·17/n ≈ 10/n. It must be below log(L/e^{2c}), which is ≈ 0.06 at the r used and ≤ 0.2 for any r < 1. That forces n ≳ 50–170 even with perfect W and an optimal lower bound, and it is several thousand with the W we can prove (cross terms ≈ 2(j−1)log 2).
- Better lower bounds (using both zeros, phases, or "exactly j zeros in |z| < 1/R") might gain a factor of 3–4. A self-improving bound for the inside root near the circle might gain about 2 more. Neither gets to 40.
- The range 41 ≤ n ≤ 9 352 is also far beyond exhaustive search (BOYD-VERIFY grows about 1.6× per degree).
- **Constructive route left [Opinion]:** for 41 ≤ n < N(2) the same inequalities say g = P/P\* begins like one of a few integer series (L² budget < e^{2c+small}, a zero of modulus ≤ 0.869). A search over such prefixes plus a lift to degree n would be a new kind of search, not a degree-by-degree enumeration. Not attempted.

## 6. What changed relative to BOYD-S-J2

- Theorem F's threshold is now explicit for each j listed: j = 2: **9 353** (BOYD-S-J2 §3 guessed "10⁹ or more"); j = 3: 38 162; j = 4: 108 371.
- The proof needs neither Bilu nor any compactness. It uses Res(P, P\*) ≠ 0, Smyth's M ≥ θ₀ (only to place one inside root at modulus ≤ θ₀^{−1/j}), Lebedev–Milin, Parseval and one exact finite optimisation.
- **Not done:** a closed formula N(j) for all j (the table is per-j CAP; growth ≈ j^3.5 [Computed]); closing j = 2; any j ≥ 3 at small degree.
