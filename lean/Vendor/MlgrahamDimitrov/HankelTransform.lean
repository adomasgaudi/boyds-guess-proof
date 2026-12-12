-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/HankelTransform.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib

/-!
# The Hankel determinant is unchanged by a monic polynomial basis

Pólya's estimate never bounds the Hankel entries `a_{i+j}` directly — they are integers, so they do
not decay. It bounds the entries of the **transformed** matrix `L(p_i p_j)`, where the `p_i` are
monic of degree `i` and small on the compact set. The determinant is the same, because the change of
basis is unitriangular:

  `(L(p_i p_j))_{i,j} = T · (a_{m+l})_{m,l} · Tᵀ`,  `T_{i,m} = [z^m] p_i`,  `det T = 1`.

That identity is the bridge between `ResidueTransfer` (which bounds `L(p_i p_j)`) and `DetDecay`
(which turns geometric entry bounds into a determinant bound).
-/

open Finset Matrix

namespace LeanEval.HankelTransform

/-- The Hankel matrix over `ℂ`. -/
noncomputable def hankelC (a : ℕ → ℂ) (k : ℕ) : Matrix (Fin k) (Fin k) ℂ :=
  Matrix.of fun i j => a (i + j)

/-- The coefficient matrix of a family of monic polynomials, `T_{i,m} = [z^m] p_i`. -/
noncomputable def coeffMat (p : ℕ → Polynomial ℂ) (k : ℕ) : Matrix (Fin k) (Fin k) ℂ :=
  Matrix.of fun i j => (p i).coeff j

theorem coeffMat_lower {p : ℕ → Polynomial ℂ} (hdeg : ∀ i, (p i).natDegree = i) {k : ℕ}
    (i j : Fin k) (hij : i < j) : coeffMat p k i j = 0 := by
  refine Polynomial.coeff_eq_zero_of_natDegree_lt ?_
  rw [hdeg]
  exact_mod_cast hij

theorem coeffMat_diag {p : ℕ → Polynomial ℂ} (hmonic : ∀ i, (p i).Monic)
    (hdeg : ∀ i, (p i).natDegree = i) {k : ℕ} (i : Fin k) : coeffMat p k i i = 1 := by
  have := hmonic (i : ℕ)
  rw [Polynomial.Monic, Polynomial.leadingCoeff, hdeg] at this
  exact this

/-- **The change of basis is unimodular.** -/
theorem det_coeffMat {p : ℕ → Polynomial ℂ} (hmonic : ∀ i, (p i).Monic)
    (hdeg : ∀ i, (p i).natDegree = i) (k : ℕ) : (coeffMat p k).det = 1 := by
  rw [Matrix.det_of_lowerTriangular _ (coeffMat_lower hdeg)]
  refine Finset.prod_eq_one fun i _ => coeffMat_diag hmonic hdeg i

/-- **The Hankel determinant is preserved.** -/
theorem det_conj (a : ℕ → ℂ) {p : ℕ → Polynomial ℂ} (hmonic : ∀ i, (p i).Monic)
    (hdeg : ∀ i, (p i).natDegree = i) (k : ℕ) :
    (coeffMat p k * hankelC a k * (coeffMat p k)ᵀ).det = (hankelC a k).det := by
  rw [Matrix.det_mul, Matrix.det_mul, Matrix.det_transpose,
    det_coeffMat hmonic hdeg k, one_mul, mul_one]

/-- The entries of the transformed matrix are the Pólya pairings of the products `p_i · p_j`. -/
theorem conj_apply (a : ℕ → ℂ) (p : ℕ → Polynomial ℂ) (k : ℕ) (i j : Fin k) :
    (coeffMat p k * hankelC a k * (coeffMat p k)ᵀ) i j
      = ∑ m : Fin k, ∑ l : Fin k, (p i).coeff l * ((p j).coeff m * a (l + m)) := by
  simp only [Matrix.mul_apply, Matrix.transpose_apply, coeffMat, hankelC, Matrix.of_apply,
    Finset.sum_mul]
  exact Finset.sum_congr rfl fun m _ => Finset.sum_congr rfl fun l _ => by ring

end LeanEval.HankelTransform
