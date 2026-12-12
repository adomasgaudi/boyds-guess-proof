# DUBININ-EXERCISE-FABLE: Dubinin's Exercise 4.4(7), the four-spike two-length hedgehog

> 2026-12-08, about 21:00–23:10 Vilnius time. Session "Proof - Dubinin Exercise (Fable)", model Fable 5.2, working alone (no subagents), independent of the Opus session on the same task (its output was not read).
> Read first: `AGENT-ONBOARDING.md`, `explore/DUBININ-SOURCES-2.md`, `DIMITROV-CONSTANT.md`, `TWO-LENGTH-PROOF.md` (TLP), `SN-ATTEMPT-PRELIM.md` (PRELIM). Not read: `SN-ATTEMPT.md`, `PROVABLE-GAIN.md`, `DIMITROV-CONSTANT-CHECK.md` beyond what the other files quote (context budget).
> Scripts (Node, in `explore/`, all mine): `dubex-fable-lib.js`, `dubex-fable-checks.js`, `dubex-fable-claimE.js`, `dubex-fable-copos.js`, `dubex-fable-p3.js`, `dubex-fable-pocs.js`, `dubex-fable-virtual.js`, `dubex-fable-chain.js`.
> Labels: **[Proved]** complete argument written here · **[Cited]** classical fact · **[Computed]** numerics only · **[Conjecture]** · **[Negative]** a route that fails, with the reason.

## Verdict

**Not proved.** The exercise is still open after this session. No counterexample either.

What exists now, in plain words:

1. **A new reduction [Proved].** The capacity inequality follows from an inequality about electric charges on four rays that no longer mentions spike lengths at all ("Claim E", §2). Claim E is a statement about one explicit 4×4 matrix of hyperbolic functions (§3). This is a different route from every earlier attempt in this repo (dissymmetrization, polarization, the circle inequality, Jensen).
2. **Claim E survives every numerical attack I made [Computed]:** 264 direction configurations, each minimised over discretised positive charge distributions, minimum never below −5·10⁻¹⁷ (§6). The statement of the exercise itself was re-tested on 400 000 hedgehogs built from the exact exterior map: minimum of (largest + third largest squared length) − 4 is +1.2·10⁻⁵, never negative.
3. **A certificate format that would be a proof [Proved that it suffices]:** split the matrix as (positive semidefinite) + (matrix of pointwise non-negative kernels) (§4). Numerically such a split exists for every configuration tried, including the ones near the extremal cross that defeated the earlier methods (§6). I found the split in closed form only in cases that were already known (centrally symmetric, mirror-symmetric).
4. **Why it is hard, exactly [Proved]:** at the perpendicular cross the inequality is degenerate to second order in *every* direction, by an exact identity (§5, Lemma 5). So no argument with any slack can work near the cross; the certificate has to be exact.
5. **The exact point of failure:** I do not have a closed formula for the split when both pairs of rays are bent or twisted without a symmetry (§7). Three natural formulas were tried; one fails by 2 %, one by 10⁻⁴, the best ("bisector rule") by 10⁻⁶ in the kernel tails. Even the simplest new case (two equal spikes collinear, the other two arbitrary) rests on a positivity that is only computed, not proved.

Nothing here should be quoted as a result about Dubinin's exercise. The honest one-line status: *a reformulation, strong numerical support, a structural reason for the difficulty, and a named missing formula.*

---

## 1. Statement

**Exercise 4.4(7) (Dubinin 2014, pp. 120–121; quoted in `DUBININ-SOURCES-2.md`).** Four rays from the origin, two starting at radius ρ₁ and two at ρ₂, in arbitrary directions; E* is the same with the rays on the coordinate axes, equal ones opposite. Is r(U(0,R)∖E, 0) ≥ r(U(0,R)∖E*, 0) for every R?

**The R = ∞ case, after inversion [Proved in `DUBININ-SOURCES-2.md`, standard].** Let K be four segments from 0: two of length a (directions e^{iθ₁}, e^{iθ₂}, "type a") and two of length b ≤ a (directions e^{iθ₃}, e^{iθ₄}, "type b"). Claim:

  cap K ≤ ((a² + b²)/4)^{1/2},  with equality for the perpendicular cross K_alt (a-spikes opposite, b-spikes opposite, at right angles).

This file is only about R = ∞ (Conjecture A with n = 2). The finite-R (condenser) version asked by Dubinin was not attempted.

**Known before this session (from TLP, PRELIM):** true if K = −K; true if the four directions are multiples of π/2; true for configurations reachable by polarization from those; dissymmetrization and polarization provably cannot reach any neighbourhood of K_alt; K_alt is a numerically strict local maximum.

## 2. Lemma 1: reduction to an energy inequality on four rays [Proved]

Notation: I(μ) = ∬ log(1/|x − y|) dμ(x) dμ(y) is logarithmic energy. For a positive measure μ on four rays R₁, R₂ (type a), R₃, R₄ (type b), let σ = σ_μ be its push-forward to the real line under x ↦ +|x|² on type a and x ↦ −|x|² on type b. Put

  Q(μ) = 2·I(μ) − I(σ_μ).

**Claim E [Conjecture].** For any four distinct directions and every positive finite-energy measure μ on the four rays, Q(μ) ≥ 0.

**Lemma 1.** If Claim E holds for the directions of K, then cap K ≤ ((a² + b²)/4)^{1/2}.

*Proof.* Let μ be the equilibrium measure of K, so I(μ) = log(1/cap K) [Cited, Frostman]. Its σ is a probability measure on [−b², a²], a segment of capacity (a² + b²)/4, so I(σ) ≥ log(4/(a² + b²)) [Cited: the equilibrium measure minimises energy]. Claim E gives 2·log(1/cap K) ≥ log(4/(a² + b²)). ∎

Remarks [Proved].
- Claim E does not contain a or b. It is a statement about all positive measures on four infinite rays, and it is scale-invariant.
- For K_alt and μ invariant under z ↦ −z, Q(μ) = 0 exactly, because |x − y|·|x + y| = |x² − y²| and x ↦ x² maps K_alt onto the real line. So the constant is sharp.
- For n spikes of each length the same lemma holds with x ↦ ±|x|ⁿ and Q_n = n·I(μ) − I(σ) (Claim E_n); see §8.
- Claim E is *stronger* than the exercise: it is asked of every positive measure, not only of equilibrium measures. It could be false while the exercise is true. The numerics in §6 say it is true.

## 3. Lemma 2: the Mellin form of Q [Proved; the Fourier transform is Cited and Computed]

Write points of ray j as e^{t}·e^{iθ_j}, and μ_j for the part of μ on ray j, as a measure in t. With τ = t − t′ and θ_jl the angle between rays j and l:

  Q(μ) = Σ_{j,l} ∬ k_jl(t − t′) dμ_j(t) dμ_l(t′),

  k_jj(τ) = log coth(|τ|/2),
  k_jl(τ) = log|2 sinh τ| − log(2 cosh τ − 2 cos θ_jl)  (same type, j ≠ l),
  k_jl(τ) = log(2 cosh τ) − log(2 cosh τ − 2 cos θ_jl)  (different types).

*Proof.* |re^{iθ} − se^{iθ′}|² = rs·(2 cosh τ − 2 cos(θ − θ′)), |r² − s²| = rs·2|sinh τ|, r² + s² = rs·2 cosh τ. The factors rs cancel between 2·I(μ) and I(σ). ∎

All kernels are integrable, so with ^ the Fourier transform in τ, x = πξ/2 and g_jl = θ_jl/π ∈ [0, 1]:

  k̂_jl(ξ) = (π/ξ)·N_jl(x),  N = C − E,
  C_jl = c(g_jl),  c(g) = 2 cosh((2 − 2g)x)/sinh 2x,
  E_jl = coth x (same type, including j = l),  E_jl = 1/sinh x (different types).

So D := N_jj = tanh x; same type: S(g) = c(g) − coth x; different type: X(g) = c(g) − 1/sinh x.

*Proof.* [Cited] −log(2 cosh τ − 2 cos θ) = −|τ| + 2·Σ_{m≥1} cos(mθ)·e^{−m|τ|}/m, the transform of e^{−m|τ|} is 2m/(m² + ξ²), and Σ_{m≥1} cos(mθ)/(m² + ξ²) = (π/2ξ)·cosh((π − θ)ξ)/sinh(πξ) − 1/(2ξ²). The terms |τ| and 1/ξ² cancel between the two logarithms of each kernel. [Computed, `dubex-fable-checks.js` (B)]: direct quadrature of the three kernel types against the formula at 27 (angle, frequency) samples, maximal difference 3·10⁻¹³. ∎

Consequently, for μ_j with square-integrable densities in t (and then for all finite-energy measures by mollification; this approximation step is standard and **not written out**):

  Q(μ) = (1/2π) ∫ Σ_{j,l} conj(μ̂_j(ξ))·k̂_jl(ξ)·μ̂_l(ξ) dξ.

**Structure of C and E [Proved].**
- C is the energy of the actual rays: C = (2ξ/π)·Σ_{m∈ℤ} e_m e_m*/(m² + ξ²) with e_m = (e^{imθ_j})_j. E is the same sum for the perpendicular cross, restricted to even m and to vectors constant on each type: E = ½·coth(x/2)·u₊u₊ᵀ + ½·tanh(x/2)·u₋u₋ᵀ, u₊ = (1,1,1,1), u₋ = (1,1,−1,−1).
- Odd/even split: N = D·[cos V(θ_jl)]_{jl} + (C_even − E), where cos V(θ) = sinh((1 − 2θ/π)x)/sinh x. The first matrix (odd angular modes) is positive semidefinite. In the second, same-type off-diagonal entries are non-positive kernels and different-type entries are non-negative kernels.
- At the cross, N = D·(d_a d_aᵀ + d_b d_bᵀ) with d_a = (1,−1,0,0), d_b = (0,0,1,−1): positive semidefinite with a two-dimensional kernel spanned by ρ_a = (1,1,0,0), ρ_b = (0,0,1,1).
- For rays in alternating order with gaps b_iπ (Σb_i = 2), C⁻¹ is the cyclic tridiagonal "sector" matrix, and the minimum of the form over all vectors with given type-sums s± = (v₁+v₂) ± (v₃+v₄) is
  (2/Σ_i tanh(b_i x) − ½coth(x/2))·|s₊|² + (2/Σ_i coth(b_i x) − ½tanh(x/2))·|s₋|².
  The second coefficient is negative unless every b_i = ½ (convexity of coth). **So N(x) always has one negative eigenvalue away from the cross: Claim E is false for signed measures and positivity of μ must be used.**

## 4. Lemma 3: what a certificate is, and the cases it proves

**Lemma 3 [Proved].** Suppose for given directions there are integrable kernels r_jl(τ) = r_lj(τ) ≥ 0 such that P(ξ) := k̂(ξ) − r̂(ξ) is positive semidefinite for every ξ. Then Claim E holds for these directions.
*Proof.* Q(μ) = (1/2π)∫ μ̂*·P·μ̂ dξ + Σ_{j,l} ∬ r_jl(t − t′) dμ_j dμ_l, and both terms are ≥ 0 for positive μ. ∎

**4.1 Centrally symmetric configurations (known case, new proof) [Proved].** Rays 0, π (type a) and φ, φ + π (type b). Take r_jl = ½(k_{jl} + k_{jl′}) for different types, where l′ is the ray opposite l; this is ½·(−log(1 − cos²φ/cosh²τ)) ≥ 0. Then P = D·(d_a d_aᵀ + d_b d_bᵀ) + ½Z·(d_a d_bᵀ + d_b d_aᵀ) with Z = 2 sinh((1 − 2φ/π)x)/cosh x, and |Z| ≤ 2 tanh x. ∎ (Agrees with PRELIM Prop 2.)

**4.2 Mirror-symmetric with one pair collinear (known case via polarization, new proof) [Proved].** b-rays at 0 and π, a-rays at ±α. Put cos A = sinh((1 − 2α/π)x)/sinh x and ψ = (−A, A, 0, π). Then P := D·[cos(ψ_j − ψ_l)] is a Gram matrix, P_12 = N_12 exactly (identity 2 sinh²(ηx) − sinh²x = sinh²x − 2 sinh((1+η)x)·sinh((1−η)x), η = 1 − 2α/π), P_34 = N_34 = −D, and N_jl − P_jl for different types is the transform of ½·log[(2cosh 2τ + 2)/(2cosh 2τ − 2cos 2θ_jl)] ≥ 0. ∎

**4.3 One pair collinear, the other arbitrary: the "image charge" identity [Proved identity; the needed positivity is only Computed].** If rays 1, 2 are opposite, then for every μ

  Q(μ) = N_{234}[μ₂ − μ₁, μ₃, μ₄] + 2·Σ_{l=3,4} ∬ (k_{1l} + k_{2l}) dμ₁ dμ_l,

where N_{234} is the quadratic form of the three-ray symbol (rows and columns 2, 3, 4 of N), and k_{1l} + k_{2l} = −log(1 − cos²θ_{1l}/cosh²τ) ≥ 0. So Claim E for such a configuration follows if the 3×3 symbol N_{234}(x) is positive semidefinite for all x; the same with rays 1 and 2 exchanged; and more generally if [[D, ½(Z₃ + w₃Y₃), ½(Z₄ + w₄Y₄)], [·, D, S_b], [·, S_b, D]] is positive semidefinite for some constants w₃, w₄ ∈ [−1, 1] (Y_l = X_{1l} + X_{2l}, Z_l = X_{1l} − X_{2l}).
- [Computed, `dubex-fable-p3.js`, and a 41×41 map] The three-ray symbol (one a-ray at 0, b-rays at gπ, g′π) is positive semidefinite on a large explicit region, roughly 0.15 ≲ g, g′ ≲ 1.85 with |g − g′| ≲ 1, containing the T-shape g = ½, g′ = 3⁄2.
- [Computed] For a-rays collinear and b-rays on opposite sides at any angles on a 21×21 grid, constants w₃, w₄ making the 3×3 matrix positive semidefinite were found in every cell (x from 0.002 to 60, tolerance 10⁻⁹).
- **Not proved:** the positive semidefiniteness. It is an explicit inequality between hyperbolic functions in (x, g, g′); I did not find the argument. If proved, it would settle the exercise for every K in which the two long spikes are collinear or the two short spikes are collinear. That family passes through K_alt in directions that polarization and dissymmetrization cannot reach, so it would be a genuinely new case.

## 5. Lemma 5: the inequality is degenerate to second order at the cross [Proved]

Let the rays be in alternating order a₁, b₃, a₂, b₄ with gaps (½ + δ_i)π, Σδ_i = 0. Write ρ_a = v₁ + v₂, d_a = v₁ − v₂ (same for b), η_a = δ₁ + δ₂ (bend of the a-pair), η_b = δ₂ + δ₃ (bend of the b-pair), ω = ½(δ₁ − δ₂ + δ₃ − δ₄) (twist). Expanding N to second order in δ:

  vᵀNv = D·(|d_a|² + |d_b|²) + κ·Re[η_b d_a ρ̄_b − η_a ρ_a d̄_b − ω d_a d̄_b] + ½σ·(η_a²|ρ_a|² + η_b²|ρ_b|²) + ¼χ·(Σδ_i²)·Re(ρ_a ρ̄_b) + (second-order terms containing d) + O(δ³),

  κ = 2x/cosh x,  σ = 4x²/sinh 2x,  χ = 4x²/sinh x.

Eliminating d_a, d_b (Schur complement) leaves on the kernel directions (ρ_a, ρ_b):

  (½σ − κ²/(4D))·(η_a²|ρ_a|² + η_b²|ρ_b|²) + ¼χ·(Σδ_i²)·Re(ρ_a ρ̄_b),  and  **½σ − κ²/(4D) = 0 identically in x.**

*Proof.* ½σ = 2x²/sinh 2x = x²/(sinh x·cosh x); κ²/(4D) = (x²/cosh²x)/tanh x = x²/(sinh x·cosh x). The expansions use X(½ + δ) = −κδ + ½χδ² + …, D + S(1 − η) = 4 sinh²(ηx)/sinh 2x = ση² + …. [Computed, checks (C)]: σ and κ agree with finite differences of the symbol to 5·10⁻⁴ (the finite-difference error), the identity to rounding. ∎

Meaning [Proved consequences].
- The remaining term ¼χ·Σδ_i²·Re(ρ_a ρ̄_b) is the transform of a positive kernel (a multiple of sech²τ) acting between the total a-charge and the total b-charge. So, to second order, Claim E holds with **zero** slack in the pure directions ρ_a, ρ_b and is saved only by positivity of the cross term.
- The equality case of the Cauchy–Schwarz step is attained by *positive* measures: d_a = −(x/sinh x)·η_b·ρ_b in Mellin space, and x/sinh x is the transform of a positive kernel. In words: when the short pair is bent by an angle ε, moving a fraction of order ε of the long-spike charge from one long spike to the other, spread over a fixed logarithmic scale, cancels the change of Q to second order.
- Therefore every proof of Claim E near the cross must be exact to second order in all three angular directions at once; no estimate with a fixed loss can work. This is the same phenomenon, seen from the measure side, as TLP Thm 5 (rigid cutting cannot slide rays) and PRELIM §3 (soft Hessian directions).
- Any certificate (§4) has r_jl = O(δ²), r between same-type rays O(δ³), and Σ over the four different-type pairs of r_jl equal, at order δ², to the kernel with symbol ¼χ·Σδ_i². [Proved from the expansion and from the fact that the transform of a non-negative kernel is maximal at ξ = 0.]

## 6. Numerical attacks [Computed]

| What | Script | Result |
|---|---|---|
| The exercise itself: 400 000 capacity-1 four-spike hedgehogs from Φ(w) = w·∏(1 − z_j/w)^{p_j} (half random, half within 10⁻²·⁵…1 of the cross); squared lengths M | `dubex-fable-checks.js` (A) | min of M₍₁₎ + M₍₃₎ − 4 = +1.17·10⁻⁵; never negative |
| Symbol formula of Lemma 2 | checks (B) | max error 3·10⁻¹³ |
| Identity of Lemma 5 | checks (C) | holds to rounding |
| Claim E: 264 configurations (near the cross, one pair collinear, fully random), piecewise-constant densities on 17 logarithmic cells per ray (h = 0.45), projected-gradient minimisation of Q over the simplex from 6 starts each | `dubex-fable-claimE.js` (seeds 1, 77, 4242) | min Q ≥ −5·10⁻¹⁷ in every configuration; N(x) itself has negative eigenvalues down to −1.3 in the same configurations, so positivity of μ is what saves it |
| Does a certificate P + R (Lemma 3) exist? Alternating projections between {r ≥ 0} and {P ⪰ 0} on a 257-point grid | `dubex-fable-pocs.js` | residual (most negative eigenvalue of P, relative) after 400–1500 iterations: 4·10⁻¹⁴ (symmetric), 2·10⁻¹⁴, 1·10⁻¹⁴, 4·10⁻¹² (three generic bent-and-twisted configurations), and 1·10⁻⁵ to 6·10⁻⁴ still slowly decreasing in four configurations with one pair exactly collinear or perpendicular. In all runs the same-type and diagonal r stay ≈ 0 and the four different-type r are comparable, as Lemma 5 predicts |

Limits of these tests: the minimisation of Q is non-convex and discretised (coarse cells, window of ±3.6 in log r), so it cannot exclude a violation at scales it does not resolve; the projection method shows feasibility only up to the residuals quoted.

## 7. Routes that fail, and the exact missing step

**7.1 Heat-kernel slicing [Negative, Computed].** Writing the logarithmic kernel on the cylinder (t, θ) as ∫₀^∞ (Gaussian in t)×(circle heat kernel ϑ_s) ds reduces Claim E to: for every s > 0 the 4×4 matrix [ϑ_s(θ_j − θ_l)] − Θ*_s is copositive (non-negative on non-negative vectors). This would have been a finite-dimensional proof. It is **false**: minimum of vᵀMv on the simplex is −2.4 % of the diagonal at s ≈ 0.45 for bent configurations, and already −3·10⁻⁴ at 0.025 rad from the cross (`dubex-fable-copos.js`). Reason (Lemma 5): the cancellation needs charge spread over a fixed logarithmic scale, and a slice at one s is local in t.

**7.2 "Symmetric potentials" [Negative, Proved].** Bounding C from below with trial potentials that are equal on the two rays of each type gives exactly the two-coefficient form at the end of §3. For gaps (½ + δ_i)π its diagonal coefficient is, for small x, (2x/3)·Σδ_i³ + O(δ⁴), which is negative when Σδ_i³ < 0. So that bound cannot prove Claim E for such configurations (it does for the centrally symmetric ones, where both coefficients combine into §4.1).

**7.3 Image charges across a bent pair [Negative, Proved].** The identity of §4.3 needs k_{1l} + k_{2l} ≥ 0, i.e. ray l inside the convex sector of the pair (1, 2). In alternating order with both pairs bent, one ray of each pair lies in the reflex sector of the other pair, and no single image direction a′ works: the conditions ∠(a₂, b₄) ≤ ∠(a′, b₄) ≤ ∠(−a₁, b₄) are contradictory.

**7.4 Rank-two "virtual direction" certificates [Computed; closest miss].** Lemma 5 and the odd/even split suggest P(x) = D·[cos(ψ_j(x) − ψ_l(x))]: four unit vectors in a plane whose directions depend on the Mellin frequency, equal to the real directions at the pole x = iπ/2 and to the cross as x → ∞. For a pair of opposite-or-bent rays the half-angle is forced: cos A = sinh(ηx)/sinh x (η = 1 − full angle/π). One function, the virtual angle T(x) between the two bisectors, is free.
- "Bisector rule" T = V(real angle between bisectors): exact in §4.1 and §4.2; with bend and twist together (e.g. full angles 0.9π and 0.85π, bisectors at 0.45π) three of the four different-type kernels are positive and the fourth is negative in its tail, −8.7·10⁻⁷ against a maximum of 4.4·10⁻³ (`dubex-fable-virtual.js`).
- "Chain rule" (match V on three consecutive gaps): the same-type kernels come out negative, about −10⁻⁴ to −5·10⁻⁴ (`dubex-fable-chain.js`).
- So the right T(x) is not either guess. **This is the missing formula.** The kernel tails are governed by the branch points x = iπ/(1 + η) of sin A, which is where a correct rule has to be tuned.

**The exact step where every route here stops.** Find explicit non-negative kernels r_jl (equivalently the function T(x) above, or a higher-rank P) such that N(x) − r̂(x) ⪰ 0 for every x, for four rays in general position, and prove both positivities. Numerically they exist (§6). In closed form I have them only when the configuration has a symmetry, and in the collinear-pair case only up to a computed 3×3 positivity (§4.3).

## 8. If Claim E were proved (none of this is claimed)

- **n = 2:** Dubinin's Exercise 4.4(7) for R = ∞, i.e. Conjecture A for four spikes. The finite-R version would need the same argument with the Green energy of the disc; not examined.
- **General n:** the same Lemma 1 with x ↦ ±|x|ⁿ reduces Conjecture A to Claim E_n: n·I(μ) ≥ I(σ) for positive measures on n + n rays. The symbol is again C − E_n with C_jl = c(g_jl) unchanged and E_n = (2/n)·coth(2x/n) on same-type entries, (2/n)/sinh(2x/n) on different-type entries [Proved by the computation of Lemma 2 with r ↦ rⁿ]. For n = 1 it is the known two-segment bound: the 2×2 symbol has zero diagonal and a pointwise positive off-diagonal kernel. Whether Claim E_n is true for n ≥ 3 was **not tested**.
- **Dimitrov's constant:** Conjecture A for all n gives ½·log((√17 − 1)/2) ≈ 0.2228 in place of (log 2)/4 (`DIMITROV-CONSTANT.md` §2). The n = 2 case alone gives nothing for the constant.

## 9. Check loop (each step against my own attempts to break it)

| Step | Status | Attack | Outcome |
|---|---|---|---|
| Lemma 1 | Proved | does σ live on [−b², a²]; is equality right at K_alt | yes; Q = 0 for symmetric μ on K_alt |
| Lemma 2 kernels | Proved | re-derived the rs cancellation for all three types | holds |
| Lemma 2 symbol | Cited + Computed | direct quadrature, 27 samples | 3·10⁻¹³ |
| Parseval for finite-energy μ | standard, **not written out** | – | named minor gap |
| Lemma 3 | Proved | – | two non-negative terms |
| §4.1, §4.2 | Proved | compared with POCS output and with the known results | agree (POCS residual 4·10⁻¹⁴ in the symmetric case) |
| §4.3 identity | Proved | expanded both sides by hand | agree |
| §4.3 positivity | **Computed only** | 41×41 map, 21×21 weight search | holds on the stated region; **gap** |
| Lemma 5 | Proved | finite differences of the symbol | agree |
| Claim E | **Conjecture** | 264 configurations × minimisation | no violation |
| General certificate | **missing** | three explicit rules tried | all fail (§7) |

First version of the 3×3 map was wrong (catastrophic cancellation in c(g) − coth x at small x); fixed by the cancellation-free forms now in `dubex-fable-lib.js`, and the map redone.

## 10. Handoff: what a next session should do

1. Prove the three-ray positivity of §4.3 (explicit 2×2 Schur form: with sector angles pπ, qπ, rπ around the single a-ray, [[coth x − ¼(coth 2px + coth 2rx), −1/sinh x + ¼(1/sinh 2px + 1/sinh 2rx)], [·, coth x − ¼(coth 2px + coth 2rx) − ½tanh qx]] ⪰ 0). That alone would give a new proved case of the exercise (one pair collinear), after checking which sign pattern each configuration needs.
2. Find T(x) in §7.4: fit it from the projection output of `dubex-fable-pocs.js` (which is not rank two; first modify the projection to rank two), or derive it from the requirement that the tails at x = iπ/(1 + η_a), iπ/(1 + η_b) cancel.
3. Test Claim E_n for n = 3 with `dubex-fable-claimE.js` (change the reference kernels as in §8).
4. Not done here: prior-art check of Claim E and of the Mellin symbol (sector Dirichlet-to-Neumann matrices are classical; the comparison with the squared-coordinate reference may not be). Do not call any of this new before that check.
