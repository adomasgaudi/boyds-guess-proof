# SN-ATTEMPT-PRELIM: first pass on (S_n) by the CHECK session (superseded by SN-ATTEMPT.md from the "Dimitrov - Circle Inequality" session)

> 2026-12-08 · follows `explore/TWO-LENGTH-PROOF.md` (TLP), `explore/DIMITROV-CONSTANT-CHECK.md`.
> Scripts (Node, in `explore/`):
> - `dimitrov-check-sc.js`: exact exterior-map capacity solver, library use;
> - `sn-hessian.js`: second variation at the alternating star;
> - `sn-symmetric.js`: the n-fold symmetric family;
> - `sn-cuts.js`: other cut sets for Dimitrov's function.
>
> Labels: **[Proved]** complete argument here · **[Cited]** · **[Sketch — gap: …]** · **[Conjecture]** · **[Observed]** numerics only.

## Verdict

**Stuck: (S_n) is not proved for n ≥ 2. But the reduction is right, and three things are new and proved.** The remaining gap is pinned down: the non-symmetric Fourier modes around the alternating star.

**Proved here:**
1. **The reduction is correct, and sharper than stated.** (S_n) ⇔ Conjecture A, and (S_n) is equivalent to the single inequality **M₍₁₎ + M₍ₙ₊₁₎ ≥ 4**, where M₍ₖ₎ is the k-th largest of the 2n arc maxima of H. Dimitrov's application needs only a weaker "corner" form (D_n): **if M₍₁₎ < t*² then M₍ₙ₊₁₎ ≥ t***, with t* = (√17 − 1)/2.
2. **Proposition 2 (symmetric sliding):** every two-length hedgehog that is invariant under rotation by 2π/m (m | n) satisfies Conjecture A, provided the conjecture holds for n/m. In particular **all n-fold symmetric configurations satisfy it, for every relative angle between the long and the short spikes.** That is a one-parameter family *through* the alternating star in which the short spikes slide towards the long ones. TLP's Theorem 5 shows dissymmetrization cannot reach exactly this family. For n = 2 it covers every centrally symmetric configuration.
3. **The alternating star is a critical point** of capacity as a function of the spike directions (by symmetry).

**Observed:** the alternating star is a **strict local maximum**. The Hessian over spike directions is negative definite for n = 2…6 and b ∈ {0.3, 0.7, 0.95}, computed with the exact solver.
- The weakest ("soft") directions, which move the short spikes, have eigenvalues ≈ −0.2·bⁿ (relative). So near-extremal configurations are very flat when bⁿ is small, which is why proofs and numerics have to be delicate there.

**Negative (observed):** neither Dimitrov's structure (long spike = square of a short one) nor another choice of cut set for his function gets around the problem near the extremal configuration.

**The exact step where it is stuck:** to go from Prop 2 (the rotation-invariant mode) to all directions, one needs a comparison principle that controls the non-symmetric Fourier modes. The averaging/Chebyshev argument that proves the regular-direction case does not extend, because Φⁿ is not a Laurent polynomial unless the spike directions lie on a regular 2n-gon (§4).

**Strongest statement actually proved:** if K is a hedgehog with n spikes of length ≤ a and n of length ≤ b, and K is invariant under the rotation z ↦ e^{2πi/n}z, then d(K) ≤ ((aⁿ+bⁿ)/4)^{1/n}. More generally the same holds if K is invariant under z ↦ e^{2πi/m}z and Conjecture A holds for n/m spikes of each length.

---

## 1. Is (S_n) stated correctly, and does it imply Conjecture A?

**Setup** (TLP Lemma 1.4).
- Points z_j = e^{ix_j} on the circle, weights p_j > 0 with Σp_j = 2, and Φ(w) = w·∏(1 − z_j/w)^{p_j} on |w| > 1.
- Put q_j = n·p_j (so Σq_j = 2n) and H(u) = ∏|e^{iu} − z_j|^{q_j} = |Φ(e^{iu})|ⁿ.
- For an arc I between consecutive points, M_I = max_I H.

**Claim 1.1 [Proved].** Φ maps |w| > 1 onto the exterior of a hedgehog of capacity 1, with spike gaps πp_j and spike lengths M_I^{1/n}. Every hedgehog with N spikes and capacity 1 arises this way.
- *Forward direction.* On |w| = 1, arg Φ(e^{iu}) = u + Σp_j·arg(1 − e^{i(x_j−u)}). Each term has slope −½ in u and jumps by πp_j at x_j, so arg Φ is constant on each arc and jumps by πp_j at each z_j. The arcs therefore go onto rays from 0, and Φ ~ w at ∞ gives capacity 1. Univalence: the boundary curve runs once round the star in order, and the argument principle applies. This is the classical radial-slit Schwarz–Christoffel map. **Checked independently:** the map's lengths match the author's BEM capacity to 1.4·10⁻⁴ on random configurations (CHECK §2).
- *Converse.* Let Ψ be the exterior Riemann map of a hedgehog K with Ψ(w) ~ d(K)·w. Then log(Ψ(w)/w) is analytic in |w| > 1, including ∞. Its imaginary part on the circle is arg Ψ − u: piecewise linear, slope −1, with jumps at the prevertices of 0. The Schwarz integral of that boundary function is exactly log d(K) + Σp_j log(1 − z_j/w), with πp_j the jumps, so Ψ = d(K)·Φ. ∎

**Claim 1.2 [Proved].** Conjecture A ⇔ (S_n) ⇔ **M₍₁₎ + M₍ₙ₊₁₎ ≥ 4 for every configuration.**
- By scaling, A is equivalent to: a capacity-1 hedgehog with the n arcs of A as long spikes and the n arcs of B as short spikes has aⁿ + bⁿ ≥ 4, with aⁿ = max_A H and bⁿ = max_B H. Since A is an arbitrary n-subset of the arcs, that is (S_n).
- **Worst split.** One of A, B contains the top arc, so max_A H + max_B H ≥ M₍₁₎ + (max of the other side). The other side has n arcs among the remaining 2n − 1, so its maximum is ≥ M₍ₙ₊₁₎. Equality holds for A = the n largest arcs. ∎
- So (S_n) is one inequality per configuration, with no choice of split. Konyagin–Lev / Dubinin (proved, and formalized in the public Lean development) is M₍₁₎ ≥ 2.

**Claim 1.3 [Proved]. What Dimitrov needs.**
- The application needs: no capacity-1 hedgehog has n spikes ≤ a and n spikes ≤ b with aⁿ = t², bⁿ = t and t < t* = (√17 − 1)/2 (t² + t = 4).
- In circle terms: for every split, max_A H ≥ t*² or max_B H ≥ t*. By the worst-split argument this is
  **(D_n): M₍₁₎ ≥ t*² ≈ 2.4385, or M₍ₙ₊₁₎ ≥ t* ≈ 1.5616.**
- (S_n) ⇒ (D_n). Given Konyagin–Lev, (D_n) has content only in the window 2 ≤ M₍₁₎ < 2.4385. It is one point of the (S_n) curve, the point the alternating star attains. **(D_n) does not look easier than (S_n):** the extremal configuration is the same.

**Small corrections to TLP.**
- Lemma 1.4's "Σp_j = 2" and "gap πp_j" are correct; my solver uses tₖ = πpₖ.
- The (S_n) statement in TLP §7 is right, but the worst split makes it a statement about M₍ₙ₊₁₎. TLP does not say this, and it is the useful form for any proof.

## 2. Proposition 2: rotation-invariant configurations

**Proposition 2 [Proved].** Let m | n, and let K be a hedgehog with n spikes of length ≤ a and n of length ≤ b, invariant under ρ(z) = e^{2πi/m}z. If Conjecture A holds for n/m spikes of each kind, then d(K) ≤ ((aⁿ + bⁿ)/4)^{1/n}.

*Proof.*
1. Let p(z) = z^m. Since K is a ρ-invariant union of radial segments, p⁻¹(p(K)) = K.
2. p(K) is a hedgehog with n/m spikes of length ≤ a^m and n/m of length ≤ b^m.
3. By the hypothesis, d(p(K)) ≤ ((a^{m·n/m} + b^{m·n/m})/4)^{m/n}.
4. For monic p of degree m, d(p⁻¹(E)) = d(E)^{1/m} [Cited, standard]. So d(K) = d(p(K))^{1/m} ≤ ((aⁿ+bⁿ)/4)^{1/n}. ∎

**Corollary 2.1 [Proved].** With m = n, the hypothesis is the case n = 1, which is TLP Theorem 1 (the contraction t ↦ |t|e^{iα}). So **every n-fold symmetric configuration** satisfies A: long spikes at φ + 2πk/n and short spikes at ψ + 2πk/n, **for every ψ − φ**. The capacity is given exactly by d(K)ⁿ = d([0, aⁿ] ∪ [0, bⁿe^{in(ψ−φ)}]).
[Observed, `sn-symmetric.js`] The exact solver confirms d(K)ⁿ equals the two-spike capacity to 10⁻¹⁴, and d(K)/bound is 0.84–1.00 along the family, with 1 only at ψ − φ = π/n.

**Why this matters.**
- TLP Theorem 5 shows that dissymmetrization of K_alt only reaches configurations in which every long spike is ≥ π/n from every short spike. In alternating order that forces K_alt itself.
- Corollary 2.1 covers the **sliding mode**: short spikes moved rigidly by any angle relative to the long ones. That is one of the 2n − 1 local directions at K_alt, now proved globally (not just locally).
- For n = 2 it gives all centrally symmetric configurations (K = −K).
- With m < n, Proposition 2 turns any future proof for small n into a proof for m-fold symmetric configurations of size n.

## 3. Local analysis at the alternating star

**Lemma 3.1 [Proved]. K_alt is a critical point** of d(K) as a function of the 2n directions (lengths fixed).
- d is smooth near K_alt in the gap variables (the exterior map depends analytically on the parameters).
- K_alt is invariant under the dihedral group D_n generated by ρ and the reflection in the axis of a long spike. That reflection sends a direction perturbation (ε_k) to (−ε_{σ(k)}), so a D_n-invariant gradient g satisfies g_k = −g_{σ(k)}.
- ρ-invariance makes all long components equal and all short components equal. Pairing long k with long −k then forces g_long = −g_long = 0, and likewise for short.
- So g = 0. ∎

**Second variation [Observed, `sn-hessian.js`].** The Hessian of d with respect to the 2n gaps (on the tangent space Σδt = 0, orthonormal basis, central differences with h = 2·10⁻³ on the exact solver), relative to d. The gradient is ≤ 4·10⁻⁸ in every case (a numerical zero).

| n | b | Hessian eigenvalues / d(K_alt) |
|---|---|---|
| 2 | 0.3 | −0.0646, −0.0154, −0.0154 |
| 2 | 0.7 | −0.0568, −0.0457, −0.0447 |
| 3 | 0.3 | −0.0817 (×2), −0.0052 (×3) |
| 3 | 0.7 | −0.0584 (×2), −0.0389 (×2), −0.0385 |
| 4 | 0.3 | −0.0976 (×2), −0.0899, −0.0016 (×4) |
| 5 | 0.3 | −0.1080 (×2), −0.0974 (×2), −0.00049 (×5) |
| 6 | 0.3 | −0.1143 (×2), −0.1027 (×2), −0.0992, −0.00015 (×6) |
| 6 | 0.7 | −0.0708 (×2), −0.0640 (×2), −0.0620, −0.0191 (×6) |
| 6 | 0.95 | −0.0632 … −0.0495 (11 values) |

- All eigenvalues are negative, so **K_alt is a strict local maximum** (n ≤ 6, three length ratios).
- There are n − 1 "stiff" eigenvalues (moving the long spikes) of size ≈ 0.06–0.11, and n "soft" ones (moving the short spikes) of size ≈ 0.2·bⁿ (b = 0.3: 0.0154, 0.0052, 0.0016, 0.00049, 0.00015 for n = 2…6, ratio ≈ 0.3 per step).
- **[Sketch — gap: the constant.]** The bⁿ scaling has a clean reason. Near 0, in a gap of the long n-star, the Green function behaves like c·r^{n/2}·sin(nψ/2) (pull back the segment's √ζ behaviour by ζ = zⁿ). A short slit of length b at angle ψ then changes d(K)ⁿ by ∝ bⁿ·s(ψ), with s maximal at the mid-gap ψ = π/n. A sin² profile gives the right scaling but a constant ≈ 25% too large (−bⁿ/4 against the observed ≈ −0.2·bⁿ). The exact profile s(ψ) needs the slanted-slit-in-a-wedge problem, not done.
- **Consequence:** a proof by perturbation around K_alt would have to handle curvature that vanishes like bⁿ. In Dimitrov's case bⁿ = t*, so this is not an issue there, but it is for Conjecture A in general.

## 4. Why the Chebyshev/averaging mechanism stops at the regular case

**Proposition 4.1 [Proved] (a short proof of part of TLP Thm 3).** If all spike gaps equal π/n (q_j = 1, directions on a regular 2n-gon), then:
- Φⁿ(w) = wⁿ∏(1 − z_j/w) = w^{−n}P(w), with P monic of degree 2n and all zeros on |z| = 1.
- After a rotation, T(u) = e^{−inu}P(e^{iu}) divided by a suitable unimodular constant (each factor e^{−iu/2}(e^{iu} − e^{ix_j}) = 2i·e^{ix_j/2}·sin((u − x_j)/2) is real up to a constant) is a **real** trigonometric polynomial 2cos(nu) + c + (frequencies 1…n−1), with 2n real simple zeros, and H = |T|.
- The arcs alternate in sign. Averaging T over the n points with cos(nu) = 1 gives 2 + c, and over the n points with cos(nu) = −1 gives −2 + c (frequencies 1…n−1 average to 0). So max T − min T ≥ 4: **(S_n) holds for the sign split** (A = positive arcs).

This is the Konyagin–Lev/Chebyshev mechanism. TLP Thm 3 (dissymmetrization) gets all splits in this case. The polynomial argument does not, because the worst split M₍₁₎ + M₍ₙ₊₁₎ need not be the sign split.

**Why it does not extend.** For general gaps, Φⁿ = wⁿG(w), with G = ∏(1 − z_j/w)^{q_j} analytic at ∞, has boundary values H·e^{inφ_k}. These are real (±H) **only** if every nφ_k ∈ πℤ, i.e. the directions lie on the regular 2n-gon. Otherwise Φⁿ is not a Laurent polynomial. Averaging over n points keeps all the coefficients c_{−jn} (j ≥ 1), which have no sign, and positive-kernel variants pick up c_{−n}. **[Proved for the failure mode; no workaround found.]**

## 5. Dimitrov's structure and the choice of cut set

**Structure [Proved + Observed].** In K(αᵢ², αᵢ⁴), each long spike points in the direction of the square of a short spike's endpoint, and |α⁴| = |α²|².
- For odd n, θ_k ≡ (2k+1)π/(2n) mod π puts the squares on the odd multiples of π/n and the fourth powers on the even ones. This *is* K_alt with a = R⁴, b = R², closed under conjugation up to one doubled pair.
- The admissible configurations (n free angles θ_k) form an n-dimensional submanifold through K_alt. The Hessian of §3 is negative definite there too. So the structure does not move the problem away from the extremal point (agreeing with TLP §8).
- One structural fact is new: K = H ∪ s(H), with H the n-spike hedgehog of the squares and s(z) = z². Then s⁻¹(K) = H ∪ (−H) ∪ s⁻¹(H) is a centrally symmetric two-length hedgehog (2n spikes ≤ R², 2n spikes ≤ R), and d(K) = d(s⁻¹(K))². Applying A to it returns exactly the same inequality, so **the case Dimitrov needs is equivalent to A for centrally symmetric configurations of twice the size.** By Prop 2 with m = 2 that is again the general case at size n. **[Proved; it neither helps nor hurts.]**

**Other cut sets [Observed, `sn-cuts.js`].** Bertrandias needs only some compact K, with connected complement, on which √(P₂P₄) is single-valued. Segments pairing each αᵢ² with some αⱼ⁴ (any perfect matching) are admissible: each component holds an even number of branch points. At the hedgehog-extremal configurations (odd n = 3, 5, R = t*^{1/(2n)}), the best of all n! matching cuts has capacity **0.9989** (BEM, bias ≈ −5·10⁻⁴), so ≈ 1, like the hedgehog. Allowing it moves the threshold only from 0.2228 to 0.224–0.225, within solver error. **So 0.2228 is not an artifact of choosing radial cuts**, at least against segment cuts. The true optimum is Stahl's minimal-capacity cut for these 2n branch points (not computed). **[Conjecture]** it is the hedgehog here, by symmetry.

## 6. What would finish it

1. **Fourier-mode comparison.** Decompose direction perturbations of K_alt into modes of the ℤ/n rotation. Mode 0 (sliding) is now proved globally (Prop 2). A proof would need a symmetrization that maps an arbitrary configuration to a ρ-invariant one with the same lengths without decreasing capacity: "averaging over the n-fold rotation". For capacity that is the direction of Dubinin's dissymmetrization, and TLP Thm 5 shows its rigid version cannot do it. A non-rigid version (e.g. a Baernstein star-function argument in the variable zⁿ) is the natural next try. **[Conjecture]** For these hedgehogs, capacity does not decrease under "ℤ/n-averaging of the spike directions".
2. **n = 2 by hand.** By Prop 2 the centrally symmetric configurations are done. A general configuration has gaps (t₁…t₄) with 3 free parameters, and A's two orders are abab and aabb. A 3-parameter inequality for an explicit elliptic-type map. **Not finished here.**
3. **Use the corner (D_n) only.** For Dimitrov, the inequality is needed only at bⁿ = √(aⁿ). It might be easier to prove a non-sharp bound such as M₍₁₎ + M₍ₙ₊₁₎ ≥ 4 − ε(n) with ε → 0. Any such bound with M₍ₙ₊₁₎ bounded below by more than Dubinin's implicit value already beats (log 2)/4. **[Sketch — gap: no candidate inequality found.]**
