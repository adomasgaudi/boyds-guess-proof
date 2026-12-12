# BOYD-S-SMYTH: a Smyth-type attack on Conjecture S

> 2026-12-10, morning, Vilnius time. Session started from the overnight Boyd session. Brief: rebuild Smyth's 1971 proof of M ≥ θ₀, then find a version that tracks k (conjugates outside) and so attacks **Conjecture S** (`BOYD-REDUCTION.md` §6): for non-reciprocal α of degree n with k > 2n/3 conjugates outside the circle, log M(α) ≥ (3k/(2n))·log θ₀.
> **Scripts (Node, run from `explore/`):** `boyd-s-smyth-lib.js` (roots, M, counts), `-coef.js` (Smyth series F, Lemma S1 on survivors + exhaustive check), `-order2.js` and `-cert2.js` (Theorem S2: numeric and exact-rational certificate), `-order3.js` (third order, grid, uncertified), `-classes.js` (all classes against data), `-prefix.js` (obstruction example), `-limit.js`, `-family.js` (search for limit families x^m A + B). Logs: same name `.log`.
> **Labels:** **[Proved]** complete argument here (unrefereed) · **[Proved + exact check]** the proof uses a finite exact-arithmetic computation in the named script · **[Cited]** read at the source · **[Cited, secondary]** · **[Computed]** floating point, not certified · **[Heuristic]** · **[Opinion]** · **[Not reached]**.

## Verdict

1. **Conjecture S is not proved, and no new k/n range is reached.** [Opinion, after §5] Smyth-type arguments read the Taylor coefficients of one function F; k is invisible in any finite stretch of them, and I found no way to bring it in.
2. **Smyth's method is rebuilt [Proved].** F(z) = P(0)P(z)/P*(z) has integer coefficients and equals f/g, where f and g are Blaschke products (the inside roots and the reflected outside roots) and |f(0)| = |g(0)| = 1/M. Two Taylor coefficients plus Schur's coefficient conditions give **M ≥ θ₀ exactly** whenever F is "regular" (§3), with equality at the boundary of the Schur conditions. Smyth's own paper was not reached. The survey gives only the outline (F = f/g, Schur's characterisation, integer coefficients), which this reconstruction matches.
3. **New classes where Boyd's bound holds for every k [Proved]**, in terms of F = 1 + a z^ℓ + …, the first non-zero coefficient a = a_ℓ:
   - **S1:** if |a_ℓ| ≥ 2, then M ≥ (|a| + √(a² + 16))/4 ≥ φ = 1.618, so n·log house ≥ log φ = **0.4812 > 0.4218**. Sharp: x² − x − 1. This contains the mod-2 class of `BOYD-HE-PUSH` R4 and is strictly larger.
   - **S2** (|a_ℓ| = 1, a_i = 0 for ℓ < i < 2ℓ, b = a_{2ℓ}) [Proved + exact check]: b ∉ {−1, 0, 1, 2} ⇒ M ≥ 1.7484, so n·log house ≥ **0.5587**. b ∈ {−1, 2} ⇒ M ≥ 1.46556, so n·log house ≥ **0.3822 > (log 2)/2 = 0.3466** for every k: **a graded inequality that beats He in a new class.** In this class Boyd holds for k ≤ 0.906n. b ∈ {0, 1} ⇒ M ≥ θ₀ (Smyth, sharp at Boyd's cubic).
4. **Third order [Computed, grid, not certified]:** in the two Smyth classes b ∈ {0, 1}, only 3 of the possible next coefficients each keep the class minimum below θ₀^{3/2} = 1.5247. Every class minimum found in the data is a known small non-reciprocal measure: 1.3247, 1.3803, 1.4013 and 1.4656 (§4).
5. **Obstruction [Proved, elementary].** A bound that uses only F mod z^N cannot prove Conjecture S. Boyd's cubic has M = θ₀, and there are irreducible P with the same prefix and k/n > 2/3 (example: degree 30, k/n = 0.70). Also, the non-reciprocal spectrum has limit points below θ₀^{3/2}: M(zⁿ + z + 1) → 1.38135 with k/n = 2/3 [Computed]. So class-by-class descent never terminates (§5).
6. **What is left for non-reciprocal α, after this file:** units with 2 ≤ j < n/3, |a_ℓ| = 1, and either (i) F irregular (a_i ≠ 0 for some ℓ < i < 2ℓ), or (ii) b ∈ {0, 1}, or (iii) b ∈ {−1, 2} with k > 0.906n; together with log M < (3k/(2n))·log θ₀. Exhaustive data (coefficients in {−1,0,1}, n ≤ 12) has nothing in this set [Computed].

---

## 1. Smyth's framework, rebuilt [Proved]

Notation as in `BOYD-REDUCTION.md`: α a non-reciprocal algebraic integer, P its monic minimal polynomial, n = deg P, P*(z) = zⁿP(1/z), k / j = number of roots outside / inside |z| = 1 (u = 0 by Lemma 3 there). Units only (non-units: Lemma 2 there). M = M(α), c := 1/M, θ₀ = 1.3247180, B₀ = (3/2)·log θ₀ = 0.4217994.

**Source of the method [Cited: Smyth survey, arXiv math/0701397, §5.1].** The proof of M ≥ θ₀ "was based on the Maclaurin expansion of the rational function F(z) = P(0)P(z)/z^dP(1/z), which has integer coefficients and is nonconstant for P nonreciprocal". One writes F = f/g with f and g holomorphic and bounded by 1 in the disc, and uses Schur's characterisation of such power series together with the integrality of F. The same idea goes back to Salem and Siegel (1944). Smyth's paper itself (Bull. LMS 3, 1971) was **[Not reached]**, so the rest of this section is my reconstruction.

**F1 (integrality).** P*(0) = 1 and P(0) = ±1, so F = P(0)P/P* ∈ ℤ[[z]] and F(0) = P(0)² = 1. F is constant exactly when P = ±P*, i.e. never for non-reciprocal α. Write **F = 1 + a_ℓ z^ℓ + a_{ℓ+1}z^{ℓ+1} + …, with a_ℓ ≠ 0.**

**F2 (factorisation).** P(z)/P*(z) = ∏ᵢ (z − αᵢ)/(1 − αᵢz). Because the roots come in conjugate pairs, the denominators may be taken as ∏(1 − ᾱᵢz). For |αᵢ| < 1 the factor is a Blaschke factor b_{αᵢ}(z) = (z − αᵢ)/(1 − ᾱᵢz). For |αᵢ| > 1 we have (z − αᵢ)/(1 − ᾱᵢz) = 1/b_{1/ᾱᵢ}(z) (multiply the numerator and the denominator by −1/αᵢ). Hence
  **F = f/g, with f = P(0)·∏_{|αᵢ|<1} b_{αᵢ} (degree j) and g = ∏_{|αᵢ|>1} b_{1/ᾱᵢ} (degree k).**
Both are finite Blaschke products: holomorphic on the closed disc and of modulus 1 on the circle. Also |g(0)| = ∏_{out}|αᵢ|⁻¹ = 1/M, and f(0) = F(0)g(0) = g(0). After changing the signs of f and g: **f(0) = g(0) = c = 1/M > 0.**
So **j and k are the degrees of f and g**, and the condition k > 2n/3 of Conjecture S reads deg g > 2·deg f.

**F3 (power sums).** log P*(z) = −Σ_m s_m z^m/m and log(P(z)/P(0)) = −Σ_m s_{−m} z^m/m, with s_m = Σᵢ αᵢ^m. Hence **log F = Σ_{m≥1} D_m z^m/m, D_m = s_m(α) − s_{−m}(α) ∈ ℤ.** In particular s_m = s_{−m} for m < ℓ, D_ℓ = ℓ·a_ℓ, and **ℓ divides D_ℓ**. [Proved; small identity used below to read off ℓ and a_ℓ.]

**F4 (Schur's conditions, the necessity half) [Proved via Schwarz–Pick; classical, Schur 1917, cited from memory].** Let h = Σ y_m w^m be holomorphic with |h| ≤ 1 on |w| < 1, and y₀ = c ∈ [0, 1). Put s = 1 − c². Then
  (i) |y₁| ≤ s;
  (ii) |s·y₂ + c·y₁²| ≤ s² − |y₁|²  (for real coefficients).
*Proof.* h₁ := (h − c)/(w(1 − ch)) satisfies |h₁| ≤ 1 (Schwarz lemma applied to the Möbius image of h), and h = (c + wh₁)/(1 + cwh₁). Expanding, y₁ = s·h₁(0) and y₂ = s·(h₁'(0) − c·h₁(0)²). By Schwarz–Pick, |h₁'(0)| ≤ 1 − |h₁(0)|². ∎ *Converse (used only for downward closure in §3):* if (i) and (ii) hold, take h₂ ≡ γ₂ constant, h₁ = (γ + wh₂)/(1 + γ̄wh₂) with γ = y₁/s, and h = (c + wh₁)/(1 + cwh₁). That is a function bounded by 1 with prefix (c, y₁, y₂); if |γ| = 1, take h₁ ≡ γ. For a function of z, apply this to h(w) = (1/ℓ)·Σ_{ω^ℓ=1} f(ωz) with w = z^ℓ, which keeps exactly the coefficients of z^0, z^ℓ, z^{2ℓ}, … and is still bounded by 1.
(i) gives the classical |y_m| ≤ 1 − |y₀|² for every m ≥ 1, the lemma quoted in Borwein–Hare–Mossinghoff [Cited, secondary: search snippet].

## 2. First order: Lemma S1 [Proved]

**Lemma S1.** If |a_ℓ| = A, then **M ≥ (A + √(A² + 16))/4.** So A ≥ 2 gives M ≥ φ = 1.6180 and A ≥ 3 gives M ≥ 2.

*Proof.* f = Fg and F ≡ 1 mod z^ℓ, so f_i = g_i for i < ℓ and f_ℓ = g_ℓ + a_ℓ c. By F4(i), applied to f and to g at index ℓ: A·c ≤ |f_ℓ| + |g_ℓ| ≤ 2(1 − c²). Solve for c = 1/M. ∎

- It holds for every monic P with P(0) = ±1 and P ≠ ±P*, reducible or not. Checked on all 529,256 such P with coefficients in {−1, 0, 1} and degree ≤ 12: **0 violations**. Equality for A = 2 is attained: min M = 1.61803 in the class [Computed, `boyd-s-smyth-coef.log`]. A = 1 gives only M ≥ 1.2808.
- **Corollary S1 (Boyd in the class |a_ℓ| ≥ 2).** n·log house ≥ (n/k)·log M ≥ log φ = 0.48121 > B₀ for every k. Conjecture S holds there too, since φ > θ₀^{3/2}.
- **Relation to mod-p divisibility (HE-PUSH R4).** P ≡ ±P* mod p gives F ≡ 1 mod p (F(0) = 1), so p | a_ℓ and A ≥ p. So R4's class sits inside S1's, and S1 gives M ≥ (p + √(p² + 16))/4. R4 is stronger on the house inside its own class (t > (log 3)/2), but **S1 needs only the single coefficient a_ℓ to be ≥ 2 in absolute value, not a congruence on all of P.** With D_ℓ = ℓa_ℓ (F3): **Boyd holds whenever the first non-zero D_m = s_m − s_{−m} has |D_m| ≥ 2m.**

## 3. Second order: Theorem S2, Smyth's θ₀ recovered [Proved + exact check]

**Setting.** |a_ℓ| = 1. Call F **regular** if a_i = 0 for ℓ < i < 2ℓ; this is automatic when ℓ = 1. Put b := a_{2ℓ}. Replacing w = z^ℓ by −w changes the sign of a_ℓ and keeps b, so take a_ℓ = 1.

**Reduction.** Average over the ℓ-th roots of unity (F4). Write x₁ = g_ℓ and x₂ = g_{2ℓ}. The prefixes (c, x₁, x₂) of g and (c, x₁ + c, x₂ + x₁ + bc) of f must both satisfy F4. Real coefficients suffice: for fixed c the feasible set of (x₁, x₂) is convex (affine image, contraction conditions) and closed under complex conjugation. Put γ = x₁/s, d = c/s and δ = γ + d = (x₁ + c)/s. The two x₂-intervals from F4(ii) meet iff
  **|L(γ)| ≤ R(γ), with L(γ) = (1 + 2cd)γ + cd² + bd and R(γ) = 2 − γ² − (γ + d)², for some γ ∈ [−1, 1 − d].**
Feasibility is **downward closed in c**. By the converse in F4, a feasible system at c comes from functions f̃, g̃ bounded by 1 with f̃ ≡ F̃g̃ mod w³. Multiplying both by the Blaschke factor B(w) = (r − w)/(1 − rw), r = c'/c, keeps them bounded and keeps the congruence, and it moves the constant terms to c'. So "infeasible at c₀" proves c < c₀, i.e. M > 1/c₀.

**Theorem S2.** For non-reciprocal α with |a_ℓ| = 1 and F regular:
| b = a_{2ℓ} | bound | n·log house ≥ (every k) | sharpness |
|---|---|---|---|
| 0 or 1 | M > 1.324714 (≈ θ₀) | max(0.2812·n/k, He 0.3466) | attained by x³ + x² − 1 (θ₀) |
| −1 or 2 | **M > 1.465567** | **0.38226** | attained up to 5·10⁻⁶ by M = 1.465571 (root of x³ − x² − 1), e.g. x⁶ + x² − 1 |
| ≤ −2 or ≥ 3 | **M > 1.748405** | **0.55871** | system sharp (c₀ − 10⁻⁵ feasible); data minimum 1.75488 = θ₀² |

*Proof.* R − |L| = min(R − L, R + L) is concave in γ, so its maximum on [−1, 1 − d] is at an endpoint, at a vertex of R ∓ L, or at the zero of L. All five candidates are rational when c is. `boyd-s-smyth-cert2.js` evaluates them **in exact rational arithmetic** at c₀ = 0.75488, 0.68233 and 0.57195: the maximum is < 0 for b ∈ {0, 1}, b ∈ {−1, 2} and every other b with |b| ≤ 60, respectively. For |b| > 60: |L| ≥ |b|d − (1 + 2cd) − cd² > 2 ≥ R (checked exactly at c₀). The step from M to the house is Lemma 1 of `BOYD-REDUCTION.md`: n·log house ≥ (n/k)·log M ≥ log M. ∎

**What the extremal looks like [Proved, by direct substitution].** At c = 1/θ₀ we have s = 1 − c² = c³ (since c³ + c² = 1), so (1 − c²)/c = c², d = θ₀² and cd = θ₀. For b = 0, equality |L| = R holds at γ = 1 − d, i.e. δ = 1. For b = 1 it holds at γ = −1. Both are **boundary Schur parameters**: one of f, g is then a single Möbius factor. That is the degree-1 Blaschke product of the cubic, which has j = 1 (or k = 1 for the reversed cubic). So the two-coefficient argument is **exactly sharp at Boyd's extremal**, as `BOYD-REDUCTION` §2 said any proof must be.

**Data check [Computed, `boyd-s-smyth-classes-n12-b1.log`].** All 529,256 non-reciprocal P (coefficients in {−1,0,1}, P(0) = ±1, n ≤ 12): **0 violations** of S1/S2. 93,776 are irregular (min M 1.36420, x⁵ − x³ − 1 and relatives). For the survivors of `BOYD-REDUCTION` §6 and the family x^{3m} + x^{2m} − 1: the family has ℓ = m, a_ℓ = −1, regular, b = 0. So it sits in the Smyth class, where S2 is sharp (`boyd-s-smyth-coef.log`, part 1).

## 4. Third order [Computed, grid search, not certified]

Same scheme with the prefix length 4: (c, x₁, x₂, x₃) for g and (c, x₁ + c, x₂ + x₁ + bc, x₃ + x₂ + bx₁ + ec) for f, where e = a_{3ℓ} (normalised, regular to order 3). x₃ is solved exactly as an interval through the Schur algorithm, and (x₁, x₂) runs over a 241² grid. **A grid can miss thin feasible sets, so the printed bounds can be too high.** They are, by about 10⁻³: the data go below them (`boyd-s-smyth-order3.log` against `-classes` log).

| b \ e | −3 | −2 | −1 | 0 | 1 | 2 | 3 |
|---|---|---|---|---|---|---|---|
| −1 | 1.80 | 1.62 | **1.4675** (data 1.46557) | 1.53 | 1.64 | 1.87 | 2.20 |
| 0 | 1.83 | 1.56 | **1.402** (data 1.40127) | **1.326** (data θ₀) | **1.381** (data 1.38028) | 1.67 | 2.02 |
| 1 | 2.18 | 1.83 | 1.56 | **1.402** | **1.3255** | **1.381** | 1.67 |
| 2 | 2.56 | 2.28 | 2.02 | 1.80 | 1.62 | **1.4667** | 1.53 |

(Bold: below θ₀^{3/2} = 1.5247. The table is symmetric under F ↦ 1/F, which sends (b, e) to (1 − b, e + 1 − 2b).)

- **Pattern [Computed]:** every bold cell's data minimum is a known point of the non-reciprocal spectrum (Smyth survey §5.1 list and Pisot numbers): θ₀, 1.38028 (Pisot, x⁴ − x³ − 1), 1.40127, 1.46557. Each deeper coefficient splits a class, and the bad part shrinks to the class of a specific small-measure number. This is Smyth's isolation method (θ₀ isolated, survey §5.1) run as a descent.
- For Boyd, the classes outside bold, (b, e) with b ∈ {0, 1}, would give M ≥ 1.53 and so Boyd and S for every k, **if certified**. They are not, so this is not claimed.

## 5. Why this does not reach Conjecture S [Proved, elementary + Computed]

- **Prefix blindness.** Every bound in §2–4 is a function of a finite prefix F mod z^N. P₀ = x³ + x² − 1 has M = θ₀, so any such bound for P₀'s prefix is ≤ θ₀. But `boyd-s-smyth-prefix.js` finds **x³⁰ + x²⁹ − x²⁷ + x¹⁹ − x¹⁶ + x⁸ + x³ + x² − 1**, irreducible (FLINT), with F ≡ F₀ mod z⁸ and k/n = 21/30 = 0.70 > 2/3. Any prefix-to-order-8 argument gives only M ≥ θ₀ for it, while S needs θ₀^{1.05}. (Its true log M is 0.664, so S holds for it.) A Smyth-type proof of S must use information that is not in any finite prefix, such as the degrees of f and g.
- **The descent never ends.** The non-reciprocal spectrum has limit points below θ₀^{3/2}: lim M(zⁿ + z + 1) = 1.38135 (Smyth survey §5.1, [Cited]). For zⁿ + z + 1, k/n = 2/3 exactly at n = 30, 60, 120 [Computed], i.e. the k/n-boundary. So below 1.5247 there are infinitely many classes at every prefix depth. Conjecture S survives on them only through k/n, which the prefixes do not see.
- **Search for counterexample families to S [Computed, `boyd-s-smyth-limit.js`, `-family.js`].** Rouché families Q_m = x^m A + B with |B| ≤ |A| on the circle keep #outside(Q_m) = #outside(A) = j and M(Q_m) → M(A). An A with j ≤ 3 outside roots, M(A) < θ₀^{3/2} and an admissible B would give counterexamples to S for large m. I tested A with coefficients in {−1,0,1} up to degree 10 (178 A) and B up to degree deg A + 3; then degree ≤ 7 with B coefficients in [−2, 2]. **There is no admissible B except ±A and ±A*** (which give cyclotomic factors or reciprocal Q). Consistent with S. This is the Dufresnoy–Pisot mechanism (limit points need such a B); for j = 1 it gives the smallest Pisot limit point φ > θ₀^{3/2}.
- **Where k could enter [Heuristic/Opinion].** (a) Degrees: f has degree j < n/3, so the Schur parameters of f terminate after j steps. This bites only for prefix length > j, i.e. for fixed small j: the Pisot-type route of `BOYD-REDUCTION` Theorem 2 and of the sibling J2 work. (b) House: in Boyd's form all k zeros of g lie in the annulus e^{−t/n} ≤ |w| < 1, which spreads g. Then the coefficients of log(g/c) are ≤ (2/m)·k·sinh(mt/n) ≈ 2t·(k/n) for m ≪ n, far below the Schur bound (1 − c²) that the extremal problem uses for concentrated g. A "spread-g" version of the S2 extremal problem is the most promising next step. I did not set it up.

## 6. Map for Boyd's non-reciprocal half after this file

| class (unit, non-reciprocal) | status |
|---|---|
| k ≤ 2n/3 | Boyd [Proved, BOYD-REDUCTION Thm A] |
| j ≤ 1 | Boyd [Proved, BOYD-REDUCTION Thm 2, cited Pisot list] |
| \|a_ℓ\| ≥ 2 (e.g. P ≡ ±P* mod p) | Boyd + S, t ≥ 0.4812 [**S1**] |
| \|a_ℓ\| = 1, regular, b ∉ {−1,0,1,2} | Boyd + S, t ≥ 0.5587 [**S2**] |
| \|a_ℓ\| = 1, regular, b ∈ {−1,2} | t ≥ 0.3822 (beats 0.3466); Boyd for k ≤ 0.906n [**S2**] |
| \|a_ℓ\| = 1, regular, b ∈ {0,1} (contains the extremal) | Smyth only; open for k > 2n/3, j ≥ 2 |
| \|a_ℓ\| = 1, irregular | Lemma S1 (M ≥ 1.2808) and He; open for k > 2n/3, j ≥ 2 |

## 7. Number checks

| quantity | value | check |
|---|---|---|
| 1/θ₀ | 0.754878 | order2 log |
| (√17 − 1)/4, first-order c-bound for A = 1 | 0.780776 | order2 log |
| c*(b) from S2 system, b = 0, 1, −1, 2, 3 | 0.754869*, 0.754878, 0.682320, 0.682328, 0.571946 | order2 log (*grid in x₁) |
| exact certificates c₀ | 0.75488, 0.68233, 0.57195 | cert2 log: all "CERTIFIED infeasible" |
| sharpness: slack just below c₀ | +2.3·10⁻⁴, +1.1·10⁻⁴, +4.4·10⁻⁵ | cert2 log |
| log 1.465567, log 1.748405 | 0.38226, 0.55871 | recomputed |
| (log 2)/2, B₀ | 0.346574, 0.421799 | recomputed |

## 8. Sources

- Smyth, *The Mahler measure of algebraic numbers: a survey*, arXiv math/0701397 (ar5iv HTML, read): §5.1 (method of proof of (15), equality cases, isolation, small spectrum points, limit point 1.38135), §7.2.
- Borwein–Hare–Mossinghoff, *The Mahler measure of polynomials with odd coefficients* (Bull. LMS 36, 2004): **[Not reached]** (the host's TLS certificate is invalid; I did not bypass it). Only a search snippet: they "follow Smyth" and use |γᵢ| ≤ 1 − |γ₀|².
- Smyth 1971 (Bull. LMS 3, 169–175), Schur 1917: **[Not reached]**; F4 is re-proved here.
- Jha–Thangadurai, arXiv 2610.33631 (read the introduction): states Smyth's theorem only.
