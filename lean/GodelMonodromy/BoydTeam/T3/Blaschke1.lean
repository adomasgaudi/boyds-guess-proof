import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Algebra.Polynomial.Reverse
import Mathlib.LinearAlgebra.Complex.Module

/-!
# T3: finite Blaschke products, the basic inequality (AI-only, unrefereed, 12 Dec 2026)

For a real polynomial `u` of degree `n` whose complex roots all lie in the open unit disc, and its reflection
`ũ = X^n u(1/X)` (`Polynomial.reflect n u`):
* `norm_reflect_le`: `|ũ(z)| ≤ |u(z)|` for `|z| ≥ 1` (so `u/ũ` is a Schur function: the Blaschke product
  `∏ (z - a)/(1 - ā z)` up to a unimodular constant);
* `norm_coeff_zero_lt`: `|u(0)| < |lead u|` when `n ≥ 1` (Vieta), i.e. `|u(0)/ũ(0)| < 1`.
-/

namespace BoydTeam.T3.Blaschke

open Polynomial Complex

/-- All complex roots of the real polynomial `u` lie in the open unit disc. -/
def RootsIn (u : ℝ[X]) : Prop := ∀ z : ℂ, aeval z u = 0 → ‖z‖ < 1

theorem one_le_re_im {z : ℂ} (hz : 1 ≤ ‖z‖) : 1 ≤ z.re ^ 2 + z.im ^ 2 := by
  have h1 : (1 : ℝ) ≤ ‖z‖ ^ 2 := by nlinarith [norm_nonneg z]
  rw [Complex.sq_norm, Complex.normSq_apply] at h1
  nlinarith

theorem re_im_le_one {a : ℂ} (ha : ‖a‖ ≤ 1) : a.re ^ 2 + a.im ^ 2 ≤ 1 := by
  have h1 : ‖a‖ ^ 2 ≤ 1 := by nlinarith [norm_nonneg a]
  rw [Complex.sq_norm, Complex.normSq_apply] at h1
  nlinarith

/-- `|z - a|² - |1 - z̄ a|² = (|z|² - 1)(1 - |a|²)`, hence `|1 - z̄ a| ≤ |z - a|` for `|z| ≥ 1 ≥ |a|`. -/
theorem factor_ineq (z a : ℂ) (hz : 1 ≤ ‖z‖) (ha : ‖a‖ ≤ 1) :
    ‖1 - (starRingEnd ℂ) z * a‖ ≤ ‖z - a‖ := by
  have h1 := one_le_re_im hz
  have h2 := re_im_le_one ha
  have key : ‖1 - (starRingEnd ℂ) z * a‖ ^ 2 ≤ ‖z - a‖ ^ 2 := by
    rw [Complex.sq_norm, Complex.sq_norm, Complex.normSq_apply, Complex.normSq_apply]
    simp only [Complex.sub_re, Complex.sub_im, Complex.mul_re, Complex.mul_im, Complex.conj_re,
      Complex.conj_im, Complex.one_re, Complex.one_im]
    nlinarith [mul_nonneg (sub_nonneg.mpr h1) (sub_nonneg.mpr h2)]
  exact (pow_le_pow_iff_left₀ (norm_nonneg _) (norm_nonneg _) two_ne_zero).mp key

/-- Evaluation of a real polynomial through its complex roots. -/
theorem aeval_eq_prod (u : ℝ[X]) (z : ℂ) :
    aeval z u = (u.leadingCoeff : ℂ) *
      ((u.map (algebraMap ℝ ℂ)).roots.map (fun a => z - a)).prod := by
  set U := u.map (algebraMap ℝ ℂ) with hU
  have hfac := C_leadingCoeff_mul_prod_multiset_X_sub_C (p := U) IsAlgClosed.card_roots_eq_natDegree
  have hz : aeval z u = U.eval z := by rw [hU, eval_map, aeval_def]
  rw [hz]
  conv_lhs => rw [← hfac]
  rw [eval_mul, eval_C, eval_multiset_prod, Multiset.map_map]
  rw [hU, leadingCoeff_map_of_injective (algebraMap ℝ ℂ).injective]
  congr 2
  apply Multiset.map_congr rfl
  intro a _
  simp

/-- A real polynomial takes conjugate values at conjugate points. -/
theorem aeval_conj (u : ℝ[X]) (y : ℂ) : aeval ((starRingEnd ℂ) y) u = (starRingEnd ℂ) (aeval y u) := by
  have := aeval_algHom_apply (Complex.conjAe.toAlgHom) y u
  simpa using this

/-- `ũ(z) = z^n u(1/z)` for `z ≠ 0`. -/
theorem aeval_reflect (u : ℝ[X]) (n : ℕ) (hn : u.natDegree ≤ n) (z : ℂ) (hz : z ≠ 0) :
    aeval z (reflect n u) = z ^ n * aeval z⁻¹ u := by
  let _ : Invertible z⁻¹ := invertibleOfNonzero (inv_ne_zero hz)
  have h := eval₂_reflect_mul_pow (algebraMap ℝ ℂ) z⁻¹ n u hn
  rw [invOf_eq_inv, inv_inv] at h
  rw [aeval_def, aeval_def, ← h, inv_pow, mul_comm, mul_assoc, inv_mul_cancel₀ (pow_ne_zero _ hz), mul_one]

theorem RootsIn.ne_zero {u : ℝ[X]} (hu : RootsIn u) : u ≠ 0 := by
  intro h
  have := hu 2 (by simp [h])
  norm_num at this

theorem RootsIn.norm_lt {u : ℝ[X]} (hu : RootsIn u) {a : ℂ} (ha : a ∈ (u.map (algebraMap ℝ ℂ)).roots) :
    ‖a‖ < 1 := by
  rw [mem_roots'] at ha
  apply hu
  have := ha.2
  rw [IsRoot.def, eval_map, ← aeval_def] at this
  exact this

theorem card_roots_map (u : ℝ[X]) : Multiset.card (u.map (algebraMap ℝ ℂ)).roots = u.natDegree := by
  rw [IsAlgClosed.card_roots_eq_natDegree, natDegree_map_eq_of_injective (algebraMap ℝ ℂ).injective]

/-- **Blaschke inequality.**  If all roots of the real polynomial `u` lie in the open unit disc and
`|z| ≥ 1`, then `|ũ(z)| ≤ |u(z)|`, `ũ = reflect (deg u) u`. -/
theorem norm_reflect_le {u : ℝ[X]} (hu : RootsIn u) (z : ℂ) (hz : 1 ≤ ‖z‖) :
    ‖aeval z (reflect u.natDegree u)‖ ≤ ‖aeval z u‖ := by
  have hz0 : z ≠ 0 := by
    rintro rfl
    simp at hz
    linarith
  set R := (u.map (algebraMap ℝ ℂ)).roots with hR
  set w := (starRingEnd ℂ) z⁻¹ with hw
  rw [aeval_reflect u _ le_rfl z hz0, norm_mul, norm_pow, ← Complex.norm_conj (aeval z⁻¹ u),
    ← aeval_conj, aeval_eq_prod, aeval_eq_prod, norm_mul, norm_mul, ← hR, ← hw]
  rw [Multiset.norm_prod, Multiset.norm_prod, Multiset.map_map, Multiset.map_map]
  have hcard : ‖z‖ ^ u.natDegree = (R.map (fun _ => ‖z‖)).prod := by
    rw [Multiset.map_const', Multiset.prod_replicate, hR, card_roots_map]
  rw [hcard, mul_left_comm, ← Multiset.prod_map_mul]
  apply mul_le_mul_of_nonneg_left _ (norm_nonneg _)
  apply Multiset.prod_map_le_prod_map₀
  · intro a _
    exact mul_nonneg (norm_nonneg _) (norm_nonneg _)
  · intro a ha
    have hza : ‖z‖ * ‖w - a‖ = ‖1 - (starRingEnd ℂ) z * a‖ := by
      rw [← Complex.norm_conj z, ← norm_mul, mul_sub, hw, ← map_mul, mul_inv_cancel₀ hz0, map_one]
    simp only [Function.comp_apply]
    rw [hza]
    exact factor_ineq z a hz (hu.norm_lt ha).le

theorem prod_lt_one_of_mem {s : Multiset ℝ} (hs : s ≠ 0) (h0 : ∀ x ∈ s, 0 ≤ x) (h1 : ∀ x ∈ s, x < 1) :
    s.prod < 1 := by
  induction s using Multiset.induction_on with
  | empty => exact absurd rfl hs
  | cons a s ih =>
    rw [Multiset.prod_cons]
    have ha0 := h0 a (Multiset.mem_cons_self a s)
    have ha1 := h1 a (Multiset.mem_cons_self a s)
    have hs0 : 0 ≤ s.prod := Multiset.prod_nonneg (fun x hx => h0 x (Multiset.mem_cons_of_mem hx))
    have hs1 : s.prod ≤ 1 := by
      by_cases he : s = 0
      · simp [he]
      · exact (ih he (fun x hx => h0 x (Multiset.mem_cons_of_mem hx))
          (fun x hx => h1 x (Multiset.mem_cons_of_mem hx))).le
    calc a * s.prod ≤ a * 1 := mul_le_mul_of_nonneg_left hs1 ha0
      _ < 1 := by linarith

/-- **Vieta bound.**  `|u(0)| < |lead u|` when `deg u ≥ 1` and all roots lie in the open unit disc. -/
theorem abs_coeff_zero_lt {u : ℝ[X]} (hu : RootsIn u) (hn : 1 ≤ u.natDegree) :
    |u.coeff 0| < |u.leadingCoeff| := by
  have h := aeval_eq_prod u 0
  rw [← coeff_zero_eq_aeval_zero'] at h
  have hn' : ‖(algebraMap ℝ ℂ) (u.coeff 0)‖ = |u.coeff 0| := by simp
  rw [← hn', h, norm_mul, Multiset.norm_prod, Multiset.map_map]
  have hl : ‖((u.leadingCoeff : ℝ) : ℂ)‖ = |u.leadingCoeff| := by simp
  rw [hl]
  have hlp : 0 < |u.leadingCoeff| := abs_pos.mpr (leadingCoeff_ne_zero.mpr hu.ne_zero)
  have hp : (Multiset.map (norm ∘ fun a => 0 - a) (u.map (algebraMap ℝ ℂ)).roots).prod < 1 := by
    apply prod_lt_one_of_mem
    · intro he
      have := congrArg Multiset.card he
      rw [Multiset.card_map, card_roots_map] at this
      simp at this
      omega
    · intro x hx
      obtain ⟨a, _, rfl⟩ := Multiset.mem_map.mp hx
      exact norm_nonneg _
    · intro x hx
      obtain ⟨a, ha, rfl⟩ := Multiset.mem_map.mp hx
      simp only [Function.comp_apply, zero_sub, norm_neg]
      exact hu.norm_lt ha
  calc |u.leadingCoeff| * _ < |u.leadingCoeff| * 1 := mul_lt_mul_of_pos_left hp hlp
    _ = |u.leadingCoeff| := mul_one _

end BoydTeam.T3.Blaschke
