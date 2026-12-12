import Mathlib

/-!
# He Qijun's strengthened Schur–Cassels inequality, and the non-reciprocal Schinzel–Zassenhaus bound

Source: He Qijun (贺祺隽), *A strengthened Schur–Cassels product inequality …*, Zenodo record
24225091 (14 Nov 2026), unrefereed preprint. Theorem 1.1, Lemma 2.1, Corollary 4.3.

Main results of this file:

* `he_det_lemma` (He, Lemma 2.1): if `G` is an invertible Hermitian matrix, `D = diag(d)` and
  `M = G - D G Dᴴ` is positive semidefinite, then `|det M| ≤ |det G| · ∏ |1 - |dᵢ|²|`.
* `norm_det_cauchyMat` (Cauchy's determinant, Hermitian form):
  `|det (1/(1 - zⱼ z̄ₖ))| · ∏_{j,k} |1 - zⱼ z̄ₖ| = ∏_{i<j} |zⱼ - zᵢ|²`.
* `he_inequality` (He, Theorem 1.1): for **any** complex numbers `z₁, …, zₙ`,
  `∏_{j,k} |1 - zⱼ z̄ₖ| ≤ ∏ⱼ |1 - |zⱼ|^{2n}|` (product over all ordered pairs, diagonal included).
* `exists_root_pow_ge_two` / `house_pow_ge_two` (He, Corollary 4.3): a nonzero algebraic integer
  whose minimal polynomial `P` (of degree `n`) is not `±` its reciprocal has a conjugate `β` with
  `|β|^{2n} ≥ 2`; i.e. `house(α) ≥ 2^{1/(2n)}`.
-/

open Matrix Finset ComplexConjugate
open scoped ComplexOrder

set_option linter.unusedSimpArgs false

namespace GodelMonodromy.He

/-! ## Schur complements at the pivot `(0,0)` -/

section Schur

variable {n : ℕ}

/-- The Schur complement of the `(0,0)` entry: `A₁₁ - A₁₀ A₀₀⁻¹ A₀₁`, indexed by `Fin n`. -/
noncomputable def schur (A : Matrix (Fin (n + 1)) (Fin (n + 1)) ℂ) : Matrix (Fin n) (Fin n) ℂ :=
  Matrix.of fun i j => A i.succ j.succ - A i.succ 0 * A 0 j.succ / A 0 0

/-- The lower unitriangular elimination matrix clearing column `0` below the pivot. -/
noncomputable def elim (A : Matrix (Fin (n + 1)) (Fin (n + 1)) ℂ) : Matrix (Fin (n + 1)) (Fin (n + 1)) ℂ :=
  Matrix.of fun i k => (if k = i then 1 else 0) + (if k = 0 ∧ i ≠ 0 then -(A i 0 / A 0 0) else 0)

/-- Entries of `elim A * A`: row 0 is unchanged, and row `i ≠ 0` has `A i 0 / A 0 0` times row 0 subtracted. -/
lemma elim_mul_apply (A : Matrix (Fin (n + 1)) (Fin (n + 1)) ℂ) (i j : Fin (n + 1)) :
    (elim A * A) i j = A i j + (if i ≠ 0 then -(A i 0 / A 0 0) * A 0 j else 0) := by
  by_cases hi : i = 0
  · subst hi; simp [elim, Matrix.mul_apply, add_mul, sum_add_distrib]
  · simp [elim, Matrix.mul_apply, add_mul, sum_add_distrib, hi]

/-- The elimination matrix `elim A` is unit lower triangular, so its determinant is 1. -/
lemma det_elim (A : Matrix (Fin (n + 1)) (Fin (n + 1)) ℂ) : (elim A).det = 1 := by
  rw [det_of_isLowerTriangular]
  · simp [elim]
  · intro i j hij
    have hij' : i < j := hij
    have h1 : j ≠ i := ne_of_gt hij'
    have h2 : j ≠ 0 := by
      intro h; subst h; exact absurd hij' (Fin.not_lt_zero _)
    simp [elim, h1, h2]

/-- After elimination at a nonzero pivot `A 0 0`, column 0 below the pivot is zero. -/
lemma elim_mul_succ_zero (A : Matrix (Fin (n + 1)) (Fin (n + 1)) ℂ) (h : A 0 0 ≠ 0)
    (i : Fin n) : (elim A * A) i.succ 0 = 0 := by
  rw [elim_mul_apply]; simp [Fin.succ_ne_zero]; field_simp; ring

/-- Determinant expansion along the pivot: `det A = A₀₀ · det (schur A)`. -/
theorem det_eq_mul_det_schur (A : Matrix (Fin (n + 1)) (Fin (n + 1)) ℂ) (h : A 0 0 ≠ 0) :
    A.det = A 0 0 * (schur A).det := by
  have h1 : (elim A * A).det = A.det := by rw [det_mul, det_elim, one_mul]
  rw [← h1, det_succ_column_zero, Fin.sum_univ_succ]
  simp only [elim_mul_succ_zero A h, mul_zero, zero_mul, sum_const_zero, add_zero,
    Fin.val_zero, pow_zero, one_mul, Fin.succAbove_zero]
  congr 1
  · rw [elim_mul_apply]; simp
  · congr 1; ext i j
    simp only [submatrix_apply, schur, of_apply]
    rw [elim_mul_apply]; simp [Fin.succ_ne_zero]; ring

/-- The Schur complement of a positive semidefinite matrix at a nonzero pivot is PSD. -/
theorem posSemidef_schur (A : Matrix (Fin (n + 1)) (Fin (n + 1)) ℂ) (hA : A.PosSemidef)
    (h : A 0 0 ≠ 0) : (schur A).PosSemidef := by
  have hN := hA.mul_mul_conjTranspose_same (elim A)
  have hS := hN.submatrix Fin.succ
  convert hS using 1
  ext i j
  rw [submatrix_apply, Matrix.mul_apply, Fin.sum_univ_succ, elim_mul_succ_zero A h i, zero_mul,
    zero_add]
  have : ∀ k : Fin n, (elim A)ᴴ k.succ j.succ = if k = j then 1 else 0 := by
    intro k
    by_cases hk : k = j
    · subst hk; simp [elim, conjTranspose_apply, Fin.succ_ne_zero]
    · simp [elim, conjTranspose_apply, Fin.succ_ne_zero, hk, Ne.symm hk]
  simp_rw [this, mul_ite, mul_one, mul_zero, sum_ite_eq', mem_univ, ite_true]
  rw [elim_mul_apply]; simp [schur, Fin.succ_ne_zero]; ring

/-- The Schur complement of a Hermitian matrix is Hermitian. -/
theorem isHermitian_schur (A : Matrix (Fin (n + 1)) (Fin (n + 1)) ℂ) (hA : A.IsHermitian) :
    (schur A).IsHermitian := by
  refine IsHermitian.ext fun i j => ?_
  simp only [schur, of_apply, star_sub, star_div₀, star_mul', hA.apply]
  ring

end Schur

/-! ## A rank-one update does not decrease the determinant of a PSD matrix -/

/-- If `x ≥ 0` in the complex order (real and nonnegative), then `|1 + x| ≥ 1`. -/
lemma one_le_norm_one_add {x : ℂ} (hx : 0 ≤ x) : 1 ≤ ‖1 + x‖ := by
  have hre : 0 ≤ x.re := (Complex.nonneg_iff.mp hx).1
  calc (1 : ℝ) ≤ (1 + x).re := by simp; linarith
    _ ≤ |(1 + x).re| := le_abs_self _
    _ ≤ ‖1 + x‖ := Complex.abs_re_le_norm _

/-- A rank-one PSD update `A + c·v vᴴ` (c ≥ 0) of a PSD matrix `A` does not decrease the modulus of the determinant (matrix determinant lemma; the rank-one case of Loewner monotonicity of det). -/
theorem norm_det_le_norm_det_add_rankOne {m : ℕ} (A : Matrix (Fin m) (Fin m) ℂ)
    (hA : A.PosSemidef) (v : Fin m → ℂ) (c : ℂ) (hc : 0 ≤ c) :
    ‖A.det‖ ≤ ‖(A + c • vecMulVec v (star v)).det‖ := by
  by_cases hd : A.det = 0
  · simp [hd]
  have hPD : A.PosDef := (hA.posDef_iff_det_ne_zero).mpr hd
  have ht : 0 ≤ star v ⬝ᵥ (A⁻¹ *ᵥ v) := hPD.inv.posSemidef.dotProduct_mulVec_nonneg v
  have hcv : c • vecMulVec v (star v) = replicateCol Unit (c • v) * replicateRow Unit (star v) := by
    rw [← vecMulVec_eq]; ext i j; simp [vecMulVec, mul_assoc]
  have h11 : (replicateRow Unit (star v) * A⁻¹ * replicateCol Unit (c • v)) (default : Unit)
      (default : Unit) = c * (star v ⬝ᵥ (A⁻¹ *ᵥ v)) := by
    simp only [Matrix.mul_assoc, Matrix.mul_apply, replicateRow_apply, replicateCol_apply,
      dotProduct, mulVec, Pi.smul_apply, smul_eq_mul, Pi.star_apply, Finset.mul_sum]
    simp only [Finset.sum_mul]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    ring
  have h1d : ((1 : Matrix Unit Unit ℂ) + replicateRow Unit (star v) * A⁻¹ *
      replicateCol Unit (c • v)).det = 1 + c * (star v ⬝ᵥ (A⁻¹ *ᵥ v)) := by
    rw [det_unique, Matrix.add_apply, Matrix.one_apply_eq, h11]
  rw [hcv, det_add_replicateCol_mul_replicateRow (isUnit_iff_ne_zero.mpr hd), h1d, norm_mul]
  have := one_le_norm_one_add (mul_nonneg hc ht)
  nlinarith [norm_nonneg A.det]

/-! ## He's determinant lemma (Lemma 2.1) -/

/-- The Stein operator `G ↦ G - D G Dᴴ` with `D = diag(d)`. -/
def stein {ι : Type*} (G : Matrix ι ι ℂ) (d : ι → ℂ) : Matrix ι ι ℂ :=
  Matrix.of fun i j => G i j - d i * G i j * conj (d j)

/-- `|1 − a·ā| = |1 − |a|²|`. -/
lemma norm_one_sub_mul_conj (a : ℂ) : ‖1 - a * conj a‖ = |1 - ‖a‖ ^ 2| := by
  rw [Complex.mul_conj, Complex.normSq_eq_norm_sq, ← Complex.ofReal_one, ← Complex.ofReal_sub,
    Complex.norm_real, Real.norm_eq_abs]

/-- **He's determinant lemma** (Lemma 2.1 of the preprint). Let `G` be an invertible Hermitian
matrix and `d` a vector, and suppose `M = G - diag(d) G diag(d)ᴴ` is positive semidefinite. Then
`|det M| ≤ |det G| · ∏ᵢ |1 - |dᵢ|²|`. -/
theorem he_det_lemma : ∀ (n : ℕ) (G : Matrix (Fin n) (Fin n) ℂ) (d : Fin n → ℂ),
    G.IsHermitian → G.det ≠ 0 → (stein G d).PosSemidef →
    ‖(stein G d).det‖ ≤ ‖G.det‖ * ∏ i, |1 - ‖d i‖ ^ 2|
  | 0, G, d, _, _, _ => by simp
  | n + 1, G, d, hG, hGdet, hM => by
    set M := stein G d with hMdef
    by_cases h0 : M.det = 0
    · rw [h0, norm_zero]; positivity
    have hPD : M.PosDef := (hM.posDef_iff_det_ne_zero).mpr h0
    have hm : 0 < M 0 0 := hPD.diag_pos
    have hM00 : M 0 0 = G 0 0 * (1 - d 0 * conj (d 0)) := by
      simp only [hMdef, stein, of_apply]; ring
    have hG00 : G 0 0 ≠ 0 := by
      intro h; rw [hM00, h, zero_mul] at hm; exact lt_irrefl _ hm
    have hd0 : (1 - d 0 * conj (d 0)) ≠ 0 := by
      intro h; rw [hM00, h, mul_zero] at hm; exact lt_irrefl _ hm
    set G' := schur G
    set d' : Fin n → ℂ := fun i => d i.succ
    set v : Fin n → ℂ := fun i => (d i.succ - d 0) * G i.succ 0
    have key : stein G' d' = schur M + (M 0 0)⁻¹ • vecMulVec v (star v) := by
      ext i j
      rw [Matrix.add_apply, Matrix.smul_apply, Matrix.vecMulVec_apply, smul_eq_mul, hM00]
      have h1 : conj (G j.succ 0) = G 0 j.succ := by rw [← Complex.star_def]; exact hG.apply 0 j.succ
      have hd0' : 1 - conj (d 0) * d 0 ≠ 0 := by rwa [mul_comm]
      have hm' : G 0 0 - d 0 * G 0 0 * conj (d 0) ≠ 0 := by
        rw [show G 0 0 - d 0 * G 0 0 * conj (d 0) = G 0 0 * (1 - d 0 * conj (d 0)) by ring]
        exact mul_ne_zero hG00 hd0
      simp only [stein, schur, G', d', v, hMdef, Matrix.of_apply, Pi.star_apply, star_mul',
        star_sub, Complex.star_def, h1]
      field_simp
      ring
    have hM' : (stein G' d').PosSemidef := by
      rw [key]
      refine (posSemidef_schur M hM hm.ne').add ?_
      exact (posSemidef_vecMulVec_self_star v).smul (inv_nonneg.mpr hm.le)
    have hGd : G.det = G 0 0 * G'.det := det_eq_mul_det_schur G hG00
    have hG'det : G'.det ≠ 0 := by
      intro h; apply hGdet; rw [hGd, h, mul_zero]
    have ih := he_det_lemma n G' d' (isHermitian_schur G hG) hG'det hM'
    have mono : ‖(schur M).det‖ ≤ ‖(stein G' d').det‖ := by
      rw [key]; exact norm_det_le_norm_det_add_rankOne _ (posSemidef_schur M hM hm.ne') v _
        (inv_nonneg.mpr hm.le)
    rw [det_eq_mul_det_schur M hm.ne', norm_mul, hGd, norm_mul, Fin.prod_univ_succ, hM00,
      norm_mul, norm_one_sub_mul_conj]
    have hA : 0 ≤ ‖G 0 0‖ * |1 - ‖d 0‖ ^ 2| := by positivity
    calc ‖G 0 0‖ * |1 - ‖d 0‖ ^ 2| * ‖(schur M).det‖
        ≤ ‖G 0 0‖ * |1 - ‖d 0‖ ^ 2| * (‖G'.det‖ * ∏ i, |1 - ‖d' i‖ ^ 2|) :=
          mul_le_mul_of_nonneg_left (mono.trans ih) hA
      _ = _ := by simp only [d']; ring

/-! ## Cauchy's determinant (Hermitian form) -/

/-- The Hermitian Cauchy (Szegő-kernel) matrix `(1/(1 - zⱼ z̄ₖ))ⱼₖ`. -/
noncomputable def cauchyMat {n : ℕ} (z : Fin n → ℂ) : Matrix (Fin n) (Fin n) ℂ :=
  Matrix.of fun j k => (1 - z j * conj (z k))⁻¹

/-- The Cauchy matrix `(1/(1 − zⱼ z̄ₖ))` is Hermitian. -/
lemma isHermitian_cauchyMat {n : ℕ} (z : Fin n → ℂ) : (cauchyMat z).IsHermitian := by
  refine IsHermitian.ext fun j k => ?_
  simp only [cauchyMat, of_apply, star_inv₀, star_sub, star_one, star_mul', Complex.star_def,
    Complex.conj_conj]
  ring

/-- `|1 − a·b̄| = |1 − b·ā|` (the two are complex conjugates). -/
lemma norm_one_sub_mul_conj_comm (a b : ℂ) : ‖1 - a * conj b‖ = ‖1 - b * conj a‖ := by
  rw [← Complex.norm_conj]; congr 1; simp only [map_sub, map_one, map_mul, Complex.conj_conj]
  ring

/-- **Cauchy's determinant**, in the Hermitian form used by He:
`|det (1/(1 - zⱼ z̄ₖ))| · ∏_{j,k} |1 - zⱼ z̄ₖ| = ∏_{i<j} |zⱼ - zᵢ|²`. -/
theorem norm_det_cauchyMat : ∀ (n : ℕ) (z : Fin n → ℂ), (∀ j k, z j * conj (z k) ≠ 1) →
    ‖(cauchyMat z).det‖ * ∏ j, ∏ k, ‖1 - z j * conj (z k)‖ =
      ∏ i, ∏ j ∈ Ioi i, ‖z j - z i‖ ^ 2
  | 0, z, _ => by simp
  | n + 1, z, hz => by
    have hne : ∀ j k, 1 - z j * conj (z k) ≠ 0 := fun j k => sub_ne_zero.mpr (hz j k).symm
    have hC00 : cauchyMat z 0 0 ≠ 0 := by simp only [cauchyMat, of_apply]; exact inv_ne_zero (hne 0 0)
    have hS : schur (cauchyMat z) =
        diagonal (fun i : Fin n => (z i.succ - z 0) * (1 - z i.succ * conj (z 0))⁻¹) *
          cauchyMat (fun i => z i.succ) *
          diagonal (fun i : Fin n => star ((z i.succ - z 0) * (1 - z i.succ * conj (z 0))⁻¹)) := by
      ext i j
      simp only [schur, cauchyMat, of_apply, diagonal_mul, mul_diagonal, star_mul', star_sub,
        star_inv₀, star_one, Complex.star_def, Complex.conj_conj]
      have h1 := hne i.succ j.succ
      have h2 := hne i.succ 0
      have h3 := hne 0 j.succ
      have h4 := hne 0 0
      have h5 : 1 - conj (z j.succ) * z 0 ≠ 0 := by
        intro h; apply h3; linear_combination h
      field_simp
      ring
    have ih := norm_det_cauchyMat n (fun i => z i.succ) (fun j k => hz _ _)
    rw [det_eq_mul_det_schur _ hC00, hS, det_mul, det_mul, det_diagonal, det_diagonal]
    simp only [norm_mul, norm_prod, norm_star, Fin.prod_univ_succ, Fin.prod_Ioi_zero,
      Fin.prod_Ioi_succ]
    have h00 : ‖cauchyMat z 0 0‖ * ‖1 - z 0 * conj (z 0)‖ = 1 := by
      simp only [cauchyMat, of_apply, norm_inv]
      exact inv_mul_cancel₀ (norm_ne_zero_iff.mpr (hne 0 0))
    have key : (∏ i : Fin n, ‖z i.succ - z 0‖ * ‖(1 - z i.succ * conj (z 0))⁻¹‖) *
        (∏ i : Fin n, ‖z i.succ - z 0‖ * ‖(1 - z i.succ * conj (z 0))⁻¹‖) *
        (∏ k : Fin n, ‖1 - z 0 * conj (z k.succ)‖) *
        (∏ j : Fin n, ‖1 - z j.succ * conj (z 0)‖) = ∏ i : Fin n, ‖z i.succ - z 0‖ ^ 2 := by
      rw [← prod_mul_distrib, ← prod_mul_distrib, ← prod_mul_distrib]
      refine prod_congr rfl fun i _ => ?_
      rw [norm_one_sub_mul_conj_comm (z 0)]
      have := norm_ne_zero_iff.mpr (hne i.succ 0)
      simp only [norm_inv]
      field_simp
    calc ‖cauchyMat z 0 0‖ *
          ((∏ i : Fin n, ‖z i.succ - z 0‖ * ‖(1 - z i.succ * conj (z 0))⁻¹‖) *
            ‖(cauchyMat fun i => z i.succ).det‖ *
            ∏ i : Fin n, ‖z i.succ - z 0‖ * ‖(1 - z i.succ * conj (z 0))⁻¹‖) *
          (‖1 - z 0 * conj (z 0)‖ * (∏ k : Fin n, ‖1 - z 0 * conj (z k.succ)‖) *
            ∏ j : Fin n, ‖1 - z j.succ * conj (z 0)‖ *
              ∏ k : Fin n, ‖1 - z j.succ * conj (z k.succ)‖)
        = (‖cauchyMat z 0 0‖ * ‖1 - z 0 * conj (z 0)‖) *
          ((∏ i : Fin n, ‖z i.succ - z 0‖ * ‖(1 - z i.succ * conj (z 0))⁻¹‖) *
            (∏ i : Fin n, ‖z i.succ - z 0‖ * ‖(1 - z i.succ * conj (z 0))⁻¹‖) *
            (∏ k : Fin n, ‖1 - z 0 * conj (z k.succ)‖) *
            (∏ j : Fin n, ‖1 - z j.succ * conj (z 0)‖)) *
          (‖(cauchyMat fun i => z i.succ).det‖ *
            ∏ j : Fin n, ∏ k : Fin n, ‖1 - z j.succ * conj (z k.succ)‖) := by
          rw [prod_mul_distrib (s := univ) (f := fun j : Fin n => ‖1 - z j.succ * conj (z 0)‖)
            (g := fun j : Fin n => ∏ k : Fin n, ‖1 - z j.succ * conj (z k.succ)‖)]
          ring
      _ = _ := by rw [h00, key, ih, one_mul]

/-! ## The Stein equation for the Cauchy matrix -/

/-- He's identity (8): with `D = diag(zⱼⁿ)`, `G - D G Dᴴ = V Vᴴ` for the Vandermonde matrix `V`. -/
theorem stein_cauchyMat_eq {n : ℕ} (z : Fin n → ℂ) (hz : ∀ j k, z j * conj (z k) ≠ 1) :
    stein (cauchyMat z) (fun j => z j ^ n) = vandermonde z * (vandermonde z)ᴴ := by
  ext j k
  have hx : 1 - z j * conj (z k) ≠ 0 := sub_ne_zero.mpr (hz j k).symm
  have hg := geom_sum_mul_neg (z j * conj (z k)) n
  have hsum : ∑ m : Fin n, z j ^ (m : ℕ) * conj (z k) ^ (m : ℕ) =
      (1 - (z j * conj (z k)) ^ n) * (1 - z j * conj (z k))⁻¹ := by
    simp_rw [← mul_pow]
    rw [Fin.sum_univ_eq_sum_range (fun m => (z j * conj (z k)) ^ m) n, ← hg, mul_assoc,
      mul_inv_cancel₀ hx, mul_one]
  simp only [stein, cauchyMat, of_apply, Matrix.mul_apply, conjTranspose_apply, vandermonde_apply,
    star_pow, Complex.star_def, map_pow]
  rw [hsum]
  ring

/-- `|det(V Vᴴ)| = ∏_{i<j} |zⱼ − zᵢ|²` for the Vandermonde matrix `V` of `z`. -/
lemma norm_det_vandermonde_mul {n : ℕ} (z : Fin n → ℂ) :
    ‖(vandermonde z * (vandermonde z)ᴴ).det‖ = ∏ i, ∏ j ∈ Ioi i, ‖z j - z i‖ ^ 2 := by
  rw [det_mul, det_conjTranspose, norm_mul, norm_star, det_vandermonde, ← sq, norm_prod,
    ← prod_pow]
  refine prod_congr rfl fun i _ => ?_
  rw [norm_prod, ← prod_pow]

/-! ## He's Theorem 1.1 -/

/-- He's inequality for distinct points with no pair `zⱼ z̄ₖ = 1`. -/
theorem he_inequality_of_injective_of_ne_one {n : ℕ} (z : Fin n → ℂ)
    (hinj : Function.Injective z) (hz : ∀ j k, z j * conj (z k) ≠ 1) :
    ∏ j, ∏ k, ‖1 - z j * conj (z k)‖ ≤ ∏ j, |1 - ‖z j‖ ^ (2 * n)| := by
  have hP : 0 < ∏ i, ∏ j ∈ Ioi i, ‖z j - z i‖ ^ 2 := prod_pos fun i _ => prod_pos fun j hj => by
    have : z j - z i ≠ 0 := sub_ne_zero.mpr (hinj.ne (ne_of_gt (mem_Ioi.mp hj)))
    positivity
  have hC := norm_det_cauchyMat n z hz
  have hCdet : (cauchyMat z).det ≠ 0 := by
    intro h; rw [h, norm_zero, zero_mul] at hC; exact hP.ne' hC.symm
  have hst := stein_cauchyMat_eq z hz
  have hPSD : (stein (cauchyMat z) (fun j => z j ^ n)).PosSemidef := by
    rw [hst]; exact posSemidef_self_mul_conjTranspose _
  have hL := he_det_lemma n (cauchyMat z) (fun j => z j ^ n) (isHermitian_cauchyMat z) hCdet hPSD
  rw [hst, norm_det_vandermonde_mul] at hL
  have hR : ∏ i, |1 - ‖z i ^ n‖ ^ 2| = ∏ j, |1 - ‖z j‖ ^ (2 * n)| := by
    refine prod_congr rfl fun j _ => ?_; rw [norm_pow, ← pow_mul, mul_comm]
  rw [hR] at hL
  have hQ : 0 ≤ ∏ j, ∏ k, ‖1 - z j * conj (z k)‖ := by positivity
  refine le_of_mul_le_mul_left ?_ hP
  calc (∏ i, ∏ j ∈ Ioi i, ‖z j - z i‖ ^ 2) * ∏ j, ∏ k, ‖1 - z j * conj (z k)‖
      ≤ (‖(cauchyMat z).det‖ * ∏ j, |1 - ‖z j‖ ^ (2 * n)|) * ∏ j, ∏ k, ‖1 - z j * conj (z k)‖ :=
        mul_le_mul_of_nonneg_right hL hQ
    _ = (‖(cauchyMat z).det‖ * ∏ j, ∏ k, ‖1 - z j * conj (z k)‖) * ∏ j, |1 - ‖z j‖ ^ (2 * n)| := by
        ring
    _ = _ := by rw [hC]

/-- He's inequality for distinct points. -/
theorem he_inequality_of_injective {n : ℕ} (z : Fin n → ℂ) (hinj : Function.Injective z) :
    ∏ j, ∏ k, ‖1 - z j * conj (z k)‖ ≤ ∏ j, |1 - ‖z j‖ ^ (2 * n)| := by
  by_cases hz : ∀ j k, z j * conj (z k) ≠ 1
  · exact he_inequality_of_injective_of_ne_one z hinj hz
  · push Not at hz
    obtain ⟨j, k, h⟩ := hz
    rw [prod_eq_zero (mem_univ j) (prod_eq_zero (mem_univ k) (by simp [h]))]
    positivity

/-- **He's inequality** (Theorem 1.1 of He's preprint): for any complex numbers `z₁, …, zₙ`,
`∏_{j,k=1}^{n} |1 - zⱼ z̄ₖ| ≤ ∏_{j=1}^{n} |1 - |zⱼ|^{2n}|`.
The product on the left runs over all ordered pairs `(j,k)`, the diagonal included. -/
theorem he_inequality {n : ℕ} (z : Fin n → ℂ) :
    ∏ j, ∏ k, ‖1 - z j * conj (z k)‖ ≤ ∏ j, |1 - ‖z j‖ ^ (2 * n)| := by
  classical
  -- perturb `z j` to `z j + ε j`, which is injective for all but finitely many `ε`
  let w : Fin n → ℂ := fun j => ((j : ℕ) : ℂ)
  let zε : ℂ → Fin n → ℂ := fun ε j => z j + ε * w j
  let B : Finset ℂ := (univ.filter (fun p : Fin n × Fin n => p.1 ≠ p.2)).image
    (fun p => (z p.2 - z p.1) / (w p.1 - w p.2))
  have hinj : ∀ ε, ε ∉ B → Function.Injective (zε ε) := by
    intro ε hε j k hjk
    by_contra hne
    apply hε
    have hw : w j - w k ≠ 0 := by
      simp only [w]; rw [sub_ne_zero, Ne, Nat.cast_inj]; exact fun h => hne (Fin.ext h)
    refine mem_image.mpr ⟨(j, k), by simp [hne], ?_⟩
    simp only [zε] at hjk
    simp only
    rw [div_eq_iff hw]
    linear_combination -hjk
  have hev : ∀ᶠ ε in nhdsWithin (0 : ℂ) {0}ᶜ, ε ∉ B := by
    have h1 : ((B.erase 0 : Finset ℂ) : Set ℂ)ᶜ ∈ nhds (0 : ℂ) :=
      (B.erase 0).finite_toSet.isClosed.isOpen_compl.mem_nhds (by simp)
    filter_upwards [nhdsWithin_le_nhds h1, self_mem_nhdsWithin] with ε hε hε0
    intro hB
    exact hε (Finset.mem_coe.mpr (Finset.mem_erase.mpr ⟨Set.mem_compl_singleton_iff.mp hε0, hB⟩))
  have hf : Continuous fun ε : ℂ => ∏ j, ∏ k, ‖1 - zε ε j * conj (zε ε k)‖ := by
    simp only [zε]; fun_prop
  have hg : Continuous fun ε : ℂ => ∏ j, |1 - ‖zε ε j‖ ^ (2 * n)| := by
    simp only [zε]; fun_prop
  have key : ∀ᶠ ε in nhdsWithin (0 : ℂ) {0}ᶜ,
      ∏ j, ∏ k, ‖1 - zε ε j * conj (zε ε k)‖ ≤ ∏ j, |1 - ‖zε ε j‖ ^ (2 * n)| :=
    hev.mono fun ε hε => he_inequality_of_injective _ (hinj ε hε)
  have := le_of_tendsto_of_tendsto ((hf.tendsto 0).mono_left nhdsWithin_le_nhds)
    ((hg.tendsto 0).mono_left nhdsWithin_le_nhds) key
  simpa [zε] using this

/-- He's inequality for a finite set of distinct complex numbers. -/
theorem he_inequality_finset (s : Finset ℂ) :
    ∏ a ∈ s, ∏ b ∈ s, ‖1 - a * conj b‖ ≤ ∏ a ∈ s, |1 - ‖a‖ ^ (2 * s.card)| := by
  have hp : ∀ f : ℂ → ℝ, ∏ i : Fin s.card, f (s.equivFin.symm i) = ∏ a ∈ s, f a := fun f => by
    rw [Equiv.prod_comp s.equivFin.symm (fun x : s => f x), Finset.prod_coe_sort]
  have h := he_inequality (n := s.card) (fun i => (s.equivFin.symm i : ℂ))
  rw [← hp (fun a => ∏ b ∈ s, ‖1 - a * conj b‖), ← hp (fun a => |1 - ‖a‖ ^ (2 * s.card)|)]
  refine le_trans (le_of_eq (prod_congr rfl fun j _ => ?_)) h
  exact (hp (fun b => ‖1 - (s.equivFin.symm j : ℂ) * conj b‖)).symm

/-! ## Corollary 4.3: the non-reciprocal Schinzel–Zassenhaus bound -/

section Corollary

open Polynomial

/-- **He's Corollary 4.3** (non-reciprocal Schinzel–Zassenhaus), conjugate form. Let `α ≠ 0` be an
algebraic integer whose minimal polynomial `P` over `ℤ`, of degree `n`, is non-reciprocal, i.e.
`P` is neither its reciprocal `xⁿ P(1/x)` nor minus it. Then some conjugate `β` of `α` (a complex
root of `P`) satisfies `|β|^{2n} ≥ 2`; that is, `house(α) ≥ 2^{1/(2n)}`. -/
theorem exists_root_pow_ge_two {α : ℂ} (hα : IsIntegral ℤ α) (h0 : α ≠ 0)
    (hrec : (minpoly ℤ α).reverse ≠ minpoly ℤ α ∧ (minpoly ℤ α).reverse ≠ -minpoly ℤ α) :
    ∃ β ∈ (minpoly ℤ α).aroots ℂ, 2 ≤ ‖β‖ ^ (2 * (minpoly ℤ α).natDegree) := by
  classical
  set P := minpoly ℤ α with hPdef
  set n := P.natDegree with hn
  have hmon : P.Monic := minpoly.monic hα
  have hαQ : IsIntegral ℚ α := hα.tower_top
  have hPQ : minpoly ℚ α = P.map (algebraMap ℤ ℚ) :=
    minpoly.isIntegrallyClosed_eq_field_fractions' ℚ hα
  have hirr : Irreducible (P.map (algebraMap ℤ ℚ)) := hPQ ▸ minpoly.irreducible hαQ
  have hc0 : P.coeff 0 ≠ 0 := by
    have := minpoly.coeff_zero_ne_zero hαQ h0
    rw [hPQ, coeff_map] at this
    intro h; apply this; simp [h]
  set Pc := P.map (algebraMap ℤ ℂ) with hPc
  have hPcmon : Pc.Monic := hmon.map _
  have hPcdeg : Pc.natDegree = n := hmon.natDegree_map _
  have hsplit : Pc.Splits := IsAlgClosed.splits Pc
  have hcard : Pc.roots.card = n := by rw [← hsplit.natDegree_eq_card_roots, hPcdeg]
  have hPcQ : Pc = (P.map (algebraMap ℤ ℚ)).map (algebraMap ℚ ℂ) := by
    rw [hPc, Polynomial.map_map, ← IsScalarTower.algebraMap_eq]
  have hnodup : Pc.roots.Nodup := by
    rw [hPcQ]; exact nodup_roots hirr.separable.map
  let s : Finset ℂ := ⟨Pc.roots, hnodup⟩
  have hs_card : s.card = n := hcard
  have hmem : ∀ a, a ∈ s ↔ a ∈ Pc.roots := fun a => Iff.rfl
  -- the roots are nonzero
  have hroot_ne : ∀ a ∈ s, a ≠ 0 := by
    intro a ha h
    subst h
    have h1 : Pc.eval 0 = 0 := (mem_roots hPcmon.ne_zero).mp ((hmem 0).mp ha)
    rw [← coeff_zero_eq_eval_zero, hPc, coeff_map] at h1
    exact hc0 (by simpa using h1)
  -- complex conjugation permutes the roots
  have hconj : ∀ a ∈ s, conj a ∈ s := by
    intro a ha
    have h1 : Pc.eval a = 0 := (mem_roots hPcmon.ne_zero).mp ((hmem a).mp ha)
    have h2 := congrArg (starRingEnd ℂ) h1
    rw [hPc, eval_map, hom_eval₂, map_zero,
      RingHom.ext_int ((starRingEnd ℂ).comp (algebraMap ℤ ℂ)) (algebraMap ℤ ℂ), ← eval_map] at h2
    exact (hmem _).mpr ((mem_roots hPcmon.ne_zero).mpr h2)
  have hswap : ∏ a ∈ s, ∏ b ∈ s, ‖1 - a * conj b‖ = ∏ a ∈ s, ∏ b ∈ s, ‖1 - a * b‖ := by
    refine prod_congr rfl fun a _ => ?_
    exact prod_nbij' (fun b => conj b) (fun b => conj b) (fun b hb => hconj b hb)
      (fun b hb => hconj b hb) (fun b _ => Complex.conj_conj b) (fun b _ => Complex.conj_conj b)
      (fun b _ => rfl)
  -- the resultant `Res(P, P*)`
  set Q := P.reverse with hQ
  have hQdeg : Q.natDegree = n := by
    rw [hQ, reverse_natDegree, natTrailingDegree_eq_zero.mpr (Or.inr hc0), Nat.sub_zero]
  set r : ℤ := resultant P Q n n with hr
  have hr0 : r ≠ 0 := by
    intro hr0
    have hd1 : (P.map (algebraMap ℤ ℚ)).natDegree = n := hmon.natDegree_map _
    have hd2 : (Q.map (algebraMap ℤ ℚ)).natDegree = n := by
      rw [natDegree_map_eq_of_injective (algebraMap ℤ ℚ).injective_int, hQdeg]
    have hrQ : resultant (P.map (algebraMap ℤ ℚ)) (Q.map (algebraMap ℤ ℚ)) = 0 := by
      rw [hd1, hd2, resultant_map_map, ← hr, hr0, map_zero]
    refine resultant_ne_zero _ _ ((hirr.coprime_iff_not_dvd).mpr ?_) hrQ
    intro hdvd
    have hq := eq_leadingCoeff_mul_of_monic_of_dvd_of_natDegree_le (hmon.map _) hdvd
      (by rw [hd1, hd2])
    have hlc : (Q.map (algebraMap ℤ ℚ)).leadingCoeff = algebraMap ℤ ℚ Q.leadingCoeff :=
      leadingCoeff_map_of_injective (algebraMap ℤ ℚ).injective_int _
    have hZ : Q = C Q.leadingCoeff * P := by
      apply map_injective (algebraMap ℤ ℚ) (algebraMap ℤ ℚ).injective_int
      rw [Polynomial.map_mul, map_C, ← hlc]; exact hq
    have hc : Q.leadingCoeff = P.coeff 0 := by
      rw [hQ, reverse_leadingCoeff, trailingCoeff, natTrailingDegree_eq_zero.mpr (Or.inr hc0)]
    rw [hc] at hZ
    have hcoef := congrArg (fun p => p.coeff 0) hZ
    simp only [coeff_C_mul] at hcoef
    rw [hQ, coeff_zero_reverse, hmon.leadingCoeff] at hcoef
    rcases Int.eq_one_or_neg_one_of_mul_eq_one' hcoef.symm with ⟨h1, _⟩ | ⟨h1, _⟩
    · exact hrec.1 (by rw [hZ, h1, C_1, one_mul])
    · exact hrec.2 (by rw [hZ, h1, C_neg, C_1, neg_one_mul])
  have hres : ((r : ℤ) : ℂ) = ∏ a ∈ s, ∏ b ∈ s, (1 - a * b) := by
    have h1 : ((r : ℤ) : ℂ) = resultant Pc (Q.map (algebraMap ℤ ℂ)) n n := by
      rw [hPc, resultant_map_map, algebraMap_int_eq, eq_intCast]
    have h2 := resultant_eq_prod_eval Pc (Q.map (algebraMap ℤ ℂ)) n
      (by rw [natDegree_map_eq_of_injective (algebraMap ℤ ℂ).injective_int, hQdeg]) hsplit
    rw [hPcdeg, hPcmon.leadingCoeff, one_pow, one_mul] at h2
    rw [h1, h2, Finset.prod_eq_multiset_prod]
    congr 1
    refine Multiset.map_congr rfl fun a ha => ?_
    have ha0 : a ≠ 0 := hroot_ne a ha
    let _ : Invertible a⁻¹ := invertibleOfNonzero (inv_ne_zero ha0)
    have hrev := eval₂_reverse_mul_pow (algebraMap ℤ ℂ) a⁻¹ P
    rw [invOf_eq_inv, inv_inv] at hrev
    have hev : eval₂ (algebraMap ℤ ℂ) a⁻¹ P = ∏ b ∈ s, (a⁻¹ - b) := by
      rw [← eval_map, hsplit.eval_eq_prod_roots_of_monic hPcmon, Finset.prod_eq_multiset_prod]
    have h3 : eval₂ (algebraMap ℤ ℂ) a Q = (∏ b ∈ s, (a⁻¹ - b)) * a ^ n := by
      rw [← hev, ← hrev, hQ, mul_assoc, ← mul_pow, inv_mul_cancel₀ ha0, one_pow, mul_one]
    rw [eval_map, h3, ← hs_card, ← Finset.prod_const, ← prod_mul_distrib]
    refine prod_congr rfl fun b _ => ?_
    field_simp
  -- conclude
  by_contra hcon
  push Not at hcon
  have hlt : ∀ a ∈ s, |1 - ‖a‖ ^ (2 * s.card)| < 1 := by
    intro a ha
    have h2 := hcon a ((hmem a).mp ha)
    have hpos : 0 < ‖a‖ ^ (2 * s.card) := pow_pos (norm_pos_iff.mpr (hroot_ne a ha)) _
    rw [hs_card]; rw [hs_card] at hpos
    rw [abs_lt]; constructor <;> linarith
  have hnpos : 0 < n := minpoly.natDegree_pos hα
  obtain ⟨a0, ha0⟩ : s.Nonempty := Finset.card_pos.mp (hs_card ▸ hnpos)
  have hprod_lt : ∏ a ∈ s, |1 - ‖a‖ ^ (2 * s.card)| < 1 := by
    rw [← Finset.mul_prod_erase s _ ha0]
    have h1 : ∏ a ∈ s.erase a0, |1 - ‖a‖ ^ (2 * s.card)| ≤ 1 :=
      prod_le_one₀ (fun _ _ => abs_nonneg _) (fun a ha => (hlt a (mem_of_mem_erase ha)).le)
    calc _ ≤ |1 - ‖a0‖ ^ (2 * s.card)| * 1 := mul_le_mul_of_nonneg_left h1 (abs_nonneg _)
      _ < 1 := by rw [mul_one]; exact hlt a0 ha0
  have hge : 1 ≤ ∏ a ∈ s, ∏ b ∈ s, ‖1 - a * conj b‖ := by
    have h1 : ‖((r : ℤ) : ℂ)‖ = ∏ a ∈ s, ∏ b ∈ s, ‖1 - a * b‖ := by
      rw [hres, norm_prod]; exact prod_congr rfl fun a _ => norm_prod _ _
    rw [hswap, ← h1, Complex.norm_intCast]
    exact_mod_cast Int.one_le_abs hr0
  linarith [he_inequality_finset s]

/-- A monic integer polynomial whose constant term is not `±1` is non-reciprocal. -/
lemma not_reciprocal_of_coeff_zero {P : ℤ[X]} (hmon : P.Monic) (h1 : P.coeff 0 ≠ 1)
    (h2 : P.coeff 0 ≠ -1) : P.reverse ≠ P ∧ P.reverse ≠ -P := by
  constructor
  · intro h; apply h1; rw [← h, coeff_zero_reverse, hmon.leadingCoeff]
  · intro h; apply h2
    have := congrArg (fun p => p.coeff 0) h
    simp only [coeff_zero_reverse, hmon.leadingCoeff, coeff_neg] at this
    linarith

/-- The non-unit case (`|N(α)| ≥ 2`, i.e. constant term of the minimal polynomial `≠ ±1`) as a
special case of `exists_root_pow_ge_two`. -/
theorem exists_root_pow_ge_two_of_not_unit {α : ℂ} (hα : IsIntegral ℤ α) (h0 : α ≠ 0)
    (h1 : (minpoly ℤ α).coeff 0 ≠ 1) (h2 : (minpoly ℤ α).coeff 0 ≠ -1) :
    ∃ β ∈ (minpoly ℤ α).aroots ℂ, 2 ≤ ‖β‖ ^ (2 * (minpoly ℤ α).natDegree) :=
  exists_root_pow_ge_two hα h0 (not_reciprocal_of_coeff_zero (minpoly.monic hα) h1 h2)

/-- **He's Corollary 4.3**, house form, for an element of a number field `K`:
`house(α)^{2n} ≥ 2`, where `n` is the degree of `α`. -/
theorem house_pow_ge_two {K : Type*} [Field K] [NumberField K] {α : K} (hα : IsIntegral ℤ α)
    (h0 : α ≠ 0)
    (hrec : (minpoly ℤ α).reverse ≠ minpoly ℤ α ∧ (minpoly ℤ α).reverse ≠ -minpoly ℤ α) :
    2 ≤ NumberField.house α ^ (2 * (minpoly ℤ α).natDegree) := by
  classical
  obtain ⟨φ⟩ : Nonempty (K →+* ℂ) := inferInstance
  have hmin : minpoly ℤ (φ α) = minpoly ℤ α := minpoly.algHom_eq φ.toIntAlgHom φ.injective α
  have hα' : IsIntegral ℤ (φ α) := hα.map φ.toIntAlgHom
  have h0' : φ α ≠ 0 := (map_ne_zero φ).mpr h0
  obtain ⟨β, hβ, hβ2⟩ := exists_root_pow_ge_two hα' h0' (by rw [hmin]; exact hrec)
  rw [hmin] at hβ hβ2
  have hβQ : β ∈ (minpoly ℚ α).rootSet ℂ := by
    rw [minpoly.isIntegrallyClosed_eq_field_fractions' ℚ hα, rootSet_def, Finset.mem_coe,
      Multiset.mem_toFinset, aroots_map]
    exact hβ
  have hβr : β ∈ Set.range fun ψ : K →+* ℂ => ψ α := by
    rw [NumberField.Embeddings.range_eval_eq_rootSet_minpoly]; exact hβQ
  obtain ⟨ψ, hψ⟩ := hβr
  have hle : ‖β‖ ≤ NumberField.house α := by
    rw [← hψ, NumberField.house_eq_sup']
    have := Finset.le_sup' (fun φ : K →+* ℂ => ‖φ α‖₊) (mem_univ ψ)
    exact_mod_cast this
  exact hβ2.trans (pow_le_pow_left₀ (norm_nonneg _) hle _)

/-- **He's Corollary 4.3**, in the usual form `house(α) ≥ 2^{1/(2n)}`, for a nonzero algebraic
integer `α` of degree `n` in a number field whose minimal polynomial is non-reciprocal. -/
theorem house_ge_of_not_reciprocal {K : Type*} [Field K] [NumberField K] {α : K}
    (hα : IsIntegral ℤ α) (h0 : α ≠ 0)
    (hrec : (minpoly ℤ α).reverse ≠ minpoly ℤ α ∧ (minpoly ℤ α).reverse ≠ -minpoly ℤ α) :
    (2 : ℝ) ^ (((2 * (minpoly ℤ α).natDegree : ℕ) : ℝ)⁻¹) ≤ NumberField.house α := by
  have h := house_pow_ge_two hα h0 hrec
  have hk : 2 * (minpoly ℤ α).natDegree ≠ 0 := by
    have := minpoly.natDegree_pos hα; omega
  calc (2 : ℝ) ^ (((2 * (minpoly ℤ α).natDegree : ℕ) : ℝ)⁻¹)
      ≤ (NumberField.house α ^ (2 * (minpoly ℤ α).natDegree)) ^
          (((2 * (minpoly ℤ α).natDegree : ℕ) : ℝ)⁻¹) :=
        Real.rpow_le_rpow (by norm_num) h (by positivity)
    _ = NumberField.house α := Real.pow_rpow_inv_natCast (NumberField.house_nonneg α) hk

end Corollary

end GodelMonodromy.He

/-! ## The frozen statements of `Challenge/DoubledSZ.lean`

Exact copies of the frozen types (namespace `GodelMonodromy.SchinzelZassenhaus`), proved from the
results above. `house_ge_doubled` is not proved here: it also needs the reciprocal-unit leg. -/

namespace GodelMonodromy.SchinzelZassenhaus

open Polynomial

/-- Frozen `he_product_ineq`: He's inequality for distinct points with no `zⱼ z̄ₖ = 1`
(a special case of `GodelMonodromy.He.he_inequality`). -/
theorem he_product_ineq (n : ℕ) (hn : 1 ≤ n) (z : Fin n → ℂ) (hz : Function.Injective z)
    (hz1 : ∀ j k, z j * (starRingEnd ℂ) (z k) ≠ 1) :
    ∏ j, ∏ k, ‖1 - z j * (starRingEnd ℂ) (z k)‖ ≤ ∏ j, |1 - ‖z j‖ ^ (2 * n)| :=
  GodelMonodromy.He.he_inequality z

/-- Frozen `house_ge_of_not_reciprocal` (He, Corollary 4.3). -/
theorem house_ge_of_not_reciprocal {K : Type*} [Field K] [NumberField K]
    (α : K) (α_int : IsIntegral ℤ α) (α_ne_zero : α ≠ 0)
    (α_not_recip : (minpoly ℤ α).reverse ≠ minpoly ℤ α)
    (α_not_antirecip : (minpoly ℤ α).reverse ≠ -minpoly ℤ α) :
    (2 : ℝ) ^ ((1 : ℝ) / (2 * (minpoly ℤ α).natDegree)) ≤ NumberField.house α := by
  have h := GodelMonodromy.He.house_ge_of_not_reciprocal α_int α_ne_zero
    ⟨α_not_recip, α_not_antirecip⟩
  have e : (1 : ℝ) / (2 * (minpoly ℤ α).natDegree) =
      (((2 * (minpoly ℤ α).natDegree : ℕ) : ℝ))⁻¹ := by
    push_cast; rw [one_div]
  rw [e]; exact h

/-- Frozen `house_ge_of_not_unit`: a non-unit is non-reciprocal, so He's corollary applies. -/
theorem house_ge_of_not_unit {K : Type*} [Field K] [NumberField K]
    (α : K) (α_int : IsIntegral ℤ α) (α_ne_zero : α ≠ 0)
    (α_not_unit : ¬ IsUnit ((minpoly ℤ α).coeff 0)) :
    (2 : ℝ) ^ ((1 : ℝ) / (2 * (minpoly ℤ α).natDegree)) ≤ NumberField.house α := by
  have h1 : (minpoly ℤ α).coeff 0 ≠ 1 := fun h => α_not_unit (by rw [h]; exact isUnit_one)
  have h2 : (minpoly ℤ α).coeff 0 ≠ -1 := fun h => α_not_unit (by rw [h]; exact isUnit_one.neg)
  have hr := GodelMonodromy.He.not_reciprocal_of_coeff_zero (minpoly.monic α_int) h1 h2
  exact house_ge_of_not_reciprocal α α_int α_ne_zero hr.1 hr.2

end GodelMonodromy.SchinzelZassenhaus
