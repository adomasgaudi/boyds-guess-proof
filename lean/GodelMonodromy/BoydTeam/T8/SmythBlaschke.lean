import GodelMonodromy.BoydTeam.T8.SmythCore
import Mathlib.Analysis.Complex.Basic

/-!
# T8: Blaschke factors are contractions on truncations ("Parseval step" of Smyth's proof)

AI-only (Lean team member T8, 12 Dec 2026), unrefereed.  New file, edits nothing.

For a complex power series `f`, `ContrC f` says that multiplication by `f` does not increase
`∑_{j<N} |[z^j] p|²` for any `N` and any power series `p`.  Analytically this is Parseval's identity
`‖B p‖₂ = ‖p‖₂` for an inner function `B` plus "truncation only drops terms"; here it is proved by pure
algebra (no integrals), from the telescoping identity
`|w - β̄ v|² - |v - β w|² = (1 - |β|²)(|w|² - |v|²)` with `v = z w`.

* `contrC_bIn`:  `(z - β)/(1 - β̄ z)` for `|β| ≤ 1`;
* `contrC_bOut`: `(1 - ᾱ z)/(z - α)` for `|α| ≥ 1` (a unimodular multiple of the Blaschke factor at `1/ᾱ`);
* `contrC_mul`, `contrC_C`, `contrC_prod`: products and unimodular constants;
* `contrR_re`, `re_toC_mul`: real parts, for feeding `smyth_core`.
-/

namespace BoydTeam.T8

open PowerSeries Finset ComplexConjugate

noncomputable section

/-- Multiplication by `f` is a contraction on every truncation `ℂ^N`. -/
def ContrC (f : ℂ⟦X⟧) : Prop :=
  ∀ (N : ℕ) (p : ℂ⟦X⟧), ∑ j ∈ range N, ‖coeff j (f * p)‖ ^ 2 ≤ ∑ j ∈ range N, ‖coeff j p‖ ^ 2

theorem contrC_mul {f g : ℂ⟦X⟧} (hf : ContrC f) (hg : ContrC g) : ContrC (f * g) := by
  intro N p
  rw [mul_assoc]
  exact (hf N (g * p)).trans (hg N p)

theorem contrC_one : ContrC 1 := by
  intro N p
  simp

theorem contrC_C {u : ℂ} (hu : ‖u‖ ≤ 1) : ContrC (C u) := by
  intro N p
  apply sum_le_sum
  intro j _
  rw [coeff_C_mul, norm_mul, mul_pow]
  have h1 : ‖u‖ ^ 2 ≤ 1 := by nlinarith [norm_nonneg u]
  have h2 : 0 ≤ ‖coeff j p‖ ^ 2 := sq_nonneg _
  nlinarith

theorem contrC_prod (s : Multiset ℂ⟦X⟧) (h : ∀ f ∈ s, ContrC f) : ContrC s.prod := by
  induction s using Multiset.induction_on with
  | empty => simpa using contrC_one
  | cons a s ih =>
    rw [Multiset.prod_cons]
    exact contrC_mul (h a (Multiset.mem_cons_self _ _))
      (ih fun f hf => h f (Multiset.mem_cons_of_mem hf))

/-- The telescoping identity. -/
theorem tele_identity (w v β : ℂ) :
    ‖w - conj β * v‖ ^ 2 - ‖v - β * w‖ ^ 2 = (1 - ‖β‖ ^ 2) * (‖w‖ ^ 2 - ‖v‖ ^ 2) := by
  simp only [Complex.sq_norm, Complex.normSq_apply, Complex.sub_re, Complex.sub_im, Complex.mul_re,
    Complex.mul_im, Complex.conj_re, Complex.conj_im]
  ring

theorem telescope (w : ℂ⟦X⟧) (κ : ℝ) (hκ : 0 ≤ κ) (P Y : ℕ → ℂ)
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

/-- Blaschke factor of a root inside (or on) the circle: `(z - β)/(1 - β̄ z)`. -/
def bIn (β : ℂ) : ℂ⟦X⟧ := (X - C β) * (1 - C (conj β) * X)⁻¹

/-- Reciprocal factor of a root outside the circle: `(1 - ᾱ z)/(z - α)`. -/
def bOut (α : ℂ) : ℂ⟦X⟧ := (1 - C (conj α) * X) * (X - C α)⁻¹

theorem contrC_bIn {β : ℂ} (hβ : ‖β‖ ≤ 1) : ContrC (bIn β) := by
  intro N p
  set D : ℂ⟦X⟧ := 1 - C (conj β) * X with hD_def
  have hD : constantCoeff D ≠ 0 := by simp [D]
  obtain ⟨w, hw⟩ : ∃ w, w = D⁻¹ * p := ⟨_, rfl⟩
  have hp : p = w - C (conj β) * (X * w) := by
    have : D * w = p := by rw [hw, ← mul_assoc, PowerSeries.mul_inv_cancel _ hD, one_mul]
    rw [← this, hD_def]; ring
  have hy : bIn β * p = X * w - C β * w := by
    rw [bIn, hw, ← hD_def]
    have : D * D⁻¹ = 1 := PowerSeries.mul_inv_cancel _ hD
    linear_combination (0 : ℂ⟦X⟧) * this
  refine telescope w (1 - ‖β‖ ^ 2) (by nlinarith [norm_nonneg β]) (fun j => coeff j p)
    (fun j => coeff j (bIn β * p)) ?_ N
  intro j
  have e1 : coeff j p = coeff j w - conj β * coeff j (X * w) := by
    conv_lhs => rw [hp]
    simp [coeff_C_mul]
  have e2 : coeff j (bIn β * p) = coeff j (X * w) - β * coeff j w := by
    rw [hy]; simp [coeff_C_mul]
  rw [e1, e2]
  exact tele_identity _ _ _

theorem contrC_bOut {α : ℂ} (hα : 1 ≤ ‖α‖) : ContrC (bOut α) := by
  intro N p
  have hα0 : α ≠ 0 := by intro h; rw [h, norm_zero] at hα; linarith
  set D : ℂ⟦X⟧ := X - C α with hD_def
  have hD : constantCoeff D ≠ 0 := by simp [D, hα0]
  obtain ⟨w, hw⟩ : ∃ w, w = D⁻¹ * p := ⟨_, rfl⟩
  have hp : p = X * w - C α * w := by
    have : D * w = p := by rw [hw, ← mul_assoc, PowerSeries.mul_inv_cancel _ hD, one_mul]
    rw [← this, hD_def]; ring
  have hy : bOut α * p = w - C (conj α) * (X * w) := by
    rw [bOut, hw, ← hD_def]
    ring
  refine telescope w (‖α‖ ^ 2 - 1) (by nlinarith [norm_nonneg α]) (fun j => coeff j p)
    (fun j => coeff j (bOut α * p)) ?_ N
  intro j
  have e1 : coeff j p = coeff j (X * w) - α * coeff j w := by
    conv_lhs => rw [hp]
    simp [coeff_C_mul]
  have e2 : coeff j (bOut α * p) = coeff j w - conj α * coeff j (X * w) := by
    rw [hy]; simp [coeff_C_mul]
  rw [e1, e2]
  have := tele_identity (coeff j w) (coeff j (X * w)) α
  linarith

/-! ## Real parts -/

/-- Real part of a complex power series, coefficientwise. -/
def rePart (f : ℂ⟦X⟧) : ℝ⟦X⟧ := PowerSeries.mk fun n => (coeff n f).re

theorem coeff_rePart (f : ℂ⟦X⟧) (n : ℕ) : coeff n (rePart f) = (coeff n f).re := by
  simp [rePart, coeff_mk]

theorem coeff_rePart_mul_real (f : ℂ⟦X⟧) (p : ℝ⟦X⟧) (n : ℕ) :
    coeff n (rePart f * p) = (coeff n (f * PowerSeries.map Complex.ofRealHom p)).re := by
  rw [coeff_mul, coeff_mul, Complex.re_sum]
  apply sum_congr rfl
  intro x _
  simp [coeff_rePart, coeff_map, Complex.mul_re]

theorem contrR_re {f : ℂ⟦X⟧} (hf : ContrC f) : ContrR (rePart f) := by
  intro N p
  have h := hf N (PowerSeries.map Complex.ofRealHom p)
  calc ∑ j ∈ range N, (coeff j (rePart f * p)) ^ 2
      ≤ ∑ j ∈ range N, ‖coeff j (f * PowerSeries.map Complex.ofRealHom p)‖ ^ 2 := by
        apply sum_le_sum
        intro j _
        rw [coeff_rePart_mul_real, Complex.sq_norm]
        have := Complex.re_sq_le_normSq (coeff j (f * PowerSeries.map Complex.ofRealHom p))
        nlinarith
    _ ≤ ∑ j ∈ range N, ‖coeff j (PowerSeries.map Complex.ofRealHom p)‖ ^ 2 := h
    _ = ∑ j ∈ range N, (coeff j p) ^ 2 := by
        apply sum_congr rfl
        intro j _
        simp [coeff_map, Complex.norm_real, sq_abs]

/-- Integer series act on real parts. -/
theorem rePart_intMul (A : ℤ⟦X⟧) (f : ℂ⟦X⟧) :
    rePart (PowerSeries.map (Int.castRingHom ℂ) A * f) = toR A * rePart f := by
  ext n
  rw [coeff_rePart, coeff_mul, coeff_mul, Complex.re_sum]
  apply sum_congr rfl
  intro x _
  simp [coeff_rePart, coeff_map, Complex.mul_re]

end

end BoydTeam.T8

#print axioms BoydTeam.T8.contrC_bIn
#print axioms BoydTeam.T8.contrC_bOut
#print axioms BoydTeam.T8.contrR_re
