# PROVABLE-GAIN: a provable constant above (log 2)/4, by a second, independent route

> 2026-12-08, evening (Vilnius time). Brief: find the largest constant above (log 2)/4 that can actually be proved, by any sound route, without proving Conjecture A.
> Read for this file: `DIMITROV-CONSTANT.md`, `TWO-LENGTH-PROOF.md` (TLP), `SN-ATTEMPT-PRELIM.md`, the verdict and §3.5 of `SN-ATTEMPT.md`, and Dimitrov's arXiv [1912.12545](https://arxiv.org/abs/1912.12545) v1 (HTML, §1–§5.3 up to Theorem 7, read verbatim by a subagent; the PDF could not be read and the tail of §5.3–§5.6 was not read).
> Scripts (Node, run from `explore/`): `provable-convexity-test.js`, `provable-convexity-test2.js` (numerical tests of every capacity inequality used), `provable-gain-constant.js` (the constants and an interval certificate).
> Labels: **[Proved]** complete argument here · **[Cited]** with source · **[Observed]** numerics · **[Computed]** a number from a script · **[Opinion]**.

## Verdict

**A gain is provable. Proved here by a route independent of `SN-ATTEMPT.md`:**

> **Theorem R′.** Every reciprocal algebraic integer α of degree n that is not a root of unity has **n·log house(α) ≥ 0.329**.
>
> **Corollary G′.** With Smyth's theorem, every algebraic integer α ≠ 0 of degree n that is not a root of unity has **n·log house(α) ≥ log θ₀ = 0.28120** (θ₀ ≈ 1.3247 is the plastic number), against Dimitrov's (log 2)/4 = 0.17329 (+62%).

**Where this stands in the project:**
- The same headline, Corollary G, was reached earlier today in `SN-ATTEMPT.md` §3.5, by a different inequality ("Theorem J": fedja's Jensen argument with one maximum per arc). Theorem J gives more: 0.378 for reciprocal α, and 0.2114 for every α from the hedgehog step alone.
- `explore/REFEREE-SN.md` (hostile referee) judges Theorem J "correct as far as I can tell". It notes that its Lemma L is the known `LeanEval.LayerCake.observation` from the public Lean proof of Dimitrov's theorem, and must be credited.
- **This file adds a second proof of the headline that shares no step with Theorem J.** It uses neither Lemma L nor the layer-cake argument. Its ingredients:
  1. log capacity is submodular (**[Restatement: Renggli 1961]**, reproved here), so log capacity of a hedgehog with fixed directions is a **convex function of the logarithms of the spike lengths** (§2).
  2. **[Proved from Dubinin's dissymmetrization]** a Dubinin bound for a hedgehog plus a small disk at its centre (§3).
  3. One chord of the convex function (§4).
- The headline now rests on two independent proofs of the reciprocal case, each above log θ₀. A fresh referee agent found no error in this one (§8). No human has checked it.

**Which α this is new for.** The proof only matters for reciprocal α with conjugates both on and off the unit circle (k ≥ 1 pairs off it, m ≥ 2 on it):
- Non-units: |N(α)| ≥ 2 already gives log 2.
- Non-reciprocal α: Smyth already gives log θ₀.
- Reciprocal α with no circle conjugates: Dimitrov's Theorem 6 gives (log 2)/2, and Pritsker gives 0.4407.
- In the mixed class the old bound was (log 2)/4 · n/(n − k), which tends to (log 2)/4 for Salem-like α (k/n → 0). That class is the only reason the general constant was (log 2)/4.

**How far this route goes.**
- For all α through the hedgehog alone it gives 0.1947 [Computed]. That is above (log 2)/4 but below Theorem J's 0.2114.
- The general constant log θ₀ is limited by the non-reciprocal case (Smyth), not by either hedgehog bound. To go higher you would need Dubickas's non-reciprocal bound (0.3096 is quoted in Dimitrov §5.1; whether it holds for all n was **not checked**). Both proofs of the reciprocal case clear 0.3096 (0.329 here, 0.378 by Theorem J).

**Novelty.** No specialist has checked it. The prior-art search (§7) found no published improvement of (log 2)/4 and no published form of the convexity theorem. Submodularity is Renggli 1961. **Conditional upgrade:** if Dubickas's non-reciprocal c > 0.3096 holds for all n (three secondary sources say so; the original was not read), the general constant becomes 0.3096.

---

## 1. The chain, and the only place the constant comes from

From Dimitrov v1 (subagent's verbatim reading):

| step | statement | label |
|---|---|---|
| auxiliary series | P_m(X) = ∏(X − αᵢ^m) ∈ ℤ[X]. P₄ ≡ P₂ mod 4 (Lemma 2.1), so f(1/X) = √(P₂\*(1/X)·P₄\*(1/X)) ∈ ℤ[[1/X]] (eq. (1), (4), Prop 2.2) | Cited |
| cut set | K := K(αᵢ², αᵢ⁴), the union of the radial segments [0, αᵢ²], [0, αᵢ⁴] ("2n vertices, possibly overlapping"). It is connected and contains every branch point, so f is single-valued on the connected set Ĉ ∖ K | Cited |
| rationality | Corollary 5 (Bertrandias): f ∈ ℤ[[1/X]] analytic on a connected complement of a compact K with d(K) < 1 ⇒ f rational | Cited |
| endgame | f rational ⇒ P₂P₄ is a perfect square. If P₂ is irreducible, then P₂ = P₄, and Lemma 2.3 makes α a root of unity. If P₂ is reducible, then β = α² has degree n/2 and the theorem "follows by induction on the degree n" | Cited |
| capacity | Dubinin: d(K(a₁…a_N)) ≤ (max\|aᵢ\|^N/4)^{1/N} (Theorem 3) | Cited |

**Lemma 1.1 (the step this file changes) [Proved, from the cited chain].** Let c > 0. Suppose that for every non-cyclotomic α in a class 𝒞, n·log house(α) < c implies d(K(αᵢ², αᵢ⁴)) < 1. Suppose also that 𝒞 is closed under α ↦ α² when P₂ is reducible. Then n·log house(α) ≥ min(c, log 2) on 𝒞.

*Proof.*
1. Use induction on n. If n·log house(α) < c, the chain gives one of two outcomes: α is a root of unity (excluded), or P₂ is reducible.
2. If P₂ is reducible, then β = α² ∈ 𝒞 has degree n/2, and house(β) = house(α)². Hence (n/2)·log house(β) = n·log house(α) < c.
3. β is not a root of unity, since otherwise α would be one. This contradicts the induction hypothesis for β.
4. The base case is degree 1: α ∈ ℤ ∖ {0, ±1}, so log house ≥ log 2.
5. A perfect-square P₂ is a reducible P₂ and is handled the same way. ∎

The reciprocal class is closed under α ↦ α², because 1/α² is a conjugate of α². So the whole task reduces to an upper bound for d(K) for reciprocal α.

**The reciprocal hedgehog [Proved; also SN-ATTEMPT §3.5 and DIMITROV-CONSTANT §3].**
- Let α be reciprocal of degree n, with R = house(α) > 1 and s = log R.
- The conjugates are closed under z ↦ 1/z and z ↦ z̄, so they are k outer roots β (1 < |β| ≤ R), the k inner roots 1/β̄, and m = n − 2k roots ζ on the circle.
- Here k ≥ 1 (Kronecker). In the mixed class m ≥ 2, since ζ ≠ ±1 and ζ̄ is a conjugate too.
- 1/β̄^j lies on the ray of β^j, inside [0, β^j]. So K ⊆ K′, where K′ is a hedgehog with:
  - N_A = 2k "long" spikes of length R⁴ (in the directions of β², β⁴);
  - N_B = 2m "unit" spikes (directions ζ², ζ⁴);
  - in total N = 2(k + m) spikes.
- When directions coincide, or a unit spike lies inside a long one, add spikes in fresh directions to restore the counts. This only enlarges the set (monotonicity [Cited, standard]).
- Dubinin alone gives d(K′) ≤ R⁴·4^{−1/N}, i.e. n·s ≥ (log 2)/4·(1 + x) with **x := k/(k + m)**. This tends to (log 2)/4 as x → 0.

## 2. Log capacity of a hedgehog is convex in the log-lengths

**Lemma 2.1 (submodularity of log capacity) [Proved].** Let E ⊆ F and G be finite unions of segments and closed disks, with E of positive capacity. Then

  log cap(F ∪ G) − log cap F ≤ log cap(E ∪ G) − log cap E.

*Proof.*
1. **Identity.** For compact X ⊆ Y of positive capacity, with all points regular, log cap Y − log cap X = ∫ g_X dμ_Y. Here g_X is the Green function with pole at ∞ and μ_Y is the equilibrium measure.
   - Write g_X = p_{μ_X} − log cap X, with p_μ(z) = ∫ log|z − w| dμ(w).
   - By Fubini, ∫ g_X dμ_Y = ∫ p_{μ_Y} dμ_X − log cap X.
   - p_{μ_Y} = log cap Y on Y ⊇ X (Frostman; every point is regular here). [Cited: standard, e.g. Ransford, *Potential Theory in the Complex Plane*, Thm 3.3.4 and §4.4.]
2. **Apply it with X = F, Y = F ∪ G.** g_F = 0 on F, so log cap(F ∪ G) − log cap F = ∫_{G∖F} g_F dμ_{F∪G}.
3. **Compare the Green functions.** E ⊆ F gives g_F ≤ g_E.
4. **Compare the measures.** μ_Y is harmonic measure at ∞ for Ω_Y = Ĉ ∖ Y. For Borel B ⊆ G ∖ F we have Ω_{F∪G} ⊆ Ω_{E∪G} and B ⊆ E ∪ G. Carleman's principle (harmonic measure increases with the domain) gives μ_{F∪G}(B) ≤ μ_{E∪G}(B).
5. **Combine**, using g_E ≥ 0 and G ∖ F ⊆ G ∖ E:
   ∫_{G∖F} g_F dμ_{F∪G} ≤ ∫_{G∖F} g_E dμ_{E∪G} ≤ ∫_{G∖E} g_E dμ_{E∪G} = log cap(E ∪ G) − log cap E. ∎

**Theorem 2.2 (convexity) [Proved].** Fix distinct unit vectors v₁…v_N. For s ∈ ℝ^N put f(s) = log cap ⋃ⱼ [0, e^{sⱼ}vⱼ]. Then:
- f is convex;
- f is nondecreasing in each sⱼ;
- f(s + t·𝟙) = f(s) + t;
- |f(s) − f(s′)| ≤ max|sⱼ − s′ⱼ|.

*Proof.*
1. **Lattice.** The rays meet only at 0, so K(s) ∪ K(s′) = K(s ∨ s′) and K(s) ∩ K(s′) = K(s ∧ s′).
2. **Submodularity.** Lemma 2.1 with E = K(s ∧ s′), F = K(s), G = K(s′) gives f(s ∨ s′) + f(s ∧ s′) ≤ f(s) + f(s′).
3. **The other properties.** Monotonicity is containment, and the translation law is scaling. Together they give the Lipschitz bound, so f is continuous.
4. **Smooth case.** Mollify: f_ε = f ∗ ρ_ε. Both submodularity and the translation law are preserved, because shifting s and s′ by the same vector commutes with ∨ and ∧.
   - For smooth f_ε, submodularity applied to s + he_i and s + he_j gives a nonpositive mixed second difference, so ∂_i∂_j f_ε ≤ 0 for i ≠ j.
   - The translation law gives Σ_i ∂_i f_ε = 1, so every row of the Hessian sums to 0.
   - So the Hessian H is symmetric with nonpositive off-diagonal entries and zero row sums: xᵀHx = −½ Σ_{i≠j} H_ij (x_i − x_j)² ≥ 0.
   - So f_ε is convex.
5. **Limit.** f_ε → f pointwise, so f is convex. ∎

[Observed, `provable-convexity-test.js`, `provable-convexity-test2.js`, BEM solver, error ≈ 3·10⁻⁴.]
- Submodularity: 35 random non-ordered pairs (N = 3–6). The largest value of f(s∨t) + f(s∧t) − f(s) − f(t) is −2.4·10⁻⁴.
- Convexity: second differences along 30 random lines through near-regular configurations are all positive (largest of −Δ² is −2.7·10⁻⁴); midpoint convexity holds in 30 random cases.
- Sanity check: two opposite spikes give f = log(e^{s₁} + e^{s₂}) − log 4, a convex log-sum-exp.

*Remark [Opinion].* Submodularity of capacity (Choquet's "strong subadditivity") is classical for Newtonian capacity, and Lemma 2.1 is its analogue for log capacity. I expect it, and Theorem 2.2, to be known in some form. See §7.

## 3. Dubinin with a central disk

**Lemma 3.1 [Proved, from Dubinin's dissymmetrization, TLP Lemma 1.3 (Dubinin 1985 Thm 1 [Cited])].** Let H be a hedgehog of M unit spikes in arbitrary directions, and 0 < ε < 1. Then

  d(H ∪ D̄_ε) ≤ ((1 + ε^M)²/4)^{1/M}.

So any hedgehog with M spikes of length ≤ 1 and any number of spikes of length ≤ ε satisfies log d ≤ −(log 4)/M + (2/M)·log(1 + ε^M).

*Proof.*
1. **Symmetric case (exact).** Let K_reg be the regular M-star, with Φ the dihedral group of order 2M.
   - E := K_reg ∪ D̄_ε is the full preimage of [0, 1] ∪ D̄_{ε^M} under z ↦ z^M, so d(E) = d([0,1] ∪ D̄_δ)^{1/M} with δ = ε^M [Cited, standard: d(p⁻¹(S)) = d(S)^{1/deg p} for monic p].
   - D̄ ∪ [1, L] has capacity (L + 1)²/(4L). The Joukowski map J(z) = (z + 1/z)/2 sends its complement onto Ĉ ∖ [−1, (L + 1/L)/2], and J(z) ~ z/2 at ∞.
   - Scaling by δ (with L = 1/δ) gives d([0,1] ∪ D̄_δ) = (1 + δ)²/4.
2. **Dissymmetrization.** Let τ(ψ) ∈ [0, π/M] be the angular distance to the nearest ray of K_reg. Then Φ-orbits of directions are exactly the level sets of τ.
   - If there is a closed piecewise-linear profile g: circle → [0, π/M] with slopes ±1, crossing almost every level exactly 2M times and vanishing exactly at the M directions of H, then TLP's Theorem 4 construction goes through unchanged. Cut at turning levels, match increasing and decreasing pieces band by band, and rotate.
   - This gives a dissymmetrization with Dis(K_reg) = H. Rotations preserve D̄_ε, so Dis(E) = H ∪ D̄_ε, and TLP Lemma 1.3 gives d(H ∪ D̄_ε) ≤ d(E).
3. **Existence of g, for any gaps θ₁…θ_M (Σθ = 2π).** Put u = π/M.
   - It is enough to give integer step functions n_j ≥ 0 on (0, u) such that, for each gap j:
     - n_j ≥ 1 on (0, h_j) and n_j = 0 above h_j;
     - 2∫n_j = θ_j;
     - Σ_j n_j ≡ M.
   - A path realising n_j inside gap j: rise 0 → h_j, inserting one down-and-up "dip" for each extra band of n_j − 1, then fall back to 0. Its crossing count is 2n_j and its length is 2∫n_j.
   - Choice of the n_j:
     - Short gaps (θ_j < 2u): n_j = 1 on (0, θ_j/2).
     - Long gaps: n_j = 1 on (0, u), plus extra length e_j = θ_j − 2u.
     - The deficit δ(y) = M − Σ(baseline) = #{short j : θ_j/2 ≤ y} is a nondecreasing integer step function.
     - Its area matches the supply: 2∫δ = Σ_short(2u − θ_j) = Σ_long e_j.
     - Write the region under δ as unit-height strips {δ ≥ r} = (y_r, u), and lay them end to end on a line. Cut that line into consecutive pieces of lengths e_j/2, and give long gap j the multiplicity of piece j at each level.
   - This is presumably Dubinin's own route to his theorem; it is reproved here because the disk has to be carried along. ∎

[Observed, `provable-convexity-test*.js` (3).] In 30 random cases and 6 worst-placed cases (regular A-spikes, small spikes at mid-gaps; M = 1–4, ε = 0.1–0.9), log cap stays below the bound. The closest case is −0.028 below.

## 4. The chord, and the threshold

**Theorem 4.1 [Proved].** Let K′ be a hedgehog with N_A spikes of length ≤ e^λ (λ > 0) and N − N_A spikes of length ≤ 1. Put x′ = N_A/N. Then for every ν ≥ λN_A,

  log d(K′) ≤ −(log 4)/N + λ·(1 − Q(x′, ν)),  where Q(x′, ν) = [log 4·(1 − x′) − 2 log(1 + e^{−ν})]/ν.

*Proof.*
1. Pad to exact counts and lengths (monotonicity). Fix the directions and use f from Theorem 2.2, with A the long set.
2. Put Λ = ν/N_A ≥ λ and t = λ/Λ ∈ (0, 1]. Convexity on the chord from 0 to Λ𝟙_A gives f(λ𝟙_A) ≤ (1 − t)f(0) + t·f(Λ𝟙_A).
3. **The two ends.**
   - f(0) ≤ −(log 4)/N by Dubinin, since all spikes have unit length there.
   - f(Λ𝟙_A) = Λ + f(−Λ𝟙_B) ≤ Λ − (log 4)/N_A + (2/N_A)·log(1 + e^{−ν}), by the translation law and Lemma 3.1 with ε = e^{−Λ}.
4. Substitute t = λN_A/ν and collect the terms. ∎

**Theorem R′ [Proved; the constant is certified by interval arithmetic in floating point].** For reciprocal non-cyclotomic α, n·log house(α) ≥ 0.329.

*Proof.*
1. **Setup.** Apply Theorem 4.1 to K′ from §1, with λ = 4s, N_A = 2k, N = 2(k + m), x′ = x = k/(k + m), and n/(k + m) = 1 + x.
2. **When d(K′) < 1.**
   - Theorem 4.1 gives d(K′) < 1 as soon as Q < 1 and n·s < C(x, ν) := (log 2)/4 · (1 + x)/(1 − Q(x, ν)).
   - The side condition is ν ≥ 8ks. Under n·s < C it is implied by ν ≥ 8C·x/(1 + x), since k/n = x/(1 + x).
3. **Certificate.** `provable-gain-constant.js` cuts (0, 1] into 10⁴ intervals [x₀, x₁]. On each it finds one ν that works for the whole interval:
   - Q decreases in x, so C(x, ν) ≥ (log 2)/4 · (1 + x₀)/(1 − Q(x₁, ν));
   - the side condition is checked at x₁.
   - Every interval passes for the target 0.329 (`PASSED`).
4. **Conclusion.** So n·s < 0.329 ⇒ d(K) ≤ d(K′) < 1. Lemma 1.1 then gives n·s ≥ min(0.329, log 2). ∎
- [Computed] The pointwise infimum over x is **0.32924**, at x ≈ 0.646. Over the admissible grid k ≤ 400, m ≤ 1200 (m even) the minimum is the same, 0.32924.
- Sample values of the threshold:

| x = k/(k+m) | 0.01 | 0.05 | 0.1 | 0.2 | 0.3 | 0.5 | 0.65 | 0.8 | 1 |
|---|---|---|---|---|---|---|---|---|---|
| this file | 1.488 | 0.695 | 0.518 | 0.405 | 0.363 | 0.333 | 0.329 | 0.333 | 0.347 |
| Dubinin only | 0.175 | 0.182 | 0.191 | 0.208 | 0.225 | 0.260 | 0.286 | 0.312 | 0.347 |

- The gain is largest exactly where the old bound was weakest (Salem-like, x → 0): there 1 − Q → 0, and the threshold grows like 1/√x.

**Corollary G′ [Proved, given cited theorems].** For α ≠ 0 not a root of unity, n·log house(α) ≥ min(log 2, log θ₀, 0.329) = log θ₀.
- Non-unit: |N(α)| ≥ 2, so house(α)ⁿ ≥ 2.
- Non-reciprocal: house(α)ⁿ ≥ M(α) ≥ θ₀ [Cited: Smyth 1971].
- Reciprocal: Theorem R′. ∎

**All α through the hedgehog alone [Proved; constant computed].**
- The spikes are n of length ≤ R⁴ and n of length ≤ R². Then log d ≤ 2s + f(2s𝟙_A), with N = 2n and x′ = ½.
- This gives d < 1 when n·s < (log 2)/(2(2 − Q(½, ν))), with ν ≥ 2ns. That works out to **n·log house ≥ 0.1947** for every α (ν ≈ 2.09).
- That is above (log 2)/4, below Theorem J's 0.2114, and below the 0.2228 that Conjecture A would give.

## 5. Checks of the whole chain

- **Same cut set.** K is Dimitrov's own hedgehog, and only the bound on d(K) changed. K′ is used only as a superset, with d(K) ≤ d(K′). The cut set itself is K, which is connected with connected complement, as in Corollary 5.
- **Reducible case.** Handled by Lemma 1.1, an induction on the degree within the reciprocal class. This is closed under squaring, and the bound is invariant under squaring. Dimitrov's text leaves two small points implicit (the subagent's notes):
  - deg Q = n/2: [ℚ(α) : ℚ(α²)] ≤ 2;
  - the case where P₂ is a perfect square: it is reducible, so it falls into the same branch.
- **Repeated roots and overlapping spikes.** Padding (§1) handles them. Nothing in Lemmas 2.1, 3.1 or Theorem 4.1 needs the spike counts to be exactly 2k and 2m, only at most.
- **Regularity.** All sets are finite unions of segments and disks, so every boundary point is regular, which the identity in Lemma 2.1 uses.

## 6. What is not done

- **Refereed by a fresh agent only** (§8: no error found). No human check.
- The interval certificate runs in floating point with a 10⁻⁴ grid. It is not a verified-arithmetic proof, but its margin over rounding error is ample: the minimum is 0.32924 against the certified 0.329, and the smallest cell slack is 1.3·10⁻³.
- This route cannot beat Theorem J. The two might be combined: convexity lets one interpolate between any proved upper bounds for f, including (J). Not tried, and it cannot move the headline, which is Smyth-limited.
- Dubickas's non-reciprocal constant (0.3096) was not checked. If it holds for all n, both proofs of the reciprocal case give a general constant of 0.3096.

## 7. Prior art for the tools

A subagent searched on 2026-12-08 (web search plus page fetches; Springer and Google Books pages were behind logins).

**Improvements of (log 2)/4 [External · negative].**
- No published improvement was found for all α, nor for reciprocal α with conjugates on the unit circle (Salem-like α).
- Seen and not improving it:
  - Pritsker, arXiv 2101.06710 (*J. Number Theory*): reciprocal α with no circle conjugates, log(1+√2)/2;
  - Cangini, arXiv 2610.28782: a relative, dynamical version;
  - Verger-Gaugry, arXiv 1709.03771: claims both Lehmer and S–Z, and found no sign of acceptance.

**Dubickas [Cited, second-hand].**
- The papers: "The maximal conjugate of a non-reciprocal algebraic integer", *Lithuanian Math. J.* 37 (1997) 129–133; *Ramanujan J.* 4 (2000) 291–298.
- Three secondary sources give c > 0.3096 for non-reciprocal α, with no restriction on n: Smyth's survey (arXiv math/0701397, §7.2), Pritsker's introduction, and Dimitrov's §5.1.
- **If that holds for all n**, then both proofs of the reciprocal case (0.329 here, 0.378 by Theorem J) give a general constant **0.3096** (+79% over (log 2)/4) instead of log θ₀.
- I do **not** claim this: the original statement was not read (paywalled).

**Lemma 2.1 is known [Restatement].** H. Renggli, "An inequality for logarithmic capacities", *Pacific J. Math.* 11 (1961) 313–314, proves strong subadditivity of logarithmic capacity, cap(A∪B)·cap(A∩B) ≤ cap(A)·cap(B), as read from an OCR scan that dropped the operator.
- With A = F and B = E ∪ G (so A ∩ B ⊇ E) this gives Lemma 2.1.
- So Lemma 2.1 is a restatement of Renggli. My proof is a second derivation of it.

**Theorem 2.2 (convexity in log-lengths): not found.** Searched "capacity of star / radial segments / hedgehog convex in log lengths", "log-convex", "radial slits". It is a short corollary of Renggli plus scaling, so I expect a specialist may know it. Claimed as "proved here, not found in print".

**Lemma 3.1 (hedgehog plus central disk): not found** for logarithmic capacity. The nearest work is Betsakos–Solynin–Vuorinen, arXiv 2205.08107: hedgehogs with a central body, but condenser capacity inside the disk, with comparison theorems for 1–4 spikes. Dubinin's 2014 book could not be read.

## 8. Referee

A fresh-context referee agent checked §§1–5 on 2026-12-08 and found **no error**. Script: `explore/provable-referee-check.js`.
- Each proof checked step by step:
  - Lemma 2.1: Carleman direction and boundary inclusion.
  - Theorem 2.2: mollification and Hessian.
  - Lemma 3.1: disk-plus-slit capacity, pullback, band-matching with the disk, profile construction.
  - Theorem 4.1 and the R′ algebra.
  - Certificate logic: Q is linear and decreasing in x, endpoint bounds valid. Smallest slack 1.3·10⁻³ against a target of 1.90.
  - Lemma 1.1 and Dimitrov's reducible case.
- Numerical test of Theorem 4.1 against the BEM capacity:
  - 134 random hedgehogs: no violation. The tightest are near-regular long stars, where the bound is sharp to about e^{−λN_A}, and extrapolated in panel count they stay below.
  - Adversarial hill-climbing over directions: gaps of 0.016 to 0.115 below the bound.
- Correction adopted: the certificate margin (0.32924 against 0.329) is ample against rounding but small in relative terms, not "large" as §6 said.
- Still no human check.
