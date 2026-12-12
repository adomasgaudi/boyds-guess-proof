# STRESS-SN: trying to break SN-ATTEMPT with numbers

> 2026-12-08, evening (Vilnius time). Independent numerical attack on `explore/SN-ATTEMPT.md` (Theorem J, Corollary J2, Theorems D and R, Corollary G). Separate from the line-by-line referee (`explore/REFEREE-SN.md`), whose files I did not read before finishing these checks.
> Scripts (Node, run from `explore/`), all new and written from scratch except that method B reuses the boundary-element solver `dimitrov-capacity.js`:
> `stress-sn-lib.js` (m(ρ), exact conformal-map capacity, Aberth roots, the bounds), `stress-sn-ineq.js` (random and optimised hedgehogs against J and J2; the hedgehog steps of Theorems D and R), `stress-sn-steps.js` (each step of the proof of J by direct quadrature), `stress-sn-numbers.js` (named algebraic integers and their actual Dimitrov hedgehogs), `stress-sn-search.js` (exhaustive search for small n·log house).
> Labels: **[Computed]** a number from a script · **[Observed]** numerical evidence · **[Cited]**.

## Verdict

**No violation found.** Nothing in SN-ATTEMPT's statements fails numerically, anywhere I looked, beyond rounding error (≤ 3·10⁻¹⁵ in the exact method).

- **Corollary J2** is never beaten. Its only equality case is r = 1 (the regular 2n-spike star, Dubinin's case), reached to 4·10⁻¹⁶ by the optimiser. Everywhere else it has room: about 0.27·(1 − r)^{3/2} in log-terms near r = 1 (the power 3/2 comes from the square-root singularity of arcsin at 1), rising to 0.158 at r = 0.
- **Theorem J** (all lengths, every real n > 0, not only integers) is never beaten. Equality only at the regular 2n-star and at the single segment with n = ½, both exactly as the proof predicts.
- **Each step of the proof of J** holds numerically on 400 random configurations: arg F affine with slope n (to 9·10⁻¹⁰), the mean-value identity (J0) (to 10⁻⁵, converging with refinement), and the per-arc Lemma L (never below −3·10⁻¹⁵).
- **The hedgehog steps of Theorems D and R** hold at their thresholds with room: the largest capacity found is cap^n = 0.96398 (D, n = 1…5) and 0.805 (R) where the theorems need < 1.
- **On actual algebraic integers** every claimed bound holds with a wide margin. The smallest n·log house found anywhere is **0.421799** (x³ + x² − 1 and its compositions), against the claimed 0.211427 (D) and 0.281200 (G). The smallest for reciprocal polynomials is **1.18** (degree 10), against 0.378072 (R).

**Closest calls.**
1. *Inequalities:* J2 and J are sharp at the regular 2n-star (margin 0, the designed equality). Off that point the closest is the alternating star near r = 1: J2's bound exceeds the true capacity there by only 9·10⁻⁶ in log at r = 0.999 (the two agree to first order in 1 − r).
2. *Numbers:* the cubic x³ + x² − 1 (house 1.150964, n·log house = 0.421799, Boyd's conjectured optimum ³⁄₂·log θ₀). It is 0.1406 above Corollary G's 0.2812 and 0.2104 above Theorem D. Its actual Dimitrov hedgehog has d(K)³ = 1.0445, only 4.5% above the value 1 below which Dimitrov's argument would force a root of unity: the tightest real example of the chain, but on the safe side.

**Nothing is suspiciously close.** Each claimed constant sits well below every known example (0.2812 vs 0.4218 overall; 0.3781 vs 1.18 reciprocal). Corollary G's binding case is Smyth's theorem, which is a [Cited] classical result and holds on all data (house^n ≥ M(α) ≥ θ₀).

## 1. Methods and their error

| Method | What it computes | Error, measured |
|---|---|---|
| **A. Exact chart** (`stress-sn-lib.js`) | Φ(w) = w·∏(1 − zⱼ/w)^{pⱼ}, Σp = 2: a hedgehog of capacity exactly 1; spike lengths are the arc maxima of ∏\|e^{iu} − zⱼ\|^{pⱼ} (bisection on the monotone derivative, Newton polish) | regular N-stars (N = 2, 3, 5, 9), alternating stars, antipodal pair: 13 digits |
| **A′. Inverse map** | geometry (directions, lengths) → capacity, by Newton on the atoms with an exact envelope-theorem Jacobian and continuation from the regular star | same self-tests: 13 digits; residual ≤ 4·10⁻¹⁴ on all real examples |
| **B. Boundary elements** (`dimitrov-capacity.js`, an older project solver) | equilibrium charge on graded panels | relative 1–2·10⁻⁴ at M = 60 panels per spike, converging like 1/M (M = 120 halves it); always agrees with A within that |
| **m(ρ)** | 64-point Gauss–Legendre after s = sin θ | vs power series: ≤ 4·10⁻¹⁶; m(1) = π log 2 to 9·10⁻¹⁶ |
| **Roots** | Aberth–Ehrlich + Newton polish; exact BigInt squarefree reduction whenever house < 1.06 | x³ − x − 1: complex pair modulus equal to 12 digits |

J2 and J were tested in the chart (capacity exactly 1), so their margins carry only the length error, ~10⁻¹³. Every worst configuration was rebuilt as geometry and its capacity recomputed by A′ and B.

The raw slack of (J) at a fixed λ tends to 0 as λ → ∞ for **every** configuration, so it says nothing. I test the equivalent scale-free form instead: with ρ_k = (L_k/L_max)ⁿ and t = λ/max h,

  (J) for all λ ⇔ cap(K)ⁿ ≤ L_maxⁿ · inf_{t>1} t·(1 − e^{−S(t)/(2π)}),  S(t) = (1/n)·Σ_k m(ρ_k/t).

The margin reported is the log of the right side minus n·log cap. It is 0 exactly at the regular 2n-star and the single segment (n = ½), as it should be.

## 2. The inequalities

### 2.1 Random hedgehogs [Computed, `stress-sn-ineq.js random`]

5,379 random capacity-1 charts, N = 1…20 spikes, softmax temperatures 0.3–8 (length ratios down to ~10⁻⁴), and every seventh chart with alternate arcs shrunk by e⁻¹² (near-coinciding directions).

| statement | tested on | minimum log-margin | where |
|---|---|---|---|
| J2 | every integer n with N ≤ 2n ≤ 2·max(N, 2) | +4.2·10⁻³ | N = 2, n = 1 (near the equal antipodal pair, the equality case) |
| J (scale-free form) | 16 real n from 0.05 to 20, any N | −3·10⁻¹⁶ | N = 1, n = ½: the single segment, an exact equality case |
| Conjecture A (not claimed; calibration) | same as J2 | −1·10⁻¹⁶ | N = 2, n = 1 (antipodal pair, equality) |

### 2.2 Optimised against the bounds [Computed, `stress-sn-ineq.js opt`]

Nelder–Mead in 2N variables (atom gaps and weights, softmax), 5–10 restarts, 5 rounds each, minimising the log-margin. Ordering of long and short spikes is free (it is decided by the chart), so every cyclic order is searched at once.

| statement | n | N | minimum log-margin found | lengths at the minimum (capacity 1) |
|---|---|---|---|---|
| J2 | 1 | 2 | −4·10⁻¹⁶ | 2, 2 (antipodal pair: equality, r = 1) |
| J2 | 2 | 4 | 3.0·10⁻⁵ | 1.41426 ×2, 1.41421 ×2 (approaching the regular 4-star, equality) |
| J2 | 3 | 6 | 9.7·10⁻⁴ | 1.2604 ×3, 1.2603 ×3 (approaching the regular 6-star) |
| J2 | 4, 5, 6 | 8, 10, 12 | 0.0117, 0.0191, 0.0388 | near-regular stars (optimiser short of the equality) |
| J2 | n | N < 2n (n = 1…6) | ≥ 0.070 | one or more spikes missing costs J2 nothing; the bound is loose there |
| J | 0.5 | 1, 2, 3, 8 | −3·10⁻¹⁶ … 6·10⁻¹¹ | a single segment of length 4 (other arcs collapse): equality |
| J | 1 | 2, 3, 5, 8 | −7·10⁻¹⁶ … 2.4·10⁻⁶ | antipodal pair 2, 2 (others collapse): equality |
| J | 2 | 8 | 1.1·10⁻⁷ | four spikes √2 at 90° plus four collapsing: regular 4-star, equality |
| J | 3 | 8 | 5.1·10⁻⁵ | six spikes 1.2599 plus two short: near the regular 6-star |
| J | 0.3, 4.5 | 1…8 | ≥ 3.2·10⁻³ | no equality available at these (n, N) |

Every minimum the optimiser found is an equality case of the proof (regular 2n-star, or the segment when n = ½), approached from the safe side. Cross-check of the two worst configurations, rebuilt as geometry: inverse map gives capacity 1.0000000000000 (residual ≤ 6·10⁻¹⁷); boundary elements give 0.99970, 0.99992, 0.99998 at M = 40, 80, 160 panels, Richardson-extrapolated 1.0000001.

The optimiser does not always reach the known equality case for larger n (regular 2n-star, margin 0); a weak optimiser can only make a bound look safer, never violated, and the minima it found are all ≥ 0.

### 2.3 Alternating stars, where the truth is known exactly [Computed]

The alternating star (n spikes of length a, n of length b, equally spaced, alternating) has cap^n = (aⁿ + bⁿ)/4 exactly, and is believed extremal (Conjecture A). J2 must therefore satisfy 1 − 1/E(r) ≥ (1 + r)/4 for all r ∈ [0, 1]:

| r = (b/a)ⁿ | 1 | 0.999 | 0.99 | 0.95 | 0.9 | 0.7 | 0.5 | 0.2 | 0 |
|---|---|---|---|---|---|---|---|---|---|
| log[(1 − 1/E(r)) / ((1+r)/4)] | 0 | 9.1·10⁻⁶ | 2.7·10⁻⁴ | 2.6·10⁻³ | 6.9·10⁻³ | 0.030 | 0.060 | 0.115 | 0.158 |

Minimum over 10⁵ values of r: 2·10⁻¹⁶, at r = 1. The gap behaves like 0.27·(1 − r)^{3/2}. **J2 and Conjecture A agree to first order at r = 1** (both have slope ¼ in r, since m′(1) = π gives E′(1) = 1), and J2 is above it everywhere else. Full (J) on exact alternating stars (n = 1, 2, 3, 5, 8, 12; 201 values of b each): minimum log-margin −6·10⁻¹⁶.

### 2.4 Each step of the proof of J [Computed, `stress-sn-steps.js`]

400 random charts, N = 1…9, n ∈ {0.3, 0.5, 1, 1.7, 2, 3, 5}, λ/max H ∈ {1.0001, 1.01, 1.3, 3, 20}. F = ∏(1 − w·z̄ⱼ)^{qⱼ} is computed directly as a product of principal powers, **not** from the affine-argument formula.

| step | quantity | worst value (60 → 120 panels per half-arc) |
|---|---|---|
| arg F affine on each arc with slope n | max \|slope − n\| | 8.6·10⁻¹⁰ |
| (J0) mean value: (1/2π)∫log\|λ − F\| = log(λ − 1) | max error | 4.2·10⁻⁵ → 1.1·10⁻⁵ (quadrature; converging) |
| per-arc Lemma L: ∫_arc log\|1 − F/λ\| ≥ −m(h_k/λ)/n | min margin | −1·10⁻¹⁵ → −3·10⁻¹⁵ (rounding, at h/λ ≈ 0) |

(With the first, coarse quadrature, which did not split arcs at the tip, the per-arc margin showed −4.8·10⁻³ at λ/max = 1.0001, ρ = 0.9999. That was quadrature error at the near-singular tip; splitting at the tip removed it, and it vanishes under refinement.)

### 2.5 The hedgehog steps of Theorems D and R, at their thresholds [Computed, `stress-sn-ineq.js thm`]

Maximise capacity over all directions and orders with the length caps the theorems use, with R set exactly at the claimed threshold. The claims say cap < 1.

| case | spikes | max cap^n found | Conjecture A value |
|---|---|---|---|
| Theorem D, R^{4n} = x\* = 2.329628, n = 1 | 1 + 1 | 0.963985 | 0.963985 |
| n = 2 | 2 + 2 | 0.963959 | 0.963985 |
| n = 3, 4, 5 | n + n | 0.9590, 0.9489, 0.9480 (optimiser short of the alternating star's 0.963985) | 0.963985 |
| Theorem R, R^{4n} = x_r\* = 4.537099, (n, k) = (2,1), (4,2) | k + k | 0.80529, 0.80525 | ((x_r\*^{1/2} + x_r\*^{1/4})/4)² = 0.8053 |
| (3,1), (4,1), (5,1), (5,2), (6,1), (6,2), (6,3), (8,1) | k + k + 2(n − 2k) unit spikes | 0.707, 0.646, 0.598, 0.745, 0.578, 0.679, 0.787, 0.528 | – |

So at the thresholds, the best hedgehogs found have capacity^n 3.6% (D) and ≥ 19% (R) below 1. The theorems are correct here and not tight: their thresholds come from J, which is weaker than Conjecture A.

## 3. On actual algebraic integers

### 3.1 n·log house [Computed, `stress-sn-numbers.js`]

| polynomial | type | house | n·log house | margin over own bound |
|---|---|---|---|---|
| x³ + x² − 1 (the search also finds x⁹ + x⁶ − 1, x¹² − x⁸ + 1, x¹⁵ + x¹⁰ − 1: the same cubic at ±xᵏ, same value) | non-recip. | 1.150964 | **0.421799** | +0.2104 over D, +0.1406 over G |
| x³ − x − 1 (plastic) | non-recip. | 1.324718 | 0.843599 | +0.5624 over G |
| xⁿ − x − 1, n = 4 … 12, 20, 40, 80 | non-recip. | 1.2207 … 1.00876 | 0.7978 → 0.6975 (decreasing slowly) | ≥ +0.416 over G |
| Lehmer, degree 10 (Salem) | recip. | 1.176281 | 1.623576 | +1.2455 over R |
| Salem degree 8, 6, 4 | recip. | 1.2806, 1.4013, 1.7221 | 1.9789, 2.0243, 2.1741 | ≥ +1.60 over R |
| x² − 3x + 1 | recip. | 2.618034 | 1.924847 | +1.5468 over R |

### 3.2 Exhaustive search [Computed, `stress-sn-search.js`]

All monic polynomials with nonzero constant term (up to x → −x), house > 1 after exact squarefree reduction. The value deg·log house of a reducible polynomial is an upper bound for its house-carrying factor, so a value below a claimed bound would point to a factor at least as low; none occurs.

| degree | coefficients | polynomials (mod x → −x) | min n·log house, non-reciprocal | min, reciprocal |
|---|---|---|---|---|
| 3 | |c| ≤ 1, 2, 3 | 9 / 50 / 147 | **0.421799** x³ + x² − 1 | – (only anti-reciprocal 2.887) |
| 4 | |c| ≤ 3 | 1,050 | 0.562399 | 1.725109 x⁴ + x³ + 3x² + x + 1 |
| 5 | |c| ≤ 3 | 7,203 | 0.573983 | 2.156387 |
| 6 | |c| ≤ 3 | 50,568 | **0.421799** x⁶ + x⁴ − 1 | 1.673345 |
| 7 | |c| ≤ 2 | 31,250 | 0.492099 | 1.952236 |
| 8 | |c| ≤ 2 | 156,500 | 0.492099 | 1.251126 |
| 9 | |c| ≤ 1 | 6,561 | **0.421799** x⁹ + x⁶ − 1 | 1.407517 |
| 10 | |c| ≤ 1 | 19,764 | 0.468666 | **1.184182** x¹⁰ + x⁸ + x⁷ + x⁵ + x³ + x² + 1 |
| 11 | |c| ≤ 1 | 59,049 | 0.515533 | 1.302601 |
| 12 | |c| ≤ 1 | 177,390 | **0.421799** x¹² − x⁸ + 1 | 1.231273 |
| 13 | |c| ≤ 1 | 531,441 | 0.456949 | 1.333879 |
| 14 | |c| ≤ 1 | 1,595,052 | 0.492099 | 1.256512 |
| 15 | |c| ≤ 1 | 4,782,969 | **0.421799** x¹⁵ + x¹⁰ − 1 | 1.346262 |
| 16 | |c| ≤ 1 | 14,351,094 | 0.449919 | 1.251126 |

(Degrees 1–2 give only 0.693 and 0.962. Full lists, six best per class and degree: `stress-sn-search-d16-b1.json`, `-d8-b2.json`, `-d6-b3.json`. The reciprocal minima may be reducible products such as f·f*; that only makes them upper bounds for a factor, which is still ≥ 0.4218.)

So, as far as searched: **minimum non-reciprocal 0.421799** (Boyd's x³ + x² − 1 family, reappearing at every degree divisible by 3), **minimum reciprocal 1.184** (degree 10). Both far above the claimed bounds. The reciprocal minimum is 3.1 times Theorem R's 0.378.

### 3.3 Dimitrov's hedgehog on the actual conjugates [Computed]

K = ⋃[0, αᵢ²] ∪ [0, αᵢ⁴], spikes on one ray merged (longest kept). Capacity by A′ and by B (B agrees with A′ to ≤ 1.8·10⁻⁴ relative at M = 60 and ≤ 9·10⁻⁵ at M = 120). Checks: (i) d(K) ≥ 1, which Dimitrov's argument needs for every non-cyclotomic α with P₂ irreducible; (ii) J2 with a = R⁴, b = R²; (iii) Theorem J with the actual spike lengths; (iv) x = R^{4n} against x\* = 2.33 and x_r\* = 4.54.

| α | n | spikes | d(K) (A′) | d(K) (B, M = 120) | (i) | d(K)ⁿ vs J2 bound | J log-margin | x = R^{4n} |
|---|---|---|---|---|---|---|---|---|
| x³ + x² − 1 | 3 | 5 | 1.0146189 | 1.014585 | ok | 1.0445 ≤ 2.0768 | 0.365 | 5.40 |
| x³ − x − 1 | 3 | 5 | 1.0384637 | 1.038429 | ok | 1.1199 ≤ 9.738 | 1.045 | 29.2 |
| Lehmer | 10 | 17 | 1.0492723 | 1.049237 | ok | 1.618 ≤ 199.5 | 2.589 | 661 |
| Salem deg 8, 6, 4 | 8, 6, 4 | 13, 9, 5 | 1.19343, 1.39852, 2.60544 | agree to 10⁻⁴ | ok | ≪ bound | 3.28, 3.15, 2.33 | 2739, 3285, 5982 |
| x⁴ − x³ − 1 | 4 | 5 | 1.2426305 | 1.242589 | ok | 2.384 ≤ 53.77 | 1.761 | 174 |
| xⁿ − x − 1, n = 4 … 12 | n | 5 … 21 | 1.0122 … 1.0688 | agree to 10⁻⁴ | ok | 1.11 … 1.41 ≤ 6.2 … 8.2 | 0.58 … 0.83 | 18.1 … 24.3 |
| x⁶ + x⁴ − 1 | 6 | 5 | 0.8727986 | 0.872769 | **d < 1, as expected** | 0.442 ≤ 2.077 | 0.599 | 5.40 |

- Every inequality of the chain holds on every example, and Conjecture A holds too.
- **x⁶ + x⁴ − 1 is not a failure.** It is x³ + x² − 1 at x², so P₂ = (x³ + x² − 1)² is not squarefree; each spike appears twice and K has only 5 spikes. Dimitrov's argument does not conclude anything from d(K) < 1 here; his induction passes to α² instead (SN-ATTEMPT §1.2, §3.5). The example shows that the reducible-P₂ branch is genuinely needed, and that a careless implementation of the chain that skipped it would "prove" a root of unity.
- No real example enters the theorems' regime: x = R^{4n} ≥ e^{4·0.4218} = 5.40 for every algebraic integer found, while the theorems speak about x < 2.33 (D) and x < 4.54 (R). The nearest is the Boyd cubic at x = 5.40, above both.

## 4. Ranges covered (what a reader can rely on)

- **J2:** integer n = 1…20 with N = n … 2n spikes (random), n = 1…6 with N ∈ {n+1, 2n−1, 2n} (optimised); length ratios down to 10⁻⁴ (random softmax temperatures up to 8) and near-coinciding directions (arcs of width e⁻¹²).
- **J:** real n ∈ {0.05, 0.1, 0.25, 0.5, 0.75, 1, 1.5, 2, 2.5, 3, 4, 5, 7, 10, 15, 20} on N = 1…20 (random); n ∈ {0.3, 0.5, 1, 2, 3, 4.5}, N ∈ {1, 2, 3, 5, 8} (optimised). J does not need N ≤ 2n, so N > 2n is included.
- **Mixed lengths including spikes of length exactly 1** (the reciprocal case): covered inside J, which is tested for arbitrary length profiles, and directly in §2.5.
- **Polynomials:** coefficients in {−1, 0, 1} up to degree 16; {−2, …, 2} up to degree 8; {−3, …, 3} up to degree 6; named families up to degree 80.
- **Not covered:** degrees above 16; coefficients above 3; a high-precision (beyond double) recheck. None is needed for a margin of 0.14 or more.

## 5. What this does not show

- Numbers cannot prove J; they can only fail to break it. Together with the proof and the referee's separate line-by-line check, they make an error in the *statements* unlikely.
- Novelty and the cited parts (Dimitrov's reduction, Smyth's theorem) are untouched here, except that Smyth's inequality house^n ≥ θ₀ held for every non-reciprocal polynomial in the search.
- The search finds the smallest values among bounded-coefficient polynomials only. It agrees with the literature's conjectured minimum ³⁄₂·log θ₀ (Boyd), which I did not re-read.
