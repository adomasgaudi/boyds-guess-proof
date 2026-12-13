# The Schur chapter (BoydClean/Schur/*, BoydClean/Basic/Reverse): paper drafts

AI-only (rewriter R1, revision 5, after grader G1 round 4). One section per Lean file; Lean names in backticks.

## Contraction: Schur functions as contractions
A real power series g is *Schur* (`IsSchur g`) if multiplying by g never increases the ℓ² norm of a truncated coefficient vector. This is the algebraic form of |g| ≤ 1 on the disc; taking it as the definition means the chapter needs no analysis. The Schur functions form a monoid (`isSchur_one`, `IsSchur.mul`) that contains the constants in [−1, 1] and is closed under multiplication by z. Testing the definition on x₀ + x₁zⁿ gives g₀² ≤ 1 (`IsSchur.sq_coeff_zero_le_one`) and the first-order bound |gₙ| ≤ 1 − g₀² (`IsSchur.abs_coeff_le_one_sub_sq`).

## Mobius, Shift: the two operations a Schur step is made of
`mobius γ g = (g − γ)/(1 − γg)`. It keeps Schur functions Schur when |γ| ≤ 1 (`IsSchur.mobius_image`). The proof sets p = (1 − γg)w and applies the single identity (a − γb)² − (b − γa)² = (1 − γ²)(a² − b²) (`mobius_sq_identity`). If γ·g(0) = 1, the Möbius map is 0 (`mobius_eq_zero_of_mul_coeff_zero_eq_one`): the inverse of a series with zero constant term is 0. `shift g = (g − g₀)/z` keeps Schur functions with g₀ = 0 Schur (`IsSchur.shift_of_coeff_zero`).

## Algorithm: the Schur algorithm
`schurStep g = shift (mobius g₀ g)`. The other definitions are `schurSeq` (the iterates), `schurParam g j` (the Schur parameters, also called reflection coefficients) and `inverseSchurStep γ f = (γ + zf)/(1 + γzf)`. Step and inverse are mutually inverse when γ² ≠ 1 (`inverseSchurStep_schurStep`, `schurStep_inverseSchurStep`, uniqueness `schurStep_eq_of_mul_den`). When |g₀| = 1 the step returns 0 (`schurStep_eq_zero_of_sq_eq_one`), so the step keeps every Schur function Schur (`IsSchur.schurStep`). Hence every Schur parameter lies in [−1, 1] (`IsSchur.abs_schurParam_le_one`, Schur 1917). Conversely, an inverse step with |γ| ≤ 1 over a Schur function is Schur. (`inverseSchurStep_sub` now lives in Affine, next to its only use.)

## Locality and Rigidity
Locality: if g and g′ agree up to order N, they have the same first N Schur parameters (`schurParam_eq_of_coeff_eq`, `schurParam_eq_of_dvd`). If g ≡ g′ mod z^N with N ≥ 1, then the Schur steps agree mod z^{N−1}, i.e. at least N − 1 orders of agreement survive (`schurStep_sub_dvd`). Rigidity: a Schur function with g₀² = 1 is constant (`IsSchur.eq_C_of_sq_coeff_zero_eq_one`). Two Schur functions whose parameters agree up to a unimodular one are equal (`IsSchur.eq_of_schurParam_eq_of_le`, with the unimodular hypothesis `hunimod`).

## SchurCohn: the polynomial algorithm
The one-root identity is |z − a|² − |1 − z̄a|² = (|z|² − 1)(1 − |a|²) (`normSq_sub_sub_normSq_one_sub_conj_mul`). It gives |u*(z)| ≤ |u(z)| for |z| ≥ 1 when every root of u lies in the open disc (`norm_reverse_le`). The polynomial versions of parameter, step and sequence are `schurCohnParam u = u(0)/lead u`, `schurCohnStep u = (u − γu*)/z` and `schurCohnSeq`. Each step lowers the degree by one and keeps the roots in the disc. So |γ_j| < 1 for j < n, and γ_n = 1.

## RootCount, ContractiveStep, Inertia, CountedConfinement (ROUCHE, promoted 13 Dec): the full signature count

These four files extend the chapter from "all roots inside" (signature (n, 0)) to an arbitrary signature.

- **RootCount.** It defines `complexRoots u` and, symmetrically as filters of it, `insideCount` (|z| < 1), `outsideCount` (|z| > 1) and `countInAnnulus` (ρ₁ < |z| < ρ₂). `countInDisc` of Basic/MahlerRadius is the only count by disc: `insideCount u = countInDisc (u.map (algebraMap ℝ ℂ)) 1` holds by `rfl` (`insideCount_eq_countInDisc`), and every radius-ρ count is written with `countInDisc`. It also defines `NoRootOnCircle` and `NoRootOnCircleOfRadius`. Reversal inverts the roots with multiplicity (`complexRoots_reverse`), so it swaps the inside and outside counts (`insideCount_reverse`, `outsideCount_reverse`).
- **ContractiveStep.** A step with |γ| < 1 removes exactly one inside root (`insideCount_schurCohnStep_add_one_of_sq_lt_one`). This is Rouché's statement, proved by Jensen's formula along the homotopy u − tγu*: the count is a continuous integer. Paper paragraph: `explain/Schur.ContractiveStep.md`.
- **Inertia.** With no circle root and no γ_j² = 1, #inside = #{j < n : ∏_{i≤j}(1 − γ_i²) > 0} and #outside = #{j < n : that product < 0} (`inertia`). A |γ| > 1 step is a |γ| < 1 step on u* up to the constant −γ (`schurCohnStep_eq_C_mul_step_reverse`), and reversal swaps the counts; so the sign of the partial product records the parity of swaps. Corollary: the index bound `le_insideCount_of_sq_lt_one`. The sign and counting helpers and the degree induction `inertia_of_natDegree_eq` are private; `inertia` is the public statement.
- **SchurCohnConverse: the inertia corollary.** If all |γ_j| < 1, then no root lies on the circle, all partial products are positive, so the inertia count is n and every root is inside (`rootsInDisc_of_abs_schurCohnParam_lt`, statement unchanged). `rootsInDisc_iff_chainInside_eq` gives the converse in chain form.
- **SchurCohnElementary: the second, purely algebraic route, kept on purpose.** `rootsInDisc_of_abs_schurCohnParam_lt_by_induction` proves the same converse by a direct induction on the degree. If z is a root with |z| ≥ 1, then the identity (1 − γ²)u = z·step(u) + γ·step(u)* and |step(u)*| ≤ |step(u)| outside the disc force step(u)(z) = 0. The two routes show different things:
  - the **inertia route** shows *why* the converse holds: it is the all-positive corner of a count valid for every root signature;
  - the **elementary route** shows that the (n, 0) case needs no analysis at all: only one algebraic identity and the one-root inequality |z − a| ≥ |1 − āz| for |z| ≥ 1.

  The same file holds `noRootOnCircle_of_abs_schurCohnParam_lt`, a circle root cannot survive a chain with all |γ_j| < 1. **It is independent of inertia, not a corollary.** It is a direct induction sharing its base case (`aeval_ne_zero_of_natDegree_eq_zero`) with the elementary converse, and inertia's corollary uses it as an input. The algebraic step identities (`schurCohnSeq_schurCohnStep`, `mul_one_sub_sq_schurCohnParam`, `schurCohnStep_ne_zero`) live in `SchurCohnRecursion`.
- **CountedConfinement.** The roots of u in |z| < ρ are counted by the chain of the dilate u(ρz) (`countInDisc_eq_chainInside`). The real `dilate` and the complex `onRadius` are the same operation: `map_dilate` says (dilate ρ u) complexified = onRadius (u complexified) ρ. Two radii give an annulus count (`countInAnnulus_add_chainInside`), three radii give two annuli (`roots_in_two_annuli`). Also: "all roots in the annulus" ⟺ "the annulus holds deg u roots" (`rootsInAnnulus_iff_countInAnnulus`, `confined_iff_counted`).
- **Cross-check (CrossCheck/Inertia).**
  - The strict theorem proves the Explore statement `Explore.InertiaStatement`.
  - The converse holds in the working T3 vocabulary (`rootsIn_T3_of_chain_params`).
  - The naive count "#outside = #{γ_j² > 1}" is refuted in Lean (`naive_outside_count_refuted`).

## Blaschke: the bridge, and "degree n means n layers"
`blaschke u = u/u*`. The series step and the polynomial step agree (`schurStep_blaschke`), so the Schur parameters of the series are the Schur–Cohn parameters of the polynomial (`schurParam_blaschke`). Hence |γ_j| < 1 for j < deg u (`abs_schurParam_blaschke_lt`) and γ_deg = 1 (`schurParam_blaschke_natDegree`). Rebuilding the series from its parameters shows that it is Schur (`blaschke_isSchur`). Signs are handled through `schurParam_neg` and `IsSchur.neg`.

## LogDerivCoeff (Euler operator in Basic/EulerDeriv)
`eulerDeriv` is z·d/dz, and `logDerivCoeff g n = [zⁿ] z g′/g` (n times the n-th coefficient of log g; that factor n is what quantisation |S_m| ≥ m is about). Log-coefficients add under products and ignore constant factors. Newton's recursion is `coeff_succ_eq_sum_logDerivCoeff`. The hub lemma: perturbing g by z^m·w leaves ℓ₁ … ℓ_{m−1} unchanged (`logDerivCoeff_add_X_pow_mul_of_lt`) and moves ℓ_m by m·w(0)/g(0) (`logDerivCoeff_add_X_pow_mul_self`). The same lemma gives quantisation (R2), the affine law and Lemma S0. Uniqueness: a series is determined by its constant term and its log-derivative coefficients (`eq_of_logDerivCoeff_eq`).

## Affine: the m-th coefficient ranges over a disc (Schur's parametrisation)
`schurOfParams γ m t` is the Schur function with parameters γ₀ … γ_{m−1} and tail t. The single identity behind this section is `inverseSchurStep_sub`: two inverse steps with the same γ differ by z(1 − γ²)(f − f′)/(D D′) with D(0) = D′(0) = 1. `centreSeries γ m` is the same with tail 0, `schurRadius γ m = ∏_{j<m}(1 − γ_j²)`, and `logDerivCentre γ m` is the m-th log-coefficient of the centre series. When no γ_j with j < m is unimodular:
- c_m = [z^m] centreSeries + schurRadius·γ_m (`coeff_eq_centre_add_schurRadius_mul`), and the lower coefficients are those of the centre series. This is the classical fact that c_m lies in a disc with this centre and radius.
- ℓ_m = logDerivCentre + m·schurRadius/γ₀·γ_m (`logDerivCoeff_eq_logDerivCentre_add_schurRadius_mul`; for a stack with any tail, `logDerivCoeff_schurOfParams`).
- With γ₀ = e^{−x}: schurRadius/γ₀ = 2 sinh x·∏_{1≤j<m}(1 − γ_j²) (`schurRadius_div_exp_neg`), so ℓ_m = logDerivCentre + 2m sinh x ∏(1 − γ_j²)γ_m (`logDerivCoeff_eq_logDerivCentre_add_sinh_mul`). This is the form used for Lemma S0.

## LayeredTrace (Reduction/ParamTrace.lean, R5b): the Schur function with prescribed layers
Prescribe the Schur parameters of a function: e^{−x} on the outermost layer, then γ1, …, γn, and keep γn as a constant tail. `paramTrace x γ n` is the n-th log-coefficient of this function, that is, the n-th power sum of its zeros when it is a Blaschke product. It is the trace that the box claims of the certificate rows talk about.
- Locality (`paramTrace_congr`): the trace depends only on x and γ1..γn, never on deeper layers. This is Locality (above) seen from the coefficient side.
- The affine law (`paramTrace_eq`): it equals a centre, which depends only on x and γ1..γ(n−1), plus 2n·sinh x·∏_{1≤j<n}(1 − γj²)·γn. This is Affine, with the outer layer e^{−x} turned into the factor 2·sinh x (because (1 − e^{−2x})/e^{−x} = 2 sinh x).
- Any Schur function is the layered function of its own parameters, up to order n (`paramTrace_schurParam`). So a statement over all boxes of layers is a statement about every Schur function, and in particular about the inside Blaschke product of P (Rows/CertRow/Box, `insideTrace_eq_paramTrace`).
- `paramRadiusCap x γ m = 4 sinh x·∏_{1≤j≤m−2}(1 − γj²)`. By Lemma S0, m·paramRadiusCap bounds |S_m| (`radiusBound_le_paramRadiusCap`: the last factor (1 − γ²_{m−1}) ≤ 1 is dropped). So paramRadiusCap < 1 forces |S_m| < m, below the quantum.
- The centres of `schur_poly.py` (T3's `In1..In5`) are these traces: Appendix/CentreTable and Appendix/ParamBox.

## LayerFraction (Schur/ParamFraction.lean, R5c): the Schur algorithm run backwards on polynomials
`paramFraction γ s n` starts from the constant tail s (as the fraction s/1) and adds the paramList γ_{n−1}, …, γ0 one at a time: a layer γ maps the pair (p, q) to (γ·q + z·p, q + γ·z·p). On the quotient f = p/q this is the inverse Schur step f ↦ (γ + z f)/(1 + γ z f), and on the pair it is the layer matrix of Transfer.lean. So p/q is the Schur function with Schur parameters γ0, …, γ_{n−1} and constant tail s; for s = ±1 it is a finite Blaschke product. `paramNumerator` is p. Two facts are proved: deg p ≤ n, and p depends only on γ0..γ_{n−1}. The annulus test of the k = 4, d = 44..48 rows asks where the roots of p lie (Assembly.md, "The confinement test").

## Toeplitz: Carathéodory–Toeplitz, easy direction
For points w_r with |w_r| ≤ 1, set c_k = Re Σ w_r^k (`powerSumRe`). The Toeplitz form is positive semidefinite (`toeplitz_psd`), by an explicit sum of squares (private section). Cauchy–Schwarz for a PSD form, applied to (U, 0) and (0, reversed U), bounds the Hankel form by the Toeplitz form (`abs_hankelForm_le_toeplitzForm`). The search applies this with w_r = ρ z_r. Why this belongs in the Schur chapter: under the Cayley transform, a positive Toeplitz sequence is the same thing as a Schur function. That link theorem (curiosity N11) is not proved yet.

## Transfer (Schur/Transfer.lean): a second proof of the affine law, by determinants
The strict proof (Affine) is an induction on layers, built on `inverseSchurStep_sub`. Schur/Transfer gives an independent second view: the transfer-matrix proof below. Each proof explains something the other hides.
- The layer [[z, γ], [γz, 1]] (`paramQuad`) acts by Möbius action as one inverse Schur step (`act_paramQuad`).
- Its determinant is (1 − γ²)z (`det_paramQuad`), and determinants multiply (`Quad.det_mul`). So m layers have determinant z^m·schurRadius (`det_transfer`).
- The m-layer matrix acts as `schurOfParams` (`transfer_act`).
- For any Möbius action, act t − act 0 = det·t/(d(ct + d)) (`Quad.act_sub_act_zero`). Here c(0) = 0 and d(0) = 1 (`constantCoeff_transfer_c_d`). Call the quotient `detQuotient γ m t` = schurRadius·t/(d(ct + d)); its constant term is schurRadius·t(0) (`constantCoeff_detQuotient`). Then `schurOfParams_sub_centreSeries_eq_det` says stack − centre = z^m·detQuotient.
- Reading off coefficients gives the affine law again: `coeff_eq_coeff_centreSeries_of_lt_by_det` and `coeff_eq_centre_add_schurRadius_mul_by_det`. These use only the determinant and the unfolding `schurOfParams_schurParam`, never Affine's induction (`schurOfParams_sub`).

What the second view explains: why the slope is a product, namely the multiplicativity of the determinant. The strict proof only shows that the product appears.

## Moved out of the chapter
`IsSchurC`, the complex Blaschke factors, and `rePart` live in Schur/Complex/BlaschkeFactor and Schur/Complex/RealPart (moved there from Rows/Smyth by R4b, 13 Dec: the Smyth row uses the real triple instead). Only CrossCheck/R1 imports them.

## Basic/Reverse and Basic/ComplexEval
Reverse holds the generic reversal facts: the reverse of ∏(X − a), reversal commuting with injective maps, P** = P and deg P* = deg P when P(0) ≠ 0, and irreducibility of the reverse over any domain when the leading coefficient is a unit. ComplexEval holds evaluation into ℂ: one statement u*(z) = zⁿu(1/z) for every coefficient ring (`aeval_reverse_eq_pow_mul_aeval_inv`); u(z̄) = conj u(z) for real coefficients (`aeval_conj`). Its last argument `hreal` says that the coefficient ring maps into ℝ ⊂ ℂ, i.e. conjugation fixes every coefficient. It is an auto-parameter discharged by `simp` for ℤ and ℝ, so callers over ℤ or ℝ never write it; and from these two, P*(z) = z^d·conj P(z) on |z| = 1 (`aeval_reverse_of_norm_eq_one`). It also holds evaluation through the complex roots.
