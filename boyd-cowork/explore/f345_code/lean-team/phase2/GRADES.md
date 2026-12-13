# GRADES

## G1: Schur chapter

Grader G1, cold read, 13 Dec 2026. Files read: `lean/GodelMonodromy/BoydClean/Schur.lean`,
`BoydClean/Schur/*.lean` (9 files), `BoydClean/Basic/Reverse.lean`. I read no md file before
finishing Parts A and B. I also grepped the rest of `lean/` (Lean files only) to see which names are
used elsewhere, and grepped Mathlib's `Algebra/Polynomial/Reverse.lean` for names that already exist.
Notation: g_n = `coeff n g`, z = `X`, u* = `u.reverse`. **[GUESS]** marks a point I had to guess.
**[?]** marks a point I could not settle.

### Part A: cold reading and scores, file by file

The chapter's import order (from the `import` lines): Contraction → Algorithm → {Locality, Affine
(+LogCoeff)}; SchurCohn → Blaschke (+Algorithm); Contraction → ComplexFactors. LogCoeff and
Toeplitz are standalone. `Schur.lean` is only an umbrella import. It imports Toeplitz, which
imports nothing from Schur, and it does not import `Basic/Reverse.lean`, which no Schur file
imports either.

---

#### A1. Contraction.lean

**Definitions.**
- `IsSchur g` for g ∈ ℝ[[z]]: for every N and every p, Σ_{j<N} ([z^j] g·p)² ≤ Σ_{j<N} p_j². So
  multiplication by g is a contraction on every truncated ℓ² prefix (a causal contraction).
  **[GUESS]** The intended meaning is "g is in the Schur class, |g| ≤ 1 on the disc". The code never
  says so, but the name and the theorems make it clear.

**Theorems.**
- `IsSchur.mul`: products of Schur series are Schur. Proof: compose the two inequalities.
- `isSchur_C`: the constant κ is Schur if |κ| ≤ 1. Proof: termwise, κ²p_j² ≤ p_j².
- `isSchur_zero`, `IsSchur.neg`: 0 is Schur, and −g is Schur if g is. Proof: trivial.
- `IsSchur.X_mul`: z·g is Schur. Proof: multiplying by z shifts the coefficients, so the N-sum
  for z·g is the (N−1)-sum for g, which is at most the N-sum for p.
- `IsSchur.restrict`: if p vanishes on range N \ S, the inequality holds when summed over S alone.
  Proof: sandwich it between the range-N sums. (This is a helper.)
- `IsSchur.two_point`: for n ≥ 1 and all x₀, x₁: (g₀x₀)² + (g_n x₀ + g₀x₁)² ≤ x₀² + x₁². Proof: test
  with p = x₀ + x₁zⁿ, restrict to S = {0, n}, and compute coefficients. In other words, the 2×2 matrix
  [[g₀,0],[g_n,g₀]] is a contraction.
- `IsSchur.coeff_le`: g₀² ≤ 1 and |g_n| ≤ 1 − g₀² for n ≥ 1. This is the classical first-order Schur
  bound. Proof: plug the test vectors (1,0), (1−c², c·b) and (1, c·b) into `two_point`, then nlinarith,
  splitting on whether c² < 1 or c² = 1.
- `IsSchur.abs_coeff_zero_le`: |g₀| ≤ 1. A corollary.

**Scores.**
- Readability **4**: the statements are short and readable. The proofs are nlinarith-heavy, but
  short.
- Decomplection **4**: one idea, contraction and its first consequences. `restrict` and `two_point`
  are proof plumbing sitting in the public API.
- Naming **4**: `IsSchur`, `coeff_le` and `two_point` work. `coeff_le` bundles two facts under a vague
  name, and the first of them duplicates `abs_coeff_zero_le`.
- Paper-readiness **4**: Definition, closure lemmas, then "Lemma (Schur bound)" reads straight off.

**Fixes.**
1. Split `IsSchur.coeff_le` into `IsSchur.sq_coeff_zero_le_one` and
   `IsSchur.abs_coeff_le_one_sub_sq (hn : 1 ≤ n)`. Callers use `.1` and `.2` separately (Algorithm,
   Locality).
2. Make `IsSchur.restrict` and `IsSchur.two_point` `private`, or move them into a `section` named for
   the proof. Alternatively, restate `two_point` as the matrix statement it is.
3. The file never uses the import `Mathlib.Tactic.LinearCombination`, so drop it. Trim the other
   tactic imports the same way.

---

#### A2. Algorithm.lean

**Definitions.**
- `mobius γ g = (g − γ)(1 − γg)⁻¹`, the disc automorphism applied to g. Note: Mathlib's `⁻¹` on
  power series sends a series with zero constant term to 0. So when γg₀ = 1, `mobius` is junk (= 0).
  Only the proofs reveal this; no statement or name does.
- `shift g = Σ g_{j+1} z^j`, i.e. (g − g₀)/z.
- `schurStep g = shift (mobius g₀ g) = (g − g₀)/(z(1 − g₀g))`, the Schur step.
- `layer γ f = (γ + zf)(1 + γzf)⁻¹`, the inverse Schur step. **[GUESS]** "layer" is a physical
  metaphor (a reflecting layer in a medium); the code gives no hint of it.
- `schurSeq g j`: the j-th iterate of `schurStep`. `schurParam g j`: its constant term, i.e. the
  Schur parameters (reflection coefficients) γ_j.

**Theorems.**
- `layer_identity` (a, b, γ real): (a − γb)² − (b − γa)² = (1 − γ²)(a² − b²). Proof: `ring`. It has
  nothing to do with `layer`; `mobius_image` uses it.
- `IsSchur.mobius_image`: g Schur, γ² ≤ 1, γg₀ ≠ 1 ⇒ `mobius γ g` is Schur. Proof: write p = D·w with
  D = 1 − γg. Then mobius·p = gw − γw and p = w − γ(gw). Coefficientwise, `layer_identity` gives
  p_j² − (mob·p)_j² = (1 − γ²)(w_j² − (gw)_j²). Sum over j and use the Schur property of g on w.
- `X_mul_shift` (g₀ = 0 ⇒ z·shift g = g), `shift_X_mul`: bookkeeping.
- `IsSchur.shift`: g Schur and g₀ = 0 ⇒ g/z is Schur. Proof: truncate p to degree < N to get q, then
  apply the (N+1)-inequality to q and drop the j = 0 term.
- `coeff_zero_mobius_self`, `constantCoeff_layer_den`, `coeff_zero_layer` (`layer γ f` has constant
  term γ): bookkeeping.
- `schurStep_rel`: if g₀² < 1, then g(1 + g₀ z S) = g₀ + z S with S = schurStep g.
- `schurStep_eq_of_rel`: if g₀² ≠ 1 and f satisfies that relation, then schurStep g = f (uniqueness).
- `layer_schurStep`: g₀² < 1 ⇒ layer g₀ (schurStep g) = g. `schurStep_layer`: γ² ≠ 1 ⇒
  schurStep (layer γ f) = f. Together: layer and step are mutually inverse.
- `layer_mul_den`, `coeff_succ_layer`: the coefficient recursion
  [z^{n+1}]L + γ Σ_{i≤n} L_i f_{n−i} = f_n for L = layer γ f. **[?]** It is not used anywhere in the
  chapter, so I cannot tell why it is here.
- `IsSchur.rigid`: g Schur and g₀² = 1 ⇒ g = g₀ (constant). Proof: `coeff_le` gives |g_n| ≤ 0.
- `IsSchur.schurStep`: a Schur step keeps a Schur series Schur. Proof: if g₀² < 1, use mobius_image
  then shift. If g₀² = 1, g is constant by rigidity, so mobius = 0, the step is 0, and 0 is Schur.
- `IsSchur.layer`: f Schur and γ² ≤ 1 ⇒ layer γ f is Schur. Proof: layer γ f = mobius(−γ)(z f).
- `schurParam_zero`, `schurSeq_schurStep`, `schurParam_schurStep` (index shift), `IsSchur.schurSeq`,
  `IsSchur.abs_param_le` (every Schur parameter of a Schur series is in [−1,1]).
- `mobius_neg`, `shift_neg`, `schurStep_neg`, `schurSeq_neg`, `schurParam_neg`: changing the sign of
  g changes the sign of every parameter.

**Scores.**
- Readability **3**: the individual statements are clear. But definitions are interleaved with
  lemmas (`shift` at line 44, `schurStep` and `layer` at 82–84, `schurSeq` at 178). The order of the
  file is the order of the proofs, not of the mathematics.
- Decomplection **3**: four ideas in one file: Möbius contraction, the shift operator, step/layer
  inversion, and the sign symmetry. The junk |γ| = 1 case is handled silently.
- Naming **3**: `mobius`, `shift`, `schurStep`, `schurSeq` and `schurParam` are good. `layer` and
  `layer_identity` are opaque; `layer_identity` belongs to `mobius`. `schurStep_rel` is a vague name.
- Paper-readiness **3**: the core statements (step/layer inverse, step preserves Schur, |γ_j| ≤ 1)
  are there, but they are buried among roughly ten bookkeeping lemmas.

**Fixes.**
1. Reorder: all `def`s first (`mobius`, `shift`, `schurStep`, `schurSeq`, `schurParam`, `layer`),
   then the inversion block, then the Schur-preservation block, then the sign block.
2. Split it into `Shift.lean` (shift, `X_mul_shift`, `shift_X_mul`, `IsSchur.shift`), `Mobius.lean`
   (mobius, the identity, `mobius_image`), and `Algorithm.lean` (step/layer/seq/param).
3. Rename `layer_identity` → `mobius_sq_identity` (or `lossless_identity`). Rename `layer` →
   `schurLayer` or `inverseSchurStep`. Rename `schurStep_rel` → `schurStep_mul_den` (it parallels
   `layer_mul_den`).
4. Make the junk case of `mobius` explicit in a lemma `mobius_eq_zero_of_mul_coeff_zero_eq_one`
   (it is currently re-derived inline in `IsSchur.schurStep` and `schurStep_dvd`). A strict
   `γ ^ 2 < 1` hypothesis on `mobius_image` would not work: `IsSchur.layer` needs the case
   γ² = 1 with g₀ = 0.
5. Move `coeff_succ_layer` and `layer_mul_den` to the file that uses them, or delete them if they are
   dead.
6. `schurStep_eq_of_rel` and `schurStep_rel` repeat the same 4-line `hD0` proof three times in this
   file. Factor it into `constantCoeff_one_sub_C_mul_ne_zero`.
7. Inside `namespace BoydClean` the proofs write `BoydClean.mobius`, `BoydClean.shift` and
   `BoydClean.layer` because the `IsSchur.*` lemma names shadow the definitions. Renaming
   `IsSchur.shift` → `IsSchur.shift_of_coeff_zero` and `IsSchur.layer` → `IsSchur.layer_of_sq_le`
   removes the shadowing and the qualified names.

---

#### A3. Locality.lean

**Theorems.**
- `schurStep_dvd`: N ≥ 1 and z^N | g − g′ ⇒ z^{N−1} | schurStep g − schurStep g′. Proof: g₀ = g′₀ =: γ.
  If γ² = 1, both Möbius images are 0 by the junk inverse, so the difference is 0. Otherwise
  z(S − S′)·(AA′) = (1 − γ²)(g − g′) with AA′ a unit, so z^N | z(S − S′).
- `schurParam_eq_of_dvd`: z^N | g − g′ ⇒ γ_j(g) = γ_j(g′) for j < N. So the j-th parameter depends
  only on g₀..g_j. Proof: induction with `schurStep_dvd`.
- `IsSchur.eq_of_params_eq`: g, g′ Schur, γ_n(g)² = 1, and γ_j(g) = γ_j(g′) for j ≤ n ⇒ g = g′.
  Proof: induction on n. At n = 0, both are rigid constants. At n+1, either γ₀² = 1 (rigid) or
  g = layer γ₀ (step g), and the steps agree by induction. **[?]** I could not tell whether "uniqueness
  of a series with a terminating parameter sequence" counts as "locality"; it looks like a second idea.

**Scores.**
- Readability **4**: three statements, each clear.
- Decomplection **3**: locality (the first two theorems) and the finite-determination / uniqueness
  theorem (the third) are different ideas. The proof of `schurStep_dvd` relies on the Mathlib junk
  value `0⁻¹ = 0`.
- Naming **4**: `schurParam_eq_of_dvd` is accurate. `eq_of_params_eq` hides its key hypothesis
  (γ_n² = 1).
- Paper-readiness **4**: "Lemma (locality)" and "Lemma (uniqueness at a unimodular parameter)" are
  publishable.

**Fixes.**
1. Rename `IsSchur.eq_of_params_eq` → `IsSchur.eq_of_schurParam_eq_upto_unimodular` (or similar), or
   move it to a `Rigidity.lean` next to `IsSchur.rigid`.
2. State `schurParam_eq_of_dvd` with `(hd : trunc N g = trunc N g')` or `∀ n < N, coeff n g =
   coeff n g'`. "Agree up to order N" reads better than divisibility. Keep the dvd form private.
3. Rename the file to `Locality.lean` for the first two theorems, and move the third to a
   uniqueness/rigidity file.

---

#### A4. LogCoeff.lean

**Definitions.**
- `zDeriv φ = Σ n φ_n zⁿ`, the Euler operator z·d/dz (stated for any commutative ring R).
- `logCoeff g n = [zⁿ] (zDeriv g · g⁻¹) = [zⁿ] z g′/g` = n·[zⁿ] log g when g₀ ≠ 0. **[GUESS]** the
  name means "n-th coefficient of z(log g)′".

**Theorems.**
- `coeff_zDeriv`, `constantCoeff_zDeriv`, `zDeriv_add`, `zDeriv_mul` (Leibniz), `zDeriv_C`,
  `zDeriv_X_pow`: properties of the Euler operator.
- `logCoeff_zero`: ℓ₀ = 0.
- `logCoeff_mul`: ℓ(gh) = ℓ(g) + ℓ(h) when both constant terms are nonzero.
- `logCoeff_C`, `logCoeff_C_mul`, `logCoeff_neg`: nonzero constant factors are invisible.
- `logCoeff_recursion`: (n+1) g_{n+1} = Σ_{i≤n} ℓ_{i+1} g_{n−i} (Newton's identity). Proof: take the
  coefficient of zDeriv g = (zDeriv g · g⁻¹)·g.
- `logCoeff_perturb`: m ≥ 1 and g₀ ≠ 0 ⇒ for g′ = g + z^m w, ℓ_n(g′) = ℓ_n(g) for n < m, and
  ℓ_m(g′) = ℓ_m(g) + m w₀/g₀. Proof: zDg′/g′ − zDg/g = z^m F with an explicit F whose constant term
  is m w₀/g₀ (via `linear_combination`).

**Scores.**
- Readability **4**: clean. The `linear_combination` certificates in `logCoeff_perturb` are opaque,
  but they are confined to one proof.
- Decomplection **4**: Euler operator plus log-coefficients. The Euler operator could stand alone,
  but it is small.
- Naming **3**: `zDeriv` reads as d/dz, not z·d/dz. `logCoeff` is acceptable. `logCoeff_perturb` says
  "perturb" but the statement is specifically about a perturbation of high order.
- Paper-readiness **5**: definition, additivity, Newton recursion, and the perturbation lemma make a
  ready-made subsection.

**Fixes.**
1. Rename `zDeriv` → `eulerDeriv` (or `zDz`). Better: express it via Mathlib's `PowerSeries.derivative`
   as `X * d⁄dX φ`, and keep `coeff_zDeriv` as the working lemma.
2. Rename `logCoeff_perturb` → `logCoeff_add_X_pow_mul`. Split its conjunction into
   `logCoeff_add_X_pow_mul_of_lt` and `logCoeff_add_X_pow_mul_self`.
3. `logCoeff_recursion` → `coeff_succ_eq_sum_logCoeff` (it says what it computes).

---

#### A5. Affine.lean

**Definitions.**
- `stackLayers γ m t = layer γ₀ (layer γ₁ (… layer γ_{m−1} t))`: the Schur series whose first m
  parameters are γ₀..γ_{m−1}, with tail t.
- `centreSeries γ m = stackLayers γ m 0`.
- `transmission γ m = ∏_{j<m} (1 − γ_j²)`. **[GUESS]** "transmission" is a wave/scattering metaphor
  (the transmission coefficient of m layers).
- `centre m γ = logCoeff (centreSeries γ m) m`, a real number. Note the argument order (m, γ) is the
  reverse of `centreSeries γ m`.

**Theorems.**
- `layer_sub_layer`: layer γ f − layer γ f′ = z(1 − γ²)(f − f′)/(D_f D_f′), D_f = 1 + γzf.
- `stackLayers_sub`: if t − t′ = zⁿ v, then the stacks differ by z^{n+m} w with
  w₀ = transmission γ m · v₀. Proof: induction on m using `layer_sub_layer`; D₀ = 1.
- `stackLayers_congr`: the stack depends only on γ₀..γ_{m−1}.
- `coeff_zero_stackLayers`: the constant term is γ₀ (m ≥ 1).
- `stackLayers_schurSeq`: if γ_j(g)² < 1 for j < m, then stacking g's own first m parameters on top
  of its m-th Schur iterate recovers g.
- `stackLayers_sub_centreSeries`: stackLayers γ m t = centreSeries + z^m w with w₀ = transmission·t₀.
- `coeff_affine`: under the same hypothesis, g_n = [zⁿ] centreSeries for n < m, and
  g_m = [z^m] centreSeries + transmission · γ_m. So g_m is affine in γ_m, and its slope is the
  transmission.
- `transmission_eq`: transmission = (1 − γ₀²) ∏_{1≤j<m}(1 − γ_j²).
- `logCoeff_stackLayers`: m ≥ 1, γ₀ ≠ 0 ⇒ ℓ_m(stack) = centre + m(1/γ₀ − γ₀)∏_{1≤j<m}(1 − γ_j²)·t₀.
- `logCoeff_affine`: the same for g itself, with t₀ = γ_m(g). So ℓ_m is affine in γ_m.
- `logCoeff_eq_of_lt`: ℓ_n(g) = ℓ_n(centreSeries) for n < m.
- `centre_congr`: the centre depends only on γ₀..γ_{m−1}.

**Scores.**
- Readability **4**: the statements are mathematically meaningful. The formula
  m(1/γ₀ − γ₀)∏_{1≤j<m} is an odd way to write m·transmission/γ₀, and the code gives no reason for it.
- Decomplection **4**: one idea (the affine law for coefficients and log-coefficients). The m ≥ 1 /
  `obtain ⟨k, rfl⟩` plumbing is repeated.
- Naming **3**: `stackLayers`, `transmission` and `coeff_affine` are good. `centre` vs `centreSeries`
  have inconsistent argument orders. `coeff_affine` and `logCoeff_affine` do not say "in the m-th
  Schur parameter". `transmission_eq` is uninformative.
- Paper-readiness **4**: "Theorem (affine law)" is two clean statements. The factorization choice
  in the log version needs explaining.

**Fixes.**
1. Make the argument order consistent: `centre γ m` (to match `centreSeries γ m` and `transmission γ m`).
2. Restate `logCoeff_affine` / `logCoeff_stackLayers` as
   `logCoeff g m = centre γ m + m * transmission γ m / γ 0 * γ m`. If the (1/γ₀ − γ₀) form is needed
   downstream, add it as a separate corollary named for its use (e.g. `logCoeff_affine_sinh_form`).
3. Rename `transmission_eq` → `transmission_eq_mul_prod_Ico` and `coeff_affine` →
   `coeff_eq_centre_add_transmission_mul_schurParam`, or keep the short names and split the
   conjunction into `coeff_lt_eq_centreSeries` and `coeff_self_affine`.
4. `logCoeff_eq_of_lt` → `logCoeff_lt_eq_centreSeries`. Its hypothesis `h0` duplicates the
   `coeff_zero_stackLayers` reasoning already done in `logCoeff_stackLayers`. Factor out
   `constantCoeff_centreSeries`, which is proved twice in this file.
5. Put `layer_sub_layer` in Algorithm.lean (it is a fact about `layer` alone).

---

#### A6. SchurCohn.lean

**Definitions.**
- `RootsInDisc u` for u ∈ ℝ[X]: every complex root has |z| < 1.
- `polyParam u = u(0)/lead(u)`.
- `polyStep u = (u − γu*)/z` with γ = polyParam u. This is the Schur–Cohn (Levinson) reduction.
- `polyChain u j`: the j-th iterate of `polyStep`.

**Theorems.**
- `norm_one_sub_conj_mul_le`: |z| ≥ 1, |a| ≤ 1 ⇒ |1 − z̄a| ≤ |z − a|. Proof: expand in re/im, then
  nlinarith.
- `aeval_eq_lead_mul_prod`: u(z) = lead·∏(z − a) over complex roots.
- `aeval_conj`: u(z̄) = conj u(z) (u real). `aeval_reverse`: u*(z) = z^{deg} u(1/z), z ≠ 0.
- `RootsInDisc.ne_zero`, `RootsInDisc.norm_lt`, `card_roots_map_complex`: bookkeeping.
- `norm_reverse_le`: RootsInDisc u, |z| ≥ 1 ⇒ |u*(z)| ≤ |u(z)|. Proof: factor both sides over the
  roots and compare root by root with the first lemma.
- `multiset_prod_lt_one`: a nonempty product of numbers in [0,1) is < 1 (generic).
- `abs_coeff_zero_lt`: deg ≥ 1 ⇒ |u(0)| < |lead u| (Vieta: |u(0)| = |lead|·∏|a|).
- `abs_polyParam_lt`: |γ| < 1.
- `X_mul_polyStep`: z·polyStep u = u − γu*.
- `natDegree_polyStep`: the degree drops by exactly 1 (the top coefficient is lead·(1 − γ²) ≠ 0).
- `rootsInDisc_polyStep`: the step preserves RootsInDisc. Proof: a root z with |z| ≥ 1 gives
  u(z) = γu*(z), so |u(z)| ≤ |γ||u(z)|, so u(z) = 0, which contradicts |z| ≥ 1.
- `reverse_polyStep`: (polyStep u)* = u* − γu.
- `polyChain_spec`: for j ≤ deg u, the j-th iterate has roots in the disc and degree deg u − j.
- `abs_polyParam_chain_lt`: |γ_j| < 1 for j < deg. `polyParam_chain_top`: γ_deg = 1 (the last
  iterate is a nonzero constant).

**Scores.**
- Readability **4**: the statements are clear. `norm_reverse_le` is a long proof but well structured.
- Decomplection **3**: the Schur–Cohn algorithm is mixed with generic complex-polynomial facts
  (`aeval_conj`, `aeval_reverse`, `aeval_eq_lead_mul_prod`, `card_roots_map_complex`) and a generic
  order lemma (`multiset_prod_lt_one`). Those belong in Basic. `aeval_reverse` overlaps
  `Basic/Reverse.aeval_reverse_of_norm_eq_one`.
- Naming **3**: `polyParam` / `polyStep` / `polyChain` mirror `schurParam` / `schurStep` / `schurSeq`,
  but `polyChain` ≠ `polySeq`. "poly" does not say "Schur–Cohn". `polyChain_spec` is a vague name.
- Paper-readiness **4**: "Lemma (|u*| ≤ |u| outside), Lemma (step preserves roots in disc, degree −1),
  Corollary (|γ_j|<1, γ_n = 1)" is a clean section.

**Fixes.**
1. Rename `polyChain` → `polySeq` (or `schurCohnSeq`), `polyParam` → `schurCohnParam`, `polyStep` →
   `schurCohnStep`. Split `polyChain_spec` into `rootsInDisc_polySeq` and `natDegree_polySeq`.
2. Move `aeval_conj`, `aeval_reverse`, `aeval_eq_lead_mul_prod`, `card_roots_map_complex` and
   `norm_one_sub_conj_mul_le` to `Basic/Reverse.lean` (or a `Basic/ComplexRoots.lean`). Merge
   `aeval_reverse` with `aeval_reverse_of_norm_eq_one` (one general statement over any `ℝ`/`ℤ`
   coefficient ring).
3. Replace `multiset_prod_lt_one` with a Mathlib lemma (`Multiset.prod_lt_one`-style lemmas exist for
   `Finset`; check `Multiset.prod_lt_one_of_*`), or move it to Basic.
4. State `norm_one_sub_conj_mul_le` as the identity
   |z − a|² − |1 − z̄a|² = (|z|² − 1)(1 − |a|²), which carries the content, and derive the inequality.

---

#### A7. Blaschke.lean

**Definitions.**
- `blaschke u σ = σ·u/u*` as a real power series, i.e. the finite Blaschke product of u's roots
  times the sign σ. **[GUESS]** σ is meant to be ±1, but the definition allows any real number, and
  every theorem then assumes `σ = 1 ∨ σ = -1`.

**Theorems.**
- `constantCoeff_reverse_coe`, `blaschke_mul_reverse` (B·u* = σu), `coeff_zero_blaschke`
  (B₀ = σ·polyParam u), `blaschke_neg`, `blaschke_of_natDegree_eq_zero` (degree 0 ⇒ B = σ).
- `blaschke_layer_relation`: B_u(1 + γzB_{step u}) = γ + zB_{step u}, i.e. the Schur relation between
  B_u and B_{polyStep u}. Proof: clear the denominators u*·(step u)* and use `linear_combination`.
- `schurStep_blaschke`: schurStep (blaschke u 1) = blaschke (polyStep u) 1. The series step and the
  polynomial step commute with u ↦ B_u.
- `schurSeq_blaschke`, `schurParam_blaschke`: for j ≤ deg u, the Schur parameters of B_u are the
  Schur–Cohn parameters of u. `schurParam_blaschke_sign`: the same with σ = ±1.
- `abs_schurParam_blaschke_lt` (j < deg ⇒ |γ_j| < 1) and `abs_schurParam_blaschke_top` (|γ_deg| = 1).
- `blaschke_isSchur_one` (σ = 1, induction on the degree n passed as an explicit argument) and
  `blaschke_isSchur` (σ = ±1): B is Schur, built from a constant and n layers.

**Scores.**
- Readability **4**: the statements read well. `blaschke_layer_relation` is a 4-term
  `linear_combination` black box.
- Decomplection **4**: one idea, the bridge between the series and polynomial algorithms.
  `blaschke_isSchur_one` exposes the induction variable n as an argument.
- Naming **3**: `blaschke` is fine. `_one` (σ = 1) and `_sign` are ad hoc suffixes. `σ = 1 ∨ σ = -1`
  is repeated five times.
- Paper-readiness **4**: "Theorem: the Schur parameters of σu/u* are ±(Schur–Cohn parameters); there
  are exactly n of modulus < 1 followed by one of modulus 1; σu/u* is Schur." That is a section.

**Fixes.**
1. Take σ from `SignType`, `ℤˣ`, or `{σ : ℝ // σ ^ 2 = 1}`. Alternatively, drop σ from the definition
   (`blaschke u = u/u*`) and use `-blaschke u` where needed. This removes the repeated disjunction.
2. Make `blaschke_isSchur_one` `private` (or prove it by `induction h : u.natDegree generalizing u`
   inside `blaschke_isSchur`). Its statement shape, `∀ n u, … → u.natDegree = n → …`, is induction
   plumbing.
3. Merge `schurParam_blaschke` into `schurParam_blaschke_sign` (keep one statement).
4. Move `constantCoeff_reverse_coe` to Basic/Reverse.

---

#### A8. ComplexFactors.lean

**Definitions.**
- `IsSchurC f`: the complex analogue of `IsSchur` (with ‖·‖²).
- `blaschkeFactor β = (z − β)/(1 − β̄z)`. `inverseBlaschkeFactor α = (1 − ᾱz)/(z − α)`.
- `rePart f`: the series of real parts of the coefficients.

**Theorems.**
- `IsSchurC.mul`, `isSchurC_one`, `isSchurC_C`, `isSchurC_multiset_prod`: closure.
- `layer_identity_complex`: |w − β̄v|² − |v − βw|² = (1 − |β|²)(|w|² − |v|²).
- `sum_sq_le_of_telescoping`: if ‖P_j‖² − ‖Y_j‖² = κ(|w_j|² − |[z^j]zw|²) with κ ≥ 0, then
  Σ_{j<N}‖Y_j‖² ≤ Σ_{j<N}‖P_j‖² (the right side telescopes to κ|w_{N−1}|² ≥ 0).
- `isSchurC_blaschkeFactor` (|β| ≤ 1) and `isSchurC_inverseBlaschkeFactor` (|α| ≥ 1): both factors
  are contractions. Proof: p = D·w, then the identity, then telescoping.
- `coeff_rePart`, `coeff_rePart_mul_real`, `IsSchurC.isSchur_rePart`: the real part of a complex
  contraction is a real Schur series (tested on real inputs, Re² ≤ |·|²).
- `rePart_intMul`: rePart(A·f) = A·rePart f for integer A. **[?]** It is unused here, and I cannot
  tell its purpose.

**Scores.**
- Readability **4**: it is clear. In `isSchurC_blaschkeFactor`, `linear_combination (0 : ℂ⟦X⟧) * this`
  is confusing (it amounts to `ring`).
- Decomplection **3**: it mixes complex Schur closure, two specific factors and a real-part transfer.
  `IsSchurC` duplicates `IsSchur` instead of generalizing it to an `RCLike` field.
- Naming **3**: the file name does not mention Schur or contraction. `layer_identity_complex` again
  ties the identity to `layer`, which it has nothing to do with. `blaschkeFactor` (complex, ℂ⟦X⟧) vs
  `blaschke` (real, a whole polynomial) is an inconsistent pair.
- Paper-readiness **3**: the results are standard and quotable. Their role in the chapter is
  invisible.

**Fixes.**
1. Generalize `IsSchur` to `IsSchur (𝕜) [RCLike 𝕜]` with ‖·‖². `IsSchurC` and its closure lemmas then
   come for free, and `isSchur_rePart` becomes a statement between two instances.
2. Rename `layer_identity_complex` → `blaschkeFactor_sq_identity`. Move `sum_sq_le_of_telescoping`
   next to it as a `private` lemma.
3. Replace `linear_combination (0 : ℂ⟦X⟧) * this` with `ring` (and drop the unused `this`).
4. Rename the file to `ComplexContraction.lean` or `BlaschkeFactor.lean`. Move `rePart` and its
   lemmas to `RealPart.lean`, or to wherever `rePart_intMul` is used.

---

#### A9. Toeplitz.lean

**Definitions.**
- `natDist i j = |i − j|` on ℕ.
- `toeplitzForm c x y = Σ_{i,j<M} x_i y_j c_{|i−j|}`, the bilinear form of the symmetric Toeplitz
  matrix (c_{|i−j|}).
- `hornerSum w m U = Σ_{k<m} U_k w^k`.
- `hornerTail w m U = Σ_{k=1}^{m−1} |Σ_l U_{k+l} w^l|²`, the sum of squared tails.
- `shiftedPairing c m V k = Σ_j V_j c_{j+k}`.
- `toeplitzFormRec`: a recursive expression of the Toeplitz quadratic form (first row/column peeled
  off).
- `padRight U = (U, 0)` and `padLeftReversed U = (0, U reversed)`, in Fin (m+1).

**Theorems.**
- `toeplitzFormRec_pow`: for c_n = Re wⁿ, Q(U) = |Σ U_k w^k|² + (1 − |w|²)·hornerTail ≥ 0.
- `toeplitzFormRec_sum`, `shiftedPairing_sum`: linearity in c. `shiftedPairing_eq_sum`,
  `toeplitzFormRec_eq`: the recursion equals the closed form.
- `toeplitz_psd`: c_k = Re Σ_r (ρz_r)^k with |ρz_r| ≤ 1 gives a PSD Toeplitz form
  (Carathéodory–Toeplitz, easy direction). **[GUESS]** z_r are the roots of a polynomial and ρ is a
  radius used to dilate them; the code only requires |ρz_r| ≤ 1, so ρ and z_r could be a single
  w_r.
- `toeplitzForm_symm`, `_add_left`, `_neg_left`, `toeplitzForm_cauchy` (|B(x,y)| ≤ (B(x,x)+B(y,y))/2
  for PSD B).
- `toeplitzForm_padRight`, `toeplitzForm_padLeftReversed`: padding does not change the form.
- `toeplitz_shifted_le`, `toeplitzForm_pad_eq`, and finally `toeplitz_corner`:
  |Σ_{i,j<m} U_i U_j c_{|m−i−j|}| ≤ Σ U_i U_j c_{|i−j|}, i.e. a Hankel-type form is bounded by the
  Toeplitz form.
- `corner_entry`: an identity for one corner entry. **It is unused** (dead code). A copy exists in
  `BoydEngine/Toeplitz.lean`.

**Scores.**
- Readability **2**: lines of 150–200 characters. The recursion machinery (`hornerTail`,
  `shiftedPairing`, `toeplitzFormRec`) obscures a 3-line mathematical argument. The final theorem
  hides c behind a repeated 50-character lambda.
- Decomplection **3**: it is about Toeplitz forms and nothing else (good), but the proof device (the
  recursive form) is public API next to the results. The file has no tie to the Schur series.
- Naming **2**: `natDist` is fine. "horner" names an evaluation scheme, not the objects (B_r and its
  tail sum). `toeplitz_corner` and `toeplitz_shifted_le` do not say "Hankel bounded by Toeplitz".
  `corner_entry` is dead.
- Paper-readiness **3**: two quotable statements (`toeplitz_psd`, `toeplitz_corner`), buried in 20
  helpers.

**Fixes.**
1. Delete `corner_entry` (unused).
2. Introduce `def powerSumSeq (w : ι → ℂ) (s) (k) : ℝ := (∑ r ∈ s, w r ^ k).re` and state
   `toeplitz_psd` / `toeplitz_corner` with `w r` instead of `(ρ : ℂ) * z r`. Callers can instantiate
   `w := fun r => ρ * z r`.
3. Make `hornerSum`, `hornerTail`, `shiftedPairing`, `toeplitzFormRec` and their lemmas `private`,
   or move them to a `Toeplitz/SumOfSquares.lean`.
4. Rename `toeplitz_corner` → `abs_hankelForm_le_toeplitzForm`, and introduce
   `def hankelForm c m U := ∑ i, ∑ j, U i * U j * c (natDist m (i + j))`.
5. Wrap lines to 100 characters (Mathlib style).
6. Consider Mathlib's `Matrix.PosSemidef`, so that `toeplitzForm_cauchy` comes for free.

---

#### A10. Basic/Reverse.lean

**Theorems.**
- `reverse_map_of_injective`: (P.map f)* = (P*).map f for injective f.
- `reverse_X_sub_C`: (X − a)* = 1 − aX. `reverse_prod_X_sub_C`: (∏(X − a))* = ∏(1 − aX).
- `natDegree_reverse_of_coeff_zero_ne`: P(0) ≠ 0 ⇒ deg P* = deg P.
  `reverse_reverse_of_coeff_zero_ne`: P(0) ≠ 0 ⇒ P** = P.
- `irreducible_reverse`: P ∈ ℤ[X] monic irreducible with P(0) ≠ 0 ⇒ P* irreducible. Proof: a
  factorization P* = ab reverses to P = a*b* (no zero divisors). The constant terms of a and b
  multiply to 1, so a reversed unit factor is a unit.
- `aeval_reverse_of_norm_eq_one`: for P ∈ ℤ[X] and |z| = 1, P*(z) = z^{deg P}·conj P(z).

**Scores.**
- Readability **4**: short, clear statements.
- Decomplection **3**: generic reversal facts are mixed with ℤ-specific ones (irreducibility over ℤ,
  `aeval` over ℤ). The file belongs to `Basic/`, but no Schur file imports it, and SchurCohn reproves
  overlapping facts over ℝ.
- Naming **4**: Mathlib-style names. The `_of_coeff_zero_ne` suffix should be `_of_coeff_zero_ne_zero`.
- Paper-readiness **3**: a preliminaries list; fine as an appendix.

**Fixes.**
1. Rename the `*_of_coeff_zero_ne` lemmas → `*_of_coeff_zero_ne_zero`.
2. Generalize `aeval_reverse_of_norm_eq_one` from ℤ to any `[CommSemiring R] [Algebra R ℂ]` with real
   coefficients. Derive it from SchurCohn's `aeval_reverse` + `aeval_conj` after moving those here.
3. Generalize `irreducible_reverse` from ℤ to any domain (the proof only uses `IsUnit` of the constant
   term and `reverse_mul_of_domain`). Drop the monic hypothesis in favour of `IsUnit P.leadingCoeff`.
4. Either import it from the Schur chapter (and move SchurCohn's reversal helpers here) or drop it
   from the chapter's scope.

---

#### Summary table

| File | Read. | Decompl. | Naming | Paper |
|---|---|---|---|---|
| Contraction | 4 | 4 | 4 | 4 |
| Algorithm | 3 | 3 | 3 | 3 |
| Locality | 4 | 3 | 4 | 4 |
| LogCoeff | 4 | 4 | 3 | 5 |
| Affine | 4 | 4 | 3 | 4 |
| SchurCohn | 4 | 3 | 3 | 4 |
| Blaschke | 4 | 4 | 3 | 4 |
| ComplexFactors | 4 | 3 | 3 | 3 |
| Toeplitz | 2 | 3 | 2 | 3 |
| Basic/Reverse | 4 | 3 | 4 | 3 |
| `Schur.lean` (umbrella) | — | — | — | — |

Cross-file fixes for the whole chapter:
- **Defs-first ordering** in every file (especially Algorithm).
- **One vocabulary for the step/param/seq triple:** `schurStep/schurParam/schurSeq` vs
  `polyStep/polyParam/polyChain`. Make the second `schurCohnStep/schurCohnParam/schurCohnSeq`.
- **The junk value of `⁻¹`** (series with zero constant term ↦ 0) carries real weight in `IsSchur.schurStep`
  and `schurStep_dvd` (the |γ| = 1 case returns 0). Expose it as a named lemma
  (`schurStep_of_sq_eq_one : g₀² = 1 → schurStep g = 0` for Schur g) so the statements say it.
- **Unused-within-chapter names** to justify or move: `coeff_succ_layer`, `layer_mul_den`,
  `rePart_intMul`, `corner_entry` (dead everywhere), `isSchurC_multiset_prod`,
  `isSchurC_inverseBlaschkeFactor`, `logCoeff_recursion`.

### Part B: comparison with lean-team/phase2/explain/Schur.md

Each item is a mismatch between my cold reading and the author's intent, or a piece of intent the
code does not convey. Each one is a clarity defect.

1. **"layer" is a physical metaphor (layers of a medium, reflection, transmission).** The md's
   vocabulary ("peels off one layer", "a totally reflecting layer ends the medium", "transmission",
   "transfer matrix") is invisible in the code. Cold, I could only guess that `layer` is the inverse
   Schur step and `transmission` a scattering coefficient. Defect: the definitions do not say which
   physical object they model. Fix: name by mathematics (`inverseSchurStep`), or keep the metaphor
   consistently and include "reflection" in `schurParam` (e.g. `reflCoeff`).
2. **`layer_identity`.** The md calls it the identity behind the Möbius/Schur-step contraction. I read
   it as misnamed (it is used for `mobius`, not `layer`). The md confirms its role is the Möbius
   step, so the name `layer_identity` is a defect. The same goes for `layer_identity_complex`, the md's
   "complex twin".
3. **`coeff_succ_layer`.** The md says it is "the identity used by the old `SchurTrunc.hstep`". It is
   a legacy export for code outside the chapter. Cold, I flagged it as dead or unexplained. Defect: the
   chapter carries an export whose consumer is outside it and unnamed.
4. **Locality.lean scope.** The md titles the file "layers are local, *and a totally reflecting layer
   ends the medium*". So the author does intend two ideas in one file. Cold, I saw the second
   theorem (`eq_of_params_eq`) as unrelated to the file name. Defect: the file name covers only half
   of its content.
5. **Affine: the (1/γ₀ − γ₀)·∏_{1≤j<m} form.** The md explains it: γ₀ = e^{−x}, so 1/γ₀ − γ₀ =
   2 sinh x. Cold, I judged it an unnatural rewriting of m·transmission/γ₀. Defect: the statement is
   shaped for a downstream use that the code does not reveal. Fix 2 of A5 still applies: state the
   natural form, and add the sinh-shaped corollary near its consumer.
6. **Affine: `transmission` as a determinant product.** The md explains `stackLayers_sub` as
   "determinant z(1 − γ²) of the transfer matrix [[z,γ],[γz,1]]; stacking multiplies determinants".
   The code has no transfer matrix, so a cold reader sees only an induction. This is not wrong, but
   the intended conceptual proof is absent.
7. **Toeplitz: purpose and the ρ·z_r parameterization.** The md says "Carathéodory–Toeplitz *for the
   search*", w_r = ρz_r. I guessed that ρ is a dilation radius and z_r are roots, but could not tell
   what "the search" is or why ρ is separated out. Defect: the parameterization serves a caller
   and is not intrinsic to the theorem. The md's B_r and K_r correspond to `hornerSum` / `hornerTail`;
   the code names do not match the md's mathematical names.
8. **Toeplitz: `corner_entry`.** The md does not mention it, and it is unused. This confirms it is dead
   code.
9. **ComplexFactors: purpose ("for Smyth").** The md says the file serves a Smyth-type argument
   (presumably a later chapter). Cold, I could not tell why the file exists, why
   `inverseBlaschkeFactor` and `rePart_intMul` are there, or how it connects to the rest of the
   chapter. Defect: the file name and statements do not reveal their consumer.
10. **LogCoeff: downstream roles.** The md says `logCoeff_perturb` "serves quantisation (S_m = m a_m),
    the affine law, and Lemma S0". Only the affine law is visible in the chapter. Cold, I read
    `logCoeff_perturb` as a generic perturbation lemma; the md treats it as the hub. The name does
    not reflect that it is the key lemma. This is a minor defect.
11. **Contraction: the analytic meaning.** The md states that `IsSchur` is the algebraic replacement
    for |g| ≤ 1 on the disc, chosen "so the chapter needs no analysis". I guessed the meaning
    correctly, but the design choice (no analysis) is not visible in the code. This is a minor defect
    at most.
12. **Algorithm: the |γ| = 1 behaviour.** The md states "If |γ| = 1 … the step returns 0" as a
    feature. In the code this is a consequence of Mathlib's `0⁻¹`-style junk value, visible only
    inside proofs (`IsSchur.schurStep`, `schurStep_dvd`). Defect: an intended behaviour with no
    statement (see the cross-file fix above).
13. **SchurCohn: the one-root identity.** The md cites the identity
    |z − a|² − |1 − z̄a|² = (|z|² − 1)(1 − |a|²). The code states only the inequality
    `norm_one_sub_conj_mul_le`, proved by nlinarith on re/im parts. Defect: the mathematical content
    is hidden inside a tactic.
14. **Basic/Reverse.lean in the chapter.** The md lists it as part of the Schur chapter. No Schur
    file imports it (only `CrossCheck/R1.lean` does), and SchurCohn reproves overlapping facts
    (`aeval_reverse`, `aeval_conj`). Defect: the chapter boundary and the import graph disagree.
15. **Blaschke: σ.** The md says `blaschke u σ = σ·u/u*` and uses σ = ±1 throughout. The code allows
    any σ ∈ ℝ and repeats `σ = 1 ∨ σ = -1` in five theorems. Defect: the type does not carry the
    intent.
16. **Matches (no defect).** My cold readings of `IsSchur`, `two_point`/`coeff_le`, the step/layer
    inversion, `schurParam_eq_of_dvd` (including the AA′ unit argument), `polyStep`/`rootsInDisc_polyStep`,
    the series↔polynomial bridge in Blaschke, `logCoeff`/Newton recursion, `coeff_affine`, and
    `toeplitz_psd`/`toeplitz_corner` all agree with the md. The code speaks for itself on the
    mathematics. It is silent on the *motivation*, as items 1, 5, 7, 9 and 10 show.

## G1 round 2

Grader G1, 13 Dec 2026, re-grade after R1's revision. Same method: I read the code first (all
`BoydClean/Schur/*.lean`, `Schur.lean`, `Basic/Reverse.lean`, `Explore/TransferLink.lean`, and
`Explore/Transfer.lean` because TransferLink imports it). Only then did I read the revised
`explain/Schur.md`. I grepped `lean/` (Lean files only) for consumers of each name. Read-only: no
builds. **A module is done when all four scores are ≥ 4.** For TransferLink the fourth column is
*insight*, not paper-readiness, as instructed.

### R2-A. Cold reading of what changed

The chapter is now 13 files plus Reverse. `Schur.lean` imports `Basic/Reverse`, so the chapter
boundary now matches the import graph.

- **Contraction.** `coeff_le` is split into `sq_coeff_zero_le_one`, `abs_coeff_zero_le_one` and
  `abs_coeff_le_one_sub_sq`. The test-vector lemmas (`restrict`, `two_point`, `coeff_bounds`) are
  private. Reading cold: definition, monoid-type closure, Schur bound. Clear.
- **Mobius (new).** `mobius γ g = (g−γ)/(1−γg)`, the sum-of-squares identity
  (`mobius_sq_identity`), the denominator lemmas, and the junk case stated as a theorem
  (`mobius_eq_zero_of_mul_coeff_zero_eq_one`: if γg₀ = 1 the map is 0). It also contains
  `mobius_neg` and `IsSchur.mobius_image`. One idea.
- **Shift (new).** `shift g = (g − g₀)/z`, its inverse laws, and `IsSchur.shift_of_coeff_zero`. One idea.
- **Algorithm.** The definitions come first: `schurStep`, `schurSeq`, `schurParam`,
  `inverseSchurStep`. Then come inversion (`inverseSchurStep_schurStep`, `schurStep_inverseSchurStep`,
  uniqueness `schurStep_eq_of_mul_den`), the explicit junk behaviour
  (`schurStep_eq_zero_of_sq_eq_one`), the difference law `inverseSchurStep_sub`, preservation of Schur,
  and signs. The hypotheses are now `g₀² ≠ 1` rather than `< 1`, which is a genuine generalization:
  no contraction hypothesis is needed for the algebra. I could read every statement without guessing.
- **Locality.** `schurStep_sub_dvd`, `schurParam_eq_of_dvd`, and the new
  `schurParam_eq_of_coeff_eq` (stated in terms of agreeing coefficients). One idea.
- **Rigidity (new).** `IsSchur.eq_C_of_sq_coeff_zero_eq_one` (a unimodular constant term forces a
  constant) and `IsSchur.eq_of_schurParam_eq_upto_unimodular`. One idea.
- **LogCoeff.** `eulerDeriv` (z·d/dz), `logCoeff`, additivity, `coeff_succ_eq_sum_logCoeff` (Newton),
  and the perturbation lemma split into `_of_lt` / `_self` with the conjunction kept private. Clear.
- **Affine.** `schurOfParams γ m t` is the Schur function with parameters γ₀..γ_{m−1} and tail t.
  `centreSeries` gives tail 0, `schurRadius = ∏(1−γ_j²)`, and `logCentre` is the m-th log-coefficient
  of the centre series. Reading cold, the names now *tell* me the theorem:
  `coeff_eq_centre_add_schurRadius_mul` says c_m = centre + radius·γ_m with γ_m ∈ [−1,1]. That is
  Schur's disc for the m-th coefficient, and I recognized it from the names alone. The structural
  core is `eq_centreSeries_add_X_pow_mul`: g = centre + z^m w with w(0) = radius·γ_m. The log
  version is stated in the natural form m·radius/γ₀·γ_m. The sinh form is a separate corollary
  (`schurRadius_div_exp_neg`, `logCoeff_eq_logCentre_add_sinh_mul`) whose hypothesis
  `γ₀ = exp(−x)` explains itself. The argument order is (γ, m) throughout.
- **SchurCohn.** It uses the `schurCohnParam/Step/Seq` vocabulary and states the one-root identity
  (`normSq_sub_sub_normSq_one_sub_conj_mul`), from which the inequality is derived. The generic
  root and reversal helpers moved to Reverse. `multiset_prod_lt_one` is private, and the spec is
  split into `rootsInDisc_schurCohnSeq` / `natDegree_schurCohnSeq`.
- **Blaschke.** `blaschke u = u/u*` (σ removed). Contents: `blaschke_mul_den` (the series relation),
  `schurStep_blaschke`, `schurSeq_blaschke`, `schurParam_blaschke`, `abs_schurParam_blaschke_lt`,
  `schurParam_blaschke_natDegree` (= 1), and `blaschke_isSchur`, proved by induction inside the
  proof. This is a clean section.
- **BlaschkeFactor / RealPart (split).** The factors and their contraction proofs are in one file,
  with telescoping private and `ring` instead of the `0 * this` trick. Taking real parts, and the
  commutation `rePart_map_int_mul`, are in the other.
- **Toeplitz.** `toeplitzForm`, `hankelForm` and `powerSumRe` are public definitions. The
  sum-of-squares machinery (`polyAt`, `tailEnergy`, `rowPairing`, `toeplitzQuad`) is private. The
  results are `toeplitz_psd`, `abs_toeplitzForm_le_of_psd` and `abs_hankelForm_le_toeplitzForm`,
  stated with `w r` directly. Lines are wrapped. `corner_entry` is gone. It now reads as
  "Carathéodory–Toeplitz (easy direction) ⇒ Hankel ≤ Toeplitz".
- **Basic/Reverse.** It now also contains `aeval_conj_real`, `aeval_reverse_eq_pow_mul_aeval_inv`,
  `aeval_eq_lead_mul_prod`, `card_roots_map_complex`, `constantCoeff_reverse_coe`, and the `_ne_zero`
  renames. It still mixes three coefficient worlds: ℝ-evaluation lemmas, ℤ-specific irreducibility and
  unit-circle lemmas, and a power-series fact.
- **Explore/TransferLink (new).** It proves:
  - `transmission γ m = schurRadius γ m` (rfl);
  - `(layerQuad γ).act = inverseSchurStep γ`, i.e. the 2×2 matrix [[z, γ],[γz, 1]] acts by
    Möbius action as one inverse Schur step;
  - `Quad.act_mul`: the action of a product is the composition of the actions, needing only *q's*
    denominator to be invertible;
  - `transfer_entries`: c(0) = 0 and d(0) = 1 for every transfer product;
  - `schurOfParams_succ_snoc`: the last layer can be peeled from the inside;
  - `transfer_act`: (transfer γ m).act t = schurOfParams γ m t;
  - `centreSeries_eq`: Explore's centre series is the chapter's.

  So the recursive `schurOfParams` *is* the Möbius action of the ordered product of layer matrices.

### R2-B. Scores

| Module | Read. | Decompl. | Naming | Paper (Insight for TransferLink) | Done? |
|---|---|---|---|---|---|
| Contraction | 4 | 5 | 5 | 4 | **done** |
| Mobius | 4 | 5 | 5 | 4 | **done** |
| Shift | 4 | 5 | 5 | 4 | **done** |
| Algorithm | 4 | 4 | 4 | 4 | **done** |
| Locality | 4 | 5 | 4 | 4 | **done** |
| Rigidity | 4 | 5 | 4 | 4 | **done** |
| LogCoeff | 4 | 4 | 5 | 5 | **done** |
| Affine | 4 | 4 | 5 | 5 | **done** |
| SchurCohn | 4 | 4 | 5 | 4 | **done** |
| Blaschke | 4 | 5 | 5 | 5 | **done** |
| BlaschkeFactor | 4 | 4 | 4 | 3 | not done |
| RealPart | 4 | 4 | 4 | 3 | not done |
| Toeplitz | 4 | 4 | 4 | 4 | **done** |
| Basic/Reverse | 3 | 3 | 4 | 3 | not done |
| Explore/TransferLink | 4 | 3 | 3 | 3 | not done |

One-line reasons for every score below 5, and for the movers:
- Contraction R4: the `coeff_bounds` nlinarith chain is still opaque, though it is private. P4: it
  states no `isSchur_one`, although the md says "monoid".
- Mobius, Shift R4 / P4: clean. The proofs are long `calc`/`sum` manipulations, which is fine.
- Algorithm R4 / D4 / N4 / P4: good order. `IsSchur.isSchur_schurStep` stutters in dot notation
  (`hg.isSchur_schurStep`). `inverseSchurStep_sub` (the transfer-determinant lemma) sits here but
  is used only in Affine.
- Locality R4: two statements are broken mid-expression by mechanical wrapping (lines 26–27 and
  60–61). N4: `schurStep_sub_dvd` is fine; the dvd form remains the primary statement.
- Rigidity N4: `upto_unimodular` is accurate but long and unidiomatic (Mathlib would use `_of_le`).
- LogCoeff R4 / D4: mechanical line breaks inside statements (`logCoeff g\n n`, `:=\n by`). The
  Euler operator could live alone, but it is small.
- Affine R4 / D4: the sinh corollary is a consumer-specific form (Lemma S0) living in the general
  file. It pulls in `Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv` only for `Real.sinh`.
  N5 / P5: the names now carry Schur's disc theorem.
- SchurCohn R4 / D4 / P4: still long proofs (`norm_reverse_le`). `RootsInDisc.ne_zero` and `norm_lt`
  are fine here.
- Blaschke R4: `blaschke_mul_den` is still a four-term `linear_combination` certificate, but it is
  one isolated proof.
- BlaschkeFactor P3: `IsSchurC` still duplicates `IsSchur` instead of generalizing it.
  `isSchurC_inverseBlaschkeFactor` and `isSchurC_multiset_prod` have no consumer in `BoydClean`
  (only `CrossCheck/R1` mentions `IsSchurC`). A section with no visible use is not paper-ready.
- RealPart P3: `rePart_map_int_mul` has no consumer in `BoydClean`. The only users of a lemma by that
  idea (`rePart_intMul`) are in `BoydTeam/T8`, a different tree. The file is an export for code
  outside the chapter.
- Toeplitz D4 / N4 / P4: one idea, good names, two quotable theorems. Its tie to the Schur series is
  still absent (the md now says so honestly).
- Reverse R3: mechanical wraps break hypotheses mid-term
  (`(h0 : P.coeff\n 0 ≠ 0)`, lines 33–34 and 38–39). D3: it mixes ℝ-evaluation, ℤ-irreducibility,
  ℤ-unit-circle and a `PowerSeries` lemma (and imports `PowerSeries.Inverse` into a polynomial file).
  P3: there are two non-merged versions of "u*(z) = zⁿ u(1/z)": `aeval_reverse_eq_pow_mul_aeval_inv`
  over ℝ and `aeval_reverse_of_norm_eq_one` over ℤ.
- TransferLink R4: it is short and readable. D3: it proves a general fact about `Quad`
  (`Quad.act_mul`, `transfer_entries`) and a fact about `schurOfParams` (`schurOfParams_succ_snoc`)
  in a "link" file instead of their home files. N3: `transfer_entries` and `centreSeries_eq` are vague
  (`Explore.centreSeries` vs `BoydClean.centreSeries` are distinguished only by namespace).
  `transmission_eq_schurRadius` is `rfl`, i.e. a duplicate definition kept alive. I3: see R2-C.

### R2-C. TransferLink, graded on insight

What it shows: the recursion `schurOfParams` is the Möbius action of a matrix product. That is the
right bridge, and it is now a theorem (`transfer_act`). It also finds that `Quad.act_mul` needs only
the inner denominator to be invertible. So `Explore.claim_act_mul` carries a superfluous second
hypothesis, a small but real finding. The code does not record it anywhere, though (see fix 3).

What it does **not** show, and what was the whole point of the transfer picture: *why the radius is
∏(1−γ_j²)*. The determinant claims in `Explore/Transfer.lean` (`claim_det_mul`,
`claim_det_layerQuad`, `claim_det_transfer`: det transfer = z^m·schurRadius) and
`claim_act_sub_act_zero` (act f − act 0 = det·f/(d(cf+d))) remain unproved. Together they would
derive `schurOfParams_sub` and `eq_centreSeries_add_X_pow_mul` conceptually: the difference of two
Möbius actions is det/denominators. Without them, the link explains *what* `schurOfParams` is, but
not *why* the affine law has slope `schurRadius`. None of the `claim_*` Props is discharged by name,
not even `claim_act_layerQuad`, which `layerQuad_act` proves verbatim. `claim_transfer_route` is
still open. `transfer_entries` proves only two of the three conjuncts of `claim_transfer_at_zero`
(b(0) = γ₀ is missing). The Explore claims are also stated with `< 1` hypotheses and the old name
`transmission`, so they no longer match the chapter's `≠ 1` / `schurRadius`.

### R2-D. Remaining fixes (no comments, code only)

1. **Global: re-wrap the mechanically broken lines** so that no term is split across lines:
   Reverse 33–34 and 38–39, Locality 26–27 and 60–61, Rigidity 20–21, LogCoeff 73–74, 77–79
   and 92–93, SchurCohn 117–118, BlaschkeFactor 74–75, 86–87 and 99–100, RealPart 38–39.
   Break after `:` or before `:=`, not inside an application.
2. **Contraction:** add `isSchur_one : IsSchur 1`, matching the monoid statement.
3. **TransferLink (insight):**
   - State the proved facts as the claims: `theorem act_layerQuad : claim_act_layerQuad`.
     `theorem act_mul : claim_act_mul` follows from `Quad.act_mul` by ignoring the second hypothesis.
     Then weaken `claim_act_mul` to the single hypothesis.
   - Prove `claim_det_mul` (`ring`), `claim_det_layerQuad` (`ring`) and `claim_det_transfer`
     (induction).
   - Prove `claim_act_sub_act_zero`, and from it re-derive `schurOfParams_eq_centreSeries_add`, i.e.
     w(0) = schurRadius·t(0) as det(0-coefficient)/denominator.
   - Finish with `theorem : claim_transfer_route`, or better, the three conclusions outright.
4. **TransferLink (placement):** move `Quad.act_mul` and `transfer_entries` (renamed
   `constantCoeff_transfer_c_d`) into `Explore/Transfer.lean`, and move `schurOfParams_succ_snoc` into
   `Schur/Affine.lean`. Delete `Explore.transmission` and `Explore.centreSeries` and use
   `schurRadius` / `BoydClean.centreSeries` directly; then `transmission_eq_schurRadius` and
   `centreSeries_eq` disappear. Restate the Explore claims with `≠ 1`.
5. **Basic/Reverse:** split it into `Basic/Reverse.lean` (generic: `reverse_map_of_injective`,
   `reverse_X_sub_C`, `reverse_prod_X_sub_C`, `natDegree_reverse_…`, `reverse_reverse_…`,
   `irreducible_reverse` generalized to a domain with `IsUnit P.leadingCoeff`) and
   `Basic/ComplexEval.lean` (the ℝ→ℂ evaluation lemmas). Merge the two "u*(z) = zⁿu(1/z)" lemmas into
   one, stated for `[CommRing R] [Algebra R ℂ]`, and derive the unit-circle form from it with
   `aeval_conj`. Move `constantCoeff_reverse_coe` into `Schur/Blaschke.lean`, its only user, and drop
   the `PowerSeries.Inverse` import.
6. **BlaschkeFactor / RealPart:** either generalize `IsSchur` to `RCLike 𝕜` (then `IsSchurC` is
   `IsSchur (𝕜 := ℂ)`, and `isSchur_rePart` becomes a statement between two instances), or move both
   files out of the Schur chapter, next to their Smyth consumer. Delete `isSchurC_multiset_prod` and
   `isSchurC_inverseBlaschkeFactor` if the consumer does not use them.
7. **Affine:** replace the `Trigonometric.Deriv` import with the smallest module that defines
   `Real.sinh` / `Real.sinh_eq`. Optionally, move the two sinh lemmas to `Reduction/LemmaS0.lean`,
   their only consumer.
8. **Algorithm:** move `inverseSchurStep_sub` next to `schurOfParams_sub` in Affine (its only user), or
   keep it and let TransferLink's determinant theorem cite it. Consider renaming
   `IsSchur.isSchur_schurStep` → `IsSchur.schurStep_isSchur` (or `IsSchur.of_schurStep`-style) to
   remove the stutter.
9. **Rigidity:** rename `eq_of_schurParam_eq_upto_unimodular` → `eq_of_schurParam_eq_of_le` with the
   unimodular hypothesis named `hunimod`.

### R2-E. Comparison with the revised explain/Schur.md

Most of my round-1 mismatches are resolved. Every md section now matches what I read cold, and the
md names the downstream uses (Lemma S0, Smyth, the search). Remaining mismatches (clarity defects):

1. **"See Explore/TransferLink" for the determinant.** The Algorithm section says that (1−γ²)z is
   the determinant of [[z,γ],[γz,1]] and points to TransferLink. TransferLink proves no determinant
   statement. The determinant claims are still open `Prop`s in `Explore/Transfer.lean`. The md
   promises more than the code delivers.
2. **"One step loses exactly one order of agreement."** `schurStep_sub_dvd` proves *at least* N−1
   orders of agreement survive. "Exactly" is not proved (and is false in general, e.g. g = g′). The md
   overclaims; the code is right.
3. **"The Schur functions form a monoid."** The code proves closure under `*` and `isSchur_C`, but it
   has no `isSchur_one`. Minor, fixed by R2-D fix 2.
4. **"Integer series commute with taking real parts (`rePart_map_int_mul`) … used by Smyth."** No
   file in `BoydClean` uses it. The Smyth consumer named by the md is outside the chapter's tree. The
   md explains the purpose; the code tree does not show it.
5. **Toeplitz "why this belongs in the Schur chapter".** The md says the Cayley-transform link
   (Toeplitz positivity ⇔ Schur) "is not proved yet". This is consistent with my cold reading (no
   tie), and the md is honest. The file's membership in the chapter rests on a theorem that does not
   exist, so either prove N11 or move Toeplitz to wherever "the search" lives.
6. **Basic/Reverse "holds the reversal facts the chapter imports".** It also holds ℤ-specific facts
   (`irreducible_reverse`, `aeval_reverse_of_norm_eq_one`) that no Schur file uses. Those serve
   `Basic/UnitCircle.lean`. The md's description is narrower than the file.
7. **Blaschke "signs are handled through `schurParam_neg` and `IsSchur.neg`".** This is correct, but
   the sign handling now happens in consumers (`Reduction/Layers.lean`), not in this file. The md is
   fine; I note it only because the code no longer shows it.

**Summary:** 11 of 15 modules are done (every score ≥ 4). Still open:
- **Basic/Reverse:** wrapping, mixed coefficient worlds, and the unmerged pair of reverse-evaluation
  lemmas.
- **BlaschkeFactor:** an orphan export with no consumer in `BoydClean`, and `IsSchurC` still
  duplicates `IsSchur`.
- **RealPart:** an orphan export (`rePart_map_int_mul` is used only outside the tree).
- **Explore/TransferLink:** the right bridge, but it stops before the determinant, which is the
  insight the md attributes to it.

## G2: configuration of P (R2)

Grader G2, cold read, 13 Dec 2026. Files graded (all under `lean/GodelMonodromy/BoydClean/`):
`Statement.lean`, `Basic/{ComplexEval,RealRootPoly,Roots,Theta,UnitCircle}.lean`, `Arith/*.lean` (4),
`Reduction/*.lean` (6) and the umbrella `Reduction.lean`, `Explore/Induced.lean`,
`Explore/InducedSeries.lean`. To look up names I opened `Schur/*.lean` (definition and statement lines
only). I also grepped `Basic/Reverse.lean` for the statements of three lemmas the graded files use
(`reverse_map_of_injective`, `reverse_prod_X_sub_C`, `natDegree_reverse_of_coeff_zero_ne_zero`), and I
grepped `lean/` (Lean files only) for usage counts. I read no md file before Part B. No builds.
Notation: d = `P.natDegree`, k = `kIn P`, P* = `P.reverse`, g_n = `coeff n g`, z = `X`.
**[GUESS]** = had to guess; **[?]** = could not settle.

Names from Schur, as I read them: `logCoeff g n` = [z^n] (z g′/g) (Euler derivative over g), so it is
n·[z^n] log g, **not** [z^n] log g. `blaschke u` = u/u* as a real power series. `schurCohnParam u` =
u(0)/lc(u). `IsSchur g` = multiplication by g is a contraction on truncated ℓ². `schurParam g j` = the
j-th Schur parameter γ_j. `RootsInDisc u` = all complex zeros of u lie in |z| < 1. `logCentre γ m` =
the m-th log-coefficient of the Schur function built from γ_0..γ_{m−1} with tail 0.

### Part A: cold reading, file by file

---

#### A1. Statement.lean

**Definitions.**
- `rts P` = the complex roots of P with multiplicity.
- `BoydIneq θ P`: some root β has |β|^d ≥ θ^{3/2}. **[GUESS]** θ is the real root of θ³ = θ + 1 (only
  `Basic/Theta.lean` suggests it; `θ` is a free real parameter here, so `BoydIneq 0 P` is trivially true
  for any P with a root).
- `Admissible P`: monic, irreducible in ℤ[X], P(0) ≠ 0, and P ≠ Φ_n for every n. (`coeff0` is not
  redundant: it excludes P = X.)
- `Reciprocal P`: P* = P or P* = −P.
- `insideRoots`/`outsideRoots`: roots with |β| < 1 / |β| > 1. `kIn` = number of inside roots.
- `logMahler P` = Σ_{|β|>1} log|β|. **[GUESS]** This is log M(P); true for monic P only.
- `ProvedRow P`: a disjunction of nine conditions (reciprocal; P(0) not a unit; d ≤ 31; d ≤ 3k; k = 1,
  2, 3; k = 4 ∧ d ≥ 44; k = 5 ∧ d ≥ 75). **[GUESS]** "the rows of a case table that the project has
  proved". **[?]** Proved where? No theorem in this file or in any graded file mentions `ProvedRow`.

**Theorems.** None. The file called "Statement" states nothing: there is no
`theorem : Admissible P → ProvedRow P → BoydIneq θ P`.

**Scores.** Readability 4 (short, plain). Decomplection 3 (the project's progress list `ProvedRow` is
mixed with the mathematical objects). Naming 2 (`rts`, `kIn`, `ProvedRow`; `abbrev` vs `def` mixed
with no visible reason). Paper-readiness 2 (no statement, θ unconstrained).

**Fixes.**
- Add the main statement as a `def BoydConjecture : Prop` or as the theorem it is, with θ fixed by a
  hypothesis `(hθ : θ ^ 3 = θ + 1)` or a `def plastic : ℝ`.
- Move `ProvedRow` to the file that proves it.
- Rename `rts` → `complexRoots`, `kIn` → `numInsideRoots` (or `insideCount`), `ProvedRow` → `CoveredCase`.
- Make `insideRoots`/`outsideRoots`/`kIn` the same kind (all `def` or all `abbrev`).

---

#### A2. Basic/ComplexEval.lean

- `aeval_reverse_eq_pow_mul_aeval_inv`: for z ≠ 0, P*(z) = z^d P(1/z). Proof: Mathlib's
  `eval₂_reverse_mul_pow` at z⁻¹, then cancel.
- `aeval_conj`: P(z̄) = conj P(z) when the coefficient ring maps into ℝ ⊂ ℂ (the `hreal` hypothesis is
  an autoParam discharged by `simp`). Proof: `hom_eval₂`.
- `aeval_reverse_of_norm_eq_one`: for |z| = 1, P*(z) = z^d · conj P(z). Proof: z̄ = 1/z and the two above.
- `aeval_eq_lead_mul_prod`: for real u, u(z) = lc(u) ∏_{ρ}(z − ρ) over the complex roots.
- `card_roots_map_complex`: a real polynomial has d complex roots.

**[?]** The import of `Basic.Reverse` is not used by any statement here; it seems to be there to serve
`UnitCircle` transitively. The last two lemmas are used only by `Schur/SchurCohn.lean`.

**Scores.** Readability 4. Decomplection 3 (two unrelated groups: reverse/conjugation, and real
factorisation for SchurCohn). Naming 4. Paper 3.

**Fixes.** Move `aeval_eq_lead_mul_prod` and `card_roots_map_complex` next to their only user
(SchurCohn) or into a `Basic/RealFactor.lean`. Replace the autoParam `hreal` by an explicit `[Algebra R ℝ]`
+ `IsScalarTower R ℝ ℂ` hypothesis, or specialise to R ∈ {ℤ, ℝ}. Drop the `Basic.Reverse` import and
import it directly in `UnitCircle`.

---

#### A3. Basic/RealRootPoly.lean

- `rootPoly s` = ∏_{ρ∈s}(X − ρ) ∈ ℂ[X]; `realPart q` = the real polynomial of the real parts of the
  coefficients; `realRootPoly s` = `realPart (rootPoly s)`.
- If s is closed under conjugation (s̄ = s as multisets): `realRootPoly s` complexifies to `rootPoly s`,
  is monic, has degree |s|, |constant term| = ∏|ρ|, and every complex zero lies in s. Proofs: the
  coefficients of `rootPoly s` are conjugation-fixed, hence real; the rest is transport along ℝ ↪ ℂ.

**Scores.** Readability 4. Decomplection 4. Naming 4. Paper 4 (clean, standard; the hypothesis
`s.map conj = s` is repeated 6 times).

**Fixes.** Introduce `def ConjClosed (s : Multiset ℂ) : Prop := s.map (starRingEnd ℂ) = s` and use it in
every hypothesis (and in `Roots.rts_conj`, `RootPolys.*_conj`).

---

#### A4. Basic/Roots.lean

- `card_rts`, `map_complex_eq_prod`: monic P has d roots and P = ∏(X − β) over ℂ.
- `Admissible.natDegree_pos`: d > 0 (degree 0 monic = 1, not irreducible).
- `root_ne_zero`: P(0) ≠ 0 ⇒ no root is 0.
- `abs_coeff_zero_eq_prod`: |P(0)| = ∏|β| (monic). `abs_coeff_zero_eq_one`: unit ⇒ |P(0)| = 1.
- `exists_house`: a root of maximal modulus exists. `abs_coeff_zero_le_house_pow`: |P(0)| ≤ house^d.
  `one_le_house`: unit ⇒ house ≥ 1.
- `rts_conj`, `filter_norm_conj`: the roots, and every subset cut out by a condition on |β|, are
  conjugation-closed.
- `rts_eq_inside_add_outside`, `card_outsideRoots`, `kIn_le`: with no root on the circle, roots =
  inside + outside, there are d − k outside roots; k ≤ d always.
- `exp_neg_logMahler`: e^{−logMahler} = ∏_{out}|β|^{−1}. `prod_norm_insideRoots`: for a unit with no
  circle roots, ∏_{in}|β| = e^{−logMahler} (from |P(0)| = 1 = ∏_in · ∏_out).
- `logMahler_le`: logMahler ≤ (d − k) log house (each outside root ≤ house; at most d − k of them,
  proved without the no-circle hypothesis). `logMahler_pos`: a root with |β| ≥ 1, no circle roots ⇒
  logMahler > 0.

"house" never appears as a definition; it is the β₀ of a hypothesis `hmax`. **[?]** `exists_house`,
`one_le_house`, `logMahler_pos` have no users in `lean/`.

**Scores.** Readability 4. Decomplection 3 (root counting, house, conjugation and Mahler measure in
one file). Naming 3 (`house` used in names but not defined; `kIn_le` vs `card_outsideRoots`).
Paper 3.

**Fixes.**
- `def house (P) : ℝ := ((rts P).map norm).sup`-style definition (or `Multiset.fold max`), and state
  `abs_coeff_zero_le_house_pow`, `one_le_house`, `logMahler_le` about `house P` instead of a β₀ with `hmax`.
- Split into `Roots.lean` (card, product, conjugation, inside/outside) and `Mahler.lean` (logMahler,
  house).
- `logMahler_le`: derive `hcard` from `card_outsideRoots`-like lemma stated as `card out + k ≤ d`
  (it is reproved inline).
- Delete or use `exists_house`, `one_le_house`, `logMahler_pos`.
- Introduce `def NoCircleRoot P : Prop := ∀ β ∈ rts P, ‖β‖ ≠ 1` (the hypothesis appears ~30 times
  across the graded files).

---

#### A5. Basic/Theta.lean

From θ³ = θ + 1: 1 < θ < 3, (θ^{3/2})² = θ³ (for any θ ≥ 0), θ^{3/2} < 2, and
`log_lt_of_lt_theta_rpow`: 0 < G < θ^{3/2} and (3/2) log θ ≤ L ⇒ log G < L. Proofs: `nlinarith`.
**[GUESS]** G is meant to be house^d; the lemma is unused in `lean/`.

**Scores.** Readability 5. Decomplection 4. Naming 3 (`theta_rpow_three_halves_sq` does not use θ³ =
θ + 1; `theta_lt_three` is a weak bound whose role I could not see). Paper 4.

**Fixes.** Rename `theta_rpow_three_halves_sq` → `rpow_three_halves_sq` and move it out (it is generic).
Bundle `hθ` as `def plastic` + `plastic_cube` so θ is not a free variable in every lemma. Delete
`log_lt_of_lt_theta_rpow` or move it to its user.

---

#### A6. Basic/UnitCircle.lean

- `reciprocal_of_common_root`: P monic, irreducible, P(0) ≠ 0, and P, P* share a complex root ⇒
  P reciprocal. Proof: Gauss ⇒ P irreducible over ℚ; a common root ⇒ not coprime ⇒ P | P*; equal
  degree ⇒ P* = lc(P*)·P = P(0)·P; constant terms: 1 = P(0)² ⇒ P(0) = ±1.
- `no_root_on_circle`: admissible, not reciprocal ⇒ no root on |z| = 1 (on the circle P*(β) =
  β^d conj P(β) = 0).

**Scores.** Readability 4. Decomplection 4. Naming 4. Paper 4.

**Fixes.** `reciprocal_of_common_root` takes three fields of `Admissible` separately; take `hP : Admissible P`
(minus `noncyc`, which it does not need) or keep it and say why by the signature alone: fine either way;
just be consistent with `no_root_on_circle`. Rename `hP`/`hQ` in the first theorem (they are root
hypotheses, while `hP` means `Admissible P` everywhere else).

---

#### A7. Arith/LogCoeffDetermines.lean

`eq_of_logCoeff_eq`: g(0) = h(0) ≠ 0 and equal log-coefficients for n ≥ 1 ⇒ g = h. Proof: strong
induction with the Newton recurrence (n+1) g_{n+1} = Σ ℓ_{i+1} g_{n−i}.

**Scores.** Readability 5. Decomplection 5. Naming 4. Paper 5.

**Fixes.** It is a pure power-series lemma about `logCoeff`; move it into `Schur/LogCoeff.lean` (it has
nothing arithmetic in it, so "Arith" is the wrong folder).

---

#### A8. Arith/LogSeries.lean

- `recipRatio P` = P(0)·P/P* ∈ ℤ[[z]] (P*(0) = 1 is needed for the inverse; supplied by monic).
  `recipRatioReal` = its image in ℝ[[z]]. **[GUESS]** The factor P(0) is there so the constant term is
  P(0)² = 1.
- `skewTrace P n` = `logCoeff (recipRatioReal P) n` = [z^n] z f′/f.
- `firstIndex P` = order of f − 1 (junk value 0 when f = 1).
- `recipRatio_eq_one_iff`: (monic, unit) f = 1 ⇔ reciprocal. `recipRatio_ne_one`: not reciprocal ⇒ f − 1 ≠ 0.
- `coeff_firstIndex_ne_zero`, `one_le_firstIndex`: the first non-trivial coefficient a_m is a non-zero
  integer and m ≥ 1.
- `recipRatio_eq_one_add`: f = 1 + z^m·(f − 1)/z^m.
- `coeff_recipRatio_of_lt`: a_n = 0 for 1 ≤ n < m. (**[?]** unused.)
- `skewTrace_of_lt`: S_n = 0 for n < m. `skewTrace_firstIndex`: S_m = m·a_m (first-order perturbation
  of the logarithm, from Schur/LogCoeff).
- `quantisation`: m ≤ |S_m|.

**Scores.** Readability 4. Decomplection 4. Naming 3 (`skewTrace` is a log-coefficient of a quotient, and
only Splitting shows why it is a "skew trace"; `recipRatio_ne_one` states `f − 1 ≠ 0`;
`quantisation` says nothing about its content). Paper 4.

**Fixes.**
- `def firstCoeff P : ℤ := coeff (firstIndex P) (recipRatio P)`; the expression
  `((coeff (firstIndex P) (recipRatio P) : ℤ) : ℝ)` occurs ≥ 6 times in Arith and Reduction.
- State `constantCoeff_reverse_of_monic` as `= 1`; the `((1 : ℤˣ) : ℤ)` form is an implementation
  detail of `invOfUnit`. Same for `hlead`, which reproves it.
- Rename `recipRatio_ne_one` → `recipRatio_sub_one_ne_zero`, `quantisation` →
  `firstIndex_le_abs_skewTrace`.
- Order: `skewTrace_firstIndex` before `skewTrace_of_lt`'s neighbours is fine, but put
  `recipRatio_eq_one_add` directly after `firstIndex`.

---

#### A9. Arith/RootSums.lean

- `skewPowerSum s n` = Σ_{ρ∈s}(ρ^n − ρ^{−n}). `geomTail ρ` = Σ_{n≥1} ρ^n z^n.
- `geomTail_mul`: geomTail ρ · (1 − ρz) = ρz. `eulerDeriv_one_sub`, `eulerDeriv_X_sub`: z·d/dz of
  (1 − ρz) and (z − ρ) as (−geomTail)·(itself). `eulerDeriv_multiset_prod`: the Euler derivative of a
  product is (Σ of log-derivatives)·product. `eulerDeriv_map`: commutes with ℝ → ℂ.
- `coe_prod_X_sub_C`, `coe_prod_one_sub`: polynomial-to-series coercion of the two products.
- `logCoeff_blaschke`: u real with complexification ∏_{ρ∈s}(X − ρ), all ρ ≠ 0, n ≥ 1 ⇒
  `logCoeff (u/u*) n` = Σ(ρ^n − ρ^{−n}). Proof (60 lines): over ℂ, A = ∏(z − ρ), B = u* = ∏(1 − ρz);
  their log-derivatives are LA = −Σ geomTail(1/ρ), LB = −Σ geomTail ρ; from c·B = A get
  z c′/c = LA − LB; read off coefficients.

**Scores.** Readability 3 (one long proof with ten `have`s, two of them whole sub-lemmas).
Decomplection 3 (generic Euler-derivative calculus mixed with the one theorem; monic-ness re-derived
from `hu`, duplicating `RealRootPoly.realRootPoly_monic`). Naming 3 (`coe_prod_X_sub_C` /
`coe_prod_one_sub` are twins; `geomTail` fine). Paper 3.

**Fixes.**
- Move `eulerDeriv_multiset_prod`, `eulerDeriv_map`, `geomTail*`, `eulerDeriv_one_sub`,
  `eulerDeriv_X_sub` to `Schur/LogCoeff.lean` (they are calculus, not arithmetic).
- Merge the two `coe_prod_*` lemmas into one: `coe_multiset_prod (s) (f : ι → R[X]) : ↑(s.map f).prod =
  (s.map (↑∘f)).prod` and `simp` the rest.
- Extract `hc0`, `hB0`, `hL` as lemmas (`constantCoeff_blaschke_ne_zero` already exists in Splitting; use
  it here and move it to `Schur/Blaschke.lean`). Extract `monic_of_map_eq_prod_X_sub_C` and use it in
  both this file and RealRootPoly.
- Move `skewPowerSum_inv` here from `Reduction/RootPolys.lean`.

---

#### A10. Arith/Splitting.lean

- `insideTrace P n`, `outsideTrace P n` = Re skewPowerSum over inside / outside roots.
- `recipRatioReal_eq_C_mul_blaschke`: f = P(0)·blaschke(P).
- `skewTrace_eq_skewPowerSum`: S_n = Σ_{all roots}(β^n − β^{−n}) (n ≥ 1, monic, unit).
- `re_skewPowerSum_split`: Re splits over |β| < 1 and |β| > 1; circle roots contribute 0 to the real
  part (β^{−1} = β̄).
- `skewTrace_eq_inside_add_outside`: S_n = I_n + O_n. `insideTrace_eq_neg_outsideTrace`: I_n = −O_n
  for n < m. (**[?]** unused.)

**Scores.** Readability 4. Decomplection 3 (`constantCoeff_blaschke_ne_zero` is a Blaschke fact).
Naming 4. Paper 4.

**Fixes.** Move `constantCoeff_blaschke_ne_zero` to `Schur/Blaschke.lean`. Replace the inline
`h0 : P.coeff 0 ≠ 0 := fun h => …` by `hu.ne_zero` (same in InsideOutside, twice). Delete or use
`insideTrace_eq_neg_outsideTrace`.

---

#### A11. Reduction/SignedBlaschke.lean

For real u with u(0) ≠ 0, σ = sign u(0): σ·blaschke u has constant term |u(0)|, is Schur if roots in disc,
has Schur parameters σ·γ_j (same moduli), same log-coefficients. Plus two sign lemmas.

**Scores.** Readability 4. Decomplection 3. Naming 3 (the object has no name; `C (Real.sign (u.coeff 0))
* blaschke u` is written 6 times). Paper 3.

**Fixes.** `def signedBlaschke (u : ℝ[X]) : ℝ⟦X⟧ := C (Real.sign (u.coeff 0)) * blaschke u`, then
`blaschkeIn P := signedBlaschke (insidePoly P)`. Check Mathlib for `sign_mul_self_of_ne_zero` (it is
`Real.sign_mul_abs`-adjacent) and `sign_eq_one_or_neg_one` (`Real.sign_apply_eq_of_ne_zero` already
says it; the wrapper only flips the equation).

---

#### A12. Reduction/RootPolys.lean

- `reflectedOutsideRoots P` = {1/β : |β| > 1}. `insidePoly P` = ∏_{|β|<1}(X − β),
  `outsidePoly P` = ∏_{|β|>1}(X − 1/β), both real.
- Both monic; degrees k and d − k (the latter needs no circle roots); both `RootsInDisc`;
  |constant term| = e^{−logMahler} (inside: needs unit + no circle roots); hence constant term ≠ 0.
- `skewPowerSum_inv`: the skew power sum is odd under ρ ↦ 1/ρ.

**Scores.** Readability 4. Decomplection 3 (`skewPowerSum_inv` belongs in RootSums). Naming 3
(`outsidePoly` has its roots *inside* the disc; the name says the opposite). Paper 4.

**Fixes.** Rename `outsidePoly` → `reflectedOutsidePoly` (matching `reflectedOutsideRoots`) and
`blaschkeOut` accordingly or keep `Out` but consistently. Move `skewPowerSum_inv`.

---

#### A13. Reduction/InsideOutside.lean

- `blaschkeIn P` = σ·insidePoly/insidePoly*, `blaschkeOut P` = σ′·outsidePoly/outsidePoly*.
- Constant terms are both e^{−logMahler} (= 1/M). Both Schur.
- `logCoeff_blaschkeIn` = I_n; `logCoeff_blaschkeOut` = −O_n (n ≥ 1).
- `blaschkeIn_eq_recipRatio_mul`: c_in = f·c_out. Proof: same constant term, and log-coefficients
  S_n − O_n = I_n; apply `eq_of_logCoeff_eq`. Elegant: no factorisation of P is needed.
- `coeff_zero_blaschkeIn_eq_coeff_zero_blaschkeOut`: **[?]** unused.

**Scores.** Readability 4. Decomplection 4. Naming 4. Paper 4.

**Fixes.** Delete the unused equality lemma (or use it inside `blaschkeIn_eq_recipRatio_mul`, whose
`hin0`/`hout0` reprove it). Replace `show logCoeff (recipRatioReal P) n = skewTrace P n from rfl` by a
named `@[simp] logCoeff_recipRatioReal`.

---

#### A14. Reduction/Layers.lean

- `layerIn P j`, `layerOut P j` = Schur parameters of c_in, c_out. `echoSeries P` = ((f − 1)/z^m)·c_out.
- `blaschkeIn_sub_blaschkeOut`: c_in − c_out = z^m·echo. Hence Taylor coefficients agree below m
  (**[?]** `coeff_blaschkeIn_eq_of_lt` unused) and Schur parameters agree below m (`layers_shared`,
  Schur locality).
- `echo_coeff`: [z^m](c_in − c_out) = a_m·e^{−logMahler}.
- Layer 0 = e^{−logMahler} for both; |γ_j| ≤ 1; |γ_j^in| < 1 for j < k, = 1 at k; |γ_j^out| < 1
  for j < d − k, = 1 at d − k (Schur–Cohn for Blaschke products).

**Scores.** Readability 4. Decomplection 4. Naming 3 (`echo_coeff` vs `constantCoeff_echoSeries`;
`abs_layerIn_kIn` vs `abs_layerOut_top` for the same fact). Paper 4.

**Fixes.** Rename `echo_coeff` → `coeff_firstIndex_blaschkeIn_sub_blaschkeOut`,
`abs_layerOut_top` → `abs_layerOut_depth` and `abs_layerIn_kIn` → `abs_layerIn_depth` (or introduce
`depthIn := k`, `depthOut := d − k`). Make `layerIn`/`layerOut` `abbrev`s so the
`show schurParam (blaschkeOut P) = layerOut P from rfl` in LemmaS0 disappears.

---

#### A15. Reduction/IndexBound.lean

- `shared_layers_le_depth` / `shared_layers_le`: two distinct Schur functions with depths a, b (first
  unimodular parameter at a, resp. b) sharing their first m parameters have m ≤ min(a, b). Proof:
  trichotomy on a vs b; the unequal cases give a parameter that is both unimodular and < 1; a = b gives
  equality by Schur rigidity.
- `blaschkeIn_ne_blaschkeOut`: c_in ≠ c_out, otherwise f = 1, i.e. P reciprocal.
- `index_bound`: m ≤ k and m ≤ d − k.

**Scores.** Readability 5. Decomplection 5 (the P-free lemma is separated out). Naming 4
(`index_bound` → statement-shaped name). Paper 5.

**Fixes.** Rename `index_bound` → `firstIndex_le_kIn_and_le` (or state as `firstIndex P ≤ min (kIn P) (d − kIn P)`).
Bundle the depth hypotheses `(ha, ha')` as `def HasDepth g a : Prop`.

---

#### A16. Reduction/LemmaS0.lean

- `abs_firstCoeff_le_four_sinh`: |a_m| ≤ 4 sinh(logMahler). Proof: |a_m|·c = |[z^m]c_in − [z^m]c_out|
  ≤ 2(1 − c²) by the Schur coefficient bound |g_n| ≤ 1 − g_0² applied twice, with c = e^{−x};
  2(1/c − c) = 4 sinh x.
- `lemma_S0`: |S_m| ≤ 4m sinh x.
- `sinh_logMahler_ge`: sinh x ≥ 1/4 for every admissible, unit, non-reciprocal P (so M ≥ (1+√17)/4,
  my computation). **[?]** unused, though it is a real result.
- `sq_layerIn_ne_one`: γ_j² ≠ 1 for j < m (from m ≤ k).
- `insideTrace_affine`, `neg_outsideTrace_affine`: I_m and −O_m are each logCentre(γ, m) +
  2m sinh x ∏_{1≤j<m}(1 − γ_j²)·γ_m, with γ_m from the inside resp. outside medium and the same shared
  γ_0..γ_{m−1} (hence the same centre).
- `skewTrace_eq_layer_difference`: S_m = 2m sinh x ∏_{1≤j<m}(1 − γ_j²)(γ_m^in − γ_m^out). **[?]**
  unused; together with |γ| ≤ 1 it gives a sharper S0, which is not stated.

**Scores.** Readability 3 (the cast `((coeff (firstIndex P) (recipRatio P) : ℤ) : ℝ)` and the
4-line product formulas). Decomplection 3 (two proofs of S0-type bounds: the coefficient route and the
affine route, in one file without a statement relating them). Naming 2 (`lemma_S0` is a paper label;
`firstCoeff` used in a name but not defined). Paper 3.

**Fixes.**
- `firstCoeff` as in A8. Rename `lemma_S0` → `abs_skewTrace_firstIndex_le`,
  `abs_firstCoeff_le_four_sinh` stays once `firstCoeff` exists.
- Split: `LemmaS0.lean` (coefficient route + `sinh_logMahler_ge`) and `Affine.lean` or
  `LayerDifference.lean` (the affine pair and `skewTrace_eq_layer_difference`).
- Define `def sharedRadius P := ∏ j ∈ Ico 1 (firstIndex P), (1 - layerIn P j ^ 2)` to shorten the three
  affine statements.
- State the consequence `|S_m| ≤ 4m sinh x · sharedRadius P` from `skewTrace_eq_layer_difference`
  or delete the latter.

---

#### A17. Explore/Induced.lean (graded on insight)

For monic Q and q ≥ 1, P = Q(z^q): roots of P = q-th roots of roots of Q; k(P) = q·k(Q);
logMahler(P) = logMahler(Q); `BoydIneq θ P ↔ BoydIneq θ Q` (|β|^{qd} = |β^q|^d). Proofs: multiset
bind over `nthRoots`, inductions over s for the two counts.

**Scores.** Readability 4. Decomplection 3 (`card_filter_bind_nthRoots` and
`sum_log_filter_bind_nthRoots` are the same induction twice). Naming 4. **Insight 3**: the code shows
that Boyd's inequality, k/d and log M are invariant under z ↦ z^q, a real reduction to "primitive" P.
But it does not show Q is admissible when P is, so the reduction is not closed in the code, and
`ProvedRow` (e.g. `d ≤ 31`) is not covering-invariant, which the file does not address.

**Fixes.** One lemma `filter_bind_nthRoots (p : ℝ → Prop) (hp : ∀ r ≥ 0, p (r^q) ↔ p r) :
(s.bind (nthRoots q)).filter (p ∘ norm) = (s.filter (p ∘ norm)).bind (nthRoots q)` replaces both
inductions. Add `admissible_of_expand`.

---

#### A18. Explore/InducedSeries.lean (graded on insight)

(Q(z^q))* = Q*(z^q); polynomial expand commutes with the coercion to series; f_P(z) = f_Q(z^q);
m(P) = q·m(Q); Euler derivative of g(z^q) = q·(z g′)(z^q); expand commutes with ⁻¹; logCoeff of
g(z^q) is q·ℓ_{n/q} if q | n, else 0; S_n(P) likewise; S_{m(P)}(P) = q·S_{m(Q)}(Q).

**Scores.** Readability 3 (`reverse_expand` is a 40-line case split on revAt). Decomplection 2 (five
generic power-series/polynomial lemmas live in an Explore file). Naming 4. **Insight 3**: it shows
that m and S_m both scale by q, so |S_m|/m and Lemma S0 are covering-invariant; it does not explain the
factor m for a primitive P.

**Fixes.** Move `reverse_expand`, `coe_expand` to `Basic/Reverse.lean`; `eulerDeriv_expand`,
`expand_inv`, `logCoeff_expand` to `Schur/LogCoeff.lean`. Prove `reverse_expand` via `reflect` and
`expand` (`Polynomial.reflect_expand`-style) rather than by `revAt` cases if Mathlib allows. State the
invariant directly: `|S_m(P)| / m(P) = |S_m(Q)| / m(Q)`.

---

#### Summary table

| File | Read. | Decompl. | Naming | Paper / *Insight* |
|---|---|---|---|---|
| Statement | 4 | 3 | 2 | 2 |
| Basic/ComplexEval | 4 | 3 | 4 | 3 |
| Basic/RealRootPoly | 4 | 4 | 4 | 4 |
| Basic/Roots | 4 | 3 | 3 | 3 |
| Basic/Theta | 5 | 4 | 3 | 4 |
| Basic/UnitCircle | 4 | 4 | 4 | 4 |
| Arith/LogCoeffDetermines | 5 | 5 | 4 | 5 |
| Arith/LogSeries | 4 | 4 | 3 | 4 |
| Arith/RootSums | 3 | 3 | 3 | 3 |
| Arith/Splitting | 4 | 3 | 4 | 4 |
| Reduction/SignedBlaschke | 4 | 3 | 3 | 3 |
| Reduction/RootPolys | 4 | 3 | 3 | 4 |
| Reduction/InsideOutside | 4 | 4 | 4 | 4 |
| Reduction/Layers | 4 | 4 | 3 | 4 |
| Reduction/IndexBound | 5 | 5 | 4 | 5 |
| Reduction/LemmaS0 | 3 | 3 | 2 | 3 |
| Explore/Induced | 4 | 3 | 4 | *3* |
| Explore/InducedSeries | 3 | 2 | 4 | *3* |

Cross-file fixes:
- **One hypothesis bundle.** `(hm : P.Monic) (hu : IsUnit (P.coeff 0)) (hc : ∀ β ∈ rts P, ‖β‖ ≠ 1)` is
  repeated in ~25 signatures, and LemmaS0/IndexBound switch to `(hP) (hu) (hr)`. Introduce
  `structure Config P` (admissible, unit, not reciprocal) with derived fields `.monic`, `.noCircle`,
  `.coeff0_ne`, and one `variable` block per file.
- **Name the recurring terms:** `firstCoeff`, `signedBlaschke`, `NoCircleRoot`, `ConjClosed`,
  `house`, `plastic`.
- **Calculus out of Arith/Explore:** everything about `eulerDeriv`/`logCoeff` of generic series goes to
  `Schur/LogCoeff.lean`.
- **Dead names** (no user anywhere in `lean/`): `exists_house`, `one_le_house`, `logMahler_pos`,
  `log_lt_of_lt_theta_rpow`, `coeff_recipRatio_of_lt`, `insideTrace_eq_neg_outsideTrace`,
  `coeff_zero_blaschkeIn_eq_coeff_zero_blaschkeOut`, `coeff_blaschkeIn_eq_of_lt`,
  `sinh_logMahler_ge`, `skewTrace_eq_layer_difference`, plus both Explore endpoints. The last three are
  results, so they need a consumer or a place in the statement file.
- **`logCoeff` is misnamed** for the whole tree: it is the coefficient of z g′/g, i.e. n·[z^n] log g.
  `logDerivCoeff` would make `S_m = m·a_m` and `m ≤ |S_m|` readable without explanation.

### Part B: mismatches with explain/{Statement-Basic, Arith, Reduction, Explore.Induced}.md

Each item is a clarity defect: the code did not tell me what the author intended, or said something else.

1. **θ is fixed in the md, free in the code.** The md says `BoydIneq θ P` uses "θ the real root of
   θ³ = θ + 1". In `Statement.lean` θ is an arbitrary real. I could only guess it from Theta.lean.
2. **`logMahler` "for a unit is log M(P)".** The code's definition is log M(P) for every *monic* P; the
   unit condition matters only for the inside product (`prod_norm_insideRoots`). The md attaches the
   condition to the wrong fact. (This is an md defect.)
3. **`ProvedRow` "lists the rows the project has proved"; "CrossCheck/R2 proves they agree".** No graded
   file proves anything about `ProvedRow`, and `Statement.lean` contains no theorem. Cold, I could not
   tell what was proved. The intended statement (ProvedRow ⇒ BoydIneq) lives outside the file named
   Statement.
4. **"P*(β) = β^d conj P(β) (Basic/Reverse)".** The lemma is `aeval_reverse_of_norm_eq_one` in
   `Basic/ComplexEval.lean`, not Basic/Reverse.
5. **`log_lt_of_lt_theta_rpow` and "L0 = 0.4218070".** The md says it serves the certificate rows; the
   lemma has no user in `lean/` and its G and L are anonymous. I guessed G = house^d correctly but
   could not see the purpose.
6. **"x > 0 when the house is > 1" (`logMahler_pos`).** Matches, but the lemma is unused, and the
   Reduction md takes "x = log M(P) > 0" as a standing assumption that no Reduction file states or uses.
7. **`skewTrace` = "logarithmic coefficients S_n with z f′/f = Σ S_n z^n".** I read the same, but only
   after looking up `logCoeff` in Schur: the name `logCoeff` suggests [z^n] log f = S_n/n. The md needs a
   paragraph ("Why the factor m and not 1") to repair what the name breaks.
8. **"necklace (Dold) congruence", "Insight A1".** Nothing in the code points to the companion matrix
   or to traces; the name `skewTrace` is the only hint, and it is explained only by
   `skewTrace_eq_skewPowerSum` two files later.
9. **The md cites `logCoeff_add_X_pow_mul`**, which is `private` in Schur/LogCoeff; the public names are
   `..._of_lt` and `..._self`.
10. **"This one lemma is used three times".** Correct; nothing in the code signals it (the three uses
    are in Splitting and twice in InsideOutside). Fine.
11. **The physical picture (media, layers, echo, surface reflection, time steps).** `layerIn`,
    `echoSeries` match; "surface reflection e^{−x}" corresponds to `layerIn_zero`, which I read only as
    "γ_0 = 1/M". The picture is not recoverable from the code alone; the names are suggestive but the
    md is needed. This is acceptable for a paper, but `outsidePoly` actively contradicts it (its roots
    are inside the disc: the md says "reflected outside roots", the name omits "reflected").
12. **"Both have constant term e^{−x} (stated first: this is what the sign normalisation is for)".**
    The code states `coeff_zero_blaschkeIn` first, as the md says, but never states "the sign
    normalisation makes c(0) > 0"; I inferred it from `coeff_zero_signed_blaschke`. Fine.
13. **"No echo is stronger than a perfect mirror allows" / "|a_m| ≤ 4 sinh x needs no affine law".**
    Matches my reading. But the md presents `skewTrace_eq_layer_difference` as "the second view" used
    by the certificate rows via `schurHyp_from_clean`; in the graded code it has no consumer, and its
    consumer is the pair `insideTrace_affine`/`neg_outsideTrace_affine`, not the difference. Cold, I
    could not tell which of the three affine theorems was the export.
14. **`sinh_logMahler_ge` "M(P) ≥ (1+√17)/4, 97% of Smyth".** I derived the same number; the code does
    not state the M-form and the theorem is unused. The md's highlight is invisible in the code.
15. **Explore md: "q ≥ 1", "covering".** The code uses `0 < q` and `expand`; the word "covering" is
    nowhere. The md's claim that the factor m "is a covering degree" is stronger than the code: the code
    proves equivariance (m and S_m both scale by q), not that m arises as a covering degree for a
    primitive P. Overclaim.
16. **Explore md, point 2: "induced P for k = 4, 5 are covered by the proved rows k = 1, 2".** Not in
    the code: admissibility of Q is not proved (the md admits this) and `ProvedRow`'s `d ≤ 31` and
    `d ≥ 44/75` conditions are not covering-invariant, which the md does not discuss. For k = 4 with
    q = 2, k(Q) = 2 is covered unconditionally, so the conclusion holds for those, but the code does
    not show it.
17. **"Lemma S0 and the index bound are covering-invariant".** No theorem in the Explore files states
    this; it is a consequence of the stated scalings that the reader must assemble.

**Overall.** The R2 configuration chain (RootPolys → InsideOutside → Layers → IndexBound → LemmaS0) is
readable cold and mathematically clear: I recovered c_in = f·c_out, the shared m layers, the index bound
m ≤ min(k, d − k) and |a_m| ≤ 4 sinh x without the md. The main clarity debts are: (a) `Statement.lean`
states no theorem and leaves θ free; (b) `logCoeff`'s name is off by the factor n, which is exactly the
factor the quantisation is about; (c) no hypothesis bundle and no names for `firstCoeff` /
`signedBlaschke`; (d) generic calculus sits in Arith and Explore; (e) eleven dead or consumer-less
names, three of which are the headline results the md advertises.

## G1 round 3

Grader G1, 13 Dec 2026, re-grade after R1's round 3. Same method: I read the code first, then the
md. Files read: `Schur.lean`, every file in `Schur/` (including the new `LogDerivCalculus.lean`),
`Basic/Reverse.lean`, the new `Basic/ComplexEval.lean`, `Explore/Transfer.lean` and
`Explore/TransferLink.lean`. I also checked the statement lines of `Explore/Cayley.lean`, but only
to judge the Toeplitz claim in the md. `Rows/Smyth/*` is out of scope. I grepped `lean/` (Lean only)
for consumers and checked line lengths with a character-count `awk`. Read-only: no builds. A module
is done when every score is ≥ 4. For Transfer and TransferLink the fourth score is insight.

### R3-A. Cold reading of what changed

- **Chapter boundary.** `BlaschkeFactor` and `RealPart` are gone from `Schur/`. `Schur.lean` now
  imports exactly the chapter (Reverse, ComplexEval, ten Schur files, LogDerivCalculus, Toeplitz).
- **Line wrapping.** Every file in scope is ≤ 100 characters per line except three lines of the new
  `LogDerivCalculus.lean` (lines 11, 68, 93; 106–111 characters). One mid-term split survives in
  `Contraction.lean` lines 53–54 (`(hS : S ⊆` / `range N)`), in a private lemma.
- **Contraction.** It adds `isSchur_one`, so the monoid statement is now literally present.
- **Algorithm.** `inverseSchurStep_sub` moved to Affine, its only user. Otherwise unchanged.
- **Rigidity.** It is now `IsSchur.eq_of_schurParam_eq_of_le` with the hypothesis named `hunimod`.
  I read it immediately.
- **LogDerivCoeff** (renamed from LogCoeff). `logDerivCoeff g n = [zⁿ](z g′/g)`. The new name says
  exactly what it is: the coefficient of the logarithmic derivative, not of log g. Same content.
- **LogDerivCalculus (new).** It contains:
  - `eq_of_logDerivCoeff_eq`: a series is determined by its constant term and its log-derivative
    coefficients. Proof: Newton recursion with strong induction.
  - `geomTail ρ = Σ_{n≥1} ρⁿzⁿ`, with `eulerDeriv_one_sub`: the log-derivative of 1 − ρz is −geomTail ρ.
  - `eulerDeriv_X_sub`: the log-derivative of z − ρ is −geomTail(1/ρ).
  - `eulerDeriv_multiset_prod`: the product rule for log-derivatives.
  - `eulerDeriv_map` (ℝ → ℂ).
  - `eulerDeriv_expand`, `expand_inv`, `logDerivCoeff_expand`: substituting z ↦ z^q scales the
    log-derivative coefficients by q on multiples of q and gives 0 elsewhere.

  Reading cold, these are the tools for power sums of roots (ℓ_n = −Σ αⁿ) and for the z^q
  substitution. **[GUESS]** The consumers are the root-sum and induced-series files. A grep confirms
  `Arith/RootSums`, `Reduction/InsideOutside` and `Explore/InducedSeries`. Nothing in the Schur
  chapter itself uses this file.
- **Affine.** It now holds `inverseSchurStep_sub` and `schurOfParams_succ_snoc` (moved from
  TransferLink). The rest is renamed (`logDerivCentre`, …), and the content is unchanged.
- **Blaschke.** It now holds `constantCoeff_reverse_coe`, its only user. Unchanged otherwise.
- **Basic/Reverse.** It now contains only generic reversal: map, X − a, ∏(X − a), degree and
  involution when P(0) ≠ 0, and `irreducible_reverse` generalized to any domain with
  `IsUnit P.leadingCoeff`. One idea, clean statements.
- **Basic/ComplexEval (new).** Contents:
  - `aeval_reverse_eq_pow_mul_aeval_inv`, for any `[CommRing R] [Algebra R ℂ]`.
  - `aeval_conj`, with an auto-param `hreal` (the algebra map lands in real numbers), discharged by
    `simp` for ℝ and ℤ. The auto-param is unusual but effective: one lemma serves both ℝ and ℤ.
  - `aeval_reverse_of_norm_eq_one`, now *derived* from the two lemmas above in three lines.
  - `aeval_eq_lead_mul_prod` and `card_roots_map_complex`, for ℝ only.

  The two old versions of u*(z) = zⁿu(1/z) are merged.
- **Explore/Transfer.** It now has `Quad`, `layerQuad`, `transfer`, and the proved lemmas
  `Quad.det_mul`, `det_layerQuad`, `Quad.act_mul` (one hypothesis), `Quad.act_sub_act_zero` (act f −
  act 0 = det·f/(d(cf+d))), `constantCoeff_transfer_c_d` and `constantCoeff_transfer_a_b`. These are
  followed by the twelve `claim_*` Props, restated with `≠ 1` and `schurRadius`. `Explore.transmission`
  and `Explore.centreSeries` are deleted.
- **Explore/TransferLink.** Every claim is closed by a theorem of the same stem: `act_layerQuad`,
  `det_mul`, `det_layerQuad'`, `act_mul`, `act_sub_act_zero`, `transfer_at_zero`, `det_transfer`,
  `schur_unfold`, `head_is_centre`, `coeff_affine`, `centre_local` and `transfer_route`. The new
  insight theorems are:
  - `det_transfer`: det(transfer γ m) = z^m · schurRadius γ m;
  - `schurOfParams_sub_centreSeries_eq_det`: stack − centre = z^m · schurRadius · t / (d·(ct+d));
  - `slope_eq_schurRadius_mul`: the constant term of that quotient is schurRadius · t(0).

  Reading cold, **this is now the "why"**: the slope of the affine law is the determinant of the
  transfer matrix.

### R3-B. Scores

| Module | Read. | Decompl. | Naming | Paper (Insight) | Done? |
|---|---|---|---|---|---|
| Contraction | 4 | 5 | 5 | 5 | **done** |
| Mobius | 4 | 5 | 5 | 4 | **done** |
| Shift | 4 | 5 | 5 | 4 | **done** |
| Algorithm | 4 | 5 | 4 | 4 | **done** |
| Locality | 4 | 5 | 4 | 4 | **done** |
| Rigidity | 4 | 5 | 5 | 4 | **done** |
| LogDerivCoeff | 4 | 4 | 5 | 5 | **done** |
| LogDerivCalculus (new) | 3 | 3 | 4 | 3 | not done |
| Affine | 4 | 4 | 5 | 5 | **done** |
| SchurCohn | 4 | 4 | 5 | 4 | **done** |
| Blaschke | 4 | 5 | 5 | 5 | **done** |
| Toeplitz (unchanged) | 4 | 4 | 4 | 4 | **done** |
| Basic/Reverse | 4 | 5 | 5 | 4 | **done** |
| Basic/ComplexEval (new) | 4 | 4 | 4 | 4 | **done** |
| Explore/Transfer | 4 | 3 | 3 | 4 (I) | not done |
| Explore/TransferLink | 4 | 3 | 3 | 4 (I) | not done |

Reasons for scores below 5 (an unchanged score keeps its round-2 reason):
- Contraction R4: one mid-term split in the private `restrict` (lines 53–54).
- Algorithm N4: `IsSchur.isSchur_schurStep` / `isSchur_schurSeq` still stutter in dot notation.
- Locality R4 / N4: the `key` certificate in `schurStep_sub_dvd` is opaque, and the dvd form is
  still the primary statement.
- Rigidity P4: two statements, clean, but the induction proof is the only exposition.
- LogDerivCoeff D4: the Euler operator and the log-derivative coefficient share a file. That is
  acceptable.
- **LogDerivCalculus R3:** three lines over 100 characters, and `geomTail_mul` / `eulerDeriv_one_sub`
  read as computations rather than as the statement "log-derivative of 1 − ρz is −Σρⁿzⁿ".
  **D3:** a grab-bag of four unrelated tools: determination by log-coefficients, factor formulas
  over ℂ, the ℝ→ℂ map, and the z ↦ z^q substitution. It mixes ℝ and ℂ, and nothing in it is about
  Schur functions. **N4:** `expand_inv` is a generic Mathlib-sounding name for a specific lemma, and
  `eulerDeriv_one_sub` omits what is subtracted. **P3:** its consumers are in `Arith/`, `Reduction/`
  and `Explore/`, not in the chapter, so in a paper it would belong to a different section.
- Affine D4: it now has two homes for the same fact (the induction `schurOfParams_sub` here, and
  the determinant route in TransferLink). The sinh corollary is consumer-specific (round-2 reason).
- Basic/Reverse P4: a preliminaries list. That is fine for an appendix.
- ComplexEval D4: general-ring lemmas sit next to ℝ-only root factorization. N4: the auto-param
  `hreal` is clever but surprising, and `aeval_conj` is a name Mathlib may already use in another
  sense.
- **Explore/Transfer D3:** the file mixes proved theorems with twelve `claim_*` Prop definitions
  that the theorems now make redundant. The theorems are split between two files with no rule
  (`det_mul`, `det_layerQuad` and `act_sub_act_zero` are here; `det_transfer` and `act_layerQuad`
  are in Link). **N3:** see below.
- **Explore/TransferLink D3 / N3:** every fact exists twice, as `Quad.det_mul` + `det_mul`,
  `det_layerQuad` + `det_layerQuad'` (a primed name to dodge a clash), `Quad.act_mul` + `act_mul`, and
  `Quad.act_sub_act_zero` + `act_sub_act_zero`. Each claim, theorem and name triple says one thing three times.
  **I4:** see R3-C.

### R3-C. TransferLink, graded on insight

It is up from 3 to 4. The determinant picture is now a theorem chain: `det_layerQuad`, `Quad.det_mul`,
`det_transfer`, `Quad.act_sub_act_zero`, `schurOfParams_sub_centreSeries_eq_det` and
`slope_eq_schurRadius_mul`. A reader sees *why* the slope of the affine law is ∏(1−γ_j²): it is the
constant term of det/(d·(ct+d)), and d(0) = 1, c(0) = 0. This is the insight that was missing in
round 2.

It is not 5, for two reasons:
1. **The route does not carry weight.** `transfer_route : claim_transfer_route` is proved as
   `fun _ _ _ _ _ _ _ => ⟨det_transfer, head_is_centre, coeff_affine⟩`. It ignores all seven
   premises, and `head_is_centre` / `coeff_affine` are just Affine's induction theorems cited
   back. So the claim "these seven facts imply the affine law" is vacuously true and carries no
   information. The determinant formula is proved, but **nothing derives the chapter's affine law
   from it**. Two independent proofs of the same law (Affine's `schurOfParams_sub` induction and
   the determinant route) coexist without one being reduced to the other.
2. **`slope_eq_schurRadius_mul` restates its quotient by hand.** It writes the expression out
   instead of naming it, so the connection to `schurOfParams_sub_centreSeries_eq_det` is visible
   only by pattern matching.

### R3-D. Remaining fixes (code only)

1. **Transfer and TransferLink: merge them into one file `Explore/Transfer.lean`.**
   - Delete the twelve `claim_*` definitions and state each theorem directly, keeping one name per
     fact (`Quad.det_mul`, `det_layerQuad`, `Quad.act_mul`, `Quad.act_sub_act_zero`, `det_transfer`,
     `transfer_act`, …).
   - Remove `det_layerQuad'`, `det_mul`, `act_mul` and `act_sub_act_zero`.
   - If the claim ledger must stay for Explore bookkeeping, keep the claims in a separate
     `Explore/TransferClaims.lean` that only imports and cites.
2. **Make the route real.**
   - Derive `eq_centreSeries_add_X_pow_mul` (or `coeff_eq_centre_add_schurRadius_mul`) from
     `schurOfParams_sub_centreSeries_eq_det` + `slope_eq_schurRadius_mul` + `schurOfParams_schurParam`.
   - Then either replace Affine's `schurOfParams_sub` induction with this proof (moving `Quad` into
     `Schur/`), or keep both and state `theorem coeff_affine_via_transfer` with a proof that does
     not cite `coeff_eq_centre_add_schurRadius_mul`.
   - Restate `claim_transfer_route` so that its premises are actually used, or delete it.
3. **Name the transfer quotient.** Add `def transferQuot γ m t := C (schurRadius γ m) * t * (…)⁻¹`,
   state `schurOfParams_sub_centreSeries_eq_det` as `… = X ^ m * transferQuot γ m t`, and state
   `constantCoeff_transferQuot : constantCoeff (transferQuot γ m t) = schurRadius γ m * constantCoeff t`
   (replacing `slope_eq_schurRadius_mul`).
4. **LogDerivCalculus:** split or relocate it.
   - Keep `eq_of_logDerivCoeff_eq` in `LogDerivCoeff.lean` (it is the converse of Newton's recursion).
   - Move `geomTail`, `eulerDeriv_one_sub`, `eulerDeriv_X_sub`, `eulerDeriv_multiset_prod` and
     `eulerDeriv_map` to `Arith/RootSums.lean` (or `Arith/LogDerivFactors.lean`), their only consumer.
   - Move the `expand` lemmas next to `Explore/InducedSeries.lean`, their only consumer.
   - Rename: `eulerDeriv_one_sub` → `eulerDeriv_one_sub_C_mul_X`, `expand_inv` → `expand_inv_of_constantCoeff_ne_zero`.
   - Wrap lines 11, 68 and 93.
5. **Contraction:** re-wrap lines 53–54 of the private `restrict`.
6. **Algorithm:** fix the stutter: `IsSchur.isSchur_schurStep` → `IsSchur.schurStep_isSchur` (and
   similarly for `schurSeq`). Optional.
7. **ComplexEval:** optionally move `aeval_eq_lead_mul_prod` and `card_roots_map_complex` (ℝ-only, root
   factorization) into a `Basic/ComplexRoots.lean`, so that ComplexEval is purely coefficient-ring-generic.

### R3-E. Comparison with the revised explain/Schur.md

All seven round-2 mismatches are resolved:
- The determinant now exists.
- "At least N − 1" replaces "exactly".
- `isSchur_one` exists.
- Smyth exports are out of the chapter, and the md says no BoydClean file uses them yet.
- Toeplitz's N11 link is honestly marked unproved (`Explore/Cayley.lean` states it as a claim).
- Reverse / ComplexEval match their descriptions.
- Signs match.

New or remaining mismatches (clarity defects):
1. **"That is the affine law with slope schurRadius (`slope_eq_schurRadius_mul`)."** The md presents
   the transfer route as the reason for the affine law. In the code, the affine law is proved
   independently (Affine's induction), and `transfer_route` ignores its premises. The md's causal
   story is not the code's proof structure. Fix 2 above closes this.
2. **"Every `claim_*` … is closed by name."** This is true. But closing `claim_transfer_route` is
   vacuous (all premises unused), so "closed" overstates what was shown for that one claim.
3. **LogDerivCalculus is described as "R2's general Euler-operator lemmas".** The file also contains
   `eq_of_logDerivCoeff_eq` (a uniqueness theorem, not an Euler-operator lemma) and the z ↦ z^q
   substitution lemmas. The md does not name either, and it does not say that the file's consumers
   are outside the chapter.
4. **Basic/ComplexEval: "one statement u*(z) = zⁿu(1/z) for every coefficient ring".** This is
   accurate. "u(z̄) = conj u(z) for real coefficients" is accurate too, but it does not mention the
   auto-param mechanism (`hreal`). A reader of the md will not guess why `aeval_conj` takes an
   optional hypothesis. This is minor.
5. **Matches.** Every other section matches my cold reading exactly, including the new Locality
   wording, Rigidity's `hunimod`, Affine's location of `inverseSchurStep_sub`, and the Reverse
   generalization.

**Summary:** 13 of 16 modules are done. Not done:
- **LogDerivCalculus:** a new grab-bag file whose consumers live outside the chapter.
- **Explore/Transfer and Explore/TransferLink:** the determinant insight is now proved (insight 3 → 4),
  but every fact has two or three names, and the "route" does not derive the affine law.
  Merging the two files and making the route real (R3-D fixes 1–3) would finish both.

## G1 round 4

Grader G1, 13 Dec 2026, re-grade after R1's round 4. Same method: I read the code first, then the
md. Files read in full: `Schur.lean`, `Schur/LogDerivCoeff.lean`, `Schur/Contraction.lean` (the
re-wrap), the merged `Explore/Transfer.lean`, and the new `Arith/EulerDerivFactors.lean`. I also
checked: every file in `Schur/` and Basic/Reverse/ComplexEval for lines over 100 characters (a
character-count `awk`), that `Schur/LogDerivCalculus.lean` and `Explore/TransferLink.lean` are
gone, and where the z ↦ z^q lemmas went (grep). Read-only: no builds. A module is done when every
score is ≥ 4. For Transfer the fourth score is insight.

### R4-A. Cold reading of what changed

- **Schur/LogDerivCoeff.** It now ends with `eq_of_logDerivCoeff_eq`: a series with nonzero constant
  term is determined by its constant term and its log-derivative coefficients ℓ₁, ℓ₂, …. The proof
  is strong induction through Newton's recursion (`coeff_succ_eq_sum_logDerivCoeff`), so the file
  reads Newton's recursion → perturbation lemma → uniqueness. It is the natural converse placed
  right after the recursion it inverts. Clear without guessing.
- **Schur/LogDerivCalculus** is deleted. `Schur.lean` no longer imports it, and the chapter is now
  13 files plus the two Basic files.
- **Arith/EulerDerivFactors (new).** It contains `geomTail ρ = Σ_{n≥1} ρⁿzⁿ`, the log-derivatives
  of the linear factors 1 − ρz and z − ρ (`eulerDeriv_one_sub`, `eulerDeriv_X_sub`), the
  product rule over a multiset (`eulerDeriv_multiset_prod`), and `eulerDeriv_map` (ℝ → ℂ). One
  idea: log-derivatives of products of linear factors. It sits next to its consumer
  (`Arith/RootSums`). It imports `Schur/LogDerivCoeff` only to get `eulerDeriv`.
- **The z ↦ z^q lemmas** (`eulerDeriv_expand`, `expand_inv`, `logDerivCoeff_expand`) now live in
  `Explore/InducedSeries.lean`, their only consumer. That file is out of my scope.
- **Contraction.** The private `restrict` is re-wrapped. No line in scope exceeds 100 characters,
  and there are no mid-term splits left.
- **Explore/Transfer (merged).** One file, no `claim_*` definitions, one name per fact, in a
  readable order:
  - definitions: `Quad`, `one`, `mul`, `det`, `act`, `layerQuad`, `transfer`;
  - pure 2×2 algebra: `Quad.det_mul`, `Quad.act_mul` (only the inner denominator needs to be
    invertible), `Quad.act_sub_act_zero` (act f − act 0 = det·f/(d(cf+d)));
  - the Schur-specific layer: `act_layerQuad`, `det_layerQuad`, `det_transfer`
    (det = z^m·schurRadius), `constantCoeff_transfer_c_d`, `transfer_act`
    (transfer acts as `schurOfParams`);
  - the conclusion: `schurOfParams_sub_centreSeries_eq_det` (stack − centre =
    z^m·schurRadius·t/(d(ct+d))) and `constantCoeff_det_quotient` (its constant term is
    schurRadius·t(0)). Finally, the affine law is re-proved as
    `coeff_eq_coeff_centreSeries_of_lt_by_det` and `coeff_eq_centre_add_schurRadius_mul_by_det`.

  I checked the dependency claim cold: these two proofs use only the determinant chain,
  `schurOfParams_schurParam` and `schurOfParams_succ_snoc` (through `transfer_act`). They never
  use Affine's `schurOfParams_sub` or its coefficient theorems. **The route is now real.** The
  determinant multiplicativity *derives* the affine law, and its slope is visibly the determinant's
  scalar factor.

### R4-B. Scores

| Module | Read. | Decompl. | Naming | Paper (Insight) | Done? |
|---|---|---|---|---|---|
| Contraction | 4 | 5 | 5 | 5 | **done** |
| Mobius | 4 | 5 | 5 | 4 | **done** |
| Shift | 4 | 5 | 5 | 4 | **done** |
| Algorithm | 4 | 5 | 4 | 4 | **done** |
| Locality | 4 | 5 | 4 | 4 | **done** |
| Rigidity | 4 | 5 | 5 | 4 | **done** |
| LogDerivCoeff | 4 | 4 | 5 | 5 | **done** |
| Affine | 4 | 4 | 5 | 5 | **done** |
| SchurCohn | 4 | 4 | 5 | 4 | **done** |
| Blaschke | 4 | 5 | 5 | 5 | **done** |
| Toeplitz | 4 | 4 | 4 | 4 | **done** |
| Basic/Reverse | 4 | 5 | 5 | 4 | **done** |
| Basic/ComplexEval | 4 | 4 | 4 | 4 | **done** |
| Arith/EulerDerivFactors (new) | 4 | 4 | 4 | 4 | **done** |
| Explore/Transfer (merged) | 4 | 4 | 4 | 5 (I) | **done** |

**All 15 modules in scope are done.** Reasons for the new or changed scores (the unchanged rows
keep their round-3 reasons):
- Contraction R4: wrapping is fixed. The `coeff_bounds` nlinarith chain is still the only proof of
  the Schur bound, and it is opaque, though private.
- LogDerivCoeff: unchanged scores. Adding uniqueness makes the file a complete "log-derivative
  coefficients" section: definition, additivity, recursion, perturbation, uniqueness.
- EulerDerivFactors R4: short and clear, though `geomTail_mul` is a coefficient computation. D4:
  one idea, but the file depends on the Schur chapter just to get `eulerDeriv`, which is a
  power-series operator with no Schur content. N4: `eulerDeriv_one_sub` still omits what is
  subtracted (round-3 fix 4 rename not applied). P4: a clean lemma list for the root-sum section.
- Transfer R4: readable. The two quotient expressions are written out twice (see below). D4: pure
  2×2 algebra and the Schur link share one file, which is acceptable for an Explore module. N4: the
  `_by_det` suffix encodes the proof method in the name (acceptable for a deliberate second proof),
  and the quotient is still unnamed. **I5:** it now derives the affine law independently, and the
  structure of the file *is* the explanation: a layer has determinant z(1−γ²), determinants
  multiply, a Möbius difference is det over denominators, the denominator has constant term 1, so
  the slope is ∏(1−γ_j²).

### R4-C. Remaining fixes (optional polish; none blocks "done")

1. **Transfer:** name the quotient. Add
   `def detQuotient γ m t := C (schurRadius γ m) * t * ((transfer γ m).d * ((transfer γ m).c * t + (transfer γ m).d))⁻¹`.
   Then `schurOfParams_sub_centreSeries_eq_det : … = X ^ m * detQuotient γ m t`, and
   `constantCoeff_det_quotient` → `constantCoeff_detQuotient`. This removes the twice-copied
   expression (lines 87–88 and 95–96).
2. **Transfer:** decide the canonical proof. The file is now a complete, independent proof, so it
   could move from `Explore/` to `Schur/Transfer.lean`, with Affine's induction `schurOfParams_sub`
   either kept as the elementary proof or deleted. As long as both stay, the `_by_det` names are
   right.
3. **EulerDerivFactors / LogDerivCoeff:** move `eulerDeriv` and its five calculus lemmas into a
   small `Basic/EulerDeriv.lean` imported by both `Schur/LogDerivCoeff` and
   `Arith/EulerDerivFactors`. Then Arith no longer depends on the Schur chapter for a generic
   operator.
4. **EulerDerivFactors:** rename `eulerDeriv_one_sub` → `eulerDeriv_one_sub_C_mul_X`, and
   `eulerDeriv_X_sub` → `eulerDeriv_X_sub_C`.
5. **Carried over (optional):** the Algorithm dot-notation stutter `IsSchur.isSchur_schurStep`
   (round-3 fix 6), and splitting ComplexEval's ℝ-only root factorization into its own file (round-3
   fix 7).

### R4-D. Comparison with the revised explain/Schur.md

The round-3 mismatches are resolved:
1. **Causal story vs proof structure:** resolved. The md now calls Affine the strict proof (an
   induction) and Transfer "an independent second view". It claims that the `_by_det` theorems
   "never use Affine's induction (`schurOfParams_sub`)", which I verified independently against
   the code. It also states precisely what each proof explains: the determinant explains *why* the
   slope is a product, while the induction only shows *that* it is.
2. **Vacuous `transfer_route`:** resolved. The route claim and all `claim_*` Props are gone, so
   nothing is closed vacuously.
3. **LogDerivCalculus mis-description:** resolved. The uniqueness theorem is described in the
   LogDerivCoeff section, matching its new home. The factor lemmas are out of the chapter, and the
   z ↦ z^q lemmas are in `Explore/InducedSeries`.

Remaining mismatches (all minor clarity defects):
1. **Stale header.** The md still says "revision 3 after grader G1 round 2", but it describes
   round-4 code (merged Transfer, `_by_det`, uniqueness in LogDerivCoeff).
2. **Unnamed quotient.** The md speaks of "z^m·schurRadius·t/(a series with constant term 1)" as one
   object. The code has no name for it and writes it out twice (R4-C fix 1).
3. **`aeval_conj`'s auto-param `hreal`.** It is still unexplained in the md (carried over from
   round 3). A reader of the md cannot predict the optional hypothesis.
4. **Arith/EulerDerivFactors is not mentioned in Schur.md.** This is consistent with its being outside
   the chapter. I note only that the file imports `Schur/LogDerivCoeff`, so the chapter has a
   dependant the md does not list. The section that covers it presumably lives in `Arith.md`,
   which I did not read because it is out of scope.

**Summary:** every module in scope now scores ≥ 4 in all four columns, so the Schur chapter,
Basic/Reverse, Basic/ComplexEval, Arith/EulerDerivFactors and Explore/Transfer are **done**. The
transfer-matrix module reaches insight 5: the affine law is derived a second time from determinant
multiplicativity, independently of the induction. The remaining items are optional polish:
- name the determinant quotient;
- decide whether Transfer is promoted into `Schur/`;
- move `eulerDeriv` to Basic;
- two renames;
- the stale md header.

## G2 round 2

Grader G2, cold re-read after R2's fixes (R2.md status line only: "G2 FIXES APPLIED ~02:05"). Files
re-read in full: `Statement.lean`, `Basic/{EulerDeriv (new), RealRootPoly, Roots, Theta, UnitCircle}`,
`Arith/{EulerDerivFactors (new), LogSeries, ResultantLog (new), RootSums, Splitting}`,
`Reduction/{SignedBlaschke, RootPolys, InsideOutside, Layers, IndexBound, LemmaS0, LayerDifference
(new)}`, `Explore/Induced`, `Explore/InducedSeries`. Basic/Reverse and Basic/ComplexEval were out of
scope. `Arith/LogCoeffDetermines.lean` is gone; its lemma is now `eq_of_logDerivCoeff_eq` in
`Schur/LogDerivCoeff.lean`. Schur was opened only for name lookups; usage counts are from grep over
`lean/`. No builds. Notation as in round 1.

### R2-A. Cold reading of what changed

- **Statement.** It imports Theta. New: `NonReciprocalUnit P` (admissible ∧ P(0) unit ∧ ¬reciprocal)
  and `BoydOnProvedRows : Prop := ∀ P, Admissible P → ProvedRow P → BoydIneq plastic P`. So the file
  now states the theorem's shape and fixes θ = `plastic`. **[?]** No file in `lean/` proves
  `BoydOnProvedRows` (grep: Statement.lean only). Cold, I cannot tell whether it is proved, assumed or
  open.
- **Theta.** `exists_plastic` (IVT on [1, 2]), `plastic := choose`, `plastic_cube`, `eq_plastic`
  (any real root equals `plastic`: factor out (θ − plastic), the quadratic factor is > 0 for θ,
  plastic > 1). `rpow_three_halves_sq` is renamed and generic. The `log_lt_…` lemma is gone. The
  remaining lemmas still take `hθ` rather than talking about `plastic`; `eq_plastic` is the bridge,
  but it has no user.
- **Roots.** New: `NoCircleRoot`, `CircleFreeUnit` (monic, unit, no circle root),
  `coeff_zero_ne_zero_of_isUnit`. `logMahler_pos` moved out. `house` is still not a definition.
- **UnitCircle.** `reciprocal_of_common_root` now takes `hA : Admissible P`. New
  `NonReciprocalUnit.monic` and `.toCircleFreeUnit`, the bridge between the two bundles.
- **EulerDeriv (Basic).** z·d/dz on R[[z]]: coefficient formula, constant term 0, additivity, Leibniz,
  C ↦ 0, z^m ↦ m z^m. Clean and generic.
- **EulerDerivFactors (Arith).** `geomTail` and the Euler derivatives of (1 − ρz) and (z − ρ), the
  product rule over a multiset, and compatibility with ℝ → ℂ. This is the calculus part split out of
  RootSums.
- **LogSeries.** `firstCoeff P := [z^m] f` is defined and used everywhere.
  `constantCoeff_reverse_of_monic` now says `= 1`. Renamed: `recipRatio_sub_one_ne_zero`,
  `firstIndex_le_abs_skewTrace`. `skewTrace` = `logDerivCoeff` of f. The rename `logCoeff` →
  `logDerivCoeff` removes my round-1 defect: S_n = [z^n] z f′/f is now what the name says.
- **ResultantLog (new).** `sum_log_eq_log_prod`: Σ log x = log ∏ x for positive reals.
  `sum_log_norm_eval_nonneg`: for P monic and F ∈ ℤ[X] with no zero at the roots of P,
  Σ_{β} log|F(β)| ≥ 0, because ∏ F(β) = Res(P, F) is a non-zero integer. A clean, real idea, used by
  `Certificate/CertLemma.lean`. **[?]** Mathlib may already have the multiset log-product lemma
  (`Real.log_prod` is the Finset version).
- **RootSums.** `skewPowerSum_inv` moved here. The two coercion twins are merged into
  `coe_multiset_prod_map`. `logDerivCoeff_blaschke` is unchanged in substance: 75 lines, with `hmon`
  and `hc0` still proved inline.
- **Splitting.** `insideTrace_eq_neg_outsideTrace` is gone. `logDerivCoeff_recipRatioReal` (rfl) is
  named. `constantCoeff_blaschke_ne_zero` is still here, and line 42 still has the inline
  `h0 : P.coeff 0 ≠ 0` proof instead of `coeff_zero_ne_zero_of_isUnit`.
- **SignedBlaschke.** `signedBlaschke u` is a definition. All statements are about it.
- **RootPolys.** `outsidePoly` → `reflectedOutsidePoly`. Hypotheses use `CircleFreeUnit`.
- **InsideOutside.** Everything takes `hP : CircleFreeUnit P`.
  `coeff_zero_blaschkeIn_eq_coeff_zero_blaschkeOut` is now used inside `blaschkeIn_eq_recipRatio_mul`.
- **Layers.** `layerIn`/`layerOut` are `abbrev`s. `echo_coeff` →
  `coeff_firstIndex_blaschkeIn_sub_blaschkeOut`. `abs_layer{In,Out}_depth` are symmetric names.
  `layers_shared` now goes through `coeff_blaschkeIn_eq_of_lt` + `schurParam_eq_of_coeff_eq`, so
  both lemmas have a use.
- **IndexBound.** Takes `NonReciprocalUnit`. `index_bound` is not renamed; `HasDepth` is not
  introduced.
- **LemmaS0.** `one_le_firstIndex'` (primed wrapper), `four_sinh_eq` (4 sinh x = 2(1 − e^{−2x})/e^{−x}),
  `abs_firstCoeff_le_four_sinh`, `abs_skewTrace_firstIndex_le` (was `lemma_S0`), `sinh_logMahler_ge`,
  and `logMahler_pos` (x > 0 for every non-reciprocal unit, derived from sinh x ≥ 1/4). Deriving
  positivity of the Mahler measure from the Schur bound reads well.
- **LayerDifference (new; the affine route split off).** `sharedRadius P = ∏_{1≤j<m}(1 − γ_j²)`;
  `sq_layerIn_ne_one`; the affine pair `insideTrace_firstIndex_eq_affine` /
  `neg_outsideTrace_firstIndex_eq_affine` (same centre `logDerivCentre`, last parameter γ_m^in vs
  γ_m^out); `skewTrace_eq_layer_difference`; and the new consequence
  `abs_skewTrace_firstIndex_le_sharedRadius`: |S_m| ≤ 4m sinh x · R. **[?]** R ≤ 1 is not stated, so
  the file never says that this sharpens `abs_skewTrace_firstIndex_le`.
- **Explore/Induced.** Unchanged: the two parallel inductions are still there, and
  `admissible_of_expand` is still missing.
- **Explore/InducedSeries.** The generic lemmas are grouped in a `section Expand` at the top but
  still live in the Explore file. `reverse_expand` is still a 40-line `revAt` case split.

### R2-B. Scores (round 1 → round 2)

| File | Read. | Decompl. | Naming | Paper / *Insight* |
|---|---|---|---|---|
| Statement | 4 → 4 | 3 → 3 | 2 → 3 | 2 → 3 |
| Basic/EulerDeriv (new) | 5 | 5 | 5 | 5 |
| Basic/RealRootPoly | 4 → 4 | 4 → 4 | 4 → 4 | 4 → 4 |
| Basic/Roots | 4 → 4 | 3 → 4 | 3 → 3 | 3 → 4 |
| Basic/Theta | 5 → 5 | 4 → 4 | 3 → 4 | 4 → 4 |
| Basic/UnitCircle | 4 → 4 | 4 → 4 | 4 → 4 | 4 → 4 |
| Arith/EulerDerivFactors (new) | 4 | 4 | 4 | 4 |
| Arith/LogSeries | 4 → 4 | 4 → 4 | 3 → 4 | 4 → 4 |
| Arith/ResultantLog (new) | 4 | 4 | 4 | 4 |
| Arith/RootSums | 3 → 3 | 3 → 4 | 3 → 4 | 3 → 3 |
| Arith/Splitting | 4 → 4 | 3 → 3 | 4 → 4 | 4 → 4 |
| Reduction/SignedBlaschke | 4 → 4 | 3 → 4 | 3 → 4 | 3 → 4 |
| Reduction/RootPolys | 4 → 4 | 3 → 4 | 3 → 4 | 4 → 4 |
| Reduction/InsideOutside | 4 → 4 | 4 → 5 | 4 → 5 | 4 → 5 |
| Reduction/Layers | 4 → 4 | 4 → 4 | 3 → 4 | 4 → 4 |
| Reduction/IndexBound | 5 → 5 | 5 → 5 | 4 → 4 | 5 → 5 |
| Reduction/LemmaS0 | 3 → 4 | 3 → 4 | 2 → 4 | 3 → 4 |
| Reduction/LayerDifference (new) | 4 | 4 | 4 | 4 |
| Explore/Induced | 4 → 4 | 3 → 3 | 4 → 4 | *3 → 3* |
| Explore/InducedSeries | 3 → 3 | 2 → 3 | 4 → 4 | *3 → 3* |

The Reduction chain is now paper-ready modulo small items. Statement and the two Explore files
improved least.

### R2-C. Remaining fixes (code only)

1. **Statement:** `BoydOnProvedRows` is a `def … : Prop` with no proof anywhere in `lean/`. Either
   prove it in an assembly file named in the import graph, or rename it so its status is visible
   (`BoydOnProvedRowsStatement`), or turn the trusted program inputs into explicit hypotheses of a
   theorem. `rts`/`kIn` are still not renamed. `NonReciprocalUnit` lives in Statement but its API
   lives in UnitCircle: move the structure next to its API, or move `.toCircleFreeUnit` up.
2. **Theta:** state `one_lt_plastic`, `plastic_rpow_three_halves_lt_two` about `plastic` (via
   `eq_plastic`) so `eq_plastic` has a user, or drop it.
3. **Roots:** `coeff_zero_ne_zero_of_isUnit` duplicates Mathlib's `IsUnit.ne_zero`; delete it.
   `house` is still not a definition (the `β₀`/`hmax` pattern remains in four statements).
   `logMahler_le` still reproves `card out + k ≤ d` inline.
4. **Splitting:** line 42, use `coeff_zero_ne_zero_of_isUnit` (or `hu.ne_zero`). Move
   `constantCoeff_blaschke_ne_zero` to `Schur/Blaschke.lean`, then use it in RootSums' `hc0`.
5. **RootSums:** extract `hmon` (shared with `realRootPoly_monic`) and `hc0`; the proof would drop
   to about 40 lines.
6. **EulerDerivFactors:** these are ℂ[[z]] calculus facts. `Basic/` (beside `EulerDeriv`) fits better
   than `Arith/`.
7. **LogSeries:** `coeff_firstIndex_ne_zero` states `firstCoeff P ≠ 0`; rename it to
   `firstCoeff_ne_zero`. Its hypotheses `(hm hu hr)` are exactly `NonReciprocalUnit` minus
   irreducibility; use a bundle or keep it, but `one_le_firstIndex'` in LemmaS0 only exists to bridge
   the two styles. Make the bundle version the unprimed one.
8. **LemmaS0:** `four_sinh_eq` is a real-analysis identity; move it to Theta or a small `Basic/Hyp`.
9. **LayerDifference:** add `sharedRadius_le_one` and derive `abs_skewTrace_firstIndex_le` from
   `abs_skewTrace_firstIndex_le_sharedRadius`, or state the comparison. The cast
   `show schurParam (blaschkeOut P) j = layerIn P j from …` (line 41) survives the `abbrev`; restate
   `logDerivCoeff_eq_logDerivCentre_add_sinh_mul`'s product with `layerOut` to remove it.
10. **IndexBound:** `index_bound` → `firstIndex_le_min_depths` (or similar).
11. **Explore/Induced:** one `filter_bind_nthRoots` lemma instead of two inductions;
    `admissible_of_expand`.
12. **Explore/InducedSeries:** move `section Expand` and `reverse_expand`/`coe_expand` to
    `Schur/LogDerivCoeff.lean` and `Basic/Reverse.lean`.

### R2-D. Mismatches with the current explain md files (all dated 01:54)

1. **Statement-Basic.md:** "its proof … is assembled by the rows (Rows/*) and the certificate rows".
   No Lean file proves `BoydOnProvedRows`. Cold, the code does not show this assembly. Either the md
   overstates or the assembly theorem is missing.
2. **Statement-Basic.md:** "Every row theorem takes θ³ = θ + 1, which by `eq_plastic` means
   θ = plastic." `eq_plastic` has no user, so the code does not make this link; a reader must make it.
3. **Statement-Basic.md:** `logMahler` "for every monic P is log M(P)" is now correct (round-1 item 2
   fixed). `aeval_reverse_of_norm_eq_one` is now cited in Basic/ComplexEval (round-1 item 4 fixed).
4. **Arith.md** does not mention `Arith/ResultantLog.lean`, a new file with a real idea (the
   resultant makes Σ log|F(β)| ≥ 0). It also does not mention that its consumer is the certificate
   (CertLemma). Undocumented file.
5. **Arith.md** names `Arith/EulerDerivFactors` only in passing and does not mention
   `Basic/EulerDeriv`. Minor.
6. **Reduction.md, InsideOutside section:** "c_out = σ′·outsidePoly/outsidePoly*". The code name is
   now `reflectedOutsidePoly` (the RootPolys section of the same md is updated). This is a stale name.
7. **Reduction.md:** the "Witt-vector ghost map" reading of `eq_of_logDerivCoeff_eq` is nowhere in the
   code. Acceptable commentary, but nothing in the names points to it.
8. **Reduction.md, LayerDifference:** "sharpens Lemma S0 by the transmission factor R ≤ 1". R ≤ 1 is
   not a lemma, and no theorem relates the two bounds (R2-C item 9).
9. **Reduction.md:** "x = log M(P) > 0" as a standing assumption is now proved (`logMahler_pos`,
   LemmaS0), and its consumer (`Rows/Pisot/Row.lean`) exists. Round-1 items 6 and 14 are fixed.
10. **Reduction.md:** the affine pair is "the export used by … `schurHyp_from_clean`". Confirmed by
    grep (CrossCheck/R2 uses both names). Round-1 item 13 is fixed.
11. **Explore.Induced.md, "Not done":** cites `eq_of_logCoeff_eq` and `logCoeff_expand`. These are
    now `eq_of_logDerivCoeff_eq` and `logDerivCoeff_expand`. Stale names.
12. **Explore.Induced.md:** the overclaim of round 1 (items 15 to 17) is withdrawn: "Equivariance, not
    more"; the degree bookkeeping of `ProvedRow` and the missing `admissible_of_expand` are stated.
    It now matches the code.

**Summary.** Most round-1 fixes landed: the `logDerivCoeff` rename, `firstCoeff`, `signedBlaschke`,
`reflectedOutsidePoly`, the two hypothesis bundles, `plastic`, the LemmaS0/LayerDifference split,
statement-shaped names, and the dead names now used or removed. Still open:
- the unproved `BoydOnProvedRows`;
- `house` and `rts`/`kIn` naming;
- RootSums' long proof;
- generic lemmas in Explore/InducedSeries;
- the Explore/Induced duplication and admissibility transfer;
- three stale or missing md references (outsidePoly, logCoeff names, ResultantLog).

## G1 round 5: Certificate

Grader G1, 13 Dec 2026. Same method: I read all the code first, then wrote the scores and the
code-only fixes, and only then read `explain/Certificate.md`.

Files read in full:
- `Certificate.lean` and all ten files in `Certificate/`;
- `Schur/SchurCohnTest.lean`, `Basic/EulerDeriv.lean`, `Arith/ResultantLog.lean`;
- the moved `Schur/Transfer.lean`.

For context I looked up, without grading them, the definitions these files use: `outsideTrace`,
`skewPowerSum`, `kIn`, `logMahler`, `NoCircleRoot`, and the `_of_abs_lt` variants in SchurCohn. I
grepped `lean/` for consumers and checked line lengths with a character-count `awk`; no line in
scope exceeds 100 characters. Read-only: no builds.

### R5-A. Cold reading, file by file (import order)

**WeakDuality.** `weak_duality`: R is a multiset, and potential, bound and statistic are functions
into ℝ. Suppose w > 0, potential(β) ≤ bound(β) − w·statistic(β) for every β ∈ R, and
Σ potential ≥ 0. Then w·Σ statistic ≤ Σ bound. The proof is three lines. This is LP weak duality
in its purest form. The name fits and there is nothing to guess.

**Arith/ResultantLog.**
- `sum_log_eq_log_prod`: a sum of logarithms of positive reals is the logarithm of their product.
  It is generic.
- `sum_log_norm_eval_nonneg`: for monic P ∈ ℤ[X] and F ∈ ℤ[X] nonzero at every root of P,
  Σ_β log|F(β)| ≥ 0. Proof: ∏ F(β) = Res(P, F), which is a nonzero integer, so its absolute value
  is at least 1.

This is the "energy ≥ 0" input. It is clear. The equality Σ log|F(β)| = log|Res| is used but not
stated.

**StripMaxPrinciple.**
- `norm_periodic_zsmul`: a function whose norm is 2πi-periodic is also invariant under integer
  multiples of 2πi.
- `bounded_on_strip_of_periodic`: a continuous function of this kind is bounded on a vertical strip.
  Proof: compactness of one period rectangle.
- `norm_le_one_on_strip`: if H is entire, has 2πi-periodic norm, and |H| ≤ 1 on both edges of the
  strip a ≤ Re w ≤ b, then |H| ≤ 1 inside. Proof: Phragmén–Lindelöf on vertical strips, with
  growth bound 0.

One idea, and well named.

**AnnulusMax.**
- `re_sinh_term`: Re(e^{nw} − e^{−nw}) = 2 sinh(n Re w) cos(n Im w).
- `outer_annulus_bound`: on the strip 0 ≤ Re w ≤ τ, the function
  H = F(e^w)·exp(N·sig·(e^{nw} − e^{−nw})/τ − N·a − N·lam·w/τ)
  has norm ≤ 1 on both edges, given the unit-circle bound (h0) and the edge-τ bound (h1). The
  strip lemma then gives the bound inside.
- `inner_annulus_bound` is the same on −ℓ ≤ Re w ≤ 0, with the weight exp(−N·w0 + N·w1·w). It uses
  w1 ≤ 0 and ℓ ≤ Lam.

**[GUESS]** The extra term N·sig·(e^{nw} − e^{−nw})/τ is the harmonic function whose value at a root
β = e^w is N·sig·Re(βⁿ − β⁻ⁿ)/τ, i.e. the statistic. This is confirmed downstream (RootBounds). The
mathematics is two applications of the maximum principle, but the proofs are mostly hand-held
`exp` algebra (`hsplit`, `hsplit2`, …).

**RadialMono.**
- `mul_cosh_sub_sinh_monotoneOn`, `sinh_div_self_le_sinh_div_self`, `one_le_sinh_div_self`:
  sinh(y)/y is increasing on y > 0 and is ≥ 1.
- `norm_radial_sub_le`: for |ζ| = 1 and 1 ≤ r ≤ r′, |r e^{iθ} − ζ| ≤ |r′ e^{iθ} − ζ|.
- `norm_eval_radial_mono`: if every root of F lies on the unit circle, |F| is non-decreasing along
  rays outside the disc.

These are two unrelated facts, one about real sinh and one about polynomials, sharing a file. Cold,
I can tell why they are together only after reading RootBounds: both serve to replace the circle
of radius e^τ by a single outer circle R1.

**CertData.**
- `CertData` is 13 fields: n, sig, d0, a, lam, w0, w1, R1, r2, Lam, kap (all ℝ, except n), N : ℕ,
  and F : ℤ[X]. `Fc` is F over ℂ.
- `CertValid L0 C` has 15 fields, in this order:
  - side conditions: N > 0, sig = ±1, n ≥ 1, F ≠ 0, all roots of F on the unit circle, d0 > 0;
  - radii: e^{L0/d0} ≤ R1, 0 < r2 ≤ e^{−L0}, log(1/r2) ≤ Lam;
  - a parameter bound: sinh(nL0/d0)/(nL0/d0) ≤ kap, and w1 ≤ 0;
  - **three circle bounds, each for all θ**:
    - `onUnitCircle`: |F(e^{iθ})| ≤ e^{N·min(a, w0)};
    - `onOuterCircle`: |F(R1 e^{iθ})| · e^{N·2n(kap·max(0, c) − max(0, −c))} ≤ e^{N(a + lam)}, where
      c = sig·cos(nθ);
    - `onInnerCircle`: |F(r2 e^{iθ})| ≤ e^{N(w0 + w1·Lam)}.
- `certBound lam L0 a w0 w1 k s x = lam·x + L0·max(0, a(1 − ks) + s(k·w0 + w1·x))`.
- `potential β = log|F(β)|/N`.
- `CertValid.eval_ne_zero`: F has no zero off the circle.

Cold, I could not tell from this file what `a`, `lam`, `w0`, `w1`, `Lam` or `kap` *mean*. `lam`
and `Lam` differ only in case. The outer-circle weight `2n(kap·max(0,c) − max(0,−c))` is
unexplained until RootBounds shows it is an upper bound for sig·2 sinh(nτ) cos(nθ)/τ.

**RootBounds.**
- `outerEdge_bound_of_onOuterCircle`: the three-step chain (radial monotonicity e^τ ≤ R1, then
  sinh(nτ)/(nτ) ≤ kap, then the case split on the sign of c) turns `onOuterCircle` into the
  edge-τ hypothesis of `outer_annulus_bound`.
- `outsideRoot_bound`: for 1 < |β| ≤ e^τ,
  sig·Re(βⁿ − β⁻ⁿ) ≤ τ·a + lam·log|β| − τ·potential(β).
- `insideRoot_bound`: for r2 ≤ |β| < 1, potential(β) ≤ w0 + w1·(−log|β|).
- Then the definitions `certStatistic` and `certBudget`, which are piecewise in |β| ≷ 1. They appear
  *after* the lemmas.
- `CertValid.potential_le_budget`: for |β| ≠ 1 in the allowed radii,
  potential β ≤ certBudget − (1/τ)·certStatistic. This is the exact shape `weak_duality` asks for.
  It does not mention P.

**CertLemma.**
- Helpers: `re_multiset_sum`, `sum_neg_log_norm_insideRoots` (Σ_inside −log|β| = log M(P)),
  `sum_split_by_circle`.
- `cert_lemma`. Hypotheses: P admissible, P(0) a unit, no circle roots, β₀ the house root,
  d·log|β₀| < L0, and d0 ≤ d. Conclusion: sig·O_n(P) ≤ certBound(lam, L0, a, w0, w1, kIn P, 1/d,
  log M(P)). Proof:
  1. `hroot`, the per-root budget, from `potential_le_budget` with τ = log|β₀|. The inside radius
     condition comes from −log|β| ≤ log M ≤ L0.
  2. `henergy` from `sum_log_norm_eval_nonneg`.
  3. `weak_duality`.
  4. `hstat` and `hbound` evaluate the two sums.
  5. The last 20 lines trade τ for L0/d via τ < L0/d and the positive-part trick.

**Corner.** It contains generic max-of-affine lemmas (`affine_le_max_ends`, `max2_affine_le_max_ends`,
`mul_max_zero`). Then `certBound_le_max_ends_s` and `_x`: certBound on an interval in s, or in x, is
at most the max of its endpoint values. `cornerMax` is the max over the four corners, and
`certBound_le_cornerMax` holds on a box. Clear.

**CellBound.**
- `abs_re_pow_sub_inv_pow_le`: |Re(βⁿ − β⁻ⁿ)| ≤ 2 sinh(n log|β|).
- `abs_outsideTrace_le`: the trivial bound |O_n| ≤ 2n·log M·sinh(y)/y.
- `outsideTrace_le_cell_bound`: on a cell s ∈ [s1, s2], x ∈ [x1, x2], suppose
  `hchoice` = (2n·x2·shc ≤ Bcell) ∨ (∃ valid certificate C with matching n and sig, s2·d0 ≤ 1, and
  cornerMax ≤ Bcell). Then sig·O_n ≤ Bcell.

This is the soundness of a computed cell value. I understood it, but `Bcell`, `shc` and the
anonymous disjunction carry the meaning only through position.

**Annulus.**
- `dilate ρ u = u(ρX)`.
- `PassesSchurCohnTest u`: u ≠ 0 and every Schur–Cohn parameter before the degree has modulus
  < 1. It implies RootsInDisc.
- `norm_lt_of_dilate_rootsInDisc` (|z| < ρ) and `lt_norm_of_dilate_reverse_rootsInDisc`
  (|z| > 1/σ), combined in `roots_in_annulus`.

**This file has nothing to do with `AnnulusMax`**, despite the shared name, and nothing in the
certificate chain imports it except the umbrella. A grep finds `roots_in_annulus` used nowhere,
and `PassesSchurCohnTest` used only by `CrossCheck/R3`. Cold, I first assumed it fed `cert_lemma`'s
radius conditions. It does not.

**Schur/SchurCohnTest.** `rootsInDisc_of_abs_schurCohnParam_lt` is the *converse* Schur–Cohn
theorem: if all parameters before the degree have |γ_j| < 1, then all roots lie in the open disc.
The proof is by induction on the degree. It uses
(1 − γ²)u = z·step(u) + γ·step(u)* (`mul_one_sub_sq_schurCohnParam`) and the forward
`norm_reverse_le` on the step. It is a significant theorem and a clean proof. The statement exposes
the induction variable (`∀ n u, … u.natDegree = n → …`), the same plumbing shape I flagged for
`blaschke_isSchur_one` in round 1. The file name says "Test", but it holds a theorem.

**Basic/EulerDeriv.** `eulerDeriv` and its six calculus lemmas, extracted as round 4 suggested. It
is clean.

**Schur/Transfer (moved).** It is the round-4 file, now in `Schur/`, with the quotient named
(`detQuotient`, `constantCoeff_detQuotient`). It has no duplication. Both round-4 polish items
(name the quotient, promote the file) are done.

### R5-B. Key question: does CertValid read cold as "three pointwise budgets, then weak duality"?

**Partly. The argument reads that way; the structure does not.**

- *What works.* The three circle fields carry location names (`onUnitCircle`, `onOuterCircle`,
  `onInnerCircle`), and each is a ∀θ bound, i.e. a pointwise budget for |F| on a circle. The weak
  duality end is crisp: `cert_lemma` literally builds `hroot`, then `henergy`, then calls
  `weak_duality`. I recognized the LP pattern without help.
- *What blocks it.*
  1. The three budgets are 3 of 15 fields, placed last, after 12 side conditions of mixed kinds:
     nondegeneracy (`N_pos`, `F_ne_zero`), certificate shape (`roots_on_circle`, `sig_sign`),
     radii (`outerRadius_ge`, `innerRadius_le`), and parameter envelopes (`kap_ge`, `Lam_ge`,
     `w1_nonpos`). Nothing in the type separates "the three budgets" from "the side conditions".
  2. There are **four** stages, not two:
     - circle budgets (CertValid);
     - the maximum principle on two annuli (AnnulusMax via RootBounds);
     - the per-root budget `potential_le_budget`, which is the "pointwise" thing weak duality
       actually consumes;
     - weak duality.

     The word "pointwise" means "for each θ" in the first stage and "for each root β" in the third.
     The code is consistent; a reader of the slogan will be confused.
  3. The budgets' right-hand sides are in parameters whose names do not carry meaning
     (`a`, `lam`, `w0`, `w1`, `Lam`, `kap`), and `onOuterCircle`'s weight is an inline expression.

A reader gets "three budgets → max principle → per-root budget → weak duality" only by reading
RootBounds and CertLemma, not from CertValid.

### R5-C. Scores

| Module | Read. | Decompl. | Naming | Paper | Done? |
|---|---|---|---|---|---|
| Certificate/WeakDuality | 5 | 5 | 5 | 5 | **done** |
| Arith/ResultantLog | 4 | 4 | 4 | 4 | **done** |
| Certificate/StripMaxPrinciple | 4 | 5 | 4 | 4 | **done** |
| Certificate/AnnulusMax | 3 | 4 | 4 | 4 | not done |
| Certificate/RadialMono | 4 | 3 | 4 | 4 | not done |
| Certificate/CertData | 3 | 3 | 2 | 3 | not done |
| Certificate/RootBounds | 4 | 4 | 4 | 4 | **done** |
| Certificate/CertLemma | 3 | 3 | 4 | 4 | not done |
| Certificate/Corner | 4 | 4 | 4 | 4 | **done** |
| Certificate/CellBound | 4 | 4 | 3 | 4 | not done |
| Certificate/Annulus | 4 | 3 | 3 | 3 | not done |
| Schur/SchurCohnTest | 4 | 4 | 3 | 5 | not done |
| Basic/EulerDeriv | 5 | 5 | 4 | 4 | **done** |
| Schur/Transfer | 4 | 4 | 5 | 5 | **done** |

One-line reasons for scores below 5:
- ResultantLog R4 / D4 / N4 / P4: clean, but the generic `sum_log_eq_log_prod` sits in an Arith file,
  and the key equality Σ log|F(β)| = log|Res(P,F)| is not stated.
- StripMaxPrinciple R4 / N4 / P4: the floor arithmetic in `bounded_on_strip_of_periodic` is long, and
  `norm_periodic_zsmul` does not say "integer translates".
- **AnnulusMax R3:** both proofs are dominated by hand-split exponentials (`hsplit`, `hsplit2`, `hle`).
  The auxiliary function H is a `set` inside the proof instead of a named definition, so the
  "multiply F by an explicit harmonic weight" idea is not visible in any statement.
- **RadialMono D3:** sinh(y)/y monotonicity and radial monotonicity of |F| are unrelated facts.
- **CertData R3 / D3 / N2 / P3:**
  - 13 single-letter or cryptic fields, with `lam` vs `Lam` differing only in case;
  - CertValid mixes 12 side conditions with the 3 budgets;
  - `certBound` takes 8 positional reals;
  - `potential` sits in a "data" file.
- RootBounds R4: `certStatistic` / `certBudget` are defined after the lemmas that build them.
- **CertLemma R3 / D3:** `cert_lemma` is a 90-line proof containing four separable lemmas (the
  inside radius, the two sum evaluations, and the τ → L0/d step). Generic helpers (`re_multiset_sum`)
  and root-splitting helpers live here.
- Corner R4 / D4: three generic max-of-affine lemmas live in the certificate folder.
- **CellBound N3:** `Bcell`, `shc` and the anonymous `∨ ∃` in `hchoice` carry the meaning by
  position only.
- **Annulus D3 / N3 / P3:** the name collides with AnnulusMax. Its only theorem has no consumer.
  It is a Schur–Cohn corollary, not a certificate file.
- **SchurCohnTest N3:** "Test" names a procedure, but the file proves the converse theorem, and the
  statement exposes the induction variable n. P5: the theorem itself is paper-grade.
- EulerDeriv N4 / P4: `eulerDeriv` is fine. As a preliminaries list it is complete but small.
- Transfer R4 / D4: the 2×2 algebra and the Schur link share one file, which is acceptable.

### R5-D. Code-only fixes

1. **CertData: make the slogan structural.** Split `CertValid` into:
   - `CertShape C`: `N_pos`, `n_pos`, `sig_sign`, `F_ne_zero`, `roots_on_circle`;
   - `CertRadii L0 C`: `d0_pos`, `outerRadius_ge`, `innerRadius_pos`, `innerRadius_le`, `Lam_ge`,
     `kap_ge`, `w1_nonpos`;
   - `CircleBudgets C`: `onUnitCircle`, `onOuterCircle`, `onInnerCircle`, nothing else.

   Then `structure CertValid L0 C extends CertShape C, CertRadii L0 C, CircleBudgets C`. Also define
   `outerWeight C θ := 2 * C.n * (C.kap * max 0 c - max 0 (-c))` and use it in `onOuterCircle`.
2. **CertData: rename fields by meaning.** For example:
   - `sig` → `sign`;
   - `a` → `outerLevel`, `lam` → `outerSlope`;
   - `w0` → `innerLevel`, `w1` → `innerSlope`;
   - `R1` → `outerRadius`, `r2` → `innerRadius`;
   - `Lam` → `innerLogRadiusBound`, `kap` → `sinhRatioBound`;
   - `d0` → `minDegree`, `N` → `scale`.

   At minimum, remove the `lam` / `Lam` case clash.
3. **certBound:** take a `CertData` (or a small `BoundParams` structure) instead of 8 positional
   reals: `certBound C L0 k s x`. This also shortens every Corner statement.
4. **CertData:** move `potential` to RootBounds, where the budgets are, or rename the file
   `CertDefs.lean`.
5. **RootBounds:** move `certStatistic` and `certBudget` to the top of the file, before the lemmas.
6. **AnnulusMax:** name the auxiliary functions,
   `outerWeighted F n N sig a lam τ w := F (exp w) * exp (…)` and
   `innerWeighted F N w0 w1 w := F (exp w) * exp (…)`. State `norm_outerWeighted` and
   `norm_innerWeighted` as lemmas. The two annulus bounds then become "edge ≤ 1 on both sides,
   apply the strip lemma", and the `exp` algebra moves into the norm lemmas.
7. **RadialMono:** split it into `SinhRatio.lean` (the three sinh lemmas) and `RadialMono.lean` (the
   two root lemmas).
8. **CertLemma:** extract the separable lemmas:
   - `inside_radius_of_logMahler_lt` (lines 67–82 of the file);
   - `sum_certStatistic : … = C.sig * outsideTrace P C.n`;
   - `sum_certBudget : … = (d − k)·a + lam/τ·x + (k·w0 + w1·x)`;
   - `mul_le_L0_mul_max` (the τ → L0/d step).

   `cert_lemma` then reads as five lines: hroot, henergy, weak duality, rewrite the sums, the τ step.
   Also move `re_multiset_sum` to Basic (or use Mathlib's `Complex.re` as an additive hom with
   `map_multiset_sum`), and move `sum_neg_log_norm_insideRoots` / `sum_split_by_circle` to
   `Arith/Splitting`.
9. **Corner:** move `affine_le_max_ends`, `max2_affine_le_max_ends` and `mul_max_zero` to a Basic
   order file (check Mathlib's `mul_max_of_nonneg` for the last one).
10. **CellBound:** replace `hchoice` with
    `inductive CellWitness … | trivial (h : 2 * n * x2 * shc ≤ Bcell) | cert (C : CertData) …`.
    Rename `Bcell` → `cellValue` and `shc` → `sinhRatioCap`.
11. **Annulus:**
    - rename it `Schur/SchurCohnAnnulus.lean` (or `RootConfinement.lean`) and move it to `Schur/`,
      next to SchurCohnTest;
    - remove it from `Certificate.lean`;
    - add a consumer, or say nothing about it in the certificate chain.
12. **SchurCohnTest:**
    - rename the file `SchurCohnConverse.lean`;
    - state `rootsInDisc_of_abs_schurCohnParam_lt {u} (hu : u ≠ 0) (h : ∀ j < u.natDegree, …)` and
      do the degree induction inside the proof;
    - move `PassesSchurCohnTest` here from Annulus, since it is exactly this hypothesis.
13. **ResultantLog:** state `sum_log_norm_eval_eq_log_abs_resultant` as a theorem, and derive
    `_nonneg` from it.

### R5-E. Comparison with explain/Certificate.md

The one-line argument in the md ("three circles → maximum principle → affine budget at each root
→ resultant energy ≥ 0 → weak duality") matches my cold reading of RootBounds and CertLemma
exactly. The section-by-section descriptions match the code. Mismatches (clarity defects):

1. **"CertValid holds the conditions … named by where they hold".** The md lists 6 of 15 fields. The
   other nine (`N_pos`, `sig_sign`, `n_pos`, `F_ne_zero`, `roots_on_circle`, `d0_pos`, `Lam_ge`,
   `kap_ge`, `w1_nonpos`) are not named by location and go unmentioned. The md's tidy picture is
   what R5-D fix 1 would make true.
2. **"Pointwise" used twice.** The md's first paragraph says the potential is controlled
   "pointwise on three circles", which means per θ. The RootBounds section calls
   `potential_le_budget` "the pointwise budget", which means per root β. These are different stages
   of the argument under one word.
3. **The maximum principle as a "spreading" step.** The md compresses it into one clause. In the code
   it is two files (StripMaxPrinciple, AnnulusMax) plus three RootBounds lemmas. It is the largest
   part of the chapter, and the slogan "three budgets, then weak duality" hides it.
4. **The parameters' meaning.** The md explains `R1`, `kap`, `r2` and `L0/d0`, but never `a`,
   `lam`, `w0`, `w1`, `Lam` or `N` individually (e.g. that `a` and `w0` are levels and `lam` and `w1`
   are slopes in log|β|). A cold reader has neither the md nor the names.
5. **"certBound is convex separately in s and in x".** The code proves endpoint-max lemmas
   (`certBound_le_max_ends_s/x`), not convexity. This is consistent, because the bound is a max of
   affine pieces, but the word "convex" names no theorem.
6. **"Annulus (confinement Lemma A), built on the Schur chapter".** The md is honest that the
   annulus variant of the certificate lemma is "not yet ported". But then `Certificate/Annulus.lean`
   sits in the certificate folder with no consumer, and its name collides with AnnulusMax. The md
   explains the intent; the code tree does not.
7. **ResultantLog.** The md states Σ log|F(β)| = log|Res(P, F)| ≥ 0. The code proves only ≥ 0, and
   the equality lives inside the proof (R5-D fix 13).
8. **Matches.** I confirmed `weak_duality`, `potential_le_budget` (including "it does not mention
   P"), `cert_lemma`'s hypotheses and budget sums, `outsideTrace_le_cell_bound`, the converse
   Schur–Cohn theorem and the dilation corollaries.

**Summary:** 7 of 14 modules are done. The proof architecture is right and recognizable. The weak
duality core and the per-root budget read cold. What doesn't yet read cold is the *data*. Open:
- **CertData:** 13 cryptic fields, 15 unsorted conditions, and an 8-argument `certBound`. Fixes 1–3
  would let `CertValid` read literally as "shape + radii + three circle budgets".
- **CertLemma:** one 90-line proof that should be five lemmas.
- **AnnulusMax:** the weighted functions are unnamed.
- **RadialMono:** two unrelated facts in one file.
- **CellBound:** an anonymous disjunction.
- **Annulus:** misplaced and unused.
- **SchurCohnTest:** the file name and the exposed induction variable.

## G2 round 3: Rows

Grader G2, cold read of R4 (written by R2). Files (under `lean/GodelMonodromy/BoydClean/`):
`Statement.lean` (lines 37–47: `NonReciprocalUnit`, `MainTheoremStatement`, `boydIneq_iff_plastic`),
`Basic/Theta.lean` (`plastic`), `Reduction/Remainder.lean`, `Rows/NonUnit.lean`,
`Rows/Smyth/{BlaschkeFactor, RealPart, Bounds, Inequalities, Core, Row}`,
`Rows/Pisot/{Reflection, Row}`, `Rows/Reciprocal/{Kronecker, Numerics, Row}`,
`Rows/Search/{IntLists, Newton, Normalise, Classify, Radii, Prune, Certificate, Row}` (21 files,
about 2100 lines). For lookups I opened `Basic/Roots.lean` (`house`) and the first lines of
`CrossCheck/R4.lean` (to see who supplies `DPTree`), and I grepped `lean/` for usage. I read
explain/Rows.md and explain/Remainder.md only after Part A. No builds.
Notation: θ³ = θ + 1, x = logMahler, c = e^{−x} = 1/M, k = kIn, d = deg.

### R3-A. Cold reading, file by file

#### Statement / plastic
- `plastic` = some real root of θ³ = θ + 1 (IVT on [1, 2], `choose`). `eq_plastic`: it is the only real root.
- `MainTheoremStatement : Prop` = ∀ P admissible, `ProvedRow P` → `BoydIneq plastic P`.
- `boydIneq_iff_plastic`: for any root θ of the cubic, `BoydIneq θ P ↔ BoydIneq plastic P`.
- **[?]** Nothing in `lean/` proves `MainTheoremStatement`, and `boydIneq_iff_plastic` has no user.
  The rows below each conclude `BoydIneq θ P` under `hθ`, so the bridge exists but nothing assembles
  them. The code does not show which `ProvedRow` disjunct (k = 2, 3, 4, 5) is handled where: none of
  them is in Rows/.
- Scores: Read 4, Decompl 3, Naming 4, Paper 4. `MainTheoremStatement` is clear. `ProvedRow` (the
  project's progress) and `NonReciprocalUnit` (a proof bundle) still share the file with the
  mathematical objects.

#### Rows/NonUnit
`two_le_abs_coeff_zero`: a non-zero, non-unit integer has |·| ≥ 2. `row_nonunit`: house^d ≥ |P(0)| ≥ 2 >
θ^{3/2}. Uses `boydIneq_iff_house`, so `house` is now a real definition (sSup of root moduli).
Scores 5/5/4/5. Fix: `two_le_abs_coeff_zero` is a statement about one integer; state it for `n : ℤ`
(`Int.two_le_abs_of_ne_zero_of_not_isUnit`) and specialise.

#### Rows/Smyth/BlaschkeFactor, RealPart
`IsSchurC` (the complex contraction class), closure under products, constants, `blaschkeFactor β` =
(z − β)/(1 − β̄z) is Schur for |β| ≤ 1, `inverseBlaschkeFactor`, and the real part of a complex Schur
series is real Schur (`rePart`). **[?]** No file in the Smyth chain imports them. `IsSchurC` is used
only by CrossCheck/R1. They are orphans in a folder that suggests they are part of the Smyth row.
Scores 4/2/3/1.
Fix: move them to `Explore/` or `Schur/Complex/`, or delete them.

#### Rows/Smyth/Bounds
For Schur g: first-order (g_0² ≤ 1, |g_n| ≤ 1 − g_0²); `sum_sq_le_on` (the contraction restricted to a
coefficient support); three-point and four-point quadratic inequalities from test vectors supported
on {0, n, 2n} and {0, m, k, m+k}; `second_order`: g_n² ≤ (1 ∓ c)(1 − c² ∓ g_{2n}).
Scores 3/4/3/4. The two point lemmas are about 45 lines each of manual `if` bookkeeping. `first_order` only
pairs two existing lemmas. `coeff_CXpow` renames `coeff_C_mul_X_pow`.
Fixes:
- Prove one `IsSchur.points (S : Finset ℕ)` lemma and derive the 3- and 4-point forms by `simp` on
  a concrete S.
- Drop `first_order` and `coeff_CXpow`.

#### Rows/Smyth/Inequalities
Pure real inequalities:
- `regular_case_final`: an identity plus nonnegativity gives c³ + c² ≤ 1.
- `exists_pos_of_discriminant_pos`: a downward parabola is positive somewhere if its discriminant
  is positive.
- `forty_div_fiftythree_lt`: c³ + c² > 1 ⇒ c > 40/53.
- `irregular_quadratic_identity`, `irregular_discriminant_identity`: `field_simp; ring` and `ring`.
- `irregular_case_final`: if a two-parameter family of quadratic inequalities holds, then
  c³ + c² ≤ 1.

**[GUESS]** The constants 5/4, 40/53 and 40c⁴ − 93c² + 40 come from Smyth's original choice of test
vector. The code gives no hint of where they come from.

Scores 3/4/2/3. "regular" and "irregular" are never defined; the names refer to a case split in another
file. Fix: name by content (`cubic_le_one_of_quadratic_bound`, `cubic_le_one_of_four_point_family`)
and move `exists_pos_of_discriminant_pos` to a generic file.

#### Rows/Smyth/Core
`toReal`, `coeff_mul_sparse` (a coefficient of A·B when A is supported on S).
`smyth_core_of_first_coeff_one`: A ∈ ℤ[[z]], A(0) = 1, first non-zero A_k = 1, h = A·g, both Schur,
g(0) = c ≥ 3/4 ⇒ c³ + c² ≤ 1. Two cases:
- regular (A_i = 0 for k < i < 2k): second-order bounds on g and h combined at index 2k, sign of A_{2k};
- irregular (first l in (k, 2k) with A_l ≠ 0, m = l − k): |A_l| ≥ 2 is excluded by first-order
  bounds; A_l = ±1 goes through the four-point bound.

`smyth_core`: general A ≠ 1. c < 3/4 is trivial. |A_k| ≥ 2 gives c² + c ≤ 1 directly. A_k = −1 is
reduced to A_k = 1 by swapping (g, h, A) ↔ (h, g, A⁻¹).

This is Smyth's theorem in "Schur triple" form, and the abstraction is good: it never mentions P.

Scores 2/3/3/3:
- 278 lines;
- `maxHeartbeats 1000000` twice;
- empty `·` bullets followed by blank lines;
- r0/rk and the "low coefficients vanish" computations are duplicated between the two theorems;
- the regular/irregular split is only visible inside a 160-line proof.

Fixes:
- Define `structure SchurTriple (A g h c)` holding the six hypotheses.
- Extract `coeff_mul_of_low_zero` (the r0/rk/rl/r2 pattern, four times) as one lemma.
- Split the regular and irregular cases into two theorems.
- Remove the heartbeat override once the pieces are small.

#### Rows/Smyth/Row
- `smyth_cubic`: for a non-reciprocal unit, c³ + c² ≤ 1. Proof: `smyth_core` with A = f, g = c_out,
  h = c_in, h = f·g.
- `theta_le_of_cubic`: M + 1 ≤ M³ ⇒ θ ≤ M. `smyth`: θ ≤ M(P).
- `row_many_inside`: d ≤ 3k ⇒ Boyd, via log θ ≤ x ≤ (d − k) log house ≤ (2d/3) log house.

Scores 4/4/4/4. Fixes:
- `theta_le_of_cubic` duplicates `Search/Prune.theta_le_of_cubic_nonneg`; keep one, in Theta.
- `row_many_inside` takes `(hP) (hr) (hu)` separately; take `NonReciprocalUnit`.

#### Rows/Pisot/Reflection
`reflectZ` = z ↦ −z on ℝ[[z]]. It preserves Schur-ness, conjugates `schurStep` up to sign, multiplies
γ_j by (−1)^j, and preserves γ_j². Scores 4/5/4/4. Clean. The proof of `IsSchur.reflectZ` repeats
`BoydClean.reflectZ` because of a name clash with the theorem's own namespace; rename the theorem
`isSchur_reflectZ`.

#### Rows/Pisot/Row
- `DPTree : Prop`: no integer series f (f(0) = 1), c ∈ (40/61, 1) and Schur g with
  g(1 − cz) = f(c − z) has γ_0..γ_7 all inside (−1, 1).
- `theta_rpow_three_halves_lt`: θ^{3/2} < 61/40.
- k = 1 ⇒ insidePoly = X + a and c_in·(1 + az) = σ(z + a).
- `row_one_inside` (k = 1, d ≥ 9, assuming DPTree): not Boyd ⇒ M ≤ house^{d−1} < 61/40 ⇒
  c > 40/61; c < 1. With E = f⁻¹: c_out = E·c_in, and c_out has d − 1 ≥ 8 non-unimodular layers.
  After z ↦ −z if σ = +1, DPTree applies: contradiction.

The argument is clear and uses the R2 machinery well. **[?]** "DPTree" (DP = ?) and its status: in
`Rows/` it is a hypothesis. Only by reading CrossCheck/R4 did I learn that `dpTree_proved` comes from
`BoydTeam.T8`. **[?]** Folder name "Pisot": the row is k = 1 (one root *inside*). P* then has one root
outside (a Pisot-type reverse), but the code never reverses P.

Scores 3/3/2/3. Fixes:
- Rename `DPTree` by content (`NoEightLayerSchurQuotient` or `OneFactorDepthBound`) and the folder
  to `Rows/OneInside`.
- Move `theta_rpow_three_halves_lt` to Theta.
- Extract the two σ cases into one lemma `blaschkeOut_mul_one_sub` that already contains the
  reflection.
- Take `NonReciprocalUnit` and return `BoydIneq`, as now, but put DPTree's discharge in the clean tree
  or say by the hypothesis name that it is external.

#### Rows/Reciprocal/Kronecker
`exists_root_off_circle`: an admissible P has a root with |β| ≠ 1. Proof: otherwise every embedding of
ℚ(α) sends α to the unit circle ⇒ α is a root of unity (Mathlib's Kronecker) ⇒ P is cyclotomic.
Scores 4/5/4/4.

#### Rows/Reciprocal/Numerics
Taylor bounds for cos and exp(−y). `tIneq_fails_of_lt_one`, `tIneq_fails_of_eq_one`: for
0 ≤ s ≤ 1 and 0 ≤ c ≤ 0.423 the two "Theorem T" inequalities fail. `log_theta_lt`: log θ < 0.282.
Scores 4/4/3/4. "tIneq" refers to a definition in another file; `log_theta_lt` belongs in Theta.

#### Rows/Reciprocal/Row
- `offCircleShare` s = (number of roots off the circle)/d.
- `TheoremTInequality s c`: two inequalities in cos and exp.
- `TheoremT : Prop`: for admissible reciprocal P, every house root β₀,
  `TheoremTInequality s (d log house)`.
- `row_reciprocal` (assuming TheoremT): non-unit ⇒ NonUnit row; else not Boyd ⇒ d log house ≤ 0.423,
  and Numerics says T fails there.

**[?]** What Theorem T is, and why these inequalities, is invisible: `TheoremT` is an external
assumption with a label for a name. Its hypothesis `0 < offCircleShare P` is always true for
admissible P (`offCircleShare_pos`), so it is redundant.

Scores 4/4/2/3. Fixes:
- Rename by content (`ReciprocalCapacityBound`).
- Drop the redundant hypothesis.
- State it with `house P` instead of a β₀ with `hmax`, now that `house` exists.

#### Rows/Search/IntLists
Coefficient lists, `toPoly`, list addition, multiplication and monomials, with their polynomial
meaning; `cand P d` = coefficient list. Scores 5/5/4/5.

#### Rows/Search/Newton
- `revCoeff`, `powerSum` p_k = Σ β^k, `NewtonSeq` (the integer recursion).
- Newton's identities through Mathlib's `MvPolynomial.mul_esymm_eq_sum`; p_k is an integer
  (`intPowerSum`, chosen), satisfies `NewtonSeq`, and `NewtonSeq` has a unique solution.

**[?]** `newtonSeq_unique` has no user in BoydClean. The names `psumR_zero`, `psumR_int` and
`acoef_zero` are leftovers of another vocabulary.

Scores 3/4/3/4. Fixes:
- Rename `psumR_*` → `powerSum_*` and `acoef_zero` → `revCoeff_zero`.
- `lemma` vs `theorem` is mixed; pick one.
- Define `intPowerSum` by the recursion itself (computable) and prove `intPowerSum_spec` instead of
  using `Classical.choose`. Then `newtonSeq_unique` becomes the bridge it is meant to be.

#### Rows/Search/Normalise
`Normal P T d`: T is monic of degree d with a_{d−1} ≥ 0, T(0) = ±1, irreducible, every root of T has the
modulus of a root of P, and T | X^N − 1 ⇒ P | X^M − 1. T is P or (−1)^d P(−X). Scores 4/4/3/4.
`a1`/`ad` are cryptic field names. Fix: `subleadNonneg`, `constUnit`.

#### Rows/Search/Classify
- `eq_cyclotomic_of_dvd`: monic irreducible T | X^M − 1 ⇒ T = Φ_i. `not_dvd_X_pow_sub_one` for
  admissible P.
- `cubic_root`: x³ + x² − 1 has a root α with |α|² = θ.
- `fam_root`: X^{3k} + sX^{2k} − s has a root with |β|^{3k} = θ^{3/2} exactly.
- `FamilyMember` is defined last.

This is a nice observation: Boyd's family attains equality. Scores 4/3/4/4. Fix: put `FamilyMember`
first and state `fam_root` as `FamilyMember T d → ∃ β ∈ rts T, …`.

#### Rows/Search/Radii
`pTab` (31 integers), `rhoTab d` = p_d/2^30, `rhoOK` (a Boolean check of the start-up inequalities, by
`decide`), `rho_startup` (rhoOK ⇒ ρ > 0, y = ρ^{−2d} − 1 ≥ 1, y³ − y − 1 ≥ 0), and an `example`
showing p_31 + 2 fails (the table is tight). Scores 4/4/3/4.

#### Rows/Search/Prune
- `scaledSums`, `IntPrune ρ s` (Toeplitz forms of ρ^k s_k are PSD, and |Hankel| ≤ Toeplitz).
- `theta_le_of_cubic_nonneg`. Start-up ⇒ every root of norm^{2d} ≤ θ³ satisfies |ρβ| ≤ 1.
- `intPrune_of_disc`: then the power sums pass the pruning tests (Schur/Toeplitz).

Scores 4/4/4/4. The start-up pair `(1/ρ)^(2d) − 1 ≥ 1 ∧ (…)³ − (…) − 1 ≥ 0` is written out in full in
Radii, Prune and Row (five times). Fix: `def StartupOK (ρ : ℝ) (d : ℕ) : Prop`.

#### Rows/Search/Certificate
- `Tag` (split / cyc / fam), `checkTag`, `CertOK` (Boolean).
- `SearchComplete d ρ L : Prop` (every normalised candidate passing the prune is in L: the external
  enumeration claim).
- `SearchClass d ρ : Prop` (every irreducible survivor is cyclotomic or a family member).
- `searchClass_of_cert`: CertOK ∧ SearchComplete ⇒ SearchClass.

Scores 4/4/3/4. `nonconst`, `famList` and `xpowSubOne` are fine. "SearchComplete" does not say that it
is the trusted external input. Fix: `TrustedSearchOutput`, or put the program's name in the
hypothesis.

#### Rows/Search/Row
- `row_of_searchClass`: from a start-up-valid ρ and `SearchClass d ρ`: non-unit ⇒ NonUnit row;
  otherwise normalise to T. Not Boyd ⇒ all roots in |β|^{2d} ≤ θ³ ⇒ T passes the prune. SearchClass
  then gives T cyclotomic (contradiction, P | X^M − 1) or a family member (which has a root of
  exactly θ^{3/2}, contradiction).
- `row_small_degree` (d ≤ 31, assuming SearchClass for each d).
- `row_small_degree_of_certificates` (assuming certificates exist with CertOK and SearchComplete).

Scores 4/4/4/4. Clean.

#### Reduction/Remainder
- Low-order log-derivative coefficients: ℓ_1 = g_1/g_0; ℓ_2 = (2g_2 − g_1²/g_0)/g_0; ℓ(g⁻¹) = −ℓ(g);
  ℓ_2(u + vz) = −(v/u)².
- `centreSeries` for one and two layers. `logDerivCentre γ 1 = 0`,
  `logDerivCentre γ 2 = −γ_1²(1/γ_0² − γ_0²)`.
- I_1 = 2 sinh x · γ_1 and |I_1| ≤ 2 sinh x.
- If m = 2: I_2 = −4 sinh x cosh x γ_1² + 4 sinh x (1 − γ_1²) γ_2, and
  I_2 ≤ 4 sinh x, −I_2 ≤ 4 sinh x + I_1²(cosh x − 1)/sinh x.

**[?]** "Remainder" names nothing defined in the file. The last two theorems have no user in `lean/`.

Scores 4/3/3/3. Fixes:
- Rename the file `Reduction/LowOrderAffine.lean`, or define `remainder P m := logDerivCentre (layerIn P) m`.
- Move the four generic ℓ_1/ℓ_2/ℓ(g⁻¹) lemmas to `Schur/LogDerivCoeff.lean`.
- Write (K − 1)/S as `Real.tanh (x/2)`.

#### Summary table

| File | Read. | Decompl. | Naming | Paper |
|---|---|---|---|---|
| Statement (target) | 4 | 3 | 4 | 4 |
| Rows/NonUnit | 5 | 5 | 4 | 5 |
| Smyth/BlaschkeFactor + RealPart | 4 | 2 | 3 | 1 |
| Smyth/Bounds | 3 | 4 | 3 | 4 |
| Smyth/Inequalities | 3 | 4 | 2 | 3 |
| Smyth/Core | 2 | 3 | 3 | 3 |
| Smyth/Row | 4 | 4 | 4 | 4 |
| Pisot/Reflection | 4 | 5 | 4 | 4 |
| Pisot/Row | 3 | 3 | 2 | 3 |
| Reciprocal/Kronecker | 4 | 5 | 4 | 4 |
| Reciprocal/Numerics | 4 | 4 | 3 | 4 |
| Reciprocal/Row | 4 | 4 | 2 | 3 |
| Search/IntLists | 5 | 5 | 4 | 5 |
| Search/Newton | 3 | 4 | 3 | 4 |
| Search/Normalise | 4 | 4 | 3 | 4 |
| Search/Classify | 4 | 3 | 4 | 4 |
| Search/Radii | 4 | 4 | 3 | 4 |
| Search/Prune | 4 | 4 | 4 | 4 |
| Search/Certificate | 4 | 4 | 3 | 4 |
| Search/Row | 4 | 4 | 4 | 4 |
| Reduction/Remainder | 4 | 3 | 3 | 3 |

Cross-file fixes:
- **The three external inputs need visible status.** `DPTree`, `TheoremT` and
  `SearchComplete`/`SearchClass` all enter as hypotheses with label names. The code alone cannot tell
  which is proved elsewhere (DPTree, in BoydTeam via CrossCheck/R4), cited (TheoremT) or a program
  claim (SearchComplete). Name each by its content and its status, and collect them in one
  `structure TrustedInputs : Prop` that `MainTheoremStatement`'s eventual proof takes.
- **One θ API.** `theta_le_of_cubic` (Smyth/Row) and `theta_le_of_cubic_nonneg` (Prune) duplicate
  each other; `theta_rpow_three_halves_lt` (Pisot) and `log_theta_lt` (Numerics, which re-derives
  θ < 1.3248) also belong in Theta. State them about `plastic` so `boydIneq_iff_plastic`/`eq_plastic`
  get used.
- **Use `house`.** `house` now exists, but the Pisot, Reciprocal, Smyth and Search rows still use the
  `β₀`/`hmax` pattern.
- **Use the bundle.** `row_many_inside` and `row_reciprocal` take loose `(hP hr hu)`;
  `row_one_inside` takes `NonReciprocalUnit`.
- **No assembly.** No theorem collects the rows, so `MainTheoremStatement` is still a definition, as
  the md now says.

### R3-B. Mismatches with explain/Rows.md and explain/Remainder.md

1. **Rows.md, "BlaschkeFactor, RealPart … is not used".** True, but the files sit in `Rows/Smyth/`, so
   a cold reader assumes they are part of the Smyth row. The md knows they are dead; the folder layout
   says otherwise.
2. **Rows.md, DPTree "proved by a finite kernel check (`dpTree_proved`), transported in CrossCheck/R4".**
   Invisible from Rows/: there `DPTree` is a bare hypothesis named by an acronym, and its proof comes
   from the working tree (`BoydTeam.T8`) through a CrossCheck file. So the clean k = 1 row is
   unconditional only by importing the working tree. The md presents it as settled; the clean tree
   does not show that.
3. **Rows.md, Pisot heading "one inside root (k = 1)".** The folder name "Pisot" contradicts the
   content as read cold. The md does not explain the name.
4. **Rows.md, Smyth: "|A_k| ≥ 2 … the Lemma S0 argument with a better contrast".** Matches the code
   (c² + c ≤ 1). The md's account of the regular/irregular split matches Core.lean. The md's
   "40c⁴ − 93c² + 40 ≥ 0" is in the code only as an identity term, with no explanation; the md does not
   explain the 5/4 test vector either.
5. **Rows.md, Reciprocal: "TheoremT is a cited hypothesis (BOYD-RECIP3 Theorem T; Robinson, Dimitrov,
   Haliste …)".** The citation and its trust level are only in the md. The code name `TheoremT` carries
   neither. The redundant `0 < offCircleShare` hypothesis is not mentioned.
6. **Rows.md, Search: "`SearchComplete` … the one trusted program claim, `rigor_search.js`".** The
   code's name does not say "trusted" or name the program. The md writes a₁ for `coeff (d − 1)` and
   a_d for `coeff 0`, the reverse of the code's `revCoeff` order, and a₁ also clashes with Arith's a_n
   (coefficients of f).
7. **Rows.md, Newton: "the recursion has the integer power sums as its unique solution".** True
   (`newtonSeq_unique`), but the row never uses uniqueness: it uses existence via `Classical.choose`.
   The md suggests uniqueness matters.
8. **Rows.md: "Every row theorem has the shape … with θ³ = θ + 1 (so θ = plastic)".** Matches, but no
   theorem actually performs the switch (`boydIneq_iff_plastic` is unused), consistent with
   Statement-Basic.md's "not proved anywhere yet".
9. **Rows.md lists no row for k = 2, 3, 4, 5.** `ProvedRow` names them, Rows/ does not contain them,
   and Rows.md does not say where they live (presumably R5's certificate rows). A cold reader of
   Statement + Rows sees five of the nine disjuncts covered.
10. **Remainder.md: "The certificate rows bound sig·S_m … what is left, the centre C_m, is the
    remainder".** This purpose is invisible: nothing named "remainder" is defined, and
    `abs_insideTrace_one_le`/`insideTrace_two_bounds` have no consumer in `lean/`.
11. **Remainder.md: "C_2 = −4 sinh x cosh x · γ_1²".** I derived the same from `logDerivCentre_two`
    (1/γ_0² − γ_0² = 2 sinh 2x). The code never states the sinh·cosh form for C_2 itself, only inside
    `insideTrace_two_eq`. Fine.
12. **Remainder.md: "(K − 1)/S is tanh(x/2) … bounded by x/2 … not yet ported".** The code writes
    (cosh − 1)/sinh; the tanh reading and the missing lemma are md-only.

**Overall.** The mathematics is clear and well chosen:
- Smyth's theorem as a statement about any Schur triple h = A·g;
- the k = 1 row as a depth argument against a finite tree;
- the search row as Toeplitz pruning of integer power sums, plus the equality family.

The weaknesses are packaging:
- three external inputs with label names and invisible status;
- duplicated θ lemmas;
- `house` unused by four rows;
- Smyth/Core as one 278-line block under a heartbeat override;
- two orphan files in Rows/Smyth;
- a Remainder file whose results have no consumer.

## G1 round 6

Grader G1, 13 Dec 2026. Re-grade of the certificate chapter after R1 applied the round-5 fixes. Same
method: I read the code first, then wrote the scores and code-only fixes, and only then read the
rewritten `explain/Certificate.md`.

Files read in full:
- `Certificate.lean` and all 13 files in `Certificate/` (new: `CertSums`, `SinhRatio`,
  `AnnulusCert`, `CyclotomicCert`; `Annulus` is gone);
- `Schur/Confinement.lean` and `Schur/SchurCohnConverse.lean`;
- `Explore/GroundState.lean`.

I grepped `lean/` for consumers and checked line lengths with a character-count `awk`: no line in
these files exceeds 100 characters. Read-only: no builds.

### R6-A. Cold reading of what changed

- **CertData.**
  - `BudgetCoeffs` bundles four numbers: `outerLevel`, `outerSlope`, `innerLevel`, `innerSlope`.
  - `CertData`'s fields have meaningful names: `n`, `sign`, `minDegree`, the four budget numbers,
    `outerRadius`, `innerRadius`, `innerLogRadius`, `sinhRatio`, `denom`, `F`. The `lam`/`Lam`
    clash is gone.
  - `CertData.coeffs` repackages the four budget fields as a `BudgetCoeffs`. They are therefore
    stored twice in spirit: as four `CertData` fields, and as a structure built from them.
  - `outerWeight θ` is named. `potential` is `log|F(β)|/denom`.
  - The conditions are grouped:
    - `CertShape` (5 fields: nondegeneracy, roots on the circle, positive minDegree);
    - `OuterRadii` (2 fields);
    - `InnerRadii` (4 fields);
    - `OuterValid` = shape + outer radii + an outer unit-circle test + `onOuterCircle`;
    - `CertValid` = shape + outer radii + inner radii + `sign_eq` + `onUnitCircle` (with `min`) +
      `onOuterCircle` + `onInnerCircle`.
  - `CertValid.toOuterValid` is proved, not obtained by `extends`. The two `onOuterCircle` fields
    are textually duplicated, and `onUnitCircle` differs between them: `min` in one, the outer
    level alone in the other.
  - `certBound c L0 k s x` now takes a `BudgetCoeffs`.
- **CertSums (new).** It contains:
  - `re_multiset_sum` (generic), `sum_neg_log_norm_insideRoots`, `sum_split_by_circle`;
  - the two sum evaluations `sum_certStatistic` and `sum_certBudget`;
  - `neg_log_norm_le_logMahler` and `InnerRadii.innerRadius_le_norm`: inside roots lie beyond the
    inner radius, because −log|β| ≤ log M < L0;
  - `log_house_facts`: τ > 0, τ < L0/d, and log M < L0;
  - `le_certBound_of_dual`: the algebraic conversion of the dual inequality into `certBound`
    via τ < L0/d.

  Every lemma is one of the four I asked to be extracted. The file name says "sums", but half of the
  file is not about sums.
- **CertLemma.** `cert_lemma_of_inside_budget` takes the inside-root budget as a hypothesis. Its
  25-line proof reads *literally* as the four stages:
  1. `hbudget` (per-root, outside from `OuterValid`, inside from the hypothesis);
  2. `henergy` (resultant);
  3. `hdual := weak_duality …`;
  4. rewrite with `sum_certStatistic` / `sum_certBudget`, then `le_certBound_of_dual`.

  `cert_lemma` is a six-line specialization that supplies the inside budget from `insideRoot_bound`
  and `innerRadius_le_norm`. This is the clearest file in the chapter.
- **RootBounds.** It is split into `OuterValid.potential_le_budget_of_outside`,
  `potential_le_budget_of_inside` (pure case bookkeeping) and the combined
  `CertValid.potential_le_budget`. `certStatistic` and `certBudget` are still defined after the
  lemmas (round-5 fix 5 was not applied).
- **AnnulusMax.**
  - `outerWeighted` and `innerWeighted` are now named definitions.
  - The inner side gets its own lemmas (`norm_innerWeighted`, `innerWeighted_differentiable`,
    `norm_innerWeighted_periodic`), so `inner_annulus_bound` and the new `inner_band_bound` (a
    log-affine bound between two circles inside the disc) are mostly "check both edges, apply the
    strip lemma".
  - The outer side is **not** done the same way. `outer_annulus_bound` still proves its norm,
    differentiability and periodicity inline (`hnorm`, `hHd`, `hper` with `e1`–`e3`), just as in
    round 5, now merely referring to `outerWeighted`.
  - The parameters are still named `sig a lam w0 w1 Lam`, while CertData now says `sign`,
    `outerLevel`, `outerSlope`, `innerLevel`, `innerSlope`, `innerLogRadius`. The two vocabularies
    meet only at the call sites in RootBounds.
- **SinhRatio / RadialMono.** These are split as asked. Each holds one idea and reads cleanly.
- **AnnulusCert (new).**
  - `AnnulusValid L0 C ρo ρi extends OuterValid L0 C`, with two circle tests at radii ρi < ρo ≤ 1.
  - `potential_le_inner_budget` follows from `inner_band_bound`.
  - `cert_lemma_annulus` is `cert_lemma_of_inside_budget` with the annulus inside budget.
  - `cert_lemma_confined` gets the annulus from two Schur–Cohn tests on `insidePoly P`, through
    `Schur/Confinement`.

  This is a good use of the `of_inside_budget` factorization: three certificate lemmas share one
  proof. `aeval_insidePoly_eq_zero` is a fact about `insidePoly` living here.
- **CellBound.** `CellEvidence` is an inductive with constructors `trivial` and `certificate`. The
  names are `cellValue` and `sinhRatioBound`. `CellEvidence` still takes 10 positional parameters.
- **CyclotomicCert (new).** `cyclotomicProduct l = ∏ Φ_{e₁}^{e₂}` is nonzero, and all its complex
  roots lie on the unit circle. Its only consumer is `CrossCheck/R3Cells`. There is no lemma
  producing a `CertShape` from it, although that is exactly what it is for.
- **Schur/SchurCohnConverse.** The induction is now `private` (`rootsInDisc_of_params_aux`), and
  the public statement takes `u ≠ 0` and the parameter bounds directly. Clean.
- **Schur/Confinement.** `dilate`, `PassesSchurCohnTest`, the two one-sided bounds, and
  `norm_mem_Ioo_of_schurCohnTests`. The name says `Ioo`, but the statement is a conjunction
  `1/σ < ‖z‖ ∧ ‖z‖ < ρOut`. It now has a consumer (`AnnulusCert.insideRoots_confined`).
- **Explore/GroundState (new).**
  - `chargeEnergy P F = Σ_β log|F(β)|`.
  - `resultant_eq_prod_eval_roots`: Res(P, F) = ∏ F(β).
  - `chargeEnergy_eq_log_abs_resultant`.
  - `resultant_ne_zero`.
  - `chargeEnergy_eq_zero_iff`: the energy is 0 exactly when the resultant is a unit.

  Cold: it states the energy = log|Res| equality that round 5 asked for (fix 13), but **in Explore,
  re-deriving the resultant product that `Arith/ResultantLog` already computes inside its proof**.
  `ResultantLog` itself is unchanged and still proves only `≥ 0`.

### R6-B. Key question, revisited: does CertValid now read cold as the argument?

**Yes for the structure, with two blemishes.** Read cold, `CertValid` is now "shape + outer radii +
inner radii, then sign and three circle budgets". `cert_lemma_of_inside_budget` is the four-stage
argument line by line (per-root budget, energy, weak duality, sums to bound). I could state the
argument from the code alone.

The blemishes:
1. `CertValid` does not *extend* `OuterValid`. The outer-circle budget is written twice, and the
   unit-circle budget is written once with `min` and once without, so the type doesn't show that
   the ordinary certificate is "outer half + inner half".
2. The budget numbers exist twice in `CertData`: as four fields, and as `coeffs : BudgetCoeffs`
   built from them.

### R6-C. Scores

| Module | Read. | Decompl. | Naming | Paper (Insight) | Done? |
|---|---|---|---|---|---|
| WeakDuality | 5 | 5 | 5 | 5 | **done** |
| StripMaxPrinciple | 4 | 5 | 4 | 4 | **done** |
| AnnulusMax | 3 | 4 | 3 | 4 | not done |
| SinhRatio | 5 | 5 | 5 | 4 | **done** |
| RadialMono | 5 | 5 | 5 | 4 | **done** |
| CertData | 4 | 4 | 4 | 4 | **done** |
| RootBounds | 4 | 4 | 4 | 4 | **done** |
| CertSums | 4 | 3 | 3 | 4 | not done |
| CertLemma | 5 | 5 | 4 | 5 | **done** |
| AnnulusCert | 4 | 4 | 4 | 4 | **done** |
| Corner | 4 | 4 | 4 | 4 | **done** |
| CellBound | 4 | 4 | 4 | 4 | **done** |
| CyclotomicCert | 5 | 5 | 4 | 4 | **done** |
| Schur/SchurCohnConverse | 4 | 5 | 5 | 5 | **done** |
| Schur/Confinement | 4 | 5 | 4 | 4 | **done** |
| Explore/GroundState | 4 | 3 | 4 | 3 (I) | not done |

Reasons for the scores below 4, and for the movers:
- **AnnulusMax R3:** the outer half still has about 30 lines (51–80) of inline norm, differentiability and
  periodicity work that the inner half factored out. **N3:** the parameter names `sig a lam w0 w1
  Lam` contradict CertData's new vocabulary. Also, `inner_annulus_bound` and `inner_band_bound`
  are two maximum-principle lemmas for the same weight, with different edge hypotheses (the slack
  `ℓ ≤ Lam` versus exact `log(1/ρ)`), and neither is derived from the other.
- CertData 4 across the board: the names are good, and the groups match the argument. It is not 5
  because of the duplicated budget fields and the hand-written `toOuterValid`.
- **CertSums D3 / N3:** the lemmas are exactly the right extractions, but the file mixes sum
  evaluations, a root-radius fact about P (`innerRadius_le_norm`), facts about τ
  (`log_house_facts`) and pure algebra (`le_certBound_of_dual`) under the name "Sums". The generic
  `re_multiset_sum` is still here (round-5 fix 8, second part, was not applied).
- CertLemma 5/5/4/5: `cert_lemma_of_inside_budget` *is* the paper proof. N4 because
  `of_inside_budget` reads like a hypothesis name rather than a role (e.g. `cert_lemma_core`).
- CyclotomicCert N4 / P4: clean. It stops short of the statement its use needs (`CertShape` for a
  cyclotomic product).
- Confinement N4: the `Ioo` name does not match the conjunction statement.
- **GroundState D3:** it duplicates ResultantLog's resultant computation instead of extending it.
  **I3:** the insight claimed for it ("energy is quantised, 0 or ≥ log 2"; "the ground state";
  the open question about the best LP certificate) is not in the code. Only "energy = 0 ⇔ resultant
  is a unit" is proved, which is `log |n| = 0 ⇔ |n| = 1` for a nonzero integer n.

### R6-D. Code-only fixes

1. **CertData: make `CertValid` extend `OuterValid`.** Split the budgets into
   `OuterValid` (CertShape, OuterRadii, `onUnitCircle_outer : … ≤ exp(denom·outerLevel)`,
   `onOuterCircle`) and `InnerValid` (InnerRadii, `onUnitCircle_inner : … ≤ exp(denom·innerLevel)`,
   `onInnerCircle`). Then `CertValid extends OuterValid L0 C, InnerValid L0 C` with only `sign_eq`
   added. The `min` disappears (it is equivalent to the two unit-circle fields), and so does the
   hand-written `toOuterValid`.
2. **CertData:** replace the four budget fields with one field `budget : BudgetCoeffs` and write
   `C.budget.outerLevel` (or add `abbrev`s). Delete `CertData.coeffs`.
3. **AnnulusMax:**
   - Give the outer half the inner half's treatment: `norm_outerWeighted`,
     `outerWeighted_differentiable` and `norm_outerWeighted_periodic` as lemmas, then shorten
     `outer_annulus_bound` to the edge checks.
   - Rename the parameters to CertData's vocabulary (`sign level slope`, `innerLevel innerSlope
     innerLogRadius`), or take a `BudgetCoeffs`.
   - Derive `inner_annulus_bound` from `inner_band_bound` (ρo = 1, ρi = e^{−ℓ}, plus the slack
     `ℓ ≤ Lam`), or say in the name which one is the general form.
4. **CertSums:** split it into `CertSums.lean` (the three sum lemmas plus `sum_split_by_circle`) and
   `CertSteps.lean` (`log_house_facts`, `innerRadius_le_norm`, `le_certBound_of_dual`), or rename the
   file `CertLemmaSteps.lean`. Move `re_multiset_sum` to Basic, or replace it with
   `map_multiset_sum Complex.reAddGroupHom`.
5. **RootBounds:** move `certStatistic` and `certBudget` to the top of the file (carried over from
   round 5).
6. **GroundState / ResultantLog:**
   - Move `resultant_eq_prod_eval_roots`, `chargeEnergy` (perhaps as `resultantEnergy`) and
     `chargeEnergy_eq_log_abs_resultant` into `Arith/ResultantLog.lean`, and derive
     `sum_log_norm_eval_nonneg` from them.
   - Keep in `Explore/GroundState.lean` only what is exploratory: state the quantisation
     `chargeEnergy P F = 0 ∨ Real.log 2 ≤ chargeEnergy P F` as a theorem (it follows from
     `Int.one_le_abs` and |Res| ≥ 2 when it is not a unit), and the open question as a named
     `claim_…` Prop.
7. **CyclotomicCert:** add `CertShape.of_cyclotomicProduct` (or `cyclotomicProduct_shape`), giving
   `F_ne_zero` and `roots_on_circle` for `F := cyclotomicProduct l`, so that the lemma connects to
   the structure it serves.
8. **Confinement:** rename `norm_mem_Ioo_of_schurCohnTests` → `norm_mem_Ioo_of_passesSchurCohnTest`
   and state it as `‖z‖ ∈ Set.Ioo (1 / σ) ρOut`, or keep the conjunction and drop `Ioo` from the
   name.
9. **CellBound (optional):** bundle `CellEvidence`'s 10 parameters into a `Cell` structure
   (`s1 s2 x1 x2 value`).
10. **CertLemma (optional):** rename `cert_lemma_of_inside_budget` → `cert_lemma_core`.
11. **AnnulusCert (optional):** move `aeval_insidePoly_eq_zero` to `Reduction/RootPolys`.

### R6-E. Comparison with the rewritten explain/Certificate.md

Resolved since round 5:
- the 15 conditions are all listed and grouped exactly as the code groups them (I counted
  5 + 2 + 4 + 4 = 15);
- "pointwise" is gone, replaced by "circle budgets" and "per-root budget";
- the maximum principle is now its own stage;
- every parameter is explained;
- "convex" is replaced by "at most its value at an end of each interval";
- the annulus/confinement material is placed in `Schur/` and has a consumer.

The four-stage summary matches `cert_lemma_of_inside_budget` line for line.

Remaining mismatches (clarity defects):
1. **"The energy is quantised: it is … 0 or at least log 2."** This is not proved. GroundState
   proves only the zero case (energy 0 ⇔ unit resultant). The ≥ log 2 half and the ground-state
   question exist only in the md (R6-D fix 6).
2. **ResultantLog: "The sum equals log|Res(P, F)|".** It is still not stated in ResultantLog. The
   equality lives in `Explore/GroundState`, by a second derivation of the same resultant product.
3. **"OuterValid is the outer half alone".** True as a description, but `CertValid` does not extend
   it: it restates `onOuterCircle` and uses a different `onUnitCircle`. A reader of the md expects
   `CertValid = OuterValid + inner half` and will not find that in the types (R6-D fix 1).
4. **The md maps each new name to its old letter (`outerLevel` (a), `outerSlope` (lam), …).** That
   is helpful, but it also documents why AnnulusMax still reads in the old letters. The md is
   bridging a naming inconsistency the code should remove (R6-D fix 3).
5. **"AnnulusMax applies this to two named weighted functions".** Only the inner one is used through
   named lemmas. The outer one is named but its properties are re-proved inline.
6. **CyclotomicCert: "such an F is non-zero and has all its roots on the circle".** This matches the
   code. The md's "Certificates are products of cyclotomic powers" is a claim about the programs;
   no theorem connects `cyclotomicProduct` to `CertShape` or `CertValid`.
7. **Matches.** I confirmed: SchurCohnConverse ("the algorithm is the one that counts Blaschke
   layers"), the three certificate lemmas sharing `cert_lemma_of_inside_budget`, CellEvidence's two
   cases, the RootBounds split, and SinhRatio / RadialMono.

**Summary:** 13 of 16 modules are done. The key question is now answered yes: `CertValid` and
`cert_lemma_of_inside_budget` read cold as "three circle budgets → maximum principle → per-root
budget → weak duality". Not done:
- **AnnulusMax:** the outer half is not factored, and the parameter names are stale.
- **CertSums:** a mixed file under a narrow name.
- **Explore/GroundState:** it duplicates ResultantLog, and the quantisation insight is claimed in
  the md but not proved.

## G2 round 4

Grader G2, cold re-read after R4b's fixes. Files read in full: `Rows/NonUnit`,
`Rows/Smyth/{Triple (new), Core, Bounds, Inequalities, Row}`, `Rows/OneInsideRoot/{Reflection, Row}`,
`Rows/Reciprocal/{Kronecker, Numerics, Row}`, `Rows/Search/*` (8 files), `Reduction/Remainder`,
`Schur/CrudeRemainder` (new), `Schur/LowOrderCentre` (new), `Basic/Theta`, `Basic/Hyperbolic` (new),
and the tail of `Statement.lean`. Lookups by grep: `CrossCheck/R4.lean` (theorem names only) and usage
counts over `lean/`. explain/Rows.md and explain/Remainder.md (both 02:44) were read after R4-A/B.
No builds.

### R4-A. Cold reading of what changed

- **Theta.** It now has a `plastic` API: `plastic_pos`, `plastic_lt` (< 1.3248), `plastic_le_of_cubic`
  (M ≥ 0, M + 1 ≤ M³ ⇒ plastic ≤ M), `plastic_rpow_three_halves_lt` (< 61/40), `log_plastic_lt`
  (< 0.282). The duplicates in Smyth/Row, Prune and Numerics are gone. The θ-parametrised
  `theta_gt_one`, `theta_lt_three`, `theta_rpow_three_halves_lt_two` remain (they serve
  `cubic_root`/`fam_root` and the working tree). This is acceptable, but the file now has two
  vocabularies.
- **Hyperbolic (new).** `tanh_le_self` (t ≥ 0) is proved by monotonicity of t cosh t − sinh t
  (derivative t sinh t). `cosh_sub_one_div_sinh`: (cosh x − 1)/sinh x = tanh(x/2). Clean.
- **Schur/LowOrderCentre (new).** The generic ℓ_1, ℓ_2, ℓ(g⁻¹), ℓ_2(u + vz) and the centre series for
  one and two layers, moved out of Remainder as asked. Clean.
- **Schur/CrudeRemainder (new).**
  - `expMajorant B`: the coefficients of exp(Σ B_n zⁿ/n), via n·e_n = Σ_{j≤n} B_j e_{n−j}.
  - `crudeRemainder B m` = Σ_{j=1}^{m−1} B_j e_{m−j}.
  - `abs_logDerivCoeff_le_crude`: for Schur g with g(0) = e^{−x} and |ℓ_n| ≤ B_n (n < m),
    |ℓ_m| ≤ 2m sinh x + crudeRemainder B m. Proof: |g_n/g_0| ≤ e_n by induction on the Newton
    recursion; isolate ℓ_m = m g_m/g_0 − Σ; |g_m| ≤ 1 − g_0² gives the 2m sinh x.

  A real, reusable lemma. **Defect:** the hypothesis `hx : 0 < x` is never used in the proof (grep:
  it occurs only in the signature), so callers (Remainder) must supply `logMahler_pos` for nothing.
- **Reduction/Remainder.**
  - `RemainderBound P m sig rem := sig·I_m ≤ 2m sinh x + rem`; `remainderBound_of_abs_le` (|·| bound ⇒
    both signs).
  - `remainderBound_crude` (every m, via the crude lemma on c_in); `remainderBound_one` (rem = 0).
  - `insideTrace_two_eq`; `remainderBound_two_plus` (m = 2, rem = 0);
    `remainderBound_two_minus` (rem = I_1²·tanh(x/2)); `remainderBound_two_minus_le`
    (rem = I_1²·x/2).

  The file's name now matches a definition, and the tanh form is explicit. **[?]** No file in `lean/`
  consumes any `remainderBound_*` (they are exports for a future cell mode). `sig` is not constrained
  to ±1 in the definition.
- **Rows/NonUnit.** `two_le_abs_of_not_isUnit` is stated for an integer n; the row concludes
  `BoydIneq plastic P`.
- **Rows/Smyth/Triple (new).**
  - `SchurTriple A g h c` (g and h Schur, h = A·g, A(0) = 1, g(0) = c).
  - Ring-generic `coeff_mul_of_gap` / `coeff_mul_of_one_gap`, and the triple versions `coeff_of_gap`
    (h_n = g_n + A_n c) and `coeff_of_one_gap`.
  - `abs_coeff_sub_le` (|h_n − g_n| ≤ 2(1 − c²)), `swap` (A⁻¹, h, g), and `coeff_invOfUnit_of_gap`.

  This is exactly the abstraction the argument needs. Very readable.
- **Rows/Smyth/Core.** Four theorems in 155 lines, with no heartbeat override:
  - `le_two_mul_one_sub_sq`;
  - `smyth_regular` and `smyth_irregular`;
  - `smyth_of_first_coeff_one`, which does the split at the first l ∈ (k, 2k) with A_l ≠ 0;
  - `smyth_core`: |A_k| ≥ 2 is excluded, A_k = 1 goes to the split, A_k = −1 goes to the swapped triple.

  The case structure is now visible in the theorem list. Minor: `Nat.find hnt` is spelled out eight
  times instead of `set k := Nat.find hnt`.
- **Rows/Smyth/Bounds.** `first_order` and `coeff_CXpow` are gone. `three_point` and `four_point` are
  still two separate 30–45-line `if` bookkeepings; no unified `IsSchur.points` lemma.
- **Rows/Smyth/Inequalities.** Renamed by content: `cubic_le_one_of_quadratic_bound`,
  `cubic_le_one_of_four_point_family`, `four_point_family_identity`,
  `four_point_discriminant_identity`. The constants 5/4 and 40/53 are still unexplained by the code.
  I accept that as paper material.
- **Rows/Smyth/Row.** `schurTriple_of_unit` (the triple (f, c_out, c_in, e^{−x}) of a circle-free unit),
  `smyth_cubic`, `smyth` (plastic ≤ M), and `row_many_inside`, which takes `NonReciprocalUnit` and uses
  `house`.
- **Rows/OneInsideRoot.** `DufresnoyPisotDepthBound` (renamed from DPTree). `exists_depth_quotient`
  packages the k = 1 construction: it returns f, g with g(1 − cz) = f(c − z), g Schur, and the same
  squared Schur parameters as c_out (reflection included). `row_one_inside` is now short and uses
  `house`, `plastic_rpow_three_halves_lt`, and `IsSchur`'s reflection lemma under its new name
  `isSchur_reflectZ`. **Defect:** it obtains E·c_in = c_out from `schurTriple_of_unit … .swap`, which
  lives in `Rows/Smyth/Row`. The k = 1 row therefore imports the Smyth row. The triple of P is
  Reduction material.
- **Rows/Reciprocal.** `CitedTheoremT` uses `house P` and no longer has the redundant s > 0. The row
  uses `log_plastic_lt`. The `tIneq_fails_*` names still point to a definition called
  `TheoremTInequality`.
- **Rows/Search.**
  - `StartupOK ρ d := 0 < ρ ∧ plastic³ ≤ ρ^{−2d}` replaces the five copies of the start-up pair.
    `rho_startup` now ends in `plastic_le_of_cubic`, a nice unification.
  - `FamilyMember` comes first, with `FamilyMember.exists_root`.
  - Normal's fields are renamed (`subleadNonneg`, `constUnit`). Newton's names are now `powerSum_*`
    and `revCoeff_zero`, and `newtonSeq_unique` is removed.
  - `SearchProgramOutput` names its status.
  - `intPowerSum` is still `Classical.choose` (acceptable now that uniqueness is not claimed).
- **Statement.** It is unchanged: `MainTheoremStatement` is still a definition with no proof in `lean/`.
  `boydIneq_iff_plastic` is now used by CrossCheck/R4.

### R4-B. Scores (round 3 → round 4)

| File | Read. | Decompl. | Naming | Paper |
|---|---|---|---|---|
| Basic/Theta | 5 → 4 | 4 → 4 | 4 → 4 | 4 → 4 |
| Basic/Hyperbolic (new) | 5 | 5 | 5 | 5 |
| Schur/LowOrderCentre (new) | 5 | 5 | 4 | 5 |
| Schur/CrudeRemainder (new) | 4 | 5 | 4 | 4 |
| Reduction/Remainder | 4 → 4 | 3 → 4 | 3 → 4 | 3 → 4 |
| Rows/NonUnit | 5 → 5 | 5 → 5 | 4 → 5 | 5 → 5 |
| Smyth/Triple (new) | 5 | 5 | 5 | 5 |
| Smyth/Core | 2 → 4 | 3 → 5 | 3 → 4 | 3 → 4 |
| Smyth/Bounds | 3 → 3 | 4 → 4 | 3 → 4 | 4 → 4 |
| Smyth/Inequalities | 3 → 3 | 4 → 4 | 2 → 4 | 3 → 4 |
| Smyth/Row | 4 → 5 | 4 → 4 | 4 → 5 | 4 → 5 |
| OneInsideRoot/Reflection | 4 → 4 | 5 → 5 | 4 → 5 | 4 → 4 |
| OneInsideRoot/Row | 3 → 4 | 3 → 3 | 2 → 4 | 3 → 4 |
| Reciprocal/Kronecker | 4 → 4 | 5 → 5 | 4 → 4 | 4 → 4 |
| Reciprocal/Numerics | 4 → 4 | 4 → 4 | 3 → 3 | 4 → 4 |
| Reciprocal/Row | 4 → 4 | 4 → 4 | 2 → 4 | 3 → 4 |
| Search/IntLists | 5 → 5 | 5 → 5 | 4 → 4 | 5 → 5 |
| Search/Newton | 3 → 4 | 4 → 4 | 3 → 4 | 4 → 4 |
| Search/Normalise | 4 → 4 | 4 → 4 | 3 → 4 | 4 → 4 |
| Search/Classify | 4 → 4 | 3 → 4 | 4 → 4 | 4 → 4 |
| Search/Radii | 4 → 4 | 4 → 5 | 3 → 4 | 4 → 4 |
| Search/Prune | 4 → 5 | 4 → 5 | 4 → 4 | 4 → 5 |
| Search/Certificate | 4 → 4 | 4 → 4 | 3 → 4 | 4 → 4 |
| Search/Row | 4 → 5 | 4 → 4 | 4 → 4 | 4 → 5 |
| Statement (target) | 4 → 4 | 3 → 3 | 4 → 4 | 4 → 4 |

Theta drops one point in readability because it now carries both the θ-parametrised and the `plastic`
API side by side. Smyth/Core shows the largest gain.

### R4-C. Remaining fixes (code only)

1. **CrudeRemainder:** delete the unused `hx : 0 < x` from `abs_logDerivCoeff_le_crude`, and the
   `logMahler_pos hP` argument from `remainderBound_crude`.
2. **Move `schurTriple_of_unit`** from `Rows/Smyth/Row` to `Reduction/InsideOutside` (or a
   `Reduction/Triple.lean`) so that OneInsideRoot does not import the Smyth row. Move
   `SchurTriple`/`toReal` out of `Rows/Smyth/` for the same reason (two rows use it, and the
   certificate rows will).
3. **Theta:** restate `cubic_root`/`fam_root` for `plastic` and drop `theta_lt_three` and
   `theta_rpow_three_halves_lt_two` from the clean API (the working tree can keep its own), or split
   Theta into `Plastic.lean` (clean API) and a compatibility file.
4. **Smyth/Core:** `set k := Nat.find hnt` in `smyth_core`.
5. **Smyth/Bounds:** one `IsSchur.quadratic_on (S : Finset ℕ)` lemma; derive three- and four-point by
   `simp`.
6. **External inputs:** the names now carry status for two of three (`CitedTheoremT`,
   `SearchProgramOutput`). `DufresnoyPisotDepthBound` names its origin, not its status (it is proved,
   in the working tree). Either bring `depthBound_proved` into the clean tree as a theorem or bundle
   the three in `structure ExternalInputs : Prop`.
7. **Reciprocal/Numerics:** rename `tIneq_fails_*` → `theoremTInequality_fails_*`.
8. **Remainder:** `RemainderBound` could take `sig : SignType` or a `Bool`, so ±1 is not a side
   condition in three theorems.
9. **Statement:** still the same open item: `MainTheoremStatement` needs its assembly.

### R4-D. Mismatches with explain/Rows.md and explain/Remainder.md (02:44)

1. **Rows.md, "Every row theorem concludes `BoydIneq plastic P`".** True now. "The cross-checks pass
   between the two with `boydIneq_iff_plastic`": confirmed (CrossCheck/R4). Round-3 item 8 is fixed.
2. **Rows.md, the disjunct table.** The table now says where k = 2, 3, 4, 5 live (R3/R5, not Rows/).
   Round-3 item 9 is fixed as documentation. The code still has no assembly; the table names
   "R5's Rows/CertRow and assembly", and no such file exists in BoydClean yet.
3. **Rows.md, "files moved to Schur/Complex/".** Confirmed (`Schur/Complex/{BlaschkeFactor,RealPart}`).
   Round-3 item 1 is fixed.
4. **Rows.md, DufresnoyPisotDepthBound "Status: proved … CrossCheck/R4 `depthBound_iff`,
   `depthBound_proved`".** The names exist. The md is honest that the proof sits in the working tree.
   The Lean name still does not show the status (R4-C item 6). This is a small residual gap between code
   and md.
5. **Rows.md, OneInsideRoot: "With E = f⁻¹ (the swapped triple)".** It does not mention that the
   swapped triple comes from the Smyth row file. The dependency OneInsideRoot → Smyth is invisible in
   the md and odd in the code.
6. **Rows.md, Smyth: "|A_k| ≥ 2: … 2c ≤ 2(1 − c²), so c < 3/4".** This matches the code (the case is
   `exfalso` under c ≥ 3/4). The md explains 5/4, 40/53 and the optimal β; the code does not, which is
   acceptable.
7. **Rows.md, Newton: "the row uses only this direction".** Matches (uniqueness removed). Round-3
   item 7 is fixed.
8. **Rows.md, notation section.** It now aligns `revCoeff` with the code and separates A_n from Arith's
   a_n. Round-3 item 6 is fixed.
9. **Remainder.md, "R5's cell mode consumes them".** No consumer exists in `lean/` yet. The md states
   it as a fact in the present tense; it is a plan.
10. **Remainder.md, crude remainder "for a Schur function g with g(0) = e^{−x}, x > 0".** The code
    carries x > 0 but never uses it (R4-C item 1). Both the md and the signature overstate the
    hypotheses.
11. **Remainder.md, "(K − 1)/S = tanh(x/2) (`cosh_sub_one_div_sinh`)" and `tanh_le_self`.** These now
    match the code exactly. Round-3 item 12 is fixed.
12. **Remainder.md, CrossCheck names** (`expMajorant_eq_eplus`, `crudeRemainder_eq_qrem`,
    `tanh_le_self_same`): all exist.

**Summary.** All nine round-3 fixes landed in substance:
- Smyth is split into Triple and Core with no heartbeat override;
- the inputs are named by status (two of three fully);
- the rows conclude for `plastic`;
- one `plastic` API;
- `house` is used throughout;
- `OneInsideRoot`;
- a Remainder with a definition and a crude bound for every m.

New defects are small:
- an unused hypothesis in the crude lemma;
- the OneInsideRoot → Smyth/Row import;
- two θ vocabularies in Theta.

Open as before: `MainTheoremStatement` has no proof, and the remainder exports have no consumer.

## G1 round 7

Grader G1, 13 Dec 2026. Re-grade after R3b applied the round-6 fixes. Same method: I read the code
first, then wrote the scores and fixes, and only then read the rewritten `explain/Certificate.md`.

Files read in full:
- `Certificate.lean` and all 15 files in `Certificate/` (new: `CertBound`, `SmallHouse`);
- `Arith/ResultantLog.lean`;
- `Explore/GroundState.lean`.

I also checked `Schur/Confinement.lean` (the renamed `Ioo` lemma) and grepped `lean/` for the
cross-check names the md cites. No line in scope exceeds 100 characters. Read-only: no builds.

### R7-A. Cold reading of what changed

- **CertBound (new).** `BudgetCoeffs`, `certBound` and `le_certBound_of_dual`: the bound the
  programs compute, and the algebra of the last stage, stated before any certificate exists. It
  imports nothing from the certificate. One idea.
- **CertData.**
  - `CertData extends BudgetCoeffs`, so the budget numbers exist once, and `C.toBudgetCoeffs` is the
    tuple.
  - The conditions are:
    - `CertShape` (5);
    - `OuterRadii` (2);
    - `InnerRadii` (4);
    - `OuterValid = CertShape + OuterRadii + onUnitCircle_outer + onOuterCircle`;
    - `InnerValid = CertShape + InnerRadii + onUnitCircle_inner + onInnerCircle`;
    - `CertValid extends OuterValid, InnerValid` with only `sign_eq` added.
  - The `min` and the hand-written `toOuterValid` are gone.

  Read cold, the type now *says* "ordinary certificate = outer half + inner half + a sign". I
  counted 16 conditions.
- **RootBounds.** It opens with `certStatistic` and `certBudget`. `outsideRoot_bound` takes only
  `OuterValid`, and `insideRoot_bound` only `InnerValid`, so the code now shows that the halves are
  independent.
- **CertSums.** It now holds only sums:
  - `outsideTrace_eq_sum_re` (via `Complex.reAddGroupHom` and `map_multiset_sum`, so the generic
    `re_multiset_sum` is gone);
  - `sum_neg_log_norm_insideRoots`, `sum_split_by_circle`;
  - `sum_certStatistic`, `sum_certBudget`.

  The name matches the content.
- **SmallHouse (new).** It contains `log_house_facts` (0 < τ < L0/d and log M < L0, all from
  d·log house < L0), `neg_log_norm_le_logMahler`, and `InnerRadii.innerRadius_le_norm`. One idea:
  the consequences of a small house.
- **CertLemma.** It is unchanged in shape. `cert_lemma_of_inside_budget` is still the four stages
  line by line, and `cert_lemma` supplies the inside budget from the inner half.
- **AnnulusMax.**
  - Both weighted functions now have the same three lemmas (norm, differentiability, periodicity of
    the norm), and the parameters use CertData's words (`denom`, `sign`, `level`, `slope`).
  - The new `mul_exp_sub_le_one_iff` (|F|·e^{x−y} ≤ 1 ⇔ |F|·e^x ≤ e^y) and `exp_eq_ofReal_mul_exp`
    make every edge check two or three lines.
  - `outer_annulus_bound` is now 25 lines of "edge 0, edge τ, strip lemma".
  - `inner_band_bound` is the general inner statement. `inner_annulus_bound` is *derived* from it
    with ρo = 1, ρi = e^{−ℓ} and the slack ℓ ≤ logRadius.
  - One small contortion: `norm_innerWeighted` writes its exponent as `0 - denom·(level + slope·(−Re
    w))` purely so that `mul_exp_sub_le_one_iff` applies.
- **AnnulusCert.** `insideRoots_confined` concludes `‖β‖ ∈ Set.Ioo ρi ρo`, and
  `cert_lemma_confined` uses `Set.Ioo_subset_Icc_self`. `aeval_insidePoly_eq_zero` still lives here.
- **CyclotomicCert.** `CertShape.of_cyclotomicProduct` builds the shape from
  `F = cyclotomicProduct l` and the three positivity facts. The file now ends at the structure it
  serves.
- **CellBound.** It is unchanged: `CellEvidence` with 10 positional parameters, and the sign parameter
  is still called `sig`, while CertData says `sign`.
- **Corner.** It is unchanged: three generic max-of-affine lemmas still open the file.
- **Arith/ResultantLog.** In order:
  - `sum_log_eq_log_prod` (generic);
  - `resultant_eq_prod_eval_roots` (Res(P, F) = ∏ F(β));
  - `resultant_ne_zero_of_eval_ne_zero`;
  - `sum_log_norm_eval_eq_log_abs_resultant` (Σ log|F(β)| = log|Res|);
  - `sum_log_norm_eval_nonneg`, now a two-line corollary.

  This is exactly the chain the md describes.
- **Explore/GroundState.** It contains:
  - `chargeEnergy` (the same sum under a physical name);
  - `chargeEnergy_eq_log_abs_resultant` (a one-line citation of ResultantLog, with no second proof);
  - `chargeEnergy_eq_zero_iff`;
  - **`chargeEnergy_quantised`**: energy = 0 or ≥ log 2, proved from |Res| ≥ 1 and the integer gap;
  - `IsGroundState F S`;
  - `log_two_le_chargeEnergy_of_not_isGroundState`: off the ground state, some P has energy
    ≥ log 2.

  Read cold: the LP uses energy ≥ 0, but the true constraint is energy ∈ {0} ∪ [log 2, ∞). That is
  a clean, honest exploratory finding.

### R7-B. Key question, final answer

`CertValid` reads cold as the argument: shape, an outer half (two radii facts and two circle
budgets), an inner half (four radii facts and two circle budgets), and a sign.
`cert_lemma_of_inside_budget` is the four stages line by line. `insideRoot_bound` and
`outsideRoot_bound` each consume exactly one half. Nothing in the types contradicts the slogan any
more.

### R7-C. Scores

| Module | Read. | Decompl. | Naming | Paper (Insight) | Done? |
|---|---|---|---|---|---|
| WeakDuality | 5 | 5 | 5 | 5 | **done** |
| Arith/ResultantLog | 4 | 4 | 5 | 5 | **done** |
| StripMaxPrinciple | 4 | 5 | 4 | 4 | **done** |
| AnnulusMax | 4 | 5 | 4 | 4 | **done** |
| SinhRatio | 5 | 5 | 5 | 4 | **done** |
| RadialMono | 5 | 5 | 5 | 4 | **done** |
| CertBound | 5 | 5 | 5 | 4 | **done** |
| CertData | 5 | 5 | 5 | 5 | **done** |
| RootBounds | 4 | 5 | 4 | 4 | **done** |
| CertSums | 5 | 5 | 5 | 4 | **done** |
| SmallHouse | 5 | 5 | 4 | 4 | **done** |
| CertLemma | 5 | 5 | 4 | 5 | **done** |
| AnnulusCert | 4 | 4 | 4 | 4 | **done** |
| Corner | 4 | 4 | 4 | 4 | **done** |
| CellBound | 4 | 4 | 4 | 4 | **done** |
| CyclotomicCert | 5 | 5 | 5 | 4 | **done** |
| Explore/GroundState | 5 | 5 | 5 | 4 (I) | **done** |

**All 17 modules in scope are done.** Reasons for the 4s that are worth acting on:
- ResultantLog R4 / D4: the generic `sum_log_eq_log_prod` still opens an arithmetic file, and the
  `show … from rfl` reshaping in the equality proof is opaque.
- AnnulusMax R4 / N4: the `0 - …` exponent in `norm_innerWeighted` is shaped for a rewrite lemma,
  not for the reader.
- RootBounds R4 / N4: `outerEdge_bound_of_onOuterCircle` is still a 40-line `calc` with inline
  sinh / case-split algebra, and its name says how it is used, not what it states.
- SmallHouse N4: `log_house_facts` is a three-way conjunction under a vague name.
- CertLemma N4: the name `cert_lemma_of_inside_budget` (round-6 optional rename, not applied).
- AnnulusCert D4: `aeval_insidePoly_eq_zero` is a fact about `insidePoly`.
- Corner D4: generic order lemmas in a certificate file.
- CellBound N4: `sig` vs CertData's `sign`, and the 10 positional parameters of `CellEvidence`.
- GroundState I4: quantisation and the gap are proved. The open question is deliberately left out
  of the code (the md says so). A named `claim_…` Prop would make it a checkable target, but its
  absence is not a defect.

### R7-D. Remaining polish (optional; nothing blocks "done")

1. **CellBound:** rename `sig` → `sign` in `CellEvidence` and `outsideTrace_le_cell_bound`, and
   bundle `s1 s2 x1 x2 cellValue` into a `Cell` structure.
2. **SmallHouse:** split `log_house_facts` into `log_house_pos`, `log_house_lt_div` and
   `logMahler_lt_of_log_house`, or rename it `small_house_consequences`.
3. **RootBounds:** extract the case-split `s·c ≤ sinhRatio·max 0 c − max 0 (−c)` (for 1 ≤ s ≤
   sinhRatio) as a lemma `mul_le_outerWeight`, and rename `outerEdge_bound_of_onOuterCircle` →
   `OuterValid.norm_on_exp_circle_le`.
4. **AnnulusMax:** state `norm_innerWeighted` in its natural form
   (`… * exp (-(denom * level) + denom * slope * w.re)`), and add a one-line rewrite where the iff
   lemma is applied.
5. **ResultantLog:** move `sum_log_eq_log_prod` to Basic (or use Mathlib's `Real.log_prod` via
   `Multiset` → `Finset` if available).
6. **Corner / AnnulusCert:** move the generic max-of-affine lemmas to Basic, and
   `aeval_insidePoly_eq_zero` to `Reduction/RootPolys`.
7. **GroundState (optional):** `def claim_groundState_optimal : Prop := …` for the open question.

### R7-E. Comparison with the rewritten explain/Certificate.md

Every round-6 mismatch is resolved:
- `CertValid` is literally `OuterValid` + `InnerValid` + sign;
- AnnulusMax uses CertData's vocabulary, gives both weighted functions the same three lemmas, and
  derives `inner_annulus_bound` from `inner_band_bound`, all as the md says;
- ResultantLog states the equality;
- GroundState cites ResultantLog and proves the quantisation;
- CyclotomicCert reaches `CertShape`.

I verified the md's condition count (5 + 2 + 4 + 2 + 2 + 1 = 16) and that the cited cross-check
names `certValid_ofT4` / `certValid_toT4` exist (`CrossCheck/R3.lean`).

Remaining mismatches (minor clarity defects):
1. **"The programs test the unit circle once, against the smaller level".** The chapter's types no
   longer contain this single test. Its equivalence to the two unit-circle fields lives only in
   `CrossCheck/R3.lean`, outside the chapter. A reader of the chapter alone sees two unit-circle
   tests and must take the md's word that the programs check one.
2. **CellBound "proves sig·O_n ≤ cellValue".** The md and the code agree on `sig`, but the rest of
   the chapter (code and md) says `sign`. It is the last naming seam (R7-D fix 1).
3. **"Every edge check has the same shape … (`mul_exp_sub_le_one_iff`)".** True, but for the inner
   function only because `norm_innerWeighted` is stated in the contorted `0 − …` form (R7-D fix 4).
   The md describes the effect without the cause.
4. **GroundState's open question** is marked "not in the code", which is accurate and honest. I list
   it only so that a future round knows it is intentionally unformalized.

**Summary:** the certificate chapter is done. All 17 modules in scope score at least 4, and 8 of
them score 5 in at least three columns. The chapter reads cold as its own paper outline:
1. a bound (`CertBound`);
2. a certificate as outer half + inner half (`CertData`);
3. the maximum principle (`StripMaxPrinciple`, `AnnulusMax`);
4. per-root budgets (`RootBounds`);
5. sums and small-house facts (`CertSums`, `SmallHouse`);
6. weak duality (`CertLemma`);
7. cells (`Corner`, `CellBound`).

What is left is optional polish.

## G2 round 5

Grader G2, cold read.
- **Job 1, final re-grade of the rows chapter:** `Rows/{NonUnit, Smyth/*, OneInsideRoot/*,
  Reciprocal/*, Search/*}`, `Reduction/SchurTriple` (new), `Reduction/Remainder`, `Basic/Theta`,
  `Appendix/DufresnoyPisotTree`.
- **Job 2, first grade of R5's assembly:** `MainTheorem.lean`, `Appendix/{TrustedInputs,
  ProgramCellBound, ProgramRowInputs, KernelCertificates}`, `Rows/CertRow/{Region, Cell}`.
- **Lookups:** I opened BoydTeam/BoydAssembly2 only to read the definitions that `TrustedInputs` fields
  unfold to (`LeafAccept`, `AccMS`, `In1..In4`, `scOK`, `PQ`, `scale`, `progBQ`, `annBQ`, `annCands`,
  `certsOf`, `progMem`, `StageSpec`, `CertRaw`, `CellQ`, `RowInputs2`), and `Certificate/CertData`,
  `AnnulusCert` for `CertValid`/`AnnulusValid`. I grepped for `axiom`/`sorry` (hits are only in
  comments) and for usage.
- **md files:** explain/Rows.md (03:07), Remainder.md (03:07) and Assembly.md (03:19), read after
  R5-A to R5-C.
- No builds.

### R5-A. Job 1: rows chapter, what changed and final scores

- **Theta** is now one `plastic` API. The only θ-general lemma left is `one_lt_of_cube_eq`, used for
  `eq_plastic`. `plastic_lt_three` and `plastic_rpow_three_halves_lt_two` are derived from the sharper
  bounds. Clean.
- **Reduction/SchurTriple** holds `SchurTriple`, `toReal`, the gap lemmas, `swap` and
  `schurTriple_of_unit`. The OneInsideRoot → Smyth/Row import is gone (it now imports
  Reduction/SchurTriple). This was round-4 item 2.
- **Smyth/Bounds:** `three_point` is now a five-line corollary of `four_point` (x3 = 0). This is not
  the general `IsSchur.quadratic_on S` I suggested, but it removes the duplication.
- **Smyth/Core:** `set k := Nat.find hnt` is in.
- **Reciprocal:** `TheoremTInequality` sits in Numerics with `theoremTInequality_fails_of_lt_one`,
  `_of_eq_one` and the combined `not_theoremTInequality`, so `row_reciprocal` ends in one line.
- **Remainder:** `sig : ℤˣ` (±1 by type), and the unused `hx` is gone from the crude lemma.
  `exists_units_eq_of_sign` has no user in `lean/`.
- **Search/Classify:** `cubic_root`/`fam_root` are stated for `plastic`.
- **Appendix/DufresnoyPisotTree:** the clean `theorem dufresnoyPisotDepthBound` and
  `row_one_inside_proved`, by equivalence with T8's statement. The input now has a visible proof under
  a clean name. **Layering defect:** this Appendix file imports `CrossCheck.R1` (for
  `isSchur_iff_contrR`, `schurParam_eq_T8`) and `BoydTeam.T8.DPTreeProof`, so the clean main theorem
  depends on a CrossCheck file. CrossCheck should sit above the clean tree, not below it.

Final rows-chapter scores (round 4 → round 5), changed files only:

| File | Read. | Decompl. | Naming | Paper |
|---|---|---|---|---|
| Basic/Theta | 4 → 5 | 4 → 5 | 4 → 5 | 4 → 5 |
| Reduction/SchurTriple (moved) | 5 | 5 | 5 | 5 |
| Reduction/Remainder | 4 → 4 | 4 → 4 | 4 → 4 | 4 → 5 |
| Smyth/Core | 4 → 5 | 5 → 5 | 4 → 4 | 4 → 5 |
| Smyth/Bounds | 3 → 4 | 4 → 4 | 4 → 4 | 4 → 4 |
| Smyth/Row | 5 → 5 | 4 → 5 | 5 → 5 | 5 → 5 |
| OneInsideRoot/Row | 4 → 4 | 3 → 4 | 4 → 4 | 4 → 4 |
| Reciprocal/Numerics | 4 → 4 | 4 → 5 | 3 → 4 | 4 → 4 |
| Reciprocal/Row | 4 → 5 | 4 → 5 | 4 → 4 | 4 → 5 |
| Search/Classify | 4 → 4 | 4 → 5 | 4 → 4 | 4 → 4 |
| Appendix/DufresnoyPisotTree (new) | 5 | 3 | 5 | 4 |

All other row files keep their round-4 scores. The rows chapter is done, with these small items left:
- `exists_units_eq_of_sign` is unused;
- Bounds still has one hand-rolled four-point lemma;
- the Appendix → CrossCheck import.

### R5-B. Job 2: cold reading of the assembly

#### MainTheorem.lean
- `TrustedInputs.searchClass`: for 1 ≤ d ≤ 31, `SearchClass d ρ_d`. For d ≤ 8 it comes from
  `BoydTeam.T10b.searchClass_le8` (working tree); for 9 ≤ d ≤ 31 from the field `searchOutput` plus
  `searchClass_of_cert`.
- `row_certificate_by_program H hP hrow`: `BoydAssembly2.boyd_on_proved_rows2 plastic_cube
  (H.toRowInputs2 …)`. **The whole working-tree assembly is applied to any P in any proved row.**
- `mainTheorem (H : TrustedInputs) : MainTheoremStatement`, by cases in this order: reciprocal, non-unit,
  d ≤ 31, d ≤ 3k, k = 1 (so d ≥ 32), and otherwise `row_certificate_by_program`.

Readability is good: the case order mirrors `ProvedRow`. Two things a cold reader notices:
- (a) `row_certificate_by_program` alone proves `MainTheoremStatement` (it takes `hrow` for every row).
  So the clean rows before it are logically redundant, and the code does not say which trusted fields
  the certificate rows need.
- (b) The certificate rows (k = 2..5) are not clean at all: they are BoydAssembly2 applied to translated
  inputs.

`Rows/CertRow` is not imported by MainTheorem. No file in `lean/` imports `Rows/CertRow/{Region, Cell}`.

Scores: Read 4, Decompl 3, Naming 4, Paper 3.

#### Appendix/TrustedInputs
- **Definitions:** `programL0` (the rational L0 from BoydTeam.T2); `RealisesCertificate` (a real
  `CertData` carries the transcribed rationals); `StandardCertificateHolds`/`AnnulusCertificateHolds`
  (some realising C satisfies `CertValid`/`AnnulusValid`).
- **Data:** `StageGroup` (k, stage specs, certificate lists, kernel-checked stages), with `cellBound`
  (`T10.progBQ`), `cellSinhBound`, and `Leaf` (a cell is a leaf of the split tree). The five groups are
  `groupK2` (`specsK2.drop 3`), `groupK3` (`drop 1`, with `T10b.k3Done`), `groupK4Annulus` (`take 5`),
  `groupK4` (`drop 5`) and `groupK5`.
- **Box claims:** `topIndexBound`, `firstLayers`, `ConfinedToAnnulus` (T4's `scOK` on the scaled PQ
  pair), `threshold`, `AnnulusTopBox`.
- **`structure TrustedInputs`**, with 8 fields: `citedTheoremT`, `searchOutput` (9 ≤ d ≤ 31),
  `splitTrees` (data), `standardCertificates`, `annulusCertificates`, `leavesAccepted`,
  `annulusLeavesAccepted`, `annulusTopAccepted`.

**[GUESS]** The magic `drop 3`/`drop 1`/`take 5`/`drop 5` cut off the stages that other rows already
cover (d ≤ 31, or k = 4 below 44). The code does not say so.

**[?]** `kernelChecked` is a field of the data, so what is trusted for k = 3 depends on a working-tree
list (`T10b.k3Done`).

Scores: Read 3, Decompl 3, Naming 4, Paper 2.

#### Appendix/ProgramCellBound
- `cellS2_le_shi` and `cellWidth_le_one`: cell geometry from the stage well-formedness check.
- `exists_mem_of_mem_certsOf`, `shcUpQ_cast`, `programL0_pos`.
- **`outsideTrace_le_programBound`:** for an admissible unit P with no circle root, (1/d, x) in the
  cell and d·log house < L0, the program's rational cell bound `cellBQstd` bounds sg·O_n(P). The proof
  uses the clean certificate lemma (`outsideTrace_le_cell_bound`, `CellEvidence`). Its only trust is
  `StandardCertificateHolds` for the cell's certificates.

This is the real clean contribution of R5: the working tree's P-guarded `obound` becomes a theorem.

Scores: 4/4/4/4. `β₀`/`hmax` again instead of `house`.

#### Appendix/ProgramRowInputs
A translation layer, clean inputs ⇒ `BoydAssembly2.RowInputs2`:
- `StageGroup.outsideTrace_le_cellBound`, stated in the working vocabulary (`BoydAssembly.Admissible`,
  `xOut`, `T4.Oout`);
- `toCellsKP`, `toCellsKC`, `toCellsEP`;
- `CertData.toWorking`, `AnnulusValid.toWorking`;
- `mode_of_topIndexBound`, `annConfirmed_of_confined` (box claim at the configuration of P ⇒ the
  working modes);
- tag, list and ρ-table equalities;
- `TrustedInputs.workingSearch` and `toRowInputs2`.

It is bookkeeping, and it reads as such. It is clean-namespace code written in working-tree
vocabulary.

Scores: Read 3, Decompl 3, Naming 3, Paper 2. As an appendix this is acceptable; it is not paper text.

#### Appendix/KernelCertificates
`programL0_eq_working`. `standardCertificateHolds_of_kernel`: a T4 kernel-checked certificate realises
`StandardCertificateHolds`. **[?]** It has no user. It is the planned route to shrink
`standardCertificates` but is not wired in.

Scores 4/4/4/2 (an orphan).

#### Rows/CertRow/Region
- `regionL0 = 0.4218070`, `plasticUpper = 1.3247180`.
- plastic < plasticUpper; plasticUpper³ < e^{2·L0} (Taylor to order 16); θ^{3/2} < e^{L0}.
- Not Boyd ⇒ d·log house < L0.
- `phase_triangle`: log θ ≤ x ≤ L0(1 − k/d).
- `log_plastic_le_triangle_top`.

A clean, readable statement of the certificate rows' search region. The lower edge is Smyth's theorem,
which is a nice structural point.

**Defects:**
- No user in `lean/`.
- A second L0 constant (`regionL0`, decimal) next to `programL0` (`L0q`, rational, TrustedInputs), with
  no lemma relating them.

Scores 5/4/4/3.

#### Rows/CertRow/Cell
- `skewSign` = sign of S_m, and `skewSign_mul_skewTrace`.
- `CellVerdict P sh B` has three constructors: skip (4·sh < 1); remainder (a `RemainderBound` with
  rem < m − B − 2m·sh); belowQuantum.
- `CellVerdict.false`: with sinh x ≤ sh and sg·O_m ≤ B, any verdict is contradictory (quantisation +
  Lemma S0 + S = I + O).
- `verdict_of_one`, `verdict_of_two`, `verdict_of_crude`: verdicts from cell bounds alone (m = 2,
  sig = −1 uses I_1 = −O_1).
- `insideTrace_eq_neg_outsideTrace` reappears here (it was deleted from Splitting in round 2).

This is the clean core of a certificate row, and very readable. It is the first consumer of R4b's
`remainderBound_*`.

**[?]** No user in `lean/`: MainTheorem does not go through it.

Scores 5/5/4/4 (paper-ready once wired).

#### Summary table (assembly)

| File | Read. | Decompl. | Naming | Paper |
|---|---|---|---|---|
| MainTheorem | 4 | 3 | 4 | 3 |
| Appendix/TrustedInputs | 3 | 3 | 4 | 2 |
| Appendix/ProgramCellBound | 4 | 4 | 4 | 4 |
| Appendix/ProgramRowInputs | 3 | 3 | 3 | 2 |
| Appendix/KernelCertificates | 4 | 4 | 4 | 2 |
| Rows/CertRow/Region | 5 | 4 | 4 | 3 |
| Rows/CertRow/Cell | 5 | 5 | 4 | 4 |

### R5-C. The key question: can an outside reader see what is trusted, and that no trusted field mentions P?

**What is trusted: partly visible.** The trust surface is one structure with 8 named fields, and
`mainTheorem` takes nothing else. Its other dependencies are kernel-checked but live in the working
tree:
- `searchClass_le8`;
- `dufresnoyPisotDepthBound` (via BoydTeam.T8);
- the entire `BoydAssembly2` proof of the certificate rows.

The field *names* are good. The field *statements* are not self-contained in BoydClean. Five of the
eight unfold to working-tree definitions:
- `leavesAccepted` → `T10.LeafAccept` → `T10.AccMS` (plus `bmaxQ`, `progBQ` → `T7.Region3.cellBQstd`);
- `annulusLeavesAccepted` → `T10b.LeafAcceptLow`;
- `annulusTopAccepted` → `T10.AccMS`, `T3.In1..In4` (the centre polynomials `C1..C4`),
  `T4.scOK`/`scale`/`PQ`, `T10b.annBQ`/`annCands`, `T10.certsOf`;
- `standardCertificates`/`annulusCertificates` → `T2.CertRaw` and `qv`, plus the transcribed data
  lists `T2.CertData.certsK*` and `T2.specsK*`;
- `splitTrees` → `T2.SplitTree`, `progMem`.

To read the trusted claims exactly, an outside reader must open about ten working-tree files. Only
`citedTheoremT`, `searchOutput` and the `CertValid`/`AnnulusValid` conditions are stated in clean
vocabulary.

**"No trusted field mentions P": true, but only in a weaker sense than the md states.**
- **Certificate and leaf fields are P-free by type.** Their arguments are rationals, `CellQ`,
  `StageSpec`, `CertRaw`, real box variables x, γ1..γ4, and the certificate polynomial `C.F`. That
  polynomial is an auxiliary polynomial, not the theorem's P. I checked the unfolded definitions
  above: none takes a `ℤ[X]` standing for the target.
- **Two fields quantify over all integer polynomials:**
  - `searchOutput`: `SearchProgramOutput` is "∀ P monic of degree d with … → `cand P d` ∈ L";
  - `citedTheoremT`: "∀ P admissible reciprocal, `TheoremTInequality (offCircleShare P) (d·log house P)`".

  Neither mentions the theorem's P, but both are claims about every polynomial, and the second is a
  deep analytic statement about roots. A reader cannot check either by evaluation.

So: **no field depends on the theorem's P, yes; no field mentions polynomials and their roots, no.**

**Code fixes:**
1. **Make every trusted field readable in clean vocabulary.** For each working-tree definition a field
   uses, define a clean counterpart in `Appendix/` with an `iff` to the working one. At minimum:
   `LeafAccept`, `AccMS`, the four centre polynomials `In1..In4` (via the "centre table" that
   Assembly.md also asks for), `scOK`/`PQ`, `progBQ`/`cellBQstd`.
2. **Name the stage cuts:** `def stagesK2FromDegree32 := specsK2.drop 3` (and so on), or select stages
   by their `d0` field instead of list positions.
3. **Separate data from claims:** put `splitTrees` (and the certificate lists) in a
   `structure ProgramData`, and keep `TrustedInputs` a `Prop`-valued structure over it.
4. **Make the redundancy explicit or remove it:** either `mainTheorem := row_certificate_by_program`
   (honest: one route), or restrict `row_certificate_by_program` to `kIn P ∈ {2, …, 5} ∧ 32 ≤ d` so the
   case split carries weight.
5. **Wire or delete:** `KernelCertificates.standardCertificateHolds_of_kernel`, `Rows/CertRow/Region`,
   `Rows/CertRow/Cell`. All three are orphans.
6. **Relate `regionL0` and `programL0`** (`regionL0 = programL0`), or keep only one.
7. **Layering:** Appendix/DufresnoyPisotTree must not import CrossCheck.R1. Move
   `isSchur_iff_contrR`/`schurParam_eq_T8` into the Appendix file (or a `Appendix/Bridge.lean`) and let
   CrossCheck import them.

### R5-D. Mismatches with explain/Rows.md, Remainder.md, Assembly.md

1. **Rows.md (03:07), disjunct table:** "R5 is writing the certificate rows … planned, not yet in the
   tree at 03:10". Stale: `MainTheorem.lean` and `Rows/CertRow` now exist.
2. **Rows.md, DufresnoyPisotDepthBound:** "a cold reader of Rows/ … finds its proof there, not in a
   cross-check". True for the theorem's location, but the Appendix file itself imports CrossCheck.R1,
   so the proof still depends on a cross-check.
3. **Remainder.md (03:07):** "No file consumes them yet: R5's cell mode is planned to". Stale on one
   side: `Rows/CertRow/Cell` now consumes `remainderBound_one`, `_two_plus`, `_two_minus_le` and
   `_crude`. True on the other: Cell itself has no consumer.
4. **Remainder.md:** "`exists_units_eq_of_sign` converts a real sign s = ±1 such as a certificate's
   `sign`". There is no user in `lean/`; the stated purpose is not realised.
5. **Assembly.md, "The only hypothesis is one structure, `TrustedInputs`":** true as a signature. But
   the kernel-checked working-tree pieces (`searchClass_le8`, T8's tree and the whole `BoydAssembly2`
   for k = 2..5) are also load-bearing. The md says so for the certificate rows ("These go through the
   working tree"). The headline sentence does not.
6. **Assembly.md, "Every field is a claim about integers, rationals, real parameters or explicit
   certificates. No field mentions the unknown polynomial P":** see R5-C. `citedTheoremT` quantifies
   over all admissible reciprocal polynomials and their roots, and `searchOutput` over all monic
   integer polynomials of degree d. The md's table even calls `searchOutput` "the one claim quantified
   over integer polynomials", which overlooks `citedTheoremT`. Correct phrasing: "no field depends on
   P".
7. **Assembly.md, "Region: clean", "Cell contradiction: clean":** both files are clean, but neither is
   used by `mainTheorem`. The md's "Not yet clean" paragraph explains why. The headline bullets read as
   if these files carry the proof.
8. **Assembly.md, "Outside bounds: clean … here it is a theorem":** correct
   (`outsideTrace_le_programBound`, used in `toCellsKP`/`toCellsEP`).
9. **Assembly.md:** "`#print axioms BoydClean.mainTheorem` = [propext, Classical.choice, Quot.sound]".
   Not checkable read-only. My grep finds `axiom`/`sorry` only inside comments of the imported working
   files. Consistent, unverified.
10. **Assembly.md, trusted-fields table, `standardCertificates`:** "T6 … kernel-checked … not yet wired
    to this field". Matches the orphan `standardCertificateHolds_of_kernel`.
11. **Assembly.md, `leavesAccepted` "plain statement":** the md's prose (skip, closed forms m ≤ 2,
    crude remainder, branch-and-bound `RemBound_m`) is what `T10.AccMS` contains. The clean file shows
    none of it; the md is the only readable statement of the largest trusted field (R5-C fix 1).
12. **Assembly.md, `ProvedRow` row 5:** "k = 1 (so d ≥ 32 here)". Matches the case order in
    `mainTheorem` (d ≤ 31 is handled before), so the `9 ≤ d` hypothesis of `row_one_inside_proved` is
    met with room to spare.

**Summary.**
- **Rows chapter:** finished. Every file scores ≥ 4 on every axis except Appendix/DufresnoyPisotTree's
  decomplection (CrossCheck import).
- **The assembly is honest but thin.** The clean part is real: P-free outside bounds via the
  certificate lemma, a clean region, and a clean cell contradiction. But the last two are not wired.
  The certificate rows are still the working assembly, and five of the eight trusted fields can only be
  read in working-tree vocabulary.
- **On the key question:** an outside reader sees exactly *which* fields are trusted, but not exactly
  *what* they say without the working tree. "No field depends on P" is true. "No field mentions
  polynomials" is false for `citedTheoremT` and `searchOutput`.

## G2 round 6

Grader G2, cold re-read of R5b's assembly.
- **Files read in full:** `MainTheorem.lean`; `Appendix/{TrustedInputs, ProgramVerdict, ProgramVocabulary,
  ProgramRowInputs, ProgramCellBound, StageCover, LayerBox (signatures), CentreTable (signatures),
  WorkingIdentities (signatures), DufresnoyPisotTree}`; `Rows/CertRow/{Row, Cell, Box, Accept, Region}`;
  `Schur/LayeredTrace`.
- **Lookups:** working-tree definitions only where a clean statement unfolds to them (`T4.Oout`,
  `T10b.L_lt_of_not_boyd`). I grepped for `CrossCheck`/`BoydAssembly2` imports.
- explain/Assembly.md (04:15) was read after R6-A to R6-C. No builds.
- `Appendix/KernelCertificates` is gone; it was an orphan in round 5.

### R6-A. Cold reading

#### MainTheorem
- `TrustedInputs.searchClass`: d ≤ 8 comes from `BoydTeam.T10b.searchClass_le8` (kernel, working tree);
  9..31 from `searchOutput`.
- `mainTheorem {trees} (H : TrustedInputs trees)`: the same case order as before. After k = 1, it
  extracts the remaining `ProvedRow` disjunct (k = 2, 3, 4 with d ≥ 44, or 5 with d ≥ 75) by a nine-way
  `rcases`, and concludes `row_certificate hN (H.cellCertificate hN _ hk)`.
- `mainTheorem_of_exists`: the same, from `∃ trees, TrustedInputs trees`.

The working assembly `BoydAssembly2` is no longer applied, and the case split now carries real weight.
This fixes R5-C item 4.

Scores: 5/5/4/4. The nine-bullet `rcases` is mechanical; a lemma
`ProvedRow.certRow_of_not_earlier` would read better.

#### Schur/LayeredTrace
- `layeredTrace x γ n` is the n-th log-derivative coefficient of the Schur function built from the
  parameters (e^{−x}, γ1, …, γ_{n−1}), with constant tail γ_n. γ 0 is ignored (`Function.update`).
- `capProduct x γ m` = 4 sinh x ∏_{1≤j≤m−2}(1 − γ_j²).
- `layeredTrace_eq`: centre + 2n sinh x ∏_{1≤j<n}(1 − γ_j²)·γ_n (the affine law).
- `layeredTrace_congr`: it depends only on γ1..γn.
- `layeredTrace_schurParam`: for a Schur g with γ_0 = e^{−x} and no unimodular parameter below n,
  ℓ_n(g) = layeredTrace x (schurParam g) n.
- `radiusBound_le_capProduct`.

This is the clean "centre table" object the round-5 fix asked for. Very readable.

Scores 4/5/3/4. **[?]** Why the cap drops the last factor (Ico 1 (m−1)) is only explained by
`radiusBound_le_capProduct`, and the name "capProduct" says nothing. Suggested name:
`quantumCapBound`.

#### Rows/CertRow
- **Row:** `CellCertificate P` (∃ sh, B with sinh x ≤ sh, sg·O_m ≤ B and a `CellVerdict`), and
  `row_certificate`: not Boyd ⇒ certificate ⇒ contradiction. Three lines. 5/5/5/5.
- **Cell:** unchanged from round 5, now used. 5/5/4/4.
- **Box:** `LayerBoxBound m sig x1 x2 lo hi T` (for every x and every γ in the box with traces of
  index < m inside [lo, hi]: either sig·layeredTrace − 2m sinh x < T, or capProduct < 1).
  `insideTrace_eq_layeredTrace` and `verdict_of_box` (P's layers are such a point; the first
  alternative is a remainder, the second gives |S_m| < m). 5/5/4/5.
- **Accept:**
  - `maxBound`;
  - `IndexAccepted m sig sh x1 x2 B`, with five alternatives: m = 1; m = 2 with sig = 1; m = 2 with
    sig = −1; crude; box;
  - `CellAccepted k` (skip, or every m ≤ k and both signs accepted);
  - `verdict_of_cellAccepted`.

  The two m = 2 branches each discharge an impossible sign by `norm_num`. Splitting `IndexAccepted`
  by sign would remove that. Scores 4/5/4/4.
- **Region:** now used (`logMahler_le_triangle_top`, and `regionL0_eq_program` relates the two L0).
  5/4/4/4.

#### Appendix/TrustedInputs
- **Now `structure TrustedInputs (splitTrees) : Prop`**: the data is a parameter, separate from the
  claims (fix 3 done). The stage cuts are named: `searchStagesK2 = 3`, `searchStagesK3 = 1`,
  `annulusStagesK4 = 5` (fix 2 done, though as numbers, not by d0).
- **The acceptance fields use clean vocabulary:** `leavesAccepted` and `annulusLeavesAccepted`
  conclude `CellAccepted`; `annulusTopAccepted` concludes `IndexAccepted 4 …` or `AnnulusTopBox`,
  which is stated with `layeredTrace`/`capProduct` (via `topIndexBound`).
- **Still working vocabulary inside the fields:**
  - the numbers: `StageGroup.cellBound` = `T10.progBQ`; `cellSinhBound` = `T2.Rup (T2.sinhUpQ x2)`;
  - which cells: `Leaf` = `T2.progMem`;
  - the data: `T2.specsK*`, `T2.CertData.certsK*`, `T10b.k3Done`;
  - the annulus bookkeeping: `T10b.annCands`, `T10b.annBQ`, `T10.certsOf`;
  - the meaning of one test: `ConfinedToAnnulus` = `T4.scOK`/`scale`/`PQ`.
- `topIndexBound` restates the `LayerBoxBound` alternative for m = 4 instead of reusing it.

Scores 4/4/4/3.

#### Appendix/ProgramVerdict
Two routes in one file:
- **clean:** `StageGroup.LeavesAccepted`, `cellCertificate_of_stage`, `StageGroup.cellCertificate`,
  `TrustedInputs.leavesAccepted_standard`/`_k3`, `TrustedInputs.cellCertificate`;
- **working:** `sigOf_datum_eq`, `cellVerdict_of_mode` (`BoydF345Chain.Mode` ⇒ `CellVerdict`), and
  `cellCertificate_of_cellsE` (`T10.CellsE`), used only for k = 4, d = 44..48.

`TrustedInputs.cellCertificate` is a readable four-way case split (k2, k3, k4 ≤ 48 annulus / ≥ 49,
k5). Scores 3/3/4/3.

Fix: put the working route in its own file (`Appendix/AnnulusRoute.lean`) so the clean route is
visible on its own.

#### Appendix/ProgramRowInputs, ProgramCellBound
- **ProgramRowInputs:** the search-tag translation and `toCellsEP` (annulus, working) remain.
  `toCellsKP`/`toCellsKC` moved out. `StageGroup.outsideTrace_le_cellBound` is still stated in working
  vocabulary (`BoydAssembly.Admissible`, `xOut`, `T4.Oout`). It obtains d·log house < L0 from the
  working `T10b.L_lt_of_not_boyd`, although the clean tree has `degree_mul_log_house_lt` (Region) for
  exactly this. Scores 3/3/3/2.
- **ProgramCellBound:** unchanged (4/4/4/4).

#### Appendix/ProgramVocabulary, LayerBox, CentreTable, WorkingIdentities, StageCover, DufresnoyPisotTree
- **ProgramVocabulary:** the iffs `accMS_iff_indexAccepted`, `leafAccept_iff_cellAccepted`,
  `leafAcceptLow_iff_cellAccepted`. These are what make the clean acceptance fields equal to the
  program's tests. 4/4/4/3.
- **LayerBox and CentreTable:** `In1..In5_eq_layeredTrace` (the centre table, n ≤ 5) and
  `layerBoxBound_iff_remBound3/4/5`. These are bridges, honestly placed. 3/4/3/2 (appendix material).
- **WorkingIdentities:** all clean↔working identities in one place (admissible, schurParam, skewTrace,
  firstIndex, datum, Theorem T, ρ table, search, crude remainder). 4/5/4/2.
- **StageCover:** `decide` facts for well-formedness and cover per group. 5/5/5/4.
- **DufresnoyPisotTree:** now imports WorkingIdentities, not CrossCheck.R1 (round-5 layering defect
  fixed). 5/5/5/4.

#### Summary table

| File | Read. | Decompl. | Naming | Paper |
|---|---|---|---|---|
| MainTheorem | 5 | 5 | 4 | 4 |
| Schur/LayeredTrace (new) | 4 | 5 | 3 | 4 |
| Rows/CertRow/Row (new) | 5 | 5 | 5 | 5 |
| Rows/CertRow/Cell | 5 | 5 | 4 | 4 |
| Rows/CertRow/Box (new) | 5 | 5 | 4 | 5 |
| Rows/CertRow/Accept (new) | 4 | 5 | 4 | 4 |
| Rows/CertRow/Region | 5 | 4 | 4 | 4 |
| Appendix/TrustedInputs | 4 | 4 | 4 | 3 |
| Appendix/ProgramVerdict (new) | 3 | 3 | 4 | 3 |
| Appendix/ProgramVocabulary (new) | 4 | 4 | 4 | 3 |
| Appendix/ProgramRowInputs | 3 | 3 | 3 | 2 |
| Appendix/ProgramCellBound | 4 | 4 | 4 | 4 |
| Appendix/LayerBox + CentreTable | 3 | 4 | 3 | 2 |
| Appendix/WorkingIdentities (new) | 4 | 5 | 4 | 2 |
| Appendix/StageCover (new) | 5 | 5 | 5 | 4 |
| Appendix/DufresnoyPisotTree | 5 | 5 | 5 | 4 |

### R6-B. Key question 1: can an outsider see exactly what is trusted?

**Much better than round 5.** The trust is one `Prop` with seven fields over a data parameter, and the
*logical form* of every field except one test is now stated in clean vocabulary:
- `CellAccepted`/`IndexAccepted` (closed forms, `crudeRemainder`, `LayerBoxBound` over
  `layeredTrace`);
- `CertValid`/`AnnulusValid` (R3);
- `CitedTheoremT`;
- `SearchProgramOutput`.

An outsider can read what each acceptance claim *means* in Schur terms without opening BoydTeam.
`leafAccept_iff_cellAccepted` proves that this is exactly the program's test.

**What remains opaque:**
- **The numbers fed into the claims** (`T10.progBQ` via T7's `cellBQstd`, `T2.Rup ∘ sinhUpQ`) and **the
  cell set** (`T2.progMem` over the trees). For *soundness* their definitions do not matter: the clean
  theorem `outsideTrace_le_programBound` proves that whatever `progBQ` computes bounds sg·O_n(P), and
  `progStage_sh` proves sinh x ≤ sh. For *re-checking* the trusted claims they do matter, since an
  outsider must evaluate these working functions.
- **`ConfinedToAnnulus`** (T4's `scOK`/`PQ`): the one field whose *meaning* is still working
  vocabulary (Assembly.md says so).
- **The data lists** (`specsK*`, `certsK*`, `k3Done`): transcriptions, unavoidable, and named.

So: **which fields, and what they say logically: yes. How to recompute the numbers inside them: only
via working-tree functions.**

### R6-C. Key question 2: does the clean route avoid the working tree?

**It avoids the working *assembly* and the working *mode proofs*, but not the working tree.**
Walking the proof of `mainTheorem`:

| piece | status |
|---|---|
| reciprocal, non-unit, d ≤ 3k rows | clean |
| d ≤ 31 row | clean, plus `T10b.searchClass_le8` (kernel enumeration, working) for d ≤ 8 |
| k = 1 row | clean, plus T8's kernel tree via `DufresnoyPisotTree` |
| k = 2, 3, 5 and k = 4, d ≥ 49: verdict logic | clean: `CellVerdict`, `verdict_of_cellAccepted`, `verdict_of_box`, `layeredTrace` |
| ... their outside bounds | clean certificate lemma, entered through `StageGroup.outsideTrace_le_cellBound`, which is stated in working vocabulary and uses `T10b.L_lt_of_not_boyd` (replaceable by the clean `degree_mul_log_house_lt`) |
| ... stage and cell choice | working T2 lemmas `cover_of_coverB`, `progStage_covers`, `progStage_sh`, `StageSpec.wf_props` (grid geometry) |
| k = 3 kernel-checked stages | `T10b.k3_done` (working kernel check), via `leafAccept_iff_cellAccepted` |
| **k = 4, d = 44..48** | **working**: `toCellsEP` → `T10.CellsE` → `BoydF345Chain.Mode`, T3's datum chain and T4's confinement |

There is no `CrossCheck` or `BoydAssembly2` import in BoydClean's Appendix, Rows or MainTheorem (my
grep). For k = 2, 3, 5 and k = 4 with d ≥ 49, what the working tree still contributes is the grid
geometry, one replaceable lemma, and kernel-checked data. The k = 4, d = 44..48 annulus row is the
remaining working island.

### R6-D. Fixes (code only)

1. **Restate `StageGroup.outsideTrace_le_cellBound` in clean vocabulary** (`Admissible`, `logMahler`,
   `outsideTrace`) and use `degree_mul_log_house_lt` instead of `T10b.L_lt_of_not_boyd`. Then
   `WorkingIdentities.admissible_iff_working` and `T4.Oout` leave the clean route.
2. **Split ProgramVerdict:** `Appendix/CertRowRoute.lean` (clean) and `Appendix/AnnulusRoute.lean`
   (working, k = 4, 44..48).
3. **Port the grid geometry** (`progStage_covers`, `progStage_sh`, `cover_of_coverB`) into
   `Appendix/StageCover.lean` with clean statements. These are lemmas about rationals, short, and the
   last working proofs on the main route.
4. **`topIndexBound`:** define it as the `LayerBoxBound` alternative (or reuse `LayerBoxBound 4` on a
   one-point box) so the annulus field shares the box vocabulary literally.
5. **`ConfinedToAnnulus`:** state it as a clean Schur–Cohn condition and prove the iff with T4's
   `scOK` in WorkingIdentities.
6. **`IndexAccepted`:** split the m = 2 case by sign into two predicates (or index by `sig : ℤˣ`, as
   `RemainderBound` does), so `verdict_of_cellAccepted` does not discharge impossible signs.
7. **Rename `capProduct`** → `quantumCapBound`; name the stage cuts by d0 (`stagesFromDegree 32`).

### R6-E. Mismatches with explain/Assembly.md (04:15)

1. **"`MainTheorem` does not import `BoydAssembly2` or any `CrossCheck` file".** Consistent with my
   grep of direct imports in Appendix, Rows and MainTheorem. I could not verify the transitive closure
   read-only.
2. **"The working proofs that remain are the grid cover (T2), `L_lt_of_not_boyd`, and the k = 4,
   d = 44..48 route".** Matches R6-C, but it omits the three kernel-checked working pieces on the main
   route: `searchClass_le8`, T8's tree and `T10b.k3_done`. The md mentions them elsewhere (steps 3 and
   5 of the proof list); this sentence alone understates the dependency. The md also does not note
   that `L_lt_of_not_boyd` has a clean replacement already in the tree (`degree_mul_log_house_lt`).
3. **"Still in working vocabulary inside the trusted fields: `G.cellBound` … and `ConfinedToAnnulus`".**
   This is an incomplete list. It omits `cellSinhBound` (`T2.Rup`/`sinhUpQ`), `Leaf` (`T2.progMem`),
   `annCands`/`annBQ`/`certsOf`, and the `k3Done` list in `groupK3.kernelChecked`.
4. **Trusted-field table: `searchOutput` "This is the one claim quantified over integer polynomials".**
   This contradicts the md's own opening paragraph, which lists two (`citedTheoremT` and
   `searchOutput`). The round-5 item 6 is half fixed.
5. **"`topIndexBound` (the `LayerBoxBound` alternative …)".** In the code `topIndexBound` is a separate
   definition that restates that alternative for m = 4; it is not defined through `LayerBoxBound`
   (R6-D item 4).
6. **"`capProduct x γ m = 4·sinh x·∏_{1≤j≤m−2}(1 − γj²)`".** Matches `Ico 1 (m − 1)`.
7. **The proof list (steps 1–6), "What carries the certificate rows" (items 1–5) and the box-claim
   section** match the code exactly, including `regionL0_eq_program` and the named stage cuts.
8. **Cross-check section ("`toCellsKP` and `toCellsKC` now live in CrossCheck/R5").** Consistent: they
   are absent from Appendix.

**Summary.**
- The assembly went from "the working assembly on translated inputs" to a genuinely clean certificate
  row. `row_certificate`, `CellVerdict`, `IndexAccepted`/`CellAccepted` and `LayerBoxBound` over
  `layeredTrace` carry k = 2, 3, 5 and k = 4 with d ≥ 49.
- The trusted fields are readable in Schur vocabulary, with one exception (`ConfinedToAnnulus`).
- The remaining working-tree dependencies are:
  - grid geometry;
  - one replaceable lemma (`L_lt_of_not_boyd`);
  - three kernel-checked data pieces;
  - the k = 4, d = 44..48 annulus route.
- Assembly.md is accurate apart from two incomplete lists and one leftover inconsistent sentence.

## G1 round 8: Explore

Grader G1, 13 Dec 2026. A new kind of job: a cold read of the exploratory track, graded on
*insight*, not polish.

Files read:
- in full: `Explore/RoucheJensen`, `AnnulusCount`, `SplitConfinement`, `Ronkin`, `MassGap`,
  `CountedConfinement`, `GroundState`;
- `Explore/Inertia` (459 lines): all statements, plus the proofs of the induction and of the
  reverse-root lemmas;
- for context only: the definitions they use from strict files (`Schur/Confinement.RootsInAnnulus`,
  `Schur/LayerFraction.layerNumerator`, `Basic/Roots.logMahler_le_mul_log_house`).

I grepped `lean/` for which `claim_*` Props are closed. Only after that did I read
`explain/Explore.{Inertia,Ronkin,SplitConfinement,MassGap}.md`, plus the one paragraph of
`Assembly.md` that mentions CountedConfinement. Read-only: no builds.

For each file, the four questions are answered in this order:
- **Idea:** what the code reveals cold;
- **View:** new view, or repetition of a strict chapter?
- **Paper:** would it make a paper section or figure?
- **Defects:** for insight-grading purposes.

### R8-A. Cold reading, file by file

**1. Inertia + RoucheJensen (read as one unit; RoucheJensen closes Inertia's open hypothesis).**
- *Idea.* Run the Schur–Cohn chain on a real u with no root on the unit circle and no unimodular
  parameter. Then #roots inside the disc = #{j < n : ∏_{i≤j}(1 − γ_i²) > 0}, and #roots outside =
  #{j : that product < 0} (`InertiaStatement`, proved as `inertiaStatement`). The code reveals the
  mechanism:
  - a step with |γ| < 1 removes one inside root (`InsideCountDropsByOne`);
  - a step with |γ| > 1 is a |γ| < 1 step on the reversed polynomial, up to a constant
    (`schurCohnStep_eq_C_mul_step_reverse`, `schurCohnParam_reverse` : γ(u*) = 1/γ(u));
  - reversal swaps inside and outside (`complexRoots_reverse`, `reverseSwapsCounts`).

  So the sign of the partial product records the parity of swaps.
- *The analytic core (RoucheJensen)*:
  - `mahlerMeasure_onRadius`: M(p(r·)) = |lead|·∏ max(r, |a|);
  - so, between two radii with no root in between, log M jumps by (number of roots below) ·
    log(r₂/r₁) (`logMahlerMeasure_onRadius_eq`);
  - along the homotopy u − tγu* (`schurHomotopy`), domination |γ u*| < |u| on a thin annulus
    (`exists_annulus_dominated`, by compactness) means no root ever crosses that annulus;
  - the count is (difference of two continuous log-Mahler measures)/log(r₂/r₁), i.e. a
    *continuous natural number*, hence constant on [0, 1] (`countBelow_schurHomotopy_zero_eq_one`).

  This is Rouché's theorem with Jensen's formula as the counting device, and no argument principle.
  I understood the whole proof from the code alone, and it is the most striking idea in the track.
- *View.* **Genuinely new.** The strict chapter has only the signature-(n, 0) case: the converse
  Schur–Cohn theorem `rootsInDisc_of_abs_schurCohnParam_lt`, plus the forward direction.
  Inertia is the full signature theorem. It explains the strict converse as the "all products
  positive" corner (`rootsInDisc_iff_chainInside_eq`), and the |γ| > 1 case as a reflection of the
  medium.
- *Paper.* Yes, a section. It also has a natural figure: the sign pattern of the partial products
  along the chain beside the root picture, with each swap step marked.
- *Defects (insight).*
  - Inertia still carries its scaffolding: `ContractiveStepCounts`, `SwapStep`, `ReverseSwapsCounts`
    and `InsideCountDropsByOne` are all now theorems, but they are still stated as Props with
    `claim_` aliases. A cold reader must chase RoucheJensen to learn they are closed.
  - `claim_naive_count_params_gt_one` ("#outside = #{|γ_j| > 1}") is defined but neither proved
    nor refuted. Cold, it looks like an open claim. The md says it is false (counterexample
    (z−2)(z−3)), but the code does not say so.
  - `claim_index_bound_from_inertia` is still open, although with `inertiaStatement` proved it is
    short: m leading parameters with |γ| < 1 make the first m partial products positive.
  - The generic sign lemmas (`pos_mul_iff_of_pos` …) and `card_filter_range_succ` sit in the file.

**2. AnnulusCount.**
- *Idea.* The roots of u in |z| < ρ are counted by the Schur–Cohn chain of the dilate u(ρz)
  (`countInDisc_eq_chainInside`). So, with two or three radii, the count in an annulus is a
  difference of chain counts (`countInAnnulus_add_chainInside`, `roots_in_two_annuli`). It closes
  `claim_annulus_count`.
- *View.* A direct corollary of inertia by dilation, not a new view. It is the *usable* form: a
  finite computation certifies "exactly r roots here".
- *Paper.* One corollary paragraph after the inertia section.
- *Defects.* `NoRootOnCircleOfRadius` duplicates the shape of `NoRootOnCircle` through dilation.
  This is fine.

**3. SplitConfinement.**
- *Idea.* Suppose the inside roots of P are known (certified by four chain counts) to lie in two
  disjoint annuli, with r roots in one and s in the other. Then the certificate's inner condition
  only has to be checked on the four boundary circles, and the inner level can be the *count-weighted
  average* (r·ℓ₁ + s·ℓ₂)/(r + s) (`splitCoeffs`, `cert_lemma_split_levels`,
  `cert_lemma_split_counted`). The code makes the point cold: a root near the circle pays the high
  level alone, instead of making every inside root pay it.
- *View.* It applies the strict certificate machinery (`inner_band_bound`,
  `cert_lemma_of_inside_budget`) with a refined budget. It is a new *budget*, not a new view.
- *Paper.* A remark, or an "improved certificate" subsection. Its value depends on the numerical
  gain, which the code cannot show.
- *Defects.*
  - `BandValid` duplicates `AnnulusValid`'s inner fields (and `BandValid.potential_le` duplicates
    `AnnulusValid.potential_le_inner_budget`).
  - `sum_map_ite_const` is a generic helper.
  - The three-level and differing-slope generalisations are absent; they are mentioned in the md
    only.

**4. CountedConfinement.**
- *Idea.* "All roots in the annulus" ⇔ "the annulus holds deg u roots" (`confined_iff_counted`),
  specialised to the degree-4 `layerNumerator` of the strict `LayerFraction`.
- *View.* Bookkeeping. It is a bridge between the strict confinement predicate and the counting
  predicate.
- *Paper.* No; it is a one-line remark.
- *Defects.* `confinedNumerator_iff_counted` hard-codes n = 4, and only `Assembly.md` explains why.

**5. Ronkin.**
- *Idea.* N_P(t) = log M(P(e^t z)) (`ronkin`) is convex and piecewise linear in t
  (`convexOn_ronkin`, `ronkin_sub`). Its kinks sit at the log-moduli of the roots, and its slope on a
  root-free interval is the number of roots below. Its *value* at 0 is log M(P) (`ronkin_zero`).
  Its *slope* just left of 0 is k = #inside roots (`exists_ronkin_eq_left_of_zero`). Its slope
  beyond log house is d (`ronkin_of_log_house_le`). Convexity alone then gives the phase-triangle
  edge x ≤ (d − k)·log house (`phaseTriangle_of_ronkin`). The file checks by `rfl` that this is
  literally the same statement as the strict `logMahler_le_mul_log_house`.
- *View.* **Genuinely new.** The strict proof sums over the outside roots. Here the bounded quantity
  (x), the row index (k), the degree (d) and the house all become features of *one* convex function.
  It shares RoucheJensen's machinery (`onRadius`, `mahlerMeasure_onRadius`), so inertia and Ronkin
  are the same picture: the count is the slope of log M(p(r·)).
- *Paper.* **The best figure in the project**: the graph of N_P, marked with its value at 0, its
  left slope k, its kinks at log|β|, and its final slope d. The phase-triangle inequality then reads
  off the figure as "chord slope ≥ left slope".
- *Defects.*
  - The `rfl` cross-check is a proof-irrelevance equality between two proofs. It is valid, but
    unusual and puzzling cold. `example : <statement> := phaseTriangle_of_ronkin` beside the strict
    name would say the same thing plainly.
  - The left slope is an affine identity on [−ε, 0], not a derivative statement (fine).

**6. MassGap.**
- *Idea.* For F = Φ₃, the energy Σ log|Φ₃(β)| = log|Res(P, Φ₃)| is 0 or ≥ log 3, because
  |Res| = a² − ab + b² (the norm form of ℤ[ω]), and that form never takes the value 2
  (`int_sq_sub_mul_add_sq_ne_two`, `cyclotomic_three_energy_gap`, `minNormAboveOne_three`).
  `claim_minNormAboveOne_table` states the conjectured smallest non-unit norms n_q for q ≤ 12.
- *View.* New, and arithmetic. It sharpens GroundState's universal gap log 2 per cyclotomic test.
  The strict chapters use only "energy ≥ 0".
- *Paper.* A remark with a table (q, n_q, log n_q). It is worth a paragraph only if the gap
  changes a numerical bound, which the code cannot tell.
- *Defects.*
  - Only q = 3 is proved; the table is a claim.
  - The definition `MinNormAboveOne q n` says "|Res(P, Φ_q)| = 1 or ≥ n". Cold, I needed the q = 3
    instance to see that n is the minimal non-unit norm.

**7. GroundState** (graded in round 7). It proves the universal quantisation: energy = 0 or
≥ log 2, with `IsGroundState` and the gap lemma. It is small and correct, and MassGap is its sharp
companion.

### R8-B. Insight scores

Columns:
- **New view:** 1 = repetition, 5 = a genuinely different explanation of strict facts.
- **Depth:** the mathematics the code reveals cold.
- **Paper value:** as a section or figure.
- **Readiness:** how close the file is to STRICT quality.

| File | New view | Depth | Paper value | Readiness |
|---|---|---|---|---|
| Inertia + RoucheJensen | 5 | 5 | 5 | 3 |
| AnnulusCount | 2 | 3 | 3 | 4 |
| SplitConfinement | 3 | 3 | 3 | 3 |
| CountedConfinement | 1 | 1 | 1 | 4 |
| Ronkin | 5 | 4 | 5 | 4 |
| MassGap | 4 | 3 | 3 | 3 |
| GroundState | 3 | 2 | 2 | 5 |

### R8-C. What to promote to STRICT first, and why

**First: Inertia + RoucheJensen + AnnulusCount, as `Schur/Inertia.lean` (with
`Basic/JensenCount.lean` for the Mahler-measure counting).**
1. It is unconditional: no `claim_*` remains on its path. The only hypotheses are no circle root and
   no unimodular parameter.
2. It *generalises* a strict theorem instead of sitting beside one. The strict converse Schur–Cohn
   theorem becomes the all-positive corner. The strict machinery is reused rather than duplicated:
   `schurCohnStep`, `reverse_prod_X_sub_C` and `dilate` are all strict already.
3. Downstream work needs it: AnnulusCount, SplitConfinement and CountedConfinement all go through
   `inertiaStatement`, and the m = 3 staircase input ("exactly r roots in this annulus") exists only
   through it.
4. It carries the deepest idea in the track (Jensen-counting Rouché). Promoting it also brings in the
   `onRadius` / `mahlerMeasure_onRadius` lemmas that Ronkin needs, so Ronkin can follow at almost
   no cost.

Promotion work:
- **Remove the scaffolding.** Replace `ContractiveStepCounts`, `SwapStep`, `ReverseSwapsCounts`,
  `InsideCountDropsByOne` and their `claim_` aliases with direct theorems:
  - `insideCount_schurCohnStep_add_one_of_sq_lt_one`;
  - `counts_schurCohnStep_of_one_lt_sq`;
  - `insideCount_reverse`.
- **Refute the naive claim in Lean:** `theorem not_claim_naive_count_params_gt_one`, using
  u = X² − 5X + 6.
- **Prove `claim_index_bound_from_inertia`**, now unconditional and short.
- **Move or replace shared code.**
  - Move the generic sign and filter lemmas, and `countBelow` / `onRadius` /
    `mahlerMeasure_onRadius`, to Basic.
  - Replace `chainParam` with the strict `schurCohnParam (schurCohnSeq u j)`, or make it the strict
    name.
  - Unify `complexRoots` with the strict `(u.map (algebraMap ℝ ℂ)).roots` usage.

**Second: Ronkin**, as `Basic/Ronkin.lean` or an appendix to `Basic/Roots`. It costs nothing once
`mahlerMeasure_onRadius` is strict. It gives the paper its central figure. It re-proves a strict
inequality by a different route, without replacing it.

**Not yet:**
- SplitConfinement: promote it only once the numerics show the count-weighted level matters.
  Merge `BandValid` into `AnnulusValid` when it is promoted.
- MassGap: wait for the table or a numerical use.
- CountedConfinement: fold it into the promoted Inertia file as one lemma.

### R8-D. Comparison with the explain/Explore.*.md files

Matches: the md files describe the same theorems I read cold. In particular I confirmed:
- the Jensen-homotopy route of RoucheJensen;
- the swap mechanism;
- counted confinement by dilation;
- the count-weighted level of SplitConfinement;
- the value/slope/kink reading of Ronkin;
- the q = 3 norm-form argument.

The md files' "what it does not do" sections are honest and agree with the code.

Clarity defects:
1. **Explore.Inertia.md contradicts itself across its revisions.**
   - The status line says "UNCONDITIONAL". But the sections "What is proved, what is assumed" and
     "Promotion" still present `ContractiveStepCounts` / `ReverseSwapsCounts` as hypotheses that
     "stay a hypothesis".
   - The corollary table still says `claim_annulus_count` is "conditional … not yet proved", while
     a later section says it is proved.

   The code is unconditional (`inertiaStatement`, `annulusCount`). A reader of the md top-down meets
   three different statuses for the same theorem.
2. **The false claim.** The md says the false form is recorded "so that nobody builds on it". In the
   code, `claim_naive_count_params_gt_one` is a `def … : Prop` indistinguishable from the true or
   open claims around it. The refutation (with its counterexample) exists only in the md.
3. **RoucheJensen has no md of its own.** Its paper paragraph is "Promotion, step 2" inside
   Explore.Inertia.md. The file name (Rouché, Jensen) and the md location do not meet.
4. **`claim_index_bound_from_inertia`.** The md calls it "conditional on inertia". With inertia
   proved, it is simply open, and short. The md also says it does not touch R2's index theorem
   without the series↔polynomial bridge. That bridge (`schurParam_blaschke`) has been strict since
   Schur round 1, but only for u with all roots in the disc. So the md should say that the bridge
   exists for the (n, 0) case and is missing for a general signature, rather than describe it as
   absent.
5. **Ronkin: "Lean accepts the equality by proof irrelevance, so the types are identical."** This is
   accurate, but it is the code's least readable line. The md has to explain a device that a
   plainer formulation would make unnecessary.
6. **MassGap: "Table … (from standard facts; no computation)".** Consistent with the code (a claim
   Prop). It should be read as unverified. The md's N5 reader check (compare LP slacks with
   τ·log n_q) is the real test of the file's value, and it has not been run.
7. **CountedConfinement has no Explore md.** Its only explanation, including why it is specialised
   to degree 4, is one bullet in `Assembly.md`.

**Summary.** Two ideas in the exploratory track are genuinely new views:
- Inertia via Jensen-counting Rouché;
- the Ronkin function as "value = x, slope = k, kinks = root moduli".

Both deserve paper sections, and Ronkin gives the best single figure. Inertia (+RoucheJensen,
AnnulusCount) should be promoted first: it is unconditional, it generalises the strict converse
Schur–Cohn theorem, and the counted-confinement work depends on it. The main clean-up is to remove
the now-proved claim scaffolding and to refute the naive count in Lean rather than in prose.

## G1 round 9

Grader G1, 13 Dec 2026. Strict re-grade of the promoted inertia work. Same method: I read the code
first, then wrote the scores and code-only fixes, and only then read the md files
(`explain/Schur.md` §RootCount–CrossCheck, `explain/Schur.ContractiveStep.md`, and the
MahlerRadius/Ronkin section of `explain/Statement-Basic.md`).

Files read in full:
- `Basic/MahlerRadius.lean`;
- `Schur/SchurCohnRecursion.lean`, `Schur/RootCount.lean`, `Schur/ContractiveStep.lean`,
  `Schur/Inertia.lean`, `Schur/SchurCohnConverse.lean`, `Schur/CountedConfinement.lean`;
- `Basic/Ronkin.lean`;
- `CrossCheck/Inertia.lean`.

I also checked the Schur umbrella's imports, the remaining `Explore/Inertia.lean` (102 lines, now
holding `NaiveOutsideCount` and its refutation), and line lengths (none over 100 characters).
Read-only: no builds.

### R9-A. Cold reading

**Basic/MahlerRadius.**
- `countInDisc p r` counts the roots of p ∈ ℂ[X] with |a| < r, with multiplicity.
- `onRadius p r = p(r·z)`.
- `mahlerMeasure_onRadius`: M(p(r·)) = |lead|·∏ max(r, |a|).
- `prod_max_eq_mul_pow`: moving the radius from r₁ to r₂ multiplies the product by
  (r₂/r₁)^{#roots below r₁}, provided no root lies between.
- `logMahlerMeasure_onRadius_eq`: log M(p(r₂·)) = log M(p(r₁·)) + countInDisc·log(r₂/r₁).

This is the whole "count by two circle averages" idea in 64 lines. It is clear cold, and it sits
in Basic because it is purely about complex polynomials.

**Schur/SchurCohnRecursion.** Three step identities:
- `schurCohnSeq_schurCohnStep` (index shift);
- `mul_one_sub_sq_schurCohnParam`: (1 − γ²)u = z·step u + γ·(step u)*;
- `schurCohnStep_ne_zero`.

Small and clean.

**Schur/RootCount.**
- Definitions: `complexRoots u`; `insideCount u` (an `abbrev` for `countInDisc (u.map …) 1`);
  `outsideCount u` (a filter on `complexRoots`); `countInAnnulus`; `NoRootOnCircle`;
  `NoRootOnCircleOfRadius`.
- Facts:
  - inside + outside = degree, given no circle root;
  - reversal inverts the roots with multiplicity (`complexRoots_reverse`, via
    `roots_one_sub_C_mul_X`), hence swaps the two counts;
  - counts are invariant under nonzero scalars;
  - `insideCount_mul`, `insideCount_X`;
  - the RootsInDisc ⇔ insideCount = degree bridge.

Clear. The count definitions are asymmetric: one is through `countInDisc`, the other two are
direct filters.

**Schur/ContractiveStep.** It is the Explore RoucheJensen, promoted. It contains:
- `exists_annulus_dominated` (compactness);
- `schurHomotopy u t = u − tγu*`;
- continuity of the two log-Mahler measures in t;
- `countInDisc_schurHomotopy_zero_eq_one`: the count is a continuous ℕ-valued function on [0, 1],
  hence constant;
- `noRootOnCircle_schurCohnStep`;
- the main theorems `insideCount_schurCohnStep_add_one_of_sq_lt_one` and
  `counts_schurCohnStep_of_sq_lt_one`.

I can state the whole Rouché-by-Jensen argument from the statements alone. All four of the old
claim Props are gone.

**Schur/Inertia.**
- Definitions: `chainParam`, `chainProduct` (∏_{i≤j}(1 − γ_i²)), `chainInside`, `chainOutside`.
- Results:
  - `schurCohnParam_reverse` (γ(u*) = 1/γ(u));
  - `schurCohnStep_eq_C_mul_step_reverse`;
  - the swap step `counts_schurCohnStep_of_one_lt_sq`;
  - the induction `inertia_of_natDegree_eq`;
  - the clean wrapper **`inertia`**: insideCount = chainInside, outsideCount = chainOutside;
  - `chainProduct_pos`, `le_chainInside` and `chainInside_eq_of_sq_lt_one`;
  - the **index bound** `le_insideCount_of_sq_lt_one`: m leading |γ| < 1 ⇒ at least m inside roots.
    This was the round-8 open claim, now proved.
- Also present:
  - four generic sign lemmas (`pos_mul_iff_of_pos` …) and `card_filter_range_succ`;
  - `noRootOnCircle_of_abs_schurCohnParam_lt`, a *separate* degree induction (public, exposing n)
    that uses only the step identity and `aeval_reverse_of_norm_eq_one`, not inertia.

**Schur/SchurCohnConverse.**
- `rootsInDisc_of_abs_schurCohnParam_lt` is now a five-line corollary: no circle root (by the
  lemma above), all products positive, so inertia gives insideCount = n.
- The old direct induction **is still here**, as the public `rootsInDisc_of_natDegree_eq_of_abs_lt`
  (exposing n) and `rootsInDisc_of_abs_schurCohnParam_lt_elementary`. Its base case is the same
  text as the base case of `noRootOnCircle_of_abs_schurCohnParam_lt`.
- Then come the chain-form corollaries: `chainProduct_pos_of_rootsInDisc`,
  `inertia_of_rootsInDisc`, `rootsInDisc_of_chainInside_eq`, `rootsInDisc_iff_chainInside_eq`.

**Schur/CountedConfinement.**
- `complexRoots_dilate` (the roots scale by 1/ρ) and `insideCount_dilate`.
- `countInDisc_eq_chainInside`: the radius-ρ count is the chain count of u(ρz).
- The annulus count as a difference of chain counts, and `roots_in_two_annuli`.
- `rootsInAnnulus_iff_countInAnnulus`, `confined_iff_counted`.
- `norm_lt_of_dilate_chainInside_eq`.

It is clear and complete. The degree-4 specialisation is gone.

**Basic/Ronkin.**
- `ronkin P t = log M(P(e^t·))`, `rootTerm`, and `ronkin_eq_sum`.
- Convexity, plus `ronkin_sub` (integer slopes between kinks).
- Value at 0 = log M (`ronkin_zero`); left slope k (`exists_ronkin_eq_left_of_zero`); slope d past
  log house (`ronkin_of_log_house_le`). These are bundled as `ronkin_value_slope_kink`.
- `phaseTriangle_of_ronkin` by "chord slope ≥ left slope".

The proof-irrelevance `rfl` device is gone. It is replaced in CrossCheck by two theorems with
identical statements (`phaseTriangle_by_convexity`, `phaseTriangle_by_outside_roots`), which reads
plainly. `sum_map_filter_eq` is a generic helper.

**CrossCheck/Inertia.**
- The strict `inertia` proves `Explore.InertiaStatement`.
- The naive count is refuted (it cites `Explore.not_naiveOutsideCount`, a Lean proof with
  u = (z−2)(z−3)).
- `chainParam` agrees with T3's `gam ∘ chain`; the converse is restated in T3 vocabulary.
- The two phase-triangle routes are stated with the same statement.

This is exactly what a cross-check file should be.

### R9-B. Scores (strict rubric)

| Module | Read. | Decompl. | Naming | Paper | Done? |
|---|---|---|---|---|---|
| Basic/MahlerRadius | 5 | 5 | 4 | 5 | **done** |
| Schur/SchurCohnRecursion | 5 | 4 | 4 | 4 | **done** |
| Schur/RootCount | 4 | 4 | 4 | 4 | **done** |
| Schur/ContractiveStep | 4 | 5 | 4 | 5 | **done** |
| Schur/Inertia | 4 | 3 | 4 | 5 | not done |
| Schur/SchurCohnConverse | 4 | 3 | 4 | 4 | not done |
| Schur/CountedConfinement | 4 | 4 | 4 | 4 | **done** |
| Basic/Ronkin | 5 | 4 | 5 | 5 | **done** |
| CrossCheck/Inertia | 5 | 5 | 5 | 4 | **done** |

One-line reasons for the scores below 5:
- MahlerRadius N4: `onRadius p r` (ℂ[X]) and the strict `dilate ρ u` (ℝ[X], Confinement) are the
  same operation under two names.
- SchurCohnRecursion D4 / N4 / P4: a small grab-bag of step identities under a name that suggests
  more.
- RootCount R4 / D4 / N4: the asymmetric count definitions. `roots_one_sub_C_mul_X` and
  `complexRoots_C_mul` are generic root facts sitting in a Schur file.
- ContractiveStep R4 / N4: `continuous_logMahlerMeasure_onRadius` has a generic name, but its
  hypothesis is specific to `schurHomotopy`. `countInDisc_map_eq_insideCount` is a RootCount fact.
- **Inertia D3:**
  - the public generic sign lemmas and `card_filter_range_succ`;
  - the public induction `inertia_of_natDegree_eq` beside its wrapper `inertia` (the exposed-n
    shape I flagged in Schur round 1);
  - `noRootOnCircle_of_abs_schurCohnParam_lt`, an independent induction (also exposing n) that has
    nothing to do with inertia and is placed in this file only because the converse needs it.
- **SchurCohnConverse D3:** two public proofs of the converse (via inertia, and `_elementary` via the
  old induction, with its exposed-n helper). The elementary induction's base case is duplicated
  verbatim with Inertia's `noRootOnCircle` lemma.
- CountedConfinement 4s: clean. The `NoRootOnCircleOfRadius` / `CountingRadius`-style hypotheses
  are repeated three times in `roots_in_two_annuli`.
- Ronkin D4: `sum_map_filter_eq` is generic.
- CrossCheck P4: as a paper item it is an appendix table, which is its purpose.

### R9-C. Code-only fixes

1. **Inertia:**
   - Make `inertia_of_natDegree_eq` `private` (or prove `inertia` by
     `induction h : u.natDegree generalizing u`).
   - Move the four sign lemmas (check Mathlib's `mul_pos_iff_of_pos_right`,
     `mul_neg_iff_of_pos_right`, …) and `card_filter_range_succ` to Basic or replace them with Mathlib.
   - Move `noRootOnCircle_of_abs_schurCohnParam_lt` to SchurCohnConverse (its only user) and make
     its degree induction private.
2. **SchurCohnConverse:** decide on one proof.
   - Either delete `rootsInDisc_of_natDegree_eq_of_abs_lt` and `_elementary`;
   - or keep the elementary proof as a deliberate second route, made private, and derive the
     no-circle-root lemma from the same induction (one induction that yields both "no root on the
     circle" and "all roots inside"), so the base case is not written twice.
3. **RootCount:** define all three counts uniformly:
   - `insideCount u := countInDisc (u.map …) 1`;
   - `outsideCount u := card (complexRoots u) − countInClosedDisc …` (or a `countOutsideDisc` in
     MahlerRadius);
   - `countInAnnulus` through `countInDisc` differences;

   or define all three as filters and keep `countInDisc_map` as the bridge. Move
   `roots_one_sub_C_mul_X` and `complexRoots_C_mul` to `Basic/ComplexEval` or `Basic/Reverse`.
4. **MahlerRadius / Confinement:** relate the two dilations by a lemma
   `(dilate ρ u).map (algebraMap ℝ ℂ) = onRadius (u.map (algebraMap ℝ ℂ)) ρ`, or rename one to
   match the other.
5. **ContractiveStep:** rename `continuous_logMahlerMeasure_onRadius` →
   `continuous_logMahlerMeasure_schurHomotopy`. Move `countInDisc_map_eq_insideCount` to RootCount.
6. **CountedConfinement (optional):** bundle `0 < ρ`, `NoRootOnCircleOfRadius u ρ` and the
   chain-parameter condition into `CountingRadius u ρ` (as Explore/SplitConfinement already does),
   and state `roots_in_two_annuli` with three `CountingRadius` hypotheses.
7. **Ronkin (optional):** move `sum_map_filter_eq` to Basic (Mathlib may have
   `Multiset.sum_map_filter` / `Multiset.filter_map` forms).

### R9-D. Comparison with the md files

Matches:
- `Schur.ContractiveStep.md`'s four-step paragraph is exactly the code's lemma sequence.
- Its "one notion of count" section is true for `insideCount` and the radius-ρ count.
- The Ronkin section matches, including the replacement of the `rfl` device by the CrossCheck pair.
- The CrossCheck bullet list matches.

Clarity defects:
1. **Schur.md: "SchurCohnConverse, now a corollary … The earlier direct induction is replaced."** It
   is not replaced. `rootsInDisc_of_natDegree_eq_of_abs_lt` and
   `rootsInDisc_of_abs_schurCohnParam_lt_elementary` are still public in the file. The md describes
   the intended end state, not the code (R9-C fix 2).
2. **Schur.md lists `noRootOnCircle_of_abs_schurCohnParam_lt` as a corollary of Inertia.** In the
   code it is an independent induction on the degree that never uses `inertia`. It is a
   prerequisite of the inertia route to the converse, not a consequence of inertia.
3. **"`countInDisc` … is the only root count by disc. The real-polynomial counts are special
   cases."** This is true for `insideCount`. But `outsideCount` and `countInAnnulus` are defined
   independently as filters on `complexRoots`, so "one notion of count" holds for discs only
   (R9-C fix 3).
4. **"`insideCount u` is the abbreviation `countInDisc (u.map …) 1`".** This is accurate. Since it is
   an `abbrev`, `rw [insideCount]` and `simp` see through it, while `outsideCount` is opaque. A
   reader of the md would not predict that asymmetry in proofs.
5. **The md doesn't mention the two dilation names (`onRadius`, `dilate`) for the same
   operation.**

**Summary:** 7 of 9 modules are done. The promotion succeeded where it matters:
- the Jensen-counting Rouché (ContractiveStep), the inertia theorem, the index bound, counted
  confinement and the Ronkin function are all strict, readable cold, and claim-free;
- the naive count is refuted in Lean.

Not done:
- **Inertia:** generic lemmas, exposed induction, and a misplaced no-circle-root induction.
- **SchurCohnConverse:** two public proofs of the same theorem, against the md's "replaced".

Both are reorganisation fixes, not mathematics.

## G2 round 7

Grader G2, final cold read of the assembly (R5c, R5d).
- **Files:**
  - `MainTheorem.lean`;
  - `Appendix/{TrustedInputs, CellBoundTable, CertRowRoute, AnnulusRoute, KernelCertificates,
    StageGrid, StageCover, CentreTable (programCentre_* read in part), LayerBox (signatures),
    ProgramVocabulary (signatures), ProgramCellBound (signatures), WorkingIdentities, ConfinementTest
    (signatures), CoefficientLists, FractionFreeSchur, DufresnoyPisotCheck (signatures),
    DufresnoyPisotTree}`;
  - `Rows/CertRow/*`, `Certificate/InsideConfinement`.
- **Method for question 3:** I cannot walk constants read-only. Instead I extracted every
  `BoydTeam.*`/`BoydF345A.*` reference in each Appendix and CertRow file and every `open … (…)` list,
  and separated definitions from theorems by reading the working-tree declarations they name.
- explain/Assembly.md (06:11) was read after R7-A to R7-C. No builds.

### R7-A. Cold reading

#### MainTheorem
- `TrustedInputs.searchClass`: d ≤ 9 from `T5.searchClass_le9`; 10..31 from `searchOutput`.
- `TrustedInputs.cellCertificate` (moved here): k2 and k3 go through `cellCertificate` with
  `leavesAccepted_of_kernel` and the kernel facts `groupK2_kernelAccepted`/`groupK3_kernelAccepted`;
  k4 with d ≤ 48 goes to `annulusCellCertificate`; k4 with d ≥ 49 and k5 go through `cellCertificate`
  with the trusted leaves.
- `mainTheorem`: unchanged; it ends in `row_certificate`.

Scores 5/5/4/5. The nine-bullet `rcases` is the only mechanical spot.

#### Appendix/TrustedInputs and CellBoundTable
- **Stage cuts are now by degree:** `stagesEndingBy specs d` counts the leading stages with d1 ≤ d.
  `searchStagesK2/K3 = stagesEndingBy … 31`, `annulusStagesK4 = … 48`. This fixes R6-D item 7.
- `StageGroup.cellBound` is the clean `tableBound`: Rup of the minimum, over matching standard
  certificates, of the four-corner maximum of `certificateBound`, starting from `trivialBound`. It is
  defined in `CellBoundTable` and proved equal to T7's `cellBQstd` by unfolding
  (`tableBound_eq_cellBQstd`).
- `ConfinedToAnnulus γ ρo ρi` is now clean: for both tails s = ±1, `layerNumerator γ s 4` has degree 4
  and `RootsInAnnulus` (fixes R6-D item 5). `annulusBound` = Rup of `cornerBound`.
- `AnnulusTopBox` concludes `LayerVerdict 4` (shared with `LayerBoxBound`; fixes R6-D item 4).
- `kernelCheckedCertificates = [k2_31_41]` is excluded from `standardCertificates`. `groupK2` now
  carries `kernelChecked = T2.k2DoneA`.

Scores 4/4/5/4.

#### Appendix/CertRowRoute
- `StageGroup.outsideTrace_le_cellBound` is now in clean vocabulary (`NonReciprocalUnit`,
  `outsideTrace`, `logMahler`). It uses `degree_mul_log_house_lt` and `exists_root_norm_eq_house`
  (fixes R6-D item 1).
- `cellCertificate_of_stage` and `cellCertificate` use only StageGrid's clean lemmas
  (`gridBounds_of_wellFormed`, `exists_leaf_containing`, `sinh_le_cellSinhBound`,
  `exists_stage_of_coverB`).
- `StageGroup.KernelAccepted` is stated with the program's `T10.LeafAccept` and `T10.progBQ`, on the
  unsplit grid. This is the correct place for working vocabulary: it is the statement of the kernel
  leaves.
- `leavesAccepted_of_kernel` converts through `leafAccept_iff_cellAccepted` and `cellBound_eq_progBQ`.
- `groupK2/3_kernelAccepted`: `T2.k2_doneA`, `T10b.k3_done`.

Scores 4/5/4/4.

#### Appendix/StageGrid, StageCover
- **StageGrid:** the grid geometry is ported into the clean tree (fixes R6-D item 3):
  - `gridBounds_of_wellFormed`;
  - `inverseDegree_mem_of_contains`;
  - `exists_stage_of_coverB`;
  - `exists_gridIndex`;
  - `exists_splitLeaf_containing` (halving);
  - `exists_leaf_containing` (the x-roof taken at s1, valid since k ≥ 0);
  - `leaf_x2_mem_unitInterval`;
  - `sinh_le_sinhTaylorUpper` (degree 9);
  - `lt_programRound`;
  - `sinh_le_cellSinhBound`.

  Each statement is about the T2 definitions only (`progMem`, `s1Q`…`x2Q`, `Rup`, `sinhUpQ`). 4/5/4/4.
- **StageCover:** `decide` facts, now including the three cut values and
  `groupK4Annulus_contains`/`_minDegree_pos`. 5/5/5/4.

#### Appendix/AnnulusRoute and Certificate/InsideConfinement
- **AnnulusRoute:**
  - `outsideTrace_le_annulusBound`: R3's `cert_lemma_annulus`, corners and round-up give
    a.sig·O_n ≤ `annulusBound`.
  - `annulusCellCertificate` (k = 4, d = 44..48): m ≤ 3 goes through `CellAccepted 3`; m = 4 goes
    through `IndexAccepted 4`, or through the box at P's own point, then either the standard
    `LayerVerdict` or an annulus candidate. For the candidate, `ConfinedToAnnulus` at P's layers puts
    P's inside roots in the annulus.

  Long (about 60 lines in the last theorem) but linear and readable. The working route `CellsEP.toE`
  is gone. 4/4/4/4.
- **InsideConfinement:** `layerIn_eq_schurCohnLayer`; `layerNumerator_layerIn` (at P's inside layers
  with tail σ, the layer numerator is a non-zero multiple of the inside polynomial: the Schur algorithm
  run backwards rebuilds it); `insideRoots_mem_annulus`. Short and clear: a real lemma. 5/5/5/5.

#### Appendix/KernelCertificates
`ofT4` and `certValid_ofT4`: a field-by-field translation of T4's certificate into the clean
`CertData`. The minimum in T4's (C0) splits into the clean two-sided form. Then `programL0_eq_T6`,
`standardCertificateHolds_k2_31_41` (from `T6.S31.all_valid` and `T6.Raw.qR_eq`), and
`TrustedInputs.allStandardCertificates`. It is now wired (round-5 orphan fixed). 4/5/4/4.

#### Appendix/CentreTable, LayerBox, ProgramVocabulary
- **CentreTable:** proves the program's centre polynomials C_1..C_5 (the definitions of
  `BoydF345A.SchurAlgebra5`) equal `logDerivCentre`. It unrolls the inverse Schur steps
  (`firstCoeffs_inverseSchurStep`, `firstLogDerivCoeffs`) and closes with `ring_nf`/`field_simp`.
  It uses no working theorem; only C_n and T3's `In_n` (definitions). The proofs are long `simp only
  […] at …` cascades under `maxHeartbeats 4000000`, so they are machine-shaped but honest. 3/4/4/3.
- **LayerBox and ProgramVocabulary:** the iffs, now resting on CentreTable (definitions only). 4/4/4/3.

#### Appendix/CoefficientLists, FractionFreeSchur, DufresnoyPisotCheck, DufresnoyPisotTree
- **CoefficientLists:** `evalCoeffs` and the soundness of T8's list arithmetic and its interval sign
  tests.
- **FractionFreeSchur:** the Bareiss form of the clean Schur algorithm (`fracFreeStep`,
  `schurSeq_mul_ffDen`, `LevelInside`, `ffNum_affine_in_last`).
- **DufresnoyPisotCheck:** `false_of_nodeChk`.
- **DufresnoyPisotTree:** eight dyadic intervals with T8's `chk1..chk8`; `dufresnoyPisotDepthBound`;
  `row_one_inside_proved`.

The tree's *soundness* is now a clean proof, and only T8's data, definitions and `decide` facts are
used. This is a strong improvement over round 6.

Scores: CoefficientLists 4/5/4/3, FractionFreeSchur 4/5/4/4, DufresnoyPisotCheck 3/4/4/3 (long
list-index lemmas), DufresnoyPisotTree 5/5/5/5.

#### Off-route code inside Appendix
These are still in Appendix and in the import closure of MainTheorem, but serve only CrossCheck:
- `ProgramCellBound.outsideTrace_le_programBound` (uses the working theorems `T6.Raw.cellBQ_choice`,
  `T10b.cornerQ_cast`; consumer: CrossCheck/ProgramRowInputs);
- `WorkingIdentities`' `datum_*`, `schurParam_eq_working`, `citedTheoremT_iff_working` (they use
  `T4.Scoef_eq_roots`, `T4.mIdx_spec`; consumers: CrossCheck);
- `Appendix/ConfinementTest` (uses `T4.X_mul_scStep`; imported only by CrossCheck/ProgramRowInputs and
  R3Confine).

They do not enter `mainTheorem`'s proof (no route file references them). But a reader who scans
Appendix for working theorems finds them and must check by hand that they are off-route.

#### Rows/CertRow
- **Accept:** `IndexAccepted` now has one m = 2 branch with `if sig = 1 then … else …`. This fixes
  R6-D item 6; `verdict_of_indexAccepted` is split out. 5/5/4/4.
- **Box:** `LayerVerdict` and `verdict_of_layerVerdict` are factored out of `LayerBoxBound`. 5/5/5/5.
- **Schur/LayeredTrace:** `capProduct` renamed `quantumCapBound`.
- Row, Cell and Region are unchanged.

#### Summary table

| File | Read. | Decompl. | Naming | Paper |
|---|---|---|---|---|
| MainTheorem | 5 | 5 | 4 | 5 |
| Appendix/TrustedInputs + CellBoundTable | 4 | 4 | 5 | 4 |
| Appendix/CertRowRoute | 4 | 5 | 4 | 4 |
| Appendix/AnnulusRoute | 4 | 4 | 4 | 4 |
| Appendix/KernelCertificates | 4 | 5 | 4 | 4 |
| Appendix/StageGrid | 4 | 5 | 4 | 4 |
| Appendix/StageCover | 5 | 5 | 5 | 4 |
| Appendix/CentreTable | 3 | 4 | 4 | 3 |
| Appendix/LayerBox + ProgramVocabulary | 4 | 4 | 4 | 3 |
| Appendix/CoefficientLists | 4 | 5 | 4 | 3 |
| Appendix/FractionFreeSchur | 4 | 5 | 4 | 4 |
| Appendix/DufresnoyPisotCheck | 3 | 4 | 4 | 3 |
| Appendix/DufresnoyPisotTree | 5 | 5 | 5 | 5 |
| Appendix/ConfinementTest (off-route) | 4 | 3 | 4 | 2 |
| Certificate/InsideConfinement | 5 | 5 | 5 | 5 |
| Rows/CertRow/Accept | 5 | 5 | 4 | 4 |
| Rows/CertRow/Box | 5 | 5 | 5 | 5 |
| Rows/CertRow/{Row, Cell, Region} | 5 | 5/5/4 | 5/4/4 | 5/4/4 |

### R7-B. The three final questions

**1. Can an outsider see exactly what is trusted? Yes, with a short glossary of working definitions.**
- The trust is `TrustedInputs trees : Prop`, with 7 fields over a data parameter. Every field's
  logical form is now in clean vocabulary:
  - `CitedTheoremT`, `SearchProgramOutput`;
  - `StandardCertificateHolds`/`AnnulusCertificateHolds` (`CertValid`, `AnnulusValid`);
  - `CellAccepted`/`IndexAccepted`/`LayerBoxBound`/`LayerVerdict` over `layeredTrace`;
  - `ConfinedToAnnulus` (`layerNumerator`, `RootsInAnnulus`);
  - `tableBound`/`annulusBound`.
- What remains from the working tree inside the fields is **definitions only**:
  - data types: `StageSpec`, `CellQ`, `CertRaw`, `QR`;
  - formulas: `qv`, `Rup` (+ `pyTrunc`), `sinhUpQ`, `L0q`, `progMem` (+ `SplitTree.leaves`,
    `s1Q`…`x2Q`), `certsOf` (+ `specEqB`), `annCands`;
  - data: the transcribed lists `specsK*`, `certsK*`, `k2_31_41`, and the kernel-checked stage lists
    `k2DoneA`, `k3Done`.
- I read each of these definitions: every one is one to four lines of rational arithmetic or list
  manipulation.

**Residual gap:** no clean file collects these definitions with `rfl`-copies (as `CellBoundTable` did
for `progBQ`). So an outsider must open T2/Adaptive, T2/Numerics, T2/CertFormat, T10/RowsQ and
T10b/AnnStageP to read them.

**2. Is every trusted field independent of P? Yes.** No field has the theorem's P, or any datum derived
from it, in its type. The certificate fields carry an auxiliary polynomial `C.F`; the leaf fields carry
rationals, cells, real box variables x, γ; the annulus field carries layers γ. Two fields quantify over
*all* polynomials: `citedTheoremT` (a cited theorem about every admissible reciprocal polynomial) and
`searchOutput` (completeness over every monic integer polynomial of degree d passing the prune). They
are statements about the class, not about the unknown counterexample. Assembly.md now says exactly
this.

**3. Is every remaining working-tree dependency a kernel-checked leaf? Yes, to the extent a read-only
grep can show, with one qualification.** The working-tree *theorems* referenced by files on the route
(MainTheorem, TrustedInputs, CertRowRoute, AnnulusRoute, KernelCertificates, StageGrid, StageCover,
CellBoundTable, ProgramVocabulary, LayerBox, CentreTable, the four Dufresnoy–Pisot files, CertRow,
InsideConfinement) are exactly:
- `T5.searchClass_le9`, `T2.k2_doneA`, `T10b.k3_done`, `T6.S31.all_valid`: kernel decisions;
- `T8.DPT.chk1..chk8`: kernel decisions;
- `T6.Raw.qR_eq`: the certificate converter. This is a short proved lemma about the transcription
  format, not a `decide`. It is the qualification: a working-tree proof, though a trivial one.

Everything else referenced is a definition. The off-route working theorems listed in R7-A
(`cellBQ_choice`, `cornerQ_cast`, `Scoef_eq_roots`, `mIdx_spec`, `X_mul_scStep`) sit in
Appendix/CrossCheck-serving code that no route file uses. A full guarantee needs the constant walk
(Assembly.md reports one), which I cannot reproduce.

### R7-C. Fixes (code only)

1. **Move off-route bridges out of Appendix:** `outsideTrace_le_programBound`, the `datum_*`/
   `*_eq_working` identities used only by CrossCheck, and `ConfinementTest` should go to `CrossCheck/`
   (or `Appendix/Bridges/`). Then "Appendix contains no working theorem except kernel leaves" becomes
   checkable by grep.
2. **Add `Appendix/ProgramDefinitions.lean`** with clean copies of `qv`, `Rup`, `sinhUpQ`, `progMem`,
   `certsOf`, `annCands` and an `rfl` lemma for each. `TrustedInputs` would then mention only BoydClean
   names plus data.
3. **Replace the use of `T6.Raw.qR_eq`** by `rfl`/`norm_num` on the clean side if possible, so every
   working theorem on the route is a `decide` fact.
4. **CentreTable:** factor the repeated `simp only … at …; ring_nf` cascade into a tactic macro or a
   lemma per layer depth, and drop the 4M heartbeat override.
5. **MainTheorem:** replace the nine-way `rcases` by `ProvedRow.certificateRow_of_not_earlier`.

### R7-D. Mismatches with explain/Assembly.md (06:11)

1. **Trusted-field table, `standardCertificates`, kernel-status column:** "T6 … not yet wired to this
   field (needs `certValid_ofT4` per certificate)". Stale: k2 31–41 is wired (`kernelCheckedCertificates`,
   `standardCertificateHolds_k2_31_41`), as the md's own last section says. Only 41–∞ is unwired.
2. **"Next: Wire T6's kernel-checked certificates into `standardCertificates` (k2 31–41 and 41–∞)".**
   Half stale for the same reason.
3. **"What the working tree still contributes … definitions only: `StageSpec`, … `annCands` …".** This
   list omits definitions that occur in the statements of the kernel leaves on the route:
   `T10.LeafAccept`, `T10.AccMS`, `T10.progBQ`/T7's `cellBQstd`, `T10.bmaxQ`, `T3.qrem`/`eplus`,
   `T3.In1..In5`, `T3.RemBound4/5`, `T7.Rem3.RemBound3`, and the centre polynomials C_1..C_5 of
   `BoydF345A.SchurAlgebra5` (a third working namespace the md does not name). The conclusion
   (definitions only) is unaffected; the list is incomplete.
4. **The same list names `T6.Raw.qR_eq` only parenthetically,** inside the kernel-checked bullet. It is
   a proved lemma, not a kernel decision. Calling all remaining dependencies "kernel-checked decisions
   used as leaves" slightly overstates it (R7-B item 3).
5. **"The confinement test, in plain words … Appendix/ConfinementTest".** This places ConfinementTest
   among the route's files. It is used only by CrossCheck. `ConfinedToAnnulus` itself needs only
   Schur/LayerFraction and Schur/Confinement.
6. **"`T6's cellBQ_choice` and the T7/T10b corner casts were already absent".** True for `mainTheorem`'s
   proof, but they are still used in Appendix/ProgramCellBound (`outsideTrace_le_programBound`), which
   is in its import closure. The md is correct about the constants, not about the files.
7. **Matches:** the proof outline, steps 1–6; the box-claim section (`quantumCapBound`, `LayerVerdict`);
   the stage cuts (`stagesEndingBy`); the centre identities; the Dufresnoy–Pisot section; the two
   polynomial-quantified fields; and "no CrossCheck/BoydAssembly2 import". All agree with the code. The
   round-6 inconsistency about "the one claim quantified over integer polynomials" is fixed.

**Final verdict on the assembly.**
- The clean main theorem now reads end to end in BoydClean vocabulary.
- **Trusted:** seven P-independent fields whose meaning is clean, over data defined by short working
  formulas.
- **Proved:** every row, including the annulus row and the soundness of the Dufresnoy–Pisot tree.
- **Borrowed:** five kernel decisions plus one transcription lemma.
- The remaining defects are housekeeping: off-route bridges living in Appendix, missing clean copies of
  a dozen program definitions, and two stale lines in Assembly.md.

## G1 round 10: the book

Grader G1, 13 Dec 2026. A whole-book cold read of the STRICT tree: `lean/GodelMonodromy/BoydClean.lean`
and its 110 imports (10,408 lines), in umbrella order, without BOOK.md. Then a comparison with
`explain/BOOK.md`. Read-only: no builds.

**Method, stated honestly.**
- In full: `Statement`, `MainTheorem`, `Appendix/TrustedInputs`, the six `Rows/*/Row` files, and
  the strict chapters I graded in rounds 1–9.
- Definitions, theorem statements and import graph only: the other files. A script listed every
  `def` / `structure` / `abbrev` across all 110 files, and I read the statement blocks of Reduction,
  Rows/CertRow, Schur/LowOrderCentre and LayeredTrace, and the Appendix.
- I checked the strict tree for `sorry` and `axiom` (none) and for imports of `BoydTeam` / `Explore` /
  `CrossCheck`.

### R10-A. Does it read as one story from `mainTheorem` down?

**Yes. The skeleton is right, and it is unusually good for a formal proof.**
1. **`Statement`** fits on one screen: `BoydIneq`, `Admissible`, `Reciprocal`, `kIn`, `logMahler`,
   the nine-way `ProvedRow`, and `MainTheoremStatement : ∀ P, Admissible P → ProvedRow P →
   BoydIneq plastic P`.
2. **`mainTheorem`** is a 15-line case split: reciprocal, non-unit, d ≤ 31, d ≤ 3k, k = 1,
   certificate rows. Each branch calls a `row_*` theorem, and each `Rows/*/Row.lean` is 24–109 lines
   with a self-explaining main statement (`row_nonunit`, `row_reciprocal`, `row_small_degree`,
   `row_many_inside`, `row_one_inside`, `row_certificate`).
3. **The rows** reduce to one shared object. That is the reduction (`SchurTriple`, `blaschkeIn` /
   `blaschkeOut`, `firstIndex`, Lemma S0, the index bound), and the reduction rests on the textbook
   chapters (Schur, Certificate, Basic).
4. **Everything P-specific about the programs** sits behind one hypothesis, `TrustedInputs`, with seven
   P-free fields.

No `sorry` and no `axiom` anywhere in the strict tree. Reading top-down, I never met a theorem whose
role I could not place.

### R10-B. Is there one name per concept across chapters?

**No. This is the book's main weakness.** Each chapter is internally consistent (rounds 1–9 saw to
that), but the chapters were cleaned separately, so the seams show:

| Concept | Names in the strict tree |
|---|---|
| number of roots inside the unit disc | `kIn` (ℤ[X], Statement), `insideCount` (ℝ[X], RootCount), `countInDisc · 1` (ℂ[X]), `chainInside` (chain side); bridged by `kIn_eq_insideCount`, which lives in *Certificate*/InsideConfinement |
| no root on the circle | `NoCircleRoot` (ℤ[X], Basic/Roots), `NoRootOnCircle` (ℝ[X], RootCount), `NoRootOnCircleOfRadius` |
| complex roots | `rts` (= `aroots ℂ`), `complexRoots` (ℝ[X]), `insideRoots` / `outsideRoots` |
| Schur parameter | `schurParam` (Schur), `layerIn` / `layerOut` (Reduction), `chainParam` / `schurCohnParam` (polynomial side); "layer" also in `layeredTrace`, `LayerVerdict`, `LayerBoxBound`, `layerFraction`, `layerQuad`, although the Schur chapter renamed its `layer` to `inverseSchurStep` in round 1 |
| sign of the statistic | `sign : ℝ` (CertData), `sig : ℤ` (Accept, Box, CellBound), `sg : ℤ` (Appendix), `skewSign : ℤˣ` (Cell), `CertRaw.sig` |
| the constant L0 | `regionL0` (a decimal, Rows/CertRow/Region), `programL0`, `programL0q`, `L0q` (BoydTeam), `L0R` (BoydTeam.T6); joined by `regionL0_eq_program` / `programL0_eq_T6` |
| traces and power sums | `skewTrace` (S_n), `outsideTrace`, `insideTrace`, `skewPowerSum`, `powerSum`, `intPowerSum`, `powerSumRe` |
| dilation | `dilate ρ u` (ℝ[X]) and `onRadius p r` (ℂ[X]) |
| budget numbers | `outerLevel / outerSlope / innerLevel / innerSlope` (CertData) vs `CertRaw.a / lam / w0 / w1 / d0 / sig` (the trust boundary) |
| bounds | `certBound`, `certificateBound`, `cornerBound`, `tableBound`, `trivialBound`, `annulusBound`, `maxBound`, `realBound`, `quantumCapBound` |

Each pair is bridged by a lemma somewhere, so the mathematics is sound. But a reader keeps a
translation table in their head. "The number of inside roots" is the worst case: four names, and
the bridge lives in the certificate chapter.

### R10-C. Where does the narrative break?

1. **MainTheorem → Appendix, at the first line.** `mainTheorem {trees : StageSpec → ℕ → ℕ → SplitTree}
   (H : TrustedInputs trees)` opens `BoydTeam.T2` types in the book's second file. The reader has to
   jump to the *last* chapter to learn what the single hypothesis is, and finds it written in the
   working vocabulary.
2. **Rows/Reduction → Schur, in the vocabulary.** The reduction speaks of "layers" (`layerIn`,
   `layers_shared`, `abs_layerIn_depth`). The Schur chapter it rests on speaks of `schurParam` and has
   deliberately removed the word "layer". The same object changes name at the chapter boundary.
3. **Inside Part II (Schur).** The textbook sequence (Contraction → … → Affine → Transfer) is
   interrupted by three project-specific files: `LowOrderCentre` (closed forms up to order 5),
   `CrudeRemainder`, and `LayeredTrace` (with `quantumCapBound`). Only then does it resume with
   Blaschke → SchurCohn → Inertia. These files belong to the reduction, not the textbook.
4. **Off-route files inside the strict umbrella.** `Schur/CountedConfinement`, `Schur/Complex/*`,
   `Certificate/CyclotomicCert`, `Basic/Expand` (used only by Explore) and `Basic/Ronkin` are not on
   `mainTheorem`'s import path. They make "the umbrella = the proof" false, and a reader cannot tell
   from the code which files the theorem needs.
5. **The trust boundary.** Everywhere else the clean vocabulary holds. In `Appendix/TrustedInputs`,
   `CertRaw`'s old letters (`c.sig`, `c.a`, `c.lam`, `c.w0`, `c.w1`, `c.d0`) and BoydTeam functions
   (`qv`, `Rup`, `sinhUpQ`, `progMem`, `T10.certsOf`, `T10b.annCands`) reappear. This happens even
   though `Appendix/ProgramDefinitions` already provides clean copies with `_eq` lemmas
   (`ratioValue`, `roundUp7`, `sinhUpper9`, `GridLeaf`, `stageCertificates`, `annulusCandidates`).
6. Residual mid-term line breaks remain outside the chapters I graded. For example,
   `Reduction/Layers` line 23 (`{n : ℕ} (hn : n` / `< firstIndex P)`), and `Reduction/LemmaS0`
   (`… ≤ Real.sinh (logMahler P)` / `:= by`).

### R10-D. Which file would a referee stumble on first?

**`Appendix/TrustedInputs.lean`.** It is reached directly from `mainTheorem`'s only hypothesis,
it is exactly the file a referee *must* audit (it is the whole trusted interface), and it is the
least clean file in the book:
- BoydTeam types and functions in its statement;
- `CertRaw` fields with the pre-round-5 letters, bridged to `CertData` only by `RealisesCertificate`;
- `sg : ℤ` with `(sg = 1 ∨ sg = -1)` repeated;
- a 9-line `AnnulusTopBox` disjunction whose second branch quantifies over `ro ri : QR`;
- `threshold`, `annulusBound`, `cellSinhBound` and `realBound` defined inline, with names that do
  not say what they bound.

The second stumble is `Rows/CertRow/Box.lean` / `Schur/LayeredTrace.lean`: `LayerVerdict`'s
disjunct `quantumCapBound x γ m < 1` names a "quantum cap" that appears nowhere else.

### R10-E. Overall score

| Criterion | Score (0–5) | Reason |
|---|---|---|
| One story from `mainTheorem` down | 5 | Statement, case split, rows, reduction, textbooks, appendix: every file has a place |
| One name per concept | 3 | Chapters are consistent internally; ten concepts have two to five names across chapters (R10-B) |
| Narrative continuity | 4 | Three breaks: the trust boundary, the layer/parameter rename, and project files in the Schur textbook |
| Referee readiness | 3 | The file a referee must audit first is the least clean one |
| Chapter quality (rounds 1–9) | 4.5 | Almost every graded module is ≥ 4 |

**Overall: 4 / 5.** It is a real book with a correct and readable spine. What keeps it from 5 is
seams, not mathematics.

### R10-F. Top 10 remaining fixes (code only, in priority order)

1. **Rewrite `Appendix/TrustedInputs` in clean vocabulary.** Use the existing clean copies from
   `ProgramDefinitions` (`ratioValue`, `roundUp7`, `sinhUpper9`, `GridLeaf`, `stageCertificates`,
   `annulusCandidates`) instead of `qv`, `Rup`, `sinhUpQ`, `progMem`, `T10.certsOf` and
   `T10b.annCands`. Move the four inline helpers (`threshold`, `annulusBound`, `cellSinhBound`,
   `realBound`) into ProgramDefinitions with descriptive names.
2. **Keep BoydTeam types out of `mainTheorem`'s signature.** Add `abbrev SplitTrees := StageSpec →
   ℕ → ℕ → SplitTree` (or re-export `StageSpec` / `SplitTree` under BoydClean names) in
   ProgramDefinitions, and make `mainTheorem_of_exists (H : ∃ trees, TrustedInputs trees)` the
   headline theorem.
3. **Give `CertRaw` clean accessors** (`CertRaw.budget : BudgetCoeffs`, `CertRaw.sign`,
   `CertRaw.minDegree`), so that `RealisesCertificate` reads `C.toBudgetCoeffs = c.budget ∧ …`.
   The old letters then never appear in a clean statement.
4. **One inside-root count.**
   - State `kIn P = insideCount (P.map …)` in `Basic/Roots` or `Schur/RootCount` (not in
     Certificate).
   - Unify `NoCircleRoot` and `NoRootOnCircle`: define the ℤ version as the ℝ version of
     `P.map (Int.castRingHom ℝ)`, or prove an `iff` next to both.
   - Relate `rts` and `complexRoots` the same way.
5. **Choose "layer" or "Schur parameter", once.** Either rename the Reduction and CertRow names
   (`layerIn` → `schurParamIn`, `layeredTrace` → `traceOfParams`, `LayerVerdict` →
   `ParamVerdict`, …), or reintroduce "layer" as the documented synonym in the Schur chapter
   (`abbrev layer := schurParam`). The first is cleaner.
6. **One sign.** Use `sign : ℤˣ` (or `{s : ℤ // s = 1 ∨ s = -1}`) throughout: CertData, Accept, Box,
   CellBound and the Appendix. Remove the repeated `(sg = 1 ∨ sg = -1)` hypotheses and `skewSign`'s
   separate type.
7. **One L0.** Keep one clean constant (e.g. `L0 : ℝ := (L0q : ℝ)` in ProgramDefinitions), and make
   `regionL0` a theorem (`L0 = 4218070 / 10^7`) instead of a second definition. The BoydTeam names
   then appear only in `_eq` lemmas.
8. **Move `Schur/LowOrderCentre`, `Schur/CrudeRemainder` and `Schur/LayeredTrace` into
   `Reduction/`** (or a "Schur applied" part after the textbook), so that Part II reads as an
   uninterrupted textbook. Rename `quantumCapBound` to what it bounds (e.g. `paramRadiusCap`).
9. **Make the umbrella equal the proof.**
   - Split `BoydClean.lean` into `BoydClean/Proof.lean` (exactly `mainTheorem`'s import closure) and
     `BoydClean/Extras.lean` (the off-route files: CountedConfinement, Complex/*, CyclotomicCert,
     Ronkin, and the second-view files `Transfer`, `SchurCohnElementary`, `LayerDifference`).
   - Move `Basic/Expand`, used only by Explore, out of the strict tree.
10. **One trace / power-sum family, and a final line sweep.** Name the power sums uniformly
    (`powerSum`, `skewPowerSum`, `insideTrace` / `outsideTrace` / `skewTrace`, with one sentence of
    vocabulary in the type signatures), and drop `intPowerSum` / `powerSumRe` in favour of `powerSum`
    plus casts. Then sweep the remaining mid-term line breaks (Reduction/Layers line 23,
    Reduction/LemmaS0, and the like) with one style rule: break before `:=` or after `:`, never
    inside a term.

### R10-G. Comparison with explain/BOOK.md

BOOK.md is an accurate table of contents. Every file it lists exists in umbrella order, and its
one-line descriptions match the statements I read. Its "second view" and "off route" markers are
correct, and its vocabulary paragraph is the translation table a reader needs. Mismatches (clarity
defects):
1. **"From the P-free hypothesis `TrustedInputs`".** True, but BOOK.md does not say that the
   hypothesis and `mainTheorem`'s signature are stated in BoydTeam's working vocabulary
   (`StageSpec`, `SplitTree`, `CertRaw`, `qv`, `Rup`, `progMem`). P-free is not vocabulary-free
   (R10-F fixes 1–3).
2. **The vocabulary paragraph is needed because the code has several names.** "The layers
   `layerIn` / `layerOut`" and "`kIn_eq_insideCount` links the two counts" document two of the
   seams in R10-B. They do not mention `NoCircleRoot` / `NoRootOnCircle`, `rts` / `complexRoots`,
   the five L0 names, or the four sign types.
3. **"Parts II to IV are textbook chapters … read bottom-up in definition order".** Part II contains
   `LowOrderCentre`, `CrudeRemainder` and `LayeredTrace`, which are project-specific and serve
   Rows/CertRow. BOOK.md describes them neutrally, so the reader does not learn that the textbook
   is interrupted (R10-F fix 8).
4. **"The umbrella imports exactly these 110 files (the STRICT tree)".** True. BOOK.md also marks
   seven of them "off route", so the umbrella is the strict tree, not the proof. A reader who wants
   "what `mainTheorem` needs" has to subtract by hand (R10-F fix 9).
5. **`Basic/Expand.lean`: "off route (used by Explore)".** A strict file whose only consumer is the
   exploratory track contradicts the STRICT/EXPLORE boundary that BOOK.md draws in its last section.
6. **`Rows/CertRow/Region.lean`: "under regionL0".** BOOK.md never says that `regionL0` is a decimal
   literal equal to the program's rational L0 only through an Appendix lemma.
7. **Matches.** BOOK.md is right on:
   - the seven-field count of `TrustedInputs`;
   - the row order in `mainTheorem`;
   - `SchurCohnElementary` as a second view (my round-9 fix 2 has been applied: the elementary proof
     now has its own file);
   - the Appendix's top-down reading order;
   - the description of `CrossCheck` as faithfulness proofs.

**Summary:** overall 4/5. The book tells one story, and tells it well: a 15-line main theorem, six
short rows, a reduction to one Schur triple, three textbook chapters, and a single trusted
hypothesis. What remains is (a) the trust boundary, which is still written in the working
vocabulary although clean copies exist, and (b) about ten concepts that change name between
chapters. Fixes 1–3 make the first file a referee opens as clean as the rest. Fixes 4–7 give the
book one vocabulary.
