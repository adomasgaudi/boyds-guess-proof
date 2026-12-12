# DIMITROV-CONSTANT: is there room in Dimitrov's (log 2)/4?

> 2026-12-08 · kill test for target 2 of `explore/TARGETS-2.md`. Sources: Dimitrov, arXiv [1912.12545](https://arxiv.org/abs/1912.12545) (HTML v1, read to §5.3); Pritsker, arXiv [2101.06710](https://arxiv.org/abs/2101.06710) (HTML v1, read to Lemma 7). Both were read by subagents, with quotes; the tails of both papers were not read verbatim.
> Scripts (Node, `node explore/<file>.js`): `dimitrov-capacity.js` (capacity solver and self-tests), `dimitrov-extremal.js`, `dimitrov-reciprocal.js` (≈6 min), `dimitrov-falsify.js`, `dimitrov-conjA-n4.js`.
> Labels: **[Proved]** · **[Cited]** · **[Observed]** numerics · **[Spec]**.

## Verdict

1. **The method as written gives exactly (log 2)/4, and here is why [Proved, from the paper].** Dimitrov's auxiliary function √(P₂P₄) has its branch points at αᵢ² and αᵢ⁴. It is single-valued off the hedgehog K = ⋃[0, αᵢ²] ∪ [0, αᵢ⁴] (2n spikes), and its expansion lies in ℤ[[1/X]] by the congruence P₄ ≡ P₂ mod 4. Pólya/Bertrandias: if the transfinite diameter d(K) < 1, the function is rational, and then α is a root of unity. Dubinin's theorem bounds d(K) ≤ (max|spike|^{2n}/4)^{1/(2n)} ≤ (R^{8n}/4)^{1/(2n)} with R = house(α). This is < 1 iff R < 2^{1/(4n)}. **The loss:** Dubinin is sharp only for equal spikes in a regular star, but here every spike is bounded by the longest length R⁴, while n of the spikes (to αᵢ²) have length ≤ R², and in the critical case many have length 1.
2. **Where the constant actually binds [Proved + Cited].** For non-reciprocal α, Smyth already gives house ≥ θ₀^{1/n}, so c ≥ log θ₀ = 0.2812 (Dubickas: 0.3096). For reciprocal α with no conjugate on |z| = 1: Dimitrov Thm 6 gives (log 2)/2 and Pritsker gives log(1+√2)/2 = 0.4407. So **(log 2)/4 is needed only for reciprocal α with some conjugates on the unit circle**, and the worst case is Salem-like α (few conjugates off the circle). For k pairs off the circle, the same Dubinin step gives c ≥ (log 2)/4 · n/(n − k). That is weakest at k = 1, exactly where the truth is strongest (Salem numbers have n·log λ ≳ 1.6). The bound is bad there because it treats the 2(n − 2) unit-length spikes as if they had length λ⁴.
3. **Room, numerically: a sharp hedgehog bound would give c ≈ 0.4457 for every reciprocal α, and hence a general constant of min(Dubickas 0.3096, 0.4457) = 0.3096 [Observed, unproved].** Best numbers:
   - Dimitrov's argument with all α treated alike, using a two-length bound (Conjecture A below): **c = ½·log((√17 − 1)/2) = 0.22286** (+29% over 0.17329). This is also the *ceiling* of that uniform argument: explicit configurations reach d(K) = 1 there.
   - Reciprocal α, with or without unit-circle conjugates, in k-fold symmetric models with sharp (numerically maximised) capacities: threshold **c ≈ 0.4457** at κ = k/n = ½, rising to 0.49, 0.53, 0.57, 0.61, 0.69, 0.77, 0.91 as κ falls (0.4, 1/3, 2/7, 1/4, 1/5, 1/6, 1/8). So the minimum over κ is at κ = ½.
   - Combined: the general constant would become **0.3096** (limited by Dubickas's non-reciprocal bound, not by Dimitrov's method), i.e. **+79%**.
   **What would have to be proved:** a multi-length Dubinin inequality (Conjecture B below), valid for *all* spike directions, not only the symmetric ones I optimised over. I could not find it in the literature (one search; Akhmedzyanova–Dubinin 1999 on radial transformations is unread and is the place to look first). Nothing here is a theorem.
4. **Pritsker's weighting does not obviously help the general case [Proved observation + Spec].** A new small observation: WLOG α is a unit (otherwise |N(α)| ≥ 2 gives c ≥ log 2). Then P₂(0)P₄(0) = N(α)⁶ = 1, so √(P₂P₄) is integral at 0 as well as at ∞, and Robinson's criterion (Pritsker's tool) is available without reciprocity. But Robinson needs a cut set E that avoids 0 and does not separate 0 from ∞. In the extremal configurations (branch points spread round the unit circle), pairing neighbours by arcs gives, at R = 1, t_w = cap(E) = 2^{−1/(2n)} (n arcs of angle π/n; arc capacity sin(φ/4) after z ↦ zⁿ), which is worse than the hedgehog's 2^{−1/n}. For E symmetric under z ↦ 1/z̄, Pritsker's Lemma 5 gives exactly t_w = cap(E). Pritsker's gain comes from reciprocal pairs α, 1/ᾱ lying on the same ray, which the general case lacks. **Not tested numerically beyond this argument.**
5. **Literature [Cited, searched 2026-12-08].** No improvement of the general constant (log 2)/4, nor of the reciprocal-with-circle-roots case, was found since Dimitrov 2019 and Pritsker 2021. Later work: Cangini 2026 (relative/dynamical, arXiv 2610.28782); Habegger–Schmidt (dynamical analogue); small-degree house tables.

**Honest rating.** The kill test did **not** kill target 2. There is a concrete, checkable gap: Dubinin's max-length bound throws away the actual spike lengths. A *proved* two-length or multi-length hedgehog inequality would raise the general constant to about 0.22 (Conjecture A) or 0.31 (Conjecture B plus Dubickas). But the whole gain rests on an extremal capacity inequality that is a genuine Dubinin-style theorem, probably proved by polarization/dissymmetrization, and I have not proved it. My odds that Conjecture A is true: high (numerics match to 10⁻⁴ for n = 2, 3 and are not beaten at n = 4, and it is exact for symmetric configurations). Odds that it is provable in weeks by a non-specialist: low to moderate.

---

## 1. Exactly where the constant comes from

| step | statement | source |
|---|---|---|
| auxiliary series | f(1/X) = √(P₂*(1/X)·P₄*(1/X)) ∈ ℤ[[1/X]], where P_m has roots αᵢ^m | Dimitrov eq. (1), Prop 2.2 |
| integrality | P₄ ≡ P₂ mod 4 (Smyth/Arnold), so P₂P₄ is a square mod 4, and √(1 + 4Y) ∈ ℤ[[Y]] | Lemma 2.1, eq. (3)–(4) |
| cut set | hedgehog K(αᵢ², αᵢ⁴): 2n radial spikes; f is single-valued on Ĉ ∖ K | §3–4 |
| rationality | Bertrandias (Cor 5): f ∈ ℤ[[1/X]], analytic off K, d(K) < 1 ⇒ f rational. Threshold **d(K) < 1** | Thm 4, Cor 5 |
| capacity | Dubinin: d(K(a₁…a_N)) ≤ (max\|aᵢ\|^N/4)^{1/N}, with equality iff a regular N-gon | Thm 3 |
| chain | N = 2n, max\|aᵢ\| ≤ R⁴: d(K) ≤ R⁴·4^{−1/(2n)} < 1 ⇔ R < 2^{1/(4n)} | proof of Thm 1 |
| endgame | rational ⇒ P₂P₄ a square ⇒ α^2 = σ(α⁴) ⇒ root of unity (Lemma 2.3), with an induction when P₂ is reducible | §4 |

The factors: the **4** in 2^{1/(4n)} = 4^{1/(8n)} is the segment capacity b/4; the exponent **4** on R is the α⁴ spike; the **2n** is the spike count. Prime 2 is optimal among Dimitrov's variants. For p = 3 (spikes α³, α⁹) the same chain gives R⁹·4^{−1/(2n)}, c = (log 2)/9. With the sharp two-length bound it gives c = ⅓·log t, where t³ + t = 4 (t = 1.3788), so c = 0.107: worse. √(P₁P₂) is integral only mod 2, so a 2-adic radius ½ would be needed, and d(K) < ½ is impossible near R = 1. **[Proved]**

## 2. The two-length gap

**Conjecture A (two-length Dubinin).** A hedgehog with n spikes of length ≤ a and n spikes of length ≤ b has d(K) ≤ ((aⁿ + bⁿ)/4)^{1/n}, with equality for the alternating regular 2n-star.
- *Exact for symmetric configurations [Proved]:* the alternating star is mapped by z ↦ zⁿ onto the segment [−bⁿ, aⁿ], whose capacity is (aⁿ + bⁿ)/4.
- *Extremality [Observed, `dimitrov-extremal.js` E2]:* free-angle maximisation for n = 2, 3 (b = 0.5, 0.8, 0.95) always ends at the alternating star, matching the formula to within 2·10⁻⁴; at n = 4 (b = 0.6, 0.9; `dimitrov-conjA-n4.js`) no arrangement found exceeds it (best 0.7276 vs 0.7290, 0.8018 vs 0.8022) (the solver's error; it reproduces 4^{−1/N} and (a + b)/4 to 3·10⁻⁴).
- *Consequence [Proved, given A]:* with a = R⁴, b = R², d(K) < 1 ⇔ t² + t < 4 where t = R^{2n}, so house ≥ ((√17 − 1)/2)^{1/(2n)} and c = 0.22286.
- *This is the ceiling of the uniform argument [Observed + Proved]:* for odd n, conjugates with 2θ_k = (2k+1)π/n have their α⁴ directions on the even multiples of π/n. That is the alternating star, so d(K) = 1 exactly at the A-threshold. A conjugation-closed version exists up to one doubled spike (the pair ±iR). In `dimitrov-extremal.js` E3 the free and conjugation-closed maximisations at R = 1 approach the regular 2n-star (Dubinin's equality case), and the R-thresholds of those configurations are 0.223–0.227.

## 3. The case that actually binds: reciprocal with circle conjugates

For reciprocal α, the spike to 1/ᾱ⁴ is contained in the spike to α⁴, so only the k off-circle roots outside the circle and the m = n − 2k circle roots contribute: k spikes ≤ R⁴, k ≤ R², 2m of length exactly 1.

**Conjecture B (multi-length).** The hedgehog capacity for these lengths is maximised by a k-fold symmetric arrangement. Under z ↦ z^k that reduces to a p-star (p = 2 + 2m/k) with lengths e^{4cκ}, e^{2cκ}, 1, …, 1 and d(K)^k = cap(p-star).

| κ = k/n | 1/2 | 0.4 | 1/3 | 2/7 | 1/4 | 1/5 | 1/6 | 1/8 |
|---|---|---|---|---|---|---|---|---|
| threshold c | **0.4468** (exact 0.4457) | 0.4900 | 0.5314 | 0.5739 | 0.6147 | 0.6938 | 0.7681 | 0.9069 |

[Observed, `dimitrov-reciprocal.js`; bisection precision about 2·10⁻⁴ in c, solver error about 3·10⁻⁴ in capacity.] The minimum is at κ = ½ (no circle roots), where the condition is e^{2c} + e^{c} < 4, so exactly c = log((√17 − 1)/2) = 0.4457. That slightly *exceeds* Pritsker's 0.4407 for that subclass. Only k | 2m and equal moduli were tested; smaller moduli only shrink K, by monotonicity.

**Falsification test [Observed, `dimitrov-falsify.js`].** Among reciprocal non-cyclotomic polynomials (coefficients in {−1, 0, 1}, degree ≤ 16; in {−2…2}, degree ≤ 10), the minimum of n·log(house) is 1.184, far above 0.4457. No contradiction. The same scan over non-reciprocal polynomials gives 0.42180 (x¹² − x⁸ + 1), which is Boyd's conjectured optimum (3/2)·log θ₀ = 0.4217. That is a good sanity check of the code.

## 4. What would have to be proved, and next step

- **Minimum useful theorem:** Conjecture A for all directions ⇒ general c ≥ 0.2229 (Dimitrov's proof with one changed inequality; the Lean change would be confined to the `Hedgehog`/`DubininReduction` modules of the existing development [unconfirmed: module names from TARGETS-2]).
- **Full theorem:** Conjecture B (or any sharp multi-length bound) for reciprocal α ⇒ reciprocal c ≥ 0.4457 ⇒ general c ≥ 0.3096 (Dubickas-limited).
- **First step:** read Dubinin's book (*Condenser Capacities and Symmetrization in Geometric Function Theory*, 2014; Cor 4.7 and its source theorem) and Akhmedzyanova–Dubinin 1999. Dubinin's proof of the equal-length case (dissymmetrization) may already handle unequal lengths with an n-fold "alternating" structure. If it does, Conjecture A is a citation, not a theorem to prove.
- **Risk:** Conjecture A could fail for some asymmetric arrangement at larger n. The numerics cover n = 2, 3, 4 only, with a crude random search; n = 5–8 with a better optimiser should be run before investing.
