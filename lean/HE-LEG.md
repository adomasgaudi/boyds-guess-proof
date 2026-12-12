# HE-LEG: He Qijun's inequality and the non-reciprocal Schinzel–Zassenhaus bound, checked in Lean

> 2026-12-08, Vilnius time (evening). Stage 1 of Move 1 in `explore/NEXT-TARGET.md`.
> File: [`GodelMonodromy/SchinzelZassenhaus/He.lean`](GodelMonodromy/SchinzelZassenhaus/He.lean) (618 lines, one session), imported from `GodelMonodromy.lean`.
> Source being checked: He Qijun (贺祺隽), *A strengthened Schur–Cassels product inequality …*, [Zenodo 24225091](https://zenodo.org/records/24225091), 14 Nov 2026, unrefereed. Theorem 1.1, Lemma 2.1, Corollary 4.3. I worked from the referee summary (`he-referee.md` in the session notes folder), not from the PDF.
> **Labels:** [Lean] compiled with no `sorry`, axioms only `propext`, `Classical.choice`, `Quot.sound` · [Not done] · [Opinion].

## Result in one paragraph

**Everything the brief asked for is proved in Lean, with no `sorry` and only the three standard axioms.** That covers:
- He's Theorem 1.1 in its full form, for *any* complex z₁…zₙ, with no distinctness or other hypothesis;
- his determinant Lemma 2.1;
- Cauchy's determinant, in the Hermitian form He needs;
- Corollary 4.3, in three forms: a conjugate β with |β|^{2n} ≥ 2; house(α)^{2n} ≥ 2 in a number field; and house(α) ≥ 2^{1/(2n)}.

The hypotheses of the corollary are exactly He's: α is a nonzero algebraic integer, and its minimal polynomial P over ℤ satisfies P* ≠ P and P* ≠ −P, where P* = xⁿP(1/x). Nothing was assumed beyond Mathlib (Lean 4.36), and nothing was downloaded.

**The three frozen statements of `Challenge/DoubledSZ.lean` are proved with exactly the frozen types:** `he_product_ineq`, `house_ge_of_not_reciprocal` and `house_ge_of_not_unit`, in namespace `GodelMonodromy.SchinzelZassenhaus`. Another session froze them (`FREEZE-DOUBLED.md`), and `lake comparator` accepts all three, in no-sandbox mode. `house_ge_doubled` is not proved, because it also needs the reciprocal-unit leg (Stage 2).

## The Lean statements, verbatim

Notation: `conj` is complex conjugation, `‖·‖` is the complex modulus, `minpoly ℤ α` is the monic minimal polynomial of α over ℤ, and `.reverse` is the reciprocal polynomial xⁿP(1/x). `(minpoly ℤ α).aroots ℂ` is the multiset of complex roots of that polynomial, i.e. the conjugates of α. `NumberField.house α` is Mathlib's house: the largest |φ(α)| over the embeddings φ : K → ℂ.

**Definitions used in the statements** (all in the file):
```lean
def stein {ι : Type*} (G : Matrix ι ι ℂ) (d : ι → ℂ) : Matrix ι ι ℂ :=
  Matrix.of fun i j => G i j - d i * G i j * conj (d j)          -- G − D G Dᴴ, D = diag(d)

noncomputable def cauchyMat {n : ℕ} (z : Fin n → ℂ) : Matrix (Fin n) (Fin n) ℂ :=
  Matrix.of fun j k => (1 - z j * conj (z k))⁻¹                   -- (1/(1 − zⱼ z̄ₖ))
```

**He, Lemma 2.1** [Lean]:
```lean
theorem he_det_lemma : ∀ (n : ℕ) (G : Matrix (Fin n) (Fin n) ℂ) (d : Fin n → ℂ),
    G.IsHermitian → G.det ≠ 0 → (stein G d).PosSemidef →
    ‖(stein G d).det‖ ≤ ‖G.det‖ * ∏ i, |1 - ‖d i‖ ^ 2|
```

**Cauchy's determinant, Hermitian form** [Lean]:
```lean
theorem norm_det_cauchyMat : ∀ (n : ℕ) (z : Fin n → ℂ), (∀ j k, z j * conj (z k) ≠ 1) →
    ‖(cauchyMat z).det‖ * ∏ j, ∏ k, ‖1 - z j * conj (z k)‖ =
      ∏ i, ∏ j ∈ Ioi i, ‖z j - z i‖ ^ 2
```

**He, Theorem 1.1** [Lean]. There are no hypotheses. The left product runs over all ordered pairs, the diagonal included:
```lean
theorem he_inequality {n : ℕ} (z : Fin n → ℂ) :
    ∏ j, ∏ k, ‖1 - z j * conj (z k)‖ ≤ ∏ j, |1 - ‖z j‖ ^ (2 * n)|

theorem he_inequality_finset (s : Finset ℂ) :
    ∏ a ∈ s, ∏ b ∈ s, ‖1 - a * conj b‖ ≤ ∏ a ∈ s, |1 - ‖a‖ ^ (2 * s.card)|
```

**He, Corollary 4.3** [Lean], three forms:
```lean
-- some conjugate β of α has |β|^{2n} ≥ 2
theorem exists_root_pow_ge_two {α : ℂ} (hα : IsIntegral ℤ α) (h0 : α ≠ 0)
    (hrec : (minpoly ℤ α).reverse ≠ minpoly ℤ α ∧ (minpoly ℤ α).reverse ≠ -minpoly ℤ α) :
    ∃ β ∈ (minpoly ℤ α).aroots ℂ, 2 ≤ ‖β‖ ^ (2 * (minpoly ℤ α).natDegree)

-- house form in a number field
theorem house_pow_ge_two {K : Type*} [Field K] [NumberField K] {α : K} (hα : IsIntegral ℤ α)
    (h0 : α ≠ 0)
    (hrec : (minpoly ℤ α).reverse ≠ minpoly ℤ α ∧ (minpoly ℤ α).reverse ≠ -minpoly ℤ α) :
    2 ≤ NumberField.house α ^ (2 * (minpoly ℤ α).natDegree)

-- house(α) ≥ 2^{1/(2n)}
theorem house_ge_of_not_reciprocal {K : Type*} [Field K] [NumberField K] {α : K}
    (hα : IsIntegral ℤ α) (h0 : α ≠ 0)
    (hrec : (minpoly ℤ α).reverse ≠ minpoly ℤ α ∧ (minpoly ℤ α).reverse ≠ -minpoly ℤ α) :
    (2 : ℝ) ^ (((2 * (minpoly ℤ α).natDegree : ℕ) : ℝ)⁻¹) ≤ NumberField.house α
```

**Non-units** [Lean]. If the norm of α is not ±1, then P(0) ≠ ±1 and P is automatically non-reciprocal:
```lean
theorem exists_root_pow_ge_two_of_not_unit {α : ℂ} (hα : IsIntegral ℤ α) (h0 : α ≠ 0)
    (h1 : (minpoly ℤ α).coeff 0 ≠ 1) (h2 : (minpoly ℤ α).coeff 0 ≠ -1) :
    ∃ β ∈ (minpoly ℤ α).aroots ℂ, 2 ≤ ‖β‖ ^ (2 * (minpoly ℤ α).natDegree)
```

## How the proof goes (and where it differs from the preprint)

1. **Schur complements at the (0,0) pivot** (`schur`, `det_eq_mul_det_schur`, `posSemidef_schur`, `isHermitian_schur`). These come from an explicit LU elimination. Mathlib's block-matrix lemmas are not used.
2. **A rank-one PSD update does not lower the determinant** (`norm_det_le_norm_det_add_rankOne`). This uses Mathlib's matrix determinant lemma. If det A ≠ 0, then A is positive definite, A⁻¹ is positive definite, and the extra factor 1 + c·v*A⁻¹v is ≥ 1. If det A = 0, there is nothing to prove. This replaces the general Loewner monotonicity of det that the preprint quotes, and that Mathlib lacks; only the rank-one case is needed.
3. **Lemma 2.1** by induction, as in the preprint, with one change. The preprint pivots on "some positive diagonal entry". Here, if det M = 0 the claim is trivial, and otherwise M is positive definite, so the (0,0) entry is already a positive pivot. The key identity G* − D₁G*D₁ᴴ = M* + vvᴴ/m is checked entrywise with `field_simp; ring`.
4. **Cauchy's determinant** by the same Schur-complement step. The complement of the Cauchy matrix is diag(u)·C(z₂…zₙ)·diag(ū), with uⱼ = (zⱼ − z₁)/(1 − zⱼz̄₁). This is not the preprint's route: it simply quotes Cauchy's formula, which Mathlib lacks.
5. **Stein identity (8):** cauchyMat − diag(zⁿ)·cauchyMat·diag(zⁿ)ᴴ = V Vᴴ, by the geometric sum. With Mathlib's `det_vandermonde`, this gives Theorem 1.1 for distinct points with no zⱼz̄ₖ = 1.
6. **All hypotheses removed.** If some zⱼz̄ₖ = 1, the left side is 0. Distinctness is removed by the preprint's perturbation idea, done in Lean with zⱼ + ε·j: for all but finitely many ε these are distinct, both sides are continuous in ε, and one takes the limit along ε → 0, ε ≠ 0.
7. **Corollary 4.3.**
   - Set r = Res(P, P*) ∈ ℤ (Mathlib's `resultant`).
   - r ≠ 0: P is irreducible over ℚ (Gauss), so P ∤ P* unless P* = c·P. Comparing constant terms then forces c = P(0) = ±1, which non-reciprocity excludes.
   - Mathlib's `resultant_eq_prod_eval` and the reverse-evaluation lemma give r = ∏_{a,b}(1 − ab) over the n distinct complex roots. They are distinct because P is separable.
   - Conjugation permutes the roots, so |r| equals the left side of He's inequality.
   - If every |β|^{2n} < 2, every factor |1 − |β|^{2n}| is < 1. This uses β ≠ 0, which follows from P(0) ≠ 0. Then 1 ≤ |r| < 1, a contradiction.
   - The number-field forms then follow from Mathlib's `range_eval_eq_rootSet_minpoly` (every conjugate is φ(α) for some embedding φ) and `house_eq_sup'`.

## What this does and does not show

- **Shows:** the mathematics of He's Theorem 1.1, Lemma 2.1 and Corollary 4.3 is correct. It holds as stated, and Theorem 1.1 holds without any hypotheses. The referee note's two "terse but fine" points (the ε-perturbation, and the z = 0 case of Cauchy's formula) are no longer gaps. The second never arises: the Hermitian Cauchy formula here is proved directly, with no division by zⱼ.
- **Does not show (statement fidelity):** that these Lean statements say what a number theorist means. A human should read the statements above. Points to check:
  - n is the degree of α (`natDegree` of its minimal polynomial), not [K : ℚ];
  - non-reciprocal means P* ≠ ±P, with Mathlib's `Polynomial.reverse` (reflection at natDegree; it equals xⁿP(1/x) because P(0) ≠ 0 here);
  - α = 1 and roots of unity are excluded, because their minimal polynomials are reciprocal up to sign: X − 1 has reverse −(X − 1).
- **Frozen statements and comparator.**
  - A different session froze four statements in `lean/Challenge/DoubledSZ.lean`, while this file was being written (F332, `FREEZE-DOUBLED.md`). It extracted He.lean's statement lines only after its freeze.
  - The three that this leg covers are proved at the end of He.lean, with the frozen types copied exactly. Each is a short wrapper:
    - `he_product_ineq` is `He.he_inequality` (its hypotheses `hn`, `hz`, `hz1` go unused);
    - `house_ge_of_not_reciprocal` rewrites `1/(2*n)` as `((2n : ℕ) : ℝ)⁻¹`;
    - `house_ge_of_not_unit` uses: not a unit ⇒ constant term ≠ ±1 ⇒ non-reciprocal.
  - **No mismatch** between the frozen types and what is proved. The general theorems above (`he_inequality` with no hypotheses, and the conjugate form) are stronger than the frozen ones.
  - **Comparator:** `comparator.json` itself does not list the new names yet; FREEZE-DOUBLED left that to whoever binds it, and I did not edit frozen files. I ran `lake comparator --config=<scratch copy of comparator.json plus the 3 names> --inadvisably-no-sandbox`: **"Lean default kernel accepts the solution … Your solution is okay!"** for all 16 names. A negative control is in the log below.
  - **To do (statement author, not me):** add the three names to `comparator.json`, rerun `scripts/freeze.sh`, and log it.
- **[Not done]** `lake check --paranoid` (multi-kernel replay) was not run for this file.
- **Not new mathematics by us.** This is a machine check of He's preprint. On prior art: `explore/PRIOR-ART-HE.md` (F331) finds the mixed-modulus case unpublished before He, and the all-inside-the-disc case equivalent to Oppenheim's 1930 inequality.
- **Not the doubled all-α constant.** That needs the reciprocal leg (Stage 2) as well.

## Build output and axioms

All runs on 2026-12-08, Lean 4.36.0, Mathlib v4.36.0 (via Foundation), Windows, no sandbox.

| # | Command | Result |
|---|---|---|
| 1 | `lake build GodelMonodromy` (after adding `import GodelMonodromy.SchinzelZassenhaus.He` to `GodelMonodromy.lean`) | **PASS**: "Build completed successfully (18262 jobs)", 8 min 5 s. The only warnings in He.lean are Mathlib's "consider adding `module`" (every file in the project gets it) and three unused hypotheses in the `he_product_ineq` wrapper (they are frozen, so they cannot be removed). |
| 2 | `#print axioms` on each main theorem (scratch file) | **PASS**: `he_det_lemma`, `norm_det_cauchyMat`, `stein_cauchyMat_eq`, `he_inequality`, `he_inequality_finset`, `exists_root_pow_ge_two`, `exists_root_pow_ge_two_of_not_unit`, `house_pow_ge_two` and `He.house_ge_of_not_reciprocal` all depend on `[propext, Classical.choice, Quot.sound]` only |
| 3 | `lake env lean scripts/check_axioms.lean` (every `GodelMonodromy.*` declaration) | **PASS**: 60 declarations OK, 0 BAD, including the three frozen names |
| 4 | `grep sorry He.lean` | 0 hits |
| 5 | `lake comparator --config=<comparator.json + 3 names> --inadvisably-no-sandbox` | **PASS**: "Lean default kernel accepts the solution", "Your solution is okay!", 8 min 32 s, 16 names |
| 6 | Negative control: the same, plus the unproved frozen name `house_ge_doubled` | **REJECTED as expected**: exit 1, "Constant GodelMonodromy.SchinzelZassenhaus.house_ge_doubled not found in environment". This is a weak control: it shows that the scratch config is read and that every listed name is checked, but it does not test a type mismatch. The project's earlier negative control in `RUNLOG.md`, a weakened hypothesis, covers that case. |

**Not run:** `bash scripts/check_all.sh`. Its step 4, `statements.mjs`, will fail until `statements-meta.json` has entries for the new declarations: that file is the statement author's hand-kept classification, and I did not edit it. Also not run: `lake check --paranoid`.
