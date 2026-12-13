import GodelMonodromy.BoydClean.Schur.Contraction
import Mathlib.Analysis.Complex.Basic

namespace BoydClean

open PowerSeries Finset ComplexConjugate

noncomputable section

def IsSchurC (f : ℂ⟦X⟧) : Prop :=
  ∀ (N : ℕ) (p : ℂ⟦X⟧), ∑ j ∈ range N, ‖coeff j (f * p)‖ ^ 2 ≤ ∑ j ∈ range N, ‖coeff j p‖ ^ 2

theorem IsSchurC.mul {f g : ℂ⟦X⟧} (hf : IsSchurC f) (hg : IsSchurC g) : IsSchurC (f * g) := by
  intro N p
  rw [mul_assoc]
  exact (hf N (g * p)).trans (hg N p)

theorem isSchurC_one : IsSchurC 1 := by
  intro N p
  simp

theorem isSchurC_C {u : ℂ} (hu : ‖u‖ ≤ 1) : IsSchurC (C u) := by
  intro N p
  apply sum_le_sum
  intro j _
  rw [coeff_C_mul, norm_mul, mul_pow]
  have h1 : ‖u‖ ^ 2 ≤ 1 := by nlinarith [norm_nonneg u]
  have h2 : 0 ≤ ‖coeff j p‖ ^ 2 := sq_nonneg _
  nlinarith

theorem isSchurC_multiset_prod (s : Multiset ℂ⟦X⟧) (h : ∀ f ∈ s, IsSchurC f) : IsSchurC s.prod := by
  induction s using Multiset.induction_on with
  | empty => simpa using isSchurC_one
  | cons a s ih =>
    rw [Multiset.prod_cons]
    exact IsSchurC.mul (h a (Multiset.mem_cons_self _ _))
      (ih fun f hf => h f (Multiset.mem_cons_of_mem hf))

theorem blaschkeFactor_sq_identity (w v β : ℂ) :
    ‖w - conj β * v‖ ^ 2 - ‖v - β * w‖ ^ 2 = (1 - ‖β‖ ^ 2) * (‖w‖ ^ 2 - ‖v‖ ^ 2) := by
  simp only [Complex.sq_norm, Complex.normSq_apply, Complex.sub_re, Complex.sub_im, Complex.mul_re,
    Complex.mul_im, Complex.conj_re, Complex.conj_im]
  ring

private theorem sum_sq_le_of_telescoping (w : ℂ⟦X⟧) (κ : ℝ) (hκ : 0 ≤ κ) (P Y : ℕ → ℂ)
    (h : ∀ j, ‖P j‖ ^ 2 - ‖Y j‖ ^ 2 = κ * (‖coeff j w‖ ^ 2 - ‖coeff j (X * w)‖ ^ 2)) (N : ℕ) :
    ∑ j ∈ range N, ‖Y j‖ ^ 2 ≤ ∑ j ∈ range N, ‖P j‖ ^ 2 := by
  have hv : ∀ j, coeff j w = coeff (j + 1) (X * w) := fun j => (coeff_succ_X_mul j w).symm
  have hsum : ∑ j ∈ range N, (‖P j‖ ^ 2 - ‖Y j‖ ^ 2) = κ * ‖coeff N (X * w)‖ ^ 2 := by
    rw [sum_congr rfl (fun j _ => h j), ← mul_sum]
    congr 1
    rw [sum_congr rfl (fun j _ => by rw [hv j])]
    rw [sum_range_sub (fun j => ‖coeff j (X * w)‖ ^ 2)]
    simp
  have : 0 ≤ ∑ j ∈ range N, (‖P j‖ ^ 2 - ‖Y j‖ ^ 2) := by rw [hsum]; positivity
  rw [sum_sub_distrib] at this
  linarith

def blaschkeFactor (β : ℂ) : ℂ⟦X⟧ := (X - C β) * (1 - C (conj β) * X)⁻¹

def inverseBlaschkeFactor (α : ℂ) : ℂ⟦X⟧ := (1 - C (conj α) * X) * (X - C α)⁻¹

theorem isSchurC_blaschkeFactor {β : ℂ} (hβ : ‖β‖ ≤ 1) : IsSchurC (blaschkeFactor β) := by
  intro N p
  set D : ℂ⟦X⟧ := 1 - C (conj β) * X with hD_def
  have hD : constantCoeff D ≠ 0 := by simp [D]
  obtain ⟨w, hw⟩ : ∃ w, w = D⁻¹ * p := ⟨_, rfl⟩
  have hp : p = w - C (conj β) * (X * w) := by
    have : D * w = p := by rw [hw, ← mul_assoc, PowerSeries.mul_inv_cancel _ hD, one_mul]
    rw [← this, hD_def]; ring
  have hy : blaschkeFactor β * p = X * w - C β * w := by
    rw [blaschkeFactor, hw, ← hD_def]
    ring
  refine sum_sq_le_of_telescoping w (1 - ‖β‖ ^ 2) (by nlinarith [norm_nonneg β])
    (fun j => coeff j p) (fun j => coeff j (blaschkeFactor β * p)) ?_ N
  intro j
  have e1 : coeff j p = coeff j w - conj β * coeff j (X * w) := by
    conv_lhs => rw [hp]
    simp [coeff_C_mul]
  have e2 : coeff j (blaschkeFactor β * p) = coeff j (X * w) - β * coeff j w := by
    rw [hy]; simp [coeff_C_mul]
  rw [e1, e2]
  exact blaschkeFactor_sq_identity _ _ _

theorem isSchurC_inverseBlaschkeFactor {α : ℂ} (hα : 1 ≤ ‖α‖) :
    IsSchurC (inverseBlaschkeFactor α) := by
  intro N p
  have hα0 : α ≠ 0 := by intro h; rw [h, norm_zero] at hα; linarith
  set D : ℂ⟦X⟧ := X - C α with hD_def
  have hD : constantCoeff D ≠ 0 := by simp [D, hα0]
  obtain ⟨w, hw⟩ : ∃ w, w = D⁻¹ * p := ⟨_, rfl⟩
  have hp : p = X * w - C α * w := by
    have : D * w = p := by rw [hw, ← mul_assoc, PowerSeries.mul_inv_cancel _ hD, one_mul]
    rw [← this, hD_def]; ring
  have hy : inverseBlaschkeFactor α * p = w - C (conj α) * (X * w) := by
    rw [inverseBlaschkeFactor, hw, ← hD_def]
    ring
  refine sum_sq_le_of_telescoping w (‖α‖ ^ 2 - 1) (by nlinarith [norm_nonneg α])
    (fun j => coeff j p) (fun j => coeff j (inverseBlaschkeFactor α * p)) ?_ N
  intro j
  have e1 : coeff j p = coeff j (X * w) - α * coeff j w := by
    conv_lhs => rw [hp]
    simp [coeff_C_mul]
  have e2 : coeff j (inverseBlaschkeFactor α * p) = coeff j w - conj α * coeff j (X * w) := by
    rw [hy]; simp [coeff_C_mul]
  rw [e1, e2]
  have := blaschkeFactor_sq_identity (coeff j w) (coeff j (X * w)) α
  linarith

end

end BoydClean
