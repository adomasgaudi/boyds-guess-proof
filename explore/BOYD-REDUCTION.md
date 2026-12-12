# BOYD-REDUCTION: what Smyth's theorem already gives towards Boyd's sharp Schinzel–Zassenhaus constant, and what is left

> 2026-12-10, 01:00–02:00 Vilnius time. Overnight brief: try to prove Boyd's conjecture n·log house(α) ≥ (3/2)·log θ₀; first check the "k conjugates outside" reduction, then attack what is left.
> **Read:** `AGENT-ONBOARDING.md`, `RESULTS.md`, `explore/PRIOR-ART-HE.md`, `explore/KAPPA-BOUND.md`, `explore/PREPRINTS-CHECK.md` (He, shou), `explore/STRESS-SN.md` (searches around the cubic).
> **Scripts (Node, run from `explore/`):** `boyd-reduction-search.js` (exhaustive search over bounded coefficients, region classification, lemma checks; logs `boyd-reduction-search-n18-b1.log`, `-n10-b2.log`, `-n8-b3.log` and JSON), `boyd-reduction-pisot.js` (the five Pisot numbers of Theorem 2; He's slack at the cubic; log `boyd-reduction-pisot.log`), `boyd-reduction-kappa.js` (where Theorem K reaches Boyd's constant; log `boyd-reduction-kappa.log`).
> **Labels:** **[Proved]** complete argument here · **[Proved, given J]** uses Theorem J (`explore/SN-ATTEMPT.md`; one AI referee, no human) · **[Cited]** read at the named source · **[Cited, secondary]** known only through another source · **[Computed]** · **[Conjecture]** · **[Opinion]** · **[Not reached]**.

## Verdict

1. **Boyd's conjecture is not proved.** No step below is a proof of it, and nothing here gets close to the general case.
2. **The exec's reduction is correct [Proved, five lines, §2].** With k = number of conjugates outside the unit circle, house^k ≥ M(α), so Smyth's M ≥ θ₀ proves Boyd for every non-reciprocal α with **k ≤ 2n/3**. Non-units (|N(α)| ≥ 2) satisfy it trivially (n·log house ≥ log 2). The boundary k = 2n/3 passes **exactly through Boyd's extremal** x³ + x² − 1 (k = 2, n = 3, M = θ₀, both conjugates outside of equal modulus): both steps are equalities there. This matches the Lind–Boyd observation that extremal α have about 2n/3 roots outside [Cited: Smyth survey §7.2].
3. **New class [Proved, given the Dufresnoy–Pisot classification, §3]: Boyd holds for every non-reciprocal α with at most one conjugate inside the unit circle** (k ≥ n − 1). For a unit with one inside conjugate, 1/α is conjugate to ±γ with γ a Pisot unit and M(α) = γ; only five Pisot numbers lie below θ₀^{3/2} = 1.5247, and each passes. Equality only for x³ + x² − 1 (up to x ↦ −x). **Corollary: Boyd holds for every non-reciprocal α of degree ≤ 6**, and with Stankov's table for every α of degree ≤ 6 (computers had this already up to degree 28, Rhin–Wu 2007 [Cited, secondary]).
4. **The reciprocal side is open in general too, but much is covered [§4].** Unconditional: κ = ½ (no conjugate on the circle; Pritsker 2021, 0.4407 [Cited]); M(α) ≥ θ₀^{3/4} = 1.2348; degree ≤ 34 (Stankov's exact minima, smallest n·log house 1.184 [Cited]). Given Theorem J: share κ = k/n of conjugates outside at most **κ* = 0.3518** (certified), or all off-circle conjugates real (any κ) [Computed certificate]. Left: reciprocal α of degree ≥ 36 with some conjugates on the circle, a non-real conjugate off it, 0.3518 < κ < ½ and M < 1.2348.
5. **Left on the non-reciprocal side (region R1):** units with 2 ≤ j < n/3 conjugates inside the unit circle, and M(α) < θ₀^{3k/(2n)} (< 1.5247). The search (387 million polynomials, |coefficients| ≤ 1 to degree 18; ≤ 2 to degree 10; ≤ 3 to degree 8) found **no α at all in this open part**: every non-reciprocal unit with k > 2n/3 already has M large enough. The closest is x⁵ − x³ − x² + x + 1 (log M 0.3669 against the needed 0.3374) [Computed]. The first degree where R1 is non-empty in principle is 7 (k = 5, j = 2).
6. **Why the obvious sharpenings fail [§5].** He's resultant inequality is 43% loose at the extremal cubic [Computed], so no He-type argument can be sharp; He and Smyth have no synergy (both are satisfied by equal outside moduli); the inside roots enter He's bound only through factors ≤ 1. The j = 2 case needs a classification of complex Pisot numbers up to modulus θ₀^{3/4} = 1.2348; Garth (2003) has it only below 1.17 [Cited, secondary].
7. **Interest [Opinion]:** modest. The reduction (2) is a few lines and specialists surely know it in some form; the j ≤ 1 class (3) is a clean, checkable new case but follows from a 1955 classification. The useful output is the precise map of what is left (§6), with a sharp target: an M-inequality, Conjecture S, that would finish the non-reciprocal half.

---

## 1. The exact statement

Notation: α an algebraic integer of degree n, not 0 and not a root of unity; P its minimal polynomial; conjugates α₁…αₙ; R = house(α) = max|αᵢ|; M = M(α) = ∏ max(1, |αᵢ|); k = #{i : |αᵢ| > 1}, j = #{i : |αᵢ| < 1}, u = #{i : |αᵢ| = 1}. θ₀ = 1.3247179572… is the real root of x³ − x − 1 (the smallest Pisot number). B₀ = (3/2)·log θ₀ = 0.4217994 [Computed].

- **Schinzel–Zassenhaus form [Cited: Smyth survey §3, eq. (8); Stankov 2018 Conj. 1.1].** house(α) ≥ 1 + c/n for an absolute c > 0. Dimitrov proved it (c = (log 2)/4).
- **Boyd 1985 [Cited, secondary; Boyd's paper not reached: AMS bot check].** Smyth's survey §7.2: Smyth showed c cannot exceed (3/2)·log θ₀; "In 1985 Lind and Boyd ..., as a result of extensive computation, conjectured that, for degree d, the extremal α are nonreciprocal and have ∼ (2/3)d roots outside the unit circle ... This would imply that the best constant c is (3/2) log θ₀." Pritsker 2021 §1: Boyd's Conjectures (A)–(D); "Boyd conjectured that the optimal (largest possible) lower bounds for the house are all coming from non-reciprocal algebraic integers"; "if n is divisible by 3, then Boyd conjectured that (1) holds with c = (3/2) log θ₀". Stankov 2018 §1: "Boyd conjectured, using a result of C.J. Smyth, that c should be equal to 3/2 log θ".
- **The individual Conjectures A–D were not read**, so I do not state them one by one. What the three secondary sources agree on: the best constant in the Schinzel–Zassenhaus inequality should be (3/2)·log θ₀, attained in degrees divisible by 3 by x³ + x² − 1 composed with xᵐ (house θ₀^{1/(2m)}), and extremal α should be non-reciprocal.
- **The form used here (the brief's), called (B):** **n·log house(α) ≥ B₀ for every α.** It implies house ≥ e^{B₀/n} > 1 + B₀/n, so it implies the 1 + c/n form with c = B₀, and both are attained in the limit by the same family. (B) is the natural exponential form and agrees with all computed data (`explore/STRESS-SN.md` §3; this file §6), but I could not check whether Boyd wrote it this way. [Cited, secondary + Opinion]
- **Equality in (B):** x³ + x² − 1 has a real root 1/θ₀ and two complex roots of modulus θ₀^{1/2}, so 3·log house = (3/2)·log θ₀ exactly. It is the reversed polynomial of x³ − x − 1: α = 1/(conjugate of θ₀), so M(α) = θ₀ [Proved: unit, M(1/α) = M(α)].

## 2. The reduction [Proved]

**Lemma 1 (house versus Mahler measure).** k·log R ≥ log M. *Proof:* M = ∏_{|αᵢ|>1} |αᵢ| ≤ R^k. ∎ (Also in Smyth's survey, eq. (6) [Cited].) So **n·log R ≥ (n/k)·log M** whenever k ≥ 1.

**Lemma 2 (non-units).** If |N(α)| = |P(0)| ≥ 2 then n·log R ≥ log 2 = 0.693 > B₀. *Proof:* Rⁿ ≥ ∏|αᵢ| = |P(0)| ≥ 2. ∎ So only units matter, and for a unit ∏_{inside}|αᵢ| = 1/M.

**Lemma 3 (no circle roots).** If α is non-reciprocal then u = 0. *Proof:* if |αᵢ| = 1 then ᾱᵢ = 1/αᵢ is a conjugate (P has real coefficients), so P and P* = ±xⁿP(1/x) share a root; P is irreducible, so P divides P*, and equal degrees give P* = ±P, i.e. α is reciprocal. (αᵢ = ±1 would make α a root of unity.) ∎ For a reciprocal α the conjugates come in pairs αᵢ, 1/ᾱᵢ, so **k ≤ n/2**.

**Theorem A (the exec's lead).** If α is non-reciprocal and k ≤ 2n/3, then n·log R ≥ B₀. *Proof:* Smyth (1971): M(α) ≥ θ₀ for non-reciprocal α [Cited: Pritsker 2021 §1, Smyth survey]. With Lemma 1, n·log R ≥ (n/k)·log θ₀ ≥ (3/2)·log θ₀. (k ≥ 1 because M > 1.) ∎

**Equality analysis.** Equality in Theorem A needs k = 2n/3, M = θ₀ (Smyth's equality case) and all k outside conjugates of modulus exactly R (Lemma 1's equality case). The cubic x³ + x² − 1 meets all three. **So the reduction is sharp at Boyd's extremal**, which also shows that any proof of (B) must lose nothing in either step at k = 2n/3.

**Theorem A′ (general sufficient condition).** For any α with k ≥ 1: if log M(α) ≥ (3k/(2n))·log θ₀ then (B) holds. For reciprocal α (k ≤ n/2) this is implied by **M(α) ≥ θ₀^{3/4} = 1.23484**; Lehmer's number 1.17628 is below this, so small-measure reciprocal α are not covered. For any α it is implied by M(α) ≥ θ₀^{3/2} = 1.52470. ∎

**What is left after §2:**
- **R1 (non-reciprocal):** units with k > 2n/3 (so 1 ≤ j < n/3, u = 0) and log M < (3k/(2n))·log θ₀.
- **R2 (reciprocal):** log M < (3k/(2n))·log θ₀, so M < 1.2348.

## 3. A new class: at most one conjugate inside the unit circle [Proved, given a cited classification]

**Theorem 2.** Let α be non-reciprocal of degree n, not a root of unity, with at most one conjugate in the closed unit disc (j + u ≤ 1). Then n·log house(α) ≥ (3/2)·log θ₀, with equality only when n = 3 and P(x) = ±(x³ + x² − 1) or ±(x³ − x² + 1).

*Proof.*
1. By Lemma 3, u = 0. If α is not a unit, Lemma 2 gives the bound with strict inequality. So let α be a unit. Then j ≥ 1 (if every |αᵢ| > 1, |P(0)| = ∏|αᵢ| > 1), so j = 1 and k = n − 1. Also n ≥ 2 (degree-1 units are ±1).
2. Let β be the inside conjugate. It is real: β̄ is also a conjugate inside the circle, and there is only one. As α is a unit, |β| = ∏_{inside}|αᵢ| = 1/M.
3. 1/α is an algebraic integer (α is a unit) with conjugates 1/αᵢ. Exactly one of them, 1/β, has modulus > 1; it is real; the others have modulus < 1. So γ := |1/β| = ±1/β is a **Pisot number** (if 1/β < 0, use the conjugates −1/αᵢ of −1/α). γ has degree n, is a unit, and γ = M(α).
4. By Lemma 1 with k = n − 1: n·log R ≥ (n/(n − 1))·log γ. This is ≥ B₀ as soon as **log γ ≥ (3/2)·((n − 1)/n)·log θ₀**.
5. If that fails, γ < θ₀^{3/2} = 1.52470. **[Cited, secondary: Dufresnoy–Pisot determined all Pisot numbers below the golden ratio; the ten smallest, in increasing order, as listed on Wikipedia "Pisot–Vijayaraghavan number", §Small Pisot numbers, ref. [10] there.]** The Pisot numbers below 1.5247 are exactly: θ₀ = 1.32472 (x³ − x − 1, n = 3), 1.38028 (x⁴ − x³ − 1, n = 4), 1.44327 (x⁵ − x⁴ − x³ + x² − 1, n = 5), 1.46557 (x³ − x² − 1, n = 3), 1.50159 (x⁶ − x⁵ − x⁴ + x² − 1, n = 6); the sixth is 1.53416 > 1.5247.
6. Each of the five satisfies the inequality of step 4 [Computed, `boyd-reduction-pisot.log`]:

| γ | n | needed (3/2)((n−1)/n)·log θ₀ | log γ | margin |
|---|---|---|---|---|
| 1.32472 | 3 | 0.28120 | 0.28120 | 0 (equality) |
| 1.38028 | 4 | 0.31635 | 0.32228 | 0.0059 |
| 1.44327 | 5 | 0.33744 | 0.36691 | 0.0295 |
| 1.46557 | 3 | 0.28120 | 0.38225 | 0.101 |
| 1.50159 | 6 | 0.35150 | 0.40653 | 0.055 |

   So step 4 always applies, and (B) holds. (The margins are far above double-precision error; the first row is the identity n/(n−1) = 3/2.)
7. Equality forces equality in Lemma 1 and log γ = (3/2)((n−1)/n)·log θ₀, which by the table happens only for γ = θ₀, n = 3; then α is a root of the reversal of ±(x³ − x − 1) or of its x ↦ −x twin, i.e. of ±(x³ + x² − 1) or ±(x³ − x² + 1). ∎

**Corollary 2.1 [Proved, given the same citation].** (B) holds for every non-reciprocal α of degree n ≤ 6. *Proof:* by Theorem A for k ≤ 2n/3, Theorem 2 for k = n − 1, Lemma 2 for k = n; for n ≤ 6 no integer k lies strictly between 2n/3 and n − 1. ∎ For n = 7 the case k = 5 (j = 2) is not covered.
**Corollary 2.2.** With Stankov's exact reciprocal minima (degrees 2, 4, 6: n·log house = 1.925, 1.725, 1.674 [Computed from Stankov's Table 1]), (B) holds for **every** α of degree ≤ 6. Computers already knew more: Rhin–Wu (Math. Comp. 76, 2007) computed the minimal house for every degree ≤ 28 and found all extremals non-reciprocal [Cited, secondary: search-result abstract and Stankov 2018; paper not reached]. Whether their numbers confirm (B) to degree 28 I could not check.

**Novelty [Opinion, no search beyond §7 below].** Theorem 2 is two observations (1/α is Pisot; few small Pisot numbers) and may well be folklore. I found no statement of it. **Its value is that it settles the k = n − 1 end of the open range without a computer**, and that the margins in the table (0.0059 at the second Pisot number) show the k/n-graded M-bound of §6 is not far-fetched.

## 4. The reciprocal side: what is known

| Covered reciprocal α | Constant | Status | Source |
|---|---|---|---|
| No conjugate on the circle (κ = ½) | 0.44068 > B₀ | proved (Pritsker) | [Cited: Pritsker 2021, Theorem 1: house ≥ (1+√2)^{1/(2n)}] |
| M(α) ≥ θ₀^{3/4} = 1.2348 | ≥ B₀ | **[Proved]** | Theorem A′ |
| Degree n ≤ 34 | min n·log mr(n) = 1.184 (n = 10) | computed exact minima | [Cited: Stankov 2018, Table 1, mr(d) for even d ≤ 34; d·log mr(d) computed here] |
| Share κ = k/n ≤ **0.3518** of conjugates outside | ≥ B₀ | **[Proved, given J]**, certificate X = e^{4B₀} = 5.4043, λ = 6.179, slack 1.1·10⁻⁴ at κ = 0.3518 | Theorem K (`explore/KAPPA-BOUND.md` §2) and monotonicity in κ; `boyd-reduction-kappa.log` |
| All off-circle conjugates real (Salem numbers, etc.), any κ | c_real(½) = 0.466 > B₀ | **[Proved, given J]** | Theorem K-real, KAPPA-BOUND §2–3; certificate re-run in `boyd-reduction-kappa.log` |
| All reciprocal α | 0.3794 (ours, given J), 0.3723 (shou, unrefereed), 0.3466 (Dimitrov for κ = ½ only) | below B₀ | RESULTS.md rows 2, 7; PREPRINTS-CHECK |
| Large n via Lehmer-type bounds | log M ≥ ¼(log log n/log n)³ (Voutier), so (n/k)·log M → 0 for fixed κ | no help | [Cited via KAPPA-BOUND §5.2] |

**So R2 is exactly:** reciprocal α of degree n ≥ 36 with u ≥ 1 conjugates on the circle, at least one non-real conjugate off the circle, 0.3518 < κ < ½ (the last two given J; unconditionally 0 < κ < ½), and M(α) < θ₀^{3κ/2} < 1.2348. The smallest known value of n·log house for reciprocal α is about 1.18–1.25 (STRESS-SN §3; Stankov's Conjecture 1.2), so R2 is believed empty, but proving that is a Lehmer-type statement for polynomials with **many** roots off the circle (≥ 70% of them), which I found no theorem for [one web search, §7].

## 5. Attacks on R1 that do not work, and why [Proved or Computed as marked]

- **He's resultant inequality is loose at the extremal.** For x³ + x² − 1: |Res(P, P*)| = 1, while He's bound ∏|1 − |αᵢ|⁶| = 1.4302 [Computed, `boyd-reduction-pisot.log`]. Any argument of the form "1 ≤ |Res| ≤ He's bound" has 43% slack at Boyd's extremal, so it cannot prove (B). (He's route gives n·log R ≥ (log 2)/2 = 0.3466 for every k.)
- **He plus Smyth has no synergy [Proved].** Write xᵢ = |zᵢ|^{2n} ≤ X = R^{2n} for the outside roots. He gives ∏(xᵢ − 1) ≥ 1, Smyth gives ∏xᵢ ≥ θ₀^{2n}; both are satisfied with all xᵢ = X once X ≥ max(2, θ₀^{2n/k}). So the pair proves nothing beyond max(0.3466, (n/k)·log θ₀).
- **The inside roots do not help He's bound.** For a unit the j inside roots have product 1/M, so they are small on average; but in He's bound they contribute factors 1 − |β|^{2n} ≤ 1 that are close to 1 when β is small. Splitting the resultant into outside–outside, mixed and inside–inside blocks and applying He to each block makes it worse: the mixed factors |1 − zβ̄| can only be bounded by 1 + R|β|, and with k ≈ n of them this costs far more than it gains.
- **Dubickas's inequality M²·|∏ log|αᵢ||^{1/n} ≥ 1/(2n) (Ramanujan J. 2000) [Cited: abstract, via PRIOR-ART-HE row 5].** [Sketch, not checked] In R1 with j/n → 0 and n·log R = c, AM–GM on the inside logs gives roughly 1/2 ≤ M²·c, so with M ≤ e^c only c ≳ 0.28 — not enough.
- **j = 2 by the method of Theorem 2.** Then 1/α has exactly two conjugates outside the circle: a real pair, or a complex pair w, w̄ (a complex Pisot number, M = |w|²). One would need all such numbers with M < θ₀^{3/2}, i.e. |w| < θ₀^{3/4} = 1.2348. Garth (C. R. Math. 336, 2003) determined the complex Pisot numbers of modulus < 1.17 and found no limit point there; the smallest modulus is √θ₀ = 1.1509 (Chamfy) [Cited, secondary: search-result abstract]. Note that Boyd's cubic x³ + x² − 1 is itself a complex Pisot number (one conjugate pair outside, of modulus √θ₀, one real root inside) [Proved], so the extremal of (B) is the smallest complex Pisot number. 1.17 is not enough: modulus < 1.17 means M < 1.3689, which covers the complex-pair subcase of j = 2 only for n ≤ 7 (the threshold θ₀^{3(n−2)/(2n)} is 1.3515 at n = 7 and 1.3722 at n = 8), and says nothing about the real-pair subcase. Limit points of complex Pisot numbers between 1.17 and 1.2348, if any, would give infinite families in R1's M-range; for them (B) would have to come from the house directly, not from M.

## 6. What is left, precisely, and the computational picture

**Open part of Boyd's conjecture after this file:**
- **R1:** non-reciprocal units of degree n ≥ 7 with 2 ≤ j < n/3 conjugates inside the unit circle (no conjugate on it) and M(α) < θ₀^{3(n−j)/(2n)}.
- **R2:** as in §4.

**Conjecture S (an M-inequality that would close R1) [Conjecture].** For every non-reciprocal α of degree n with k > 2n/3 conjugates outside the unit circle, log M(α) ≥ (3k/(2n))·log θ₀. By Lemma 1 it implies (B) for all non-reciprocal α. Theorem 2 proves it for k = n − 1. As k/n → 1 it asks for M ≥ θ₀^{3/2} = 1.5247, a strengthening of Smyth's θ₀ for numbers far from reciprocal (most conjugates outside). I found no such graded Smyth inequality in the literature [Not found; searches in §7].

**Search [Computed, `boyd-reduction-search.js`].** All monic P with P(0) = ±1 (non-units are done by Lemma 2), coefficients in [−B, B], degree ≤ N; a rigorous power-sum filter (|sₘ| ≤ n·Rᵐ, sₘ from Newton's identities, m ≤ 3n) keeps those that can have n·log house < 0.75; then Aberth roots, an exact square-free test mod two primes, and an irreducibility test (no conjugation-closed proper subset of roots with an integer product polynomial).

| Range | Polynomials | Irreducible, non-cyclotomic, n·log house < 0.75 | Minimum, k ≤ 2n/3 (Theorem A) | Minimum, k > 2n/3 (R1) | In open R1 (M too small) | Reciprocal with value < 0.75 |
|---|---|---|---|---|---|---|
| B = 1, n ≤ 18 | 387,420,486 | 262 | 0.421799 (x³ − x² + 1 family) | 0.573983, x⁵ − x³ − x² + x + 1 (k = 4, j = 1) | **0** | 0 |
| B = 2, n ≤ 10 | 4,882,810 | 96 | 0.421799 | 0.573983 | **0** | 0 |
| B = 3, n ≤ 8 | 1,921,598 | 60 | 0.421799 | 0.573983 | **0** | 0 |

- Every survivor passed the three lemma checks (Lemma 1, Smyth's bound, Theorem A); no conjugate of a non-reciprocal survivor was within 10⁻⁹ of the circle.
- The smallest R1 values with j ≥ 2 are 0.583181 (x⁸ − x⁷ + x⁴ − x² + 1, k = 6, j = 2, log M 0.3686 against the needed 0.3163) and 0.611081 (a degree-11 example, k = 8, j = 3). Everything in R1 found sits at least 0.0295 above the M-threshold of Conjecture S, the closest being the j = 1 case covered by Theorem 2.
- The 40 smallest non-reciprocal values have k/n ∈ {2/3, 4/5, 3/4, …}; the minimum is always at k/n = 2/3 (the cubic and its compositions xᵐ).
- **Limits:** bounded coefficients only, so this is evidence, not a complete list by degree; a sibling session is doing the complete small-degree verification, so I did not duplicate it.

**Next steps, in order of promise [Opinion].**
1. Conjecture S at j = 2: get the full Garth/Chamfy list of complex Pisot numbers (and real "two outside" units) up to modulus 1.2348, or prove there is no limit point there. That would extend Theorem 2 to k = n − 2, hence (B) for non-reciprocal α of degree ≤ 9 (k ∈ {n−2, n−1} covers 2n/3 < k for n ≤ 9).
2. A Smyth-type auxiliary-function proof of Conjecture S: Smyth's proof of M ≥ θ₀ is sharp exactly at the reversed plastic number, the extremal of (B); a version that tracks how many roots lie outside is the natural candidate. I did not attempt it tonight; it needs Smyth's 1971 paper in hand.
3. On the reciprocal side, a Lehmer bound for polynomials with ≥ 70% of roots off the circle would close R2 given Theorem J.

## 7. Sources and what was not reached

- Read in the built-in browser: Smyth, *The Mahler measure of algebraic numbers: a survey* ([ar5iv math/0701397](https://ar5iv.labs.arxiv.org/html/math/0701397)), §3 and §7.2; Pritsker 2021 ([arXiv 2101.06710](https://arxiv.org/html/2101.06710)) §1–2; Stankov 2018 ([arXiv 1806.06424](https://arxiv.org/html/1806.06424)) §1 and Table 1; Wikipedia, [Pisot–Vijayaraghavan number](https://en.wikipedia.org/wiki/Pisot%E2%80%93Vijayaraghavan_number), §Small Pisot numbers.
- Search results only: Rhin–Wu 2007 ([AMS](https://www.ams.org/mcom/2007-76-258/S0025-5718-06-01958-2/), bot check, not reached); Garth 2003 ([Numdam](https://www.numdam.org/item/CRMATH_2003__336_12_967_0)); Dubickas–Smyth, *The Lehmer constants of an annulus* (JTNB 2001, [Numdam](https://www.numdam.org/item/JTNB_2001__13_2_413_0/)) — not read; it may contain annulus results relevant to R1.
- **Not reached:** Boyd 1985 itself (so Conjectures A–D are not quoted), Smyth 1971, Dufresnoy–Pisot 1955 (the Pisot list is secondary), Dubickas 1997.
- Web searches (4): Boyd conjecture proved cases; Lehmer constants of an annulus; Rhin–Wu; Mahler measure versus share of roots outside the circle (nothing relevant found); Pisot numbers below φ; Garth.
