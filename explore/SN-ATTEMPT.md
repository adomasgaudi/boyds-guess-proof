# SN-ATTEMPT: the circle inequality (S_n), attacked again

> 2026-12-08, evening (Vilnius time). Follows `explore/TWO-LENGTH-PROOF.md` (its §1 Lemma 1.4 and §7) and `explore/DIMITROV-CONSTANT-CHECK.md`.
> Sources: the public Lean proof [mlgraham/lean-eval-dimitrov-submission](https://github.com/mlgraham/lean-eval-dimitrov-submission), files `KonyaginLev.lean`, `TruncProfile.lean`, `Transplant.lean`, `BoundaryProfile.lean` (read by a subagent; `LayerCake.lean` **not read**). fedja's MathOverflow answer [a65769](https://mathoverflow.net/questions/64099/the-maximum-of-a-polynomial-on-the-unit-circle) (2011) and Eremenko's answer there (located by a subagent through the Stack Exchange API; **I did not read them myself**).
> Scripts (Node; run from `explore/`): `sn-core.js` (shared), `sn-jensen.js`, `sn-jensen-test.js`, `sn-gamma.js`, `sn-reciprocal.js`, `sn-hessian.js`; the referee's independent `sn-referee-check.js`.
> Labels: **[Proved]** complete argument written here · **[Cited]** with source · **[Computed]** numerics, a number only · **[Observed]** numerical evidence for a statement · **[Conjecture]** · **[Opinion]**.

## Verdict

**(S_n) itself: still stuck. But a weaker, multi-length inequality of the same kind (Theorem J) is proved.**
- It raises Dimitrov's hedgehog step from (log 2)/4 = 0.17329 to 0.21142 for all α.
- It gives 0.37807 for reciprocal α.
- Combined with Smyth's theorem, this gives **n·log house(α) ≥ log θ₀ = 0.28120 for every non-cyclotomic algebraic integer** (+62%).
- All of this is proved here. **An independent referee agent** (fresh context, its own script `sn-referee-check.js`, 300 random configurations) **found no error** in Lemma L, Theorem J, J1/J2, D, R or G. It found four small write-up gaps, now fixed in §1.1, §3.4 and §3.5. Novelty is still unchecked by a specialist (item 4).

1. **The reduction is correct [Proved, §1].** (S_n) as stated in TWO-LENGTH-PROOF §1 is equivalent to Conjecture A, including the degenerate cases Dimitrov needs (coinciding or overlapping spikes).
2. **New: Theorem J [Proved, §3].** A refinement of fedja's Jensen-formula proof of the one-length inequality. For a hedgehog of capacity 1 written in the (S_n) chart with arc maxima h_k of H, and for every λ > max h_k,

   (1/n) · Σ_k m(h_k/λ) ≥ 2π · log(λ/(λ − 1)),  where m(ρ) = 2∫₀^ρ (arcsin s)/s ds  (so m(1) = π log 2).

   With all h_k equal this is exactly the Dubinin/Konyagin–Lev bound. With two groups it gives a genuine two-length inequality (Corollary J2):

   **d(K)ⁿ ≤ aⁿ · (1 − 2^{−1/2} · e^{−m(r)/(2π)}),  r = (b/a)ⁿ,**

   for any hedgehog with n spikes of length ≤ a and n of length ≤ b ≤ a, in arbitrary directions. It equals Dubinin's bound aⁿ/2 at r = 1 and is strictly smaller for every r < 1.
3. **Consequence for Dimitrov's theorem [Proved here, given Dimitrov's reduction as cited in DIMITROV-CONSTANT-CHECK §1, §3]:** every algebraic integer α of degree n that is not zero or a root of unity has

   **house(α) ≥ x\*^{1/(4n)}, i.e. n·log house(α) ≥ ¼·log x\* = 0.211427,** where x\* = 2.3296276… is the root of π log 2 + m(x^{−1/2}) = 2π log(x/(x − 1)).

   That is **+22.0%** over (log 2)/4, and 77% of the way from (log 2)/4 to the 0.22284 that Conjecture A would give. A one-parameter variant (§3.4) gives 0.21166 [Computed].

   **Better still, because (J) is multi-length (§3.5):**
   - Reciprocal α: n·log house ≥ 0.378072 (Theorem R). The unit-circle conjugates' spikes are charged at length 1 instead of R⁴.
   - With Smyth's non-reciprocal bound [Cited], **every** non-cyclotomic algebraic integer satisfies n·log house(α) ≥ log θ₀ = 0.281200 (Corollary G).
   - The binding case is now Smyth's, not the hedgehog.
4. **Novelty [searched, not proved].** A literature search on 2026-12-08 (arXiv API, MathOverflow via the Stack Exchange API; zbMATH and Google Scholar unreachable) found no improvement of (log 2)/4 and no two-length Dubinin or Konyagin–Lev inequality. The newest citation found (Silverman, MathOverflow, Aug 2024) still quotes 2^{1/(4n)}. **This needs an independent check of the proof and a specialist's prior-art check before anyone calls it new.** The ingredients are known: fedja's argument and a layer-cake bound. The new step is keeping one arc maximum per arc instead of the global maximum.
5. **Also here:**
   - the local picture: K_alt is a strict local maximum, with explicit numerical Hessians for n ≤ 6 [Observed, §5];
   - the Z_n-symmetric mode is proved globally [Proved, §5];
   - a reduction: Conjecture A for n′ implies it for every Z_{n/n′}-symmetric configuration [Proved, §1.4];
   - the equal-gap case of (S_n) is a statement about polynomials, and it is TWO-LENGTH-PROOF's Theorem 3 [Proved, §1.3].

**Strongest statements proved (not yet independently checked):**
- Corollary J2 for all hedgehogs.
- n·log house(α) ≥ 0.211427 for every non-cyclotomic algebraic integer α ≠ 0 from the hedgehog alone (Theorem D).
- n·log house(α) ≥ 0.378072 for reciprocal α (Theorem R).
- With Smyth's theorem, n·log house(α) ≥ log θ₀ = 0.281200 for every non-cyclotomic α ≠ 0 (Corollary G).

**Where it is stuck:** Theorem J is sharp only when all arc maxima are equal. Near the alternating star it loses, because the B-arcs (maxima β < α) are measured against a level λ > α. In (S_n) form, J proves α + β ≥ 3.85 at β/α = 0.64, where (S_n) wants 4 (§4). Closing that gap needs a test function in Jensen's formula that sees the two groups separately. §6 says why the obvious choices fail.

---

## 1. Checking the reduction

### 1.1 (S_n) is stated correctly [Proved]

TWO-LENGTH-PROOF Lemma 1.4 says the following.
- A hedgehog K of capacity 1 with N distinct spike directions is the complement of Φ(|w| > 1), with Φ(w) = w·∏ⱼ(1 − zⱼ/w)^{pⱼ}, zⱼ = e^{ixⱼ}, pⱼ > 0, Σpⱼ = 2.
  - This is the exterior Schwarz–Christoffel map for a radial-slit domain [Cited: classical; the same map is the basis of the Lean proof's `ArmBridge` and of Eremenko's MathOverflow answer, as reported by a subagent].
  - It is cross-checked numerically in `twolength-phi.js` and `dimitrov-check-sc.js`, where capacity is exact to 10⁻¹².
  - `SN-ATTEMPT-PRELIM.md` Claim 1.1 proves the converse (every capacity-1 hedgehog arises this way): log(Ψ(w)/w) is the Schwarz integral of its boundary argument. I checked that proof (§6b). A textbook reference is still wanted for a paper.

I re-derived the boundary behaviour:
- On w = e^{iu}, |Φ| = ∏|e^{iu} − zⱼ|^{pⱼ}.
- The argument of Φ is u + Σpⱼ·arg(1 − e^{i(xⱼ−u)}). On an arc this has slope 1 − Σpⱼ/2 = 0, so each arc goes onto one ray.
- At xⱼ the argument jumps by πpⱼ.
- Hence spike k has length L_k = max over arc k of |Φ|, and the angular gaps are πpⱼ.

With qⱼ = n·pⱼ (Σqⱼ = 2n) and H = |Φ|ⁿ = ∏|e^{iu} − zⱼ|^{qⱼ}, the statement "capacity 1 ⇒ aⁿ + bⁿ ≥ 4" reads max_A H + max_B H ≥ 4. That is (S_n), and scaling gives the general case. ✔

### 1.2 It covers the case Dimitrov needs [Proved]

Dimitrov's set K = ⋃[0, αᵢ²] ∪ [0, αᵢ⁴] may have coinciding directions (a long and a short spike on one ray, or repeated spikes).
- The union of spikes on one ray is the longest of them, so K is a hedgehog with N ≤ 2n distinct spikes.
- At most n of them are bounded only by R⁴; the others are bounded by R².
- In the chart this means N ≤ 2n arcs, while Σq stays 2n (q = n·p is a normalisation, not an atom count).
- Conjecture A in the form "at most n arcs with maximum ≤ x, the rest ≤ √x" is what is used. Every inequality below is stated in that form, so nothing is lost.

(Reducible P₂ is handled by Dimitrov's induction, which transfers any constant: DIMITROV-CONSTANT-CHECK §3.)

### 1.3 The equal-gap case is about polynomials [Proved]

Equal gaps mean all pⱼ = 1/n, i.e. qⱼ = 1. Then H = |P(e^{iu})| with P(w) = ∏(w − zⱼ), a monic polynomial of degree 2n with all roots on the circle. So (S_n) with q ≡ 1 says:
- For every such P and every split of its 2n root-arcs into n + n, max_A |P| + max_B |P| ≥ 4.

This is exactly TWO-LENGTH-PROOF Theorem 3 (regular 2n-gon of directions, any assignment), read in the chart. The alternating extremal is P = w²ⁿ + c·wⁿ + 1, |c| < 2. Its A-tips are where wⁿ = 1, with P = 2 + c, and its B-tips are where wⁿ = −1, with P = 2 − c. Checked to 10⁻¹⁵ in `sn-hessian.js` (sanity lines). So **the hard part of (S_n) is entirely in unequal weights qⱼ**: the positions of the zⱼ alone never break it.

### 1.4 Reduction by symmetry [Proved]

If K is invariant under rotation by 2π/d with d | n, then K is the full preimage of K′ = {zᵈ : z ∈ K} under z ↦ zᵈ.
- K′ has n/d long spikes of length aᵈ and n/d short spikes of length bᵈ, and d(K) = d(K′)^{1/d} [Cited, standard: d(p⁻¹E) = d(E)^{1/deg p} for monic p].
- So Conjecture A for n/d gives d(K)ⁿ = d(K′)^{n/d} ≤ ((aᵈ)^{n/d} + (bᵈ)^{n/d})/4 = (aⁿ + bⁿ)/4.

Hence:
- **(S_{n′}) implies (S_n) on every Z_{n/n′}-symmetric configuration.**
- With n′ = 1, which is TWO-LENGTH-PROOF Theorem 1, every Z_n-symmetric configuration (one long and one short spike per sector, at any relative angle) satisfies Conjecture A.
- A complete proof for n = 2 would therefore cover every Z_{n/2}-symmetric configuration too.

### 1.5 Does Dimitrov's structure make it easier? [Proved: no, near the extremum]

In K(αᵢ², αᵢ⁴), each long spike is the image of a short one under Q(z) = z². So K = S ∪ Q(S), with S = ⋃[0, αᵢ²].
- I agree with TWO-LENGTH-PROOF §8. For odd n, the directions 2θ_k = (2k+1)π/n are closed under conjugation and give exactly the alternating star.
- So any proof restricted to sets of the form S ∪ Q(S) must still handle neighbourhoods of K_alt.
- I found no use of the Q-structure, and Theorem J below does not need it.

## 2. The one-length inequality via Jensen's formula (fedja's proof, re-derived in the chart)

[Cited: the Lean proof's `KonyaginLev` → `TruncProfile.total_bound` → `Transplant.arc_estimate` chain, credited there to "fedja's proof"; the per-arc lemma `LayerCake.observation_sharp` was not read. Every step below is re-proved here.]

Put F(w) = ∏ⱼ(1 − w·z̄ⱼ)^{qⱼ}, using principal branches. Each factor 1 − w·z̄ⱼ has Re ≥ 0 on the closed disc.
- F is analytic in |w| < 1, continuous on |w| ≤ 1, and F(0) = 1.
- On the circle |F(e^{iu})| = H(u).
- On each open arc, arg F(e^{iu}) = Σqⱼ((u − xⱼ)/2 − π/2), counting u − xⱼ mod 2π in (0, 2π). This is **affine with slope Σqⱼ/2 = n**.

Fix λ > max H.
- By the maximum principle |F| < λ on the closed disc, so G = λ − F has no zeros there, and log|G| is harmonic inside and continuous up to the boundary.
- The mean value property gives

  **(J0)** (1/2π)∫₀^{2π} log|λ − F(e^{iu})| du = log(λ − 1).

  (λ > 1 because max H ≥ 1, as (1/2π)∫log H = log|F(0)| = 0.)
- The proof then bounds the left side from below arc by arc.

## 3. Theorem J

### 3.1 Lemma L (layer cake on an argument interval) [Proved]

*Statement.* Let I be an interval of any length, 0 < ρ < 1, and v: I → [0, ρ] a function whose superlevel sets {v > s} are intervals. Then

∫_I log|1 − v(t)·e^{it}| dt ≥ −m(ρ),  with m(ρ) = 2∫₀^ρ (arcsin s)/s ds.

*Proof.*
1. **Layer cake.** log|1 − v e^{it}| = ∫₀^{v(t)} g_s(t) ds, where g_s(t) = ∂_s log|1 − s e^{it}| = (s − cos t)/(1 − 2s·cos t + s²). This is bounded for s ≤ ρ < 1, so Fubini gives ∫_I log|1 − v e^{it}| dt = ∫₀^ρ (∫_{J_s} g_s dt) ds with J_s = {v > s}, an interval.
2. **The inner integral.** g_s = d/dt[arg(1 − s e^{it})/s]. The point 1 − s e^{it} runs on the circle of radius s about 1, inside the right half-plane, so its argument is continuous with values in [−arcsin s, arcsin s]. Hence the integral of g_s over **any** interval is ≥ −2·arcsin(s)/s.
3. Integrate over s ∈ (0, ρ). ∎

*Sharpness.* v(t) = min(ρ, cos t) on [−π/2, π/2] gives equality. `sn-jensen.js` reproduces −m(ρ) to 10⁻⁶ for ρ = 0.3, 0.8, 1. Also m(1) = π log 2 (computed to 10⁻¹²; it is the classical ∫₀¹ (arcsin s)/s ds = (π/2) log 2). The antiderivative in step 2 was checked by finite differences to 10⁻¹⁰.

### 3.2 Theorem J [Proved]

*Statement.* For a capacity-1 hedgehog in the chart (§1.1), with Σqⱼ = 2n, N arcs, and arc maxima h_k = max_{arc k} H: for every λ > max_k h_k,

**(J)** (1/n)·Σ_{k=1}^{N} m(h_k/λ) ≥ 2π·log(λ/(λ − 1)).

*Proof.*
1. On arc k, F = H·e^{iψ} with ψ affine of slope n (§2). So log|λ − F| = log λ + log|1 − (H/λ)e^{iψ}|.
2. Substitute t = ψ(u), dt = n·du. The function v(t) = H(u(t))/λ ≤ h_k/λ < 1 has interval superlevel sets: log H is strictly concave on each arc, since each term log|2 sin((u − xⱼ)/2)| is concave there.
3. By Lemma L, ∫_{arc k} log|λ − F| du ≥ ℓ_k·log λ − m(h_k/λ)/n, where ℓ_k is the arc length.
4. Sum over the arcs (Σℓ_k = 2π) and compare with (J0): 2π log(λ − 1) ≥ 2π log λ − (1/n)Σ_k m(h_k/λ). ∎

*Check.*
- With all h_k ≤ M, N = 2n and λ ↓ M, (J) gives π log 2 ≥ π log(M/(M − 1)), i.e. M ≥ 2. That is the Konyagin–Lev / Dubinin bound, and this route is fedja's.
- [Observed, `sn-jensen.js`] (J0) holds to 10⁻⁶ by quadrature, and (J) holds with room on six random configurations (n = 1…4).

### 3.3 Two-length corollaries [Proved]

**Corollary J1.** In the chart, if the arcs split into at most n arcs with maximum ≤ α and at most n with maximum ≤ β ≤ α, then for all λ > α

m(α/λ) + m(β/λ) ≥ 2π·log(λ/(λ − 1)),

and in particular, letting λ ↓ α: **π log 2 + m(β/α) ≥ 2π·log(α/(α − 1)).**
*Proof.* m is increasing, so the sum in (J) is at most n·m(α/λ) + n·m(β/λ). ∎

**Corollary J2 (two-length Dubinin).** For any hedgehog with at most n spikes of length ≤ a and at most n of length ≤ b ≤ a, in arbitrary directions,

**d(K)ⁿ ≤ aⁿ·(1 − 1/E),  E = √2·e^{m(r)/(2π)},  r = (b/a)ⁿ.**

*Proof.* Scale K to capacity 1, so α = (a/d)ⁿ and β = (b/d)ⁿ. J1 gives α/(α − 1) ≤ E with E ∈ [√2, 2], so α ≥ E/(E − 1). ∎
- At r = 1: E = 2, giving Dubinin's aⁿ/2.
- At r = 0: d(K)ⁿ ≤ 0.2929·aⁿ, against the true 0.25·aⁿ for n spikes alone.

**Test [Observed, `sn-jensen-test.js`].** Nelder–Mead minimisation of the slack of J1 over (x, q), for every split, n = 1, 2, 3, six restarts each:
- The minimum slack is −8·10⁻¹², which is the quadrature error of m, attained at α = β = 2 (the equality case).
- The minimum slack of Conjecture A in the same runs is −1·10⁻¹⁵, at the alternating star.
- No violation of either.

### 3.4 Theorem D: Dimitrov's constant [Proved here, given the cited reduction]

**Statement.** Let x\* = 2.3296276… be the root in (2, 3) of

D(x) := 2π·log(x/(x − 1)) − π log 2 − m(x^{−1/2}) = 0.

Then every algebraic integer α ≠ 0 of degree n that is not a root of unity has house(α) ≥ x\*^{1/(4n)}, i.e.

**n·log house(α) ≥ ¼·log x\* = 0.211427.**

*Proof.*
1. Let R = house(α) and x = R^{4n}. If x ≥ x\* we are done. So let 1 < x < x\*. (Step 2 shows D is decreasing on all of (1, x\*], so the range x < 2 needs no separate appeal to Dubinin; the referee noted this.)
2. **D(x) > 0 on [2, x\*).** D′(x) = (1/x)·[arcsin(x^{−1/2}) − 2π/(x − 1)]. On (1, 2.33] we have arcsin(x^{−1/2}) ≤ π/2 < 2π/1.33 ≤ 2π/(x − 1), so D′ < 0. D is decreasing with D(x\*) = 0, so D > 0 on (1, x\*). [Proved; a grid check in `sn-gamma.js` agrees: min D on [2, x\*) is positive, and D(2) = 0.717.]
3. Suppose d(K) ≥ 1, where K = K(αᵢ², αᵢ⁴). Scale to capacity 1. By §1.2, at most n arcs have maximum ≤ x/d(K)ⁿ ≤ x, and at most n have maximum ≤ √x.
4. J1 with any λ > x (using m increasing) gives m(x/λ) + m(√x/λ) ≥ 2π log(λ/(λ − 1)) for all λ > x.
5. Let λ ↓ x. Then π log 2 + m(x^{−1/2}) ≥ 2π log(x/(x − 1)), i.e. D(x) ≤ 0. This contradicts step 2.
6. So d(K) < 1. From here Dimitrov's argument runs unchanged [Cited, DIMITROV-CONSTANT-CHECK §1 and §3: Bertrandias ⇒ √(P₂P₄) rational ⇒ α is a root of unity; the induction for reducible P₂ transfers any constant]. ∎

**Variant [Computed, `sn-gamma.js`, `sn-jensen-test.js`].** The same proof works with G = λ − F^γ for any γ > 0:
- F is zero-free in the disc with F(0) = 1, so F^γ is analytic, has boundary modulus H^γ, and has argument slope γn.
- The condition becomes (1/γ)[π log 2 + m(x^{−γ/2})] < 2π log(x^γ/(x^γ − 1)).
- The best value is γ ≈ 1.058, giving x\* = 2.33177 and c = 0.211657.
- I did not write out the monotonicity argument for γ ≠ 1, so **0.211657 is computed, while 0.211427 (γ = 1) is proved.** Interior choices of λ did not beat λ ↓ x at the γ = 1 threshold (the scan's optimum is λ/x = 1.000000).

| bound | x = R^{4n} threshold | c = n·log house ≥ |
|---|---|---|
| Dubinin (Dimitrov 2019) | 2 | 0.173287 |
| **Theorem D (proved here)** | **2.329628** | **0.211427** |
| γ-variant (computed) | 2.331770 | 0.211657 |
| Conjecture A (unproved; ceiling of the uniform method) | 2.438447 | 0.222840 |

### 3.5 Many lengths, and the reciprocal class [Computed]

(J) is already a **multi-length** inequality: any grouping of arc maxima can be fed in. For reciprocal α with k pairs off the circle and n − 2k conjugates on it:
- The spikes are: k of length ≤ R⁴, k of length ≤ R², and 2(n − 2k) of length exactly 1. The inner partners' spikes lie inside the outer ones (DIMITROV-CONSTANT §3).
- With κ = k/n, the condition for d(K) < 1 is that some λ > x satisfies κ[m(x/λ) + m(√x/λ)] + 2(1 − 2κ)·m(1/λ) < 2π log(λ/(λ − 1)).

**Theorem R [Proved here, given the cited reduction].** Every reciprocal algebraic integer α of degree n that is not a root of unity has **n·log house(α) ≥ ¼·log x_r\* = 0.378072**. Here x_r\* = 4.5370987… is the root of D_r(x) := 2π log(x/(x − 1)) − ½[π log 2 + m(x^{−1/2})].

*Proof.*
1. Let x = R^{4n} with 1 < x < x_r\*, and suppose d(K) ≥ 1.
2. The left side of the condition is **affine in κ ∈ [0, ½]**, so for a fixed λ it is enough to beat the right side at κ = 0 and at κ = ½.
3. **κ = 0, for every λ > 1.** m is convex (m′(ρ) = 2·arcsin(ρ)/ρ is increasing) with m(0) = 0, so m(ρ) ≤ ρ·m(1) = ρ·π log 2. Hence 2m(1/λ) ≤ 2π log 2/λ < 2π/λ ≤ 2π log(λ/(λ − 1)).
4. **κ = ½, for λ slightly above x.** As λ ↓ x the condition becomes D_r(x) > 0.
5. **D_r > 0 below its root.** D_r′(x) = (1/x)[½·arcsin(x^{−1/2}) − 2π/(x − 1)] < 0 on (1, 4.6], because ½·arcsin ≤ π/4 < 2π/3.6. So D_r decreases to its root, and D_r > 0 on (1, x_r\*) (grid check in `sn-gamma.js` agrees).
6. So the condition holds for every κ. That contradicts (J), hence d(K) < 1, and Dimitrov's argument finishes. ∎

*Two details flagged by the referee.*
- The inner conjugates' spikes lie inside the outer ones because the conjugates are closed under both z ↦ 1/z (reciprocity) and complex conjugation. So 1/ᾱ is a conjugate, and it lies on the ray of α.
- If P₂ is reducible, Dimitrov's induction passes to β = α². β is again reciprocal (1/α² is a conjugate of α²), so Theorem R applies to β, and the constant carries over: (n/2)·log house(β) = n·log house(α).

[Computed, `sn-reciprocal.js`] With λ scanned rather than λ ↓ x, the κ-thresholds are:

| κ = k/n | ½ | 0.45 | 0.4 | ⅓ | ¼ | ⅕ | ⅙ | ⅛ | 0.1 | 0.05 | 0.02 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| c from (J) | 0.3794 | 0.3914 | 0.4056 | 0.4289 | 0.4696 | 0.5043 | 0.5347 | 0.5865 | 0.6296 | 0.7780 | 0.9968 |
| Dubinin step, (log 2)/4·1/(1 − κ) (DIMITROV-CONSTANT §Verdict 2) | 0.3466 | 0.3151 | 0.2888 | 0.2599 | 0.2310 | 0.2166 | 0.2079 | 0.1980 | 0.1925 | 0.1824 | 0.1768 |

The worst case for (J) is κ = ½ (no circle conjugates), where Pritsker's 0.4407 is better anyway. The Salem-like cases (small κ), where the old bound was weakest, are where (J) gains most: (J) charges the unit-length spikes at their true length, and Dubinin charges them at R⁴.

**Corollary G (all algebraic integers) [Proved here, given cited theorems].** Every algebraic integer α ≠ 0 of degree n that is not a root of unity has

**n·log house(α) ≥ log θ₀ = 0.281200,**  θ₀ = 1.3247… the plastic number.

*Proof.*
- If the minimal polynomial is not reciprocal: house(α)ⁿ ≥ M(α) ≥ θ₀ [Cited: Smyth 1971, as used in DIMITROV-CONSTANT §Verdict 2 and DIMITROV-CONSTANT-CHECK §1].
- If it is reciprocal: Theorem R gives 0.378 > 0.2812. ∎

**This is +62% over Dimitrov's (log 2)/4,** and the bottleneck is now Smyth's non-reciprocal bound, not the hedgehog.
- Dubickas's sharper non-reciprocal bound (0.3096 is quoted in DIMITROV-CONSTANT) would raise the minimum to 0.3096. It was **not rechecked**, so I do not claim it.
- *Sanity check [Observed].* The smallest values of n·log house in the falsification scan (`dimitrov-falsify.js`) are 1.184 among reciprocal polynomials and 0.4218 among non-reciprocal ones (Boyd's conjectured optimum ³⁄₂·log θ₀). Both lie above the proved bounds, as they must.

## 4. How far J is from (S_n), and why

In the chart at capacity 1, with r = β/α, the smallest α that J allows (λ scanned) is compared below with (S_n)'s 4/(1 + r) [Computed, `sn-jensen.js`]:

| r = β/α | 1 | 0.9 | 0.707 | 0.64 | 0.5 | 0.25 | 0 |
|---|---|---|---|---|---|---|---|
| J: α ≥ | 2 | 2.0908 | 2.2751 | 2.3461 | 2.5103 | 2.8820 | 3.4329 |
| J: α + β ≥ | 4 | 3.9726 | 3.8838 | 3.8475 | 3.7654 | 3.6025 | 3.4329 |
| (S_n): α ≥ | 2 | 2.1053 | 2.3432 | 2.4390 | 2.6667 | 3.2 | 4 |

(At r = 0 the best λ is interior, λ > α; at Dimitrov's ratio the boundary λ ↓ α is optimal.)

**Where the loss is [Proved observation].** Lemma L is sharp on one arc only when the argument window of that arc contains [−π/2, π/2] and H/λ follows min(ρ, cos t) there. In the alternating extremal P = w²ⁿ + c·wⁿ + 1, F = P is real and positive at **both** kinds of tip (2 + c and 2 − c).
- So the B-arcs sit in the same argument window as the A-arcs, but at height β/λ < β/α. Their deficit m(β/λ) is charged against a level λ that only the A-arcs reach.
- J treats the arcs independently and cannot exploit the fact that the A- and B-maxima alternate.

## 5. Local analysis at the alternating star

### 5.1 The symmetric mode [Proved]

Rotate all short spikes of K_alt together by the same angle: this is the Z_n-invariant mode. The result is Z_n-symmetric, so by §1.4 with n′ = 1 (TWO-LENGTH-PROOF Theorem 1) its capacity is ≤ the bound, with equality only at the alternating position. (Under z ↦ zⁿ, the two spikes of the image make an angle π + nε, and Theorem 1's 1-Lipschitz map is strict unless that angle is π.)

### 5.2 Second variation in the gaps [Observed, `sn-hessian.js`]

Fix the lengths at a = 1 (n spikes) and b (n spikes). Vary the 2n angular gaps πqⱼ/n (Σqⱼ = 2n). For each q, solve for the atoms xⱼ that give the prescribed tip ratios (Newton, residual < 10⁻¹³), and read off log capacity.
- At K_alt the value matches log((1 + bⁿ)/4)/n to 10⁻¹⁰.
- The gradient is below 10⁻⁹, as symmetry forces.
- The Hessian (central differences, step 2·10⁻³, projected onto Σε = 0) is **negative definite** in every case tested:

| n | b | eigenvalues of the Hessian of log cap in q (sum-zero subspace) |
|---|---|---|
| 2 | 0.5 | −0.1416, −0.0805, −0.0800 |
| 2 | 0.9 | −0.1381, −0.1306, −0.1236 |
| 3 | 0.5 | −0.0696 (×2), −0.0220 (×3) |
| 3 | 0.9 | −0.0641 (×2), −0.0557 (×2), −0.0542 |
| 4 | 0.5 | −0.0460 (×2), −0.0425, −0.00692 (×4) |
| 4 | 0.9 | −0.0373 (×2), −0.0349, −0.0311, −0.0304 (×2), −0.0299 |
| 5 | 0.5 | −0.0343 (×2), −0.0309 (×2), −0.00235 (×5) |
| 5 | 0.9 | −0.0244 (×2), −0.0227 (×2), −0.0192 (×2), −0.0188 (×2), −0.0187 |
| 6 | 0.5 | −0.0269 (×2), −0.0240 (×2), −0.0232, −0.00084 (×6) |
| 6 | 0.9 | −0.0173 (×2), −0.0160 (×2), −0.0156, −0.0129, −0.0128 (×2), −0.0127 (×2), −0.0126 |

So K_alt is numerically a **strict local maximum** among all nearby hedgehogs with the same lengths (near K_alt every hedgehog has alternating order).
- Pairs of equal eigenvalues are the conjugate Fourier modes of the Z_n action.
- At b = 0.5 there are n nearly degenerate soft eigenvalues, shrinking by a factor ≈ 3 per step in n. These are the short spikes moving almost independently: each interacts mainly with its two neighbouring long spikes.
- **Not done:** a closed form for the Hessian per Fourier mode. It reduces to lattice sums of cot((t − xⱼ)/2) over the roots of w²ⁿ + c·wⁿ + 1, which roots-of-unity filters can evaluate, but I did not carry it out.
- **Limit of the local result:** local maximality alone cannot improve the constant (TWO-LENGTH-PROOF §7.3).

## 6. Routes tried and what happened

| Route | Outcome |
|---|---|
| Jensen's formula with λ − F (refining fedja) | **Theorem J, Theorem D. Proved.** |
| λ − F^γ | +0.0002 in c (computed); γ = 1 is optimal for one length. |
| Polynomial test functions ∏(rᵢ − F) | No gain: each root contributes its own copy of (J), and non-real roots only weaken the right side [Proved, one line: log(|r|/|r − 1|) is largest for r > 0]. |
| λ − w^j·F, j ≥ 1 | Trivial: Jensen's right side becomes log λ. Negative j is not analytic. No test function adapted to the A/B split was found. |
| Equilibrium-mass deficit bound (max − mean of the concave log H on each arc, via tangent lines) | Loses the constant even for one length: it gives 1.23/N in place of log 4/N. Dropped. |
| Mean-of-powers strengthening "d^{2n} ≤ (1/(8n))·Σ L_k^{2n}" (split-free) | Would give c = 0.2160. It holds in every case I checked by hand, but it is **not tested numerically and not proved [Conjecture]**. Theorem J is incomparable with it. |
| z ↦ zⁿ applied to a general K | Fails: the image is a 2n-spike hedgehog with no two-length bound. Works only for symmetric K (§1.4). |
| Dissymmetrization / polarization | Not retried; TWO-LENGTH-PROOF Theorem 5 explains the obstruction. |

## 6b. Outsider check of `SN-ATTEMPT-PRELIM.md` (the earlier session's first pass)

I read it after writing §1–5. The two passes were independent.

| PRELIM claim | Check |
|---|---|
| Claim 1.1: chart ⇔ every capacity-1 hedgehog, with the converse via the Schwarz integral of log(Ψ/w) | **OK.** This is a better justification than my "[Cited: classical]" in §1.1 and closes that citation. |
| Claim 1.2: (S_n) ⇔ M₍₁₎ + M₍ₙ₊₁₎ ≥ 4 (worst split = the n largest arcs) | **OK** [Proved; I re-derived it]. A cleaner form than mine. |
| Claim 1.3: Dimitrov needs only the "corner" (D_n): M₍₁₎ ≥ t\*² or M₍ₙ₊₁₎ ≥ t\* | **OK.** Its §6.3 asks for a non-sharp bound of exactly this kind. Theorem J (§3) is one: J1 is a two-group inequality, and it is used only at Dimitrov's corner. |
| Prop 2 / Cor 2.1: m-fold symmetric configurations reduce to n/m; all n-fold symmetric ones are proved | **OK.** Identical to my §1.4 and §5.1, found independently. **Credit PRELIM.** |
| Lemma 3.1: K_alt is a critical point (dihedral symmetry) | **OK.** |
| §3 Hessian table and the "soft eigenvalues ≈ −0.2·bⁿ" | **Consistent with my §5.2.** My eigenvalues are in q, theirs in the gaps t = πq/n, so mine × (n/π)² should match theirs. Check: n = 6, b = 0.5 gives 0.00084 × 3.65 = 0.0031, and 0.2·0.5⁶ = 0.0031. The soft-mode ratios also become ≈ b per step after the conversion. I did not re-run their b-values. |
| §4: the Chebyshev averaging proves the sign split for equal gaps and fails for unequal gaps | **OK** as an explanation. The failure is shown for that mechanism only. |
| §5: the Dimitrov structure gives an equivalence with centrally symmetric configurations of twice the size; matching cuts do not beat the hedgehog | Structure argument **OK**. `sn-cuts.js` was not re-run. |

**Its "stuck at the non-symmetric Fourier modes" is bypassed rather than solved.** Theorem J needs no local analysis and no symmetrization. The sharp (S_n) is still open exactly where PRELIM left it.

**Accident to record.** PRELIM's own `sn-hessian.js` (exact-solver version) was **overwritten** by my `sn-hessian.js`. I wrote mine before I knew the older file existed, and the Write tool replaced it. The folder is not under git, so the older script is lost. PRELIM's §3 table can no longer be re-run as written. My `sn-hessian.js` computes the same second variation in different coordinates (the chart solver of `sn-core.js`), and its numbers are consistent with PRELIM's (see the row above).

## 7. What should happen next

1. **Independent check of §3** by someone who did not write it. The whole improvement rests on Lemma L, the arc-wise affine argument, and (J0), each a few lines. Also confirm that Dimitrov's reduction needs nothing beyond d(K) < 1 (DIMITROV-CONSTANT-CHECK says so).
2. **Prior art by a specialist.** fedja's argument has been public since 2011 and Dimitrov's since 2019. That nobody combined them like this is plausible but unverified. Habegger–Schmidt arXiv 2608.00774 (transfinite diameter of general trees) was flagged by the search subagent and not read.
3. **Lean.** The public proof already formalizes (J0), the per-arc affine argument and a layer-cake lemma for the one-length case (`TruncProfile`, `Transplant`, `LayerCake`). Theorem D changes one lemma: the per-arc bound with ρ_k in place of 1, plus the arithmetic. This looks like the most realistic formal target the project has had [Opinion; files not built here].
4. **Sharper.** Find a Jensen test function that separates the A- and B-arcs, or combine J with the profile/dissymmetrization results of TWO-LENGTH-PROOF.
