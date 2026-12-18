import GodelMonodromy.BoydClean.Reciprocal.ConformalTrace
import Mathlib.Analysis.Complex.AbsMax
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse

/-! Sharpness of the Chebyshev bound on a normalized arc. -/
namespace BoydClean.Reciprocal
open Polynomial Metric
noncomputable section

/-- A boundary parametrization g(z)/z gives a lower bound ‖g(0)‖ by the
maximum principle, without assuming the parametrization is injective. -/
theorem capacity_lower_of_boundary {K : Set ℂ} {r : ℝ} (hr : 0 ≤ r)
    (h : CapacityLE K r) {g : ℂ → ℂ} (hg : Differentiable ℂ g)
    (hb : ∀ z : ℂ, ‖z‖ = 1 → g z / z ∈ K) : ‖g 0‖ ≤ r := by
  by_contra! hlt
  obtain ⟨t, ht, ht'⟩ := exists_between hlt
  obtain ⟨p, hp, hn, hK⟩ := h t ht
  let f : ℂ → ℂ := fun z => ∑ i ∈ Finset.range (p.natDegree + 1),
    p.coeff i * g z ^ i * z ^ (p.natDegree - i)
  have hf : Differentiable ℂ f := by unfold f; fun_prop
  have hf0 : f 0 = g 0 ^ p.natDegree := by
    unfold f
    rw [Finset.sum_range_succ, Finset.sum_eq_zero, hp.coeff_natDegree]
    · simp
    · intro i hi
      rw [zero_pow (Nat.sub_pos_of_lt (Finset.mem_range.mp hi)).ne', mul_zero]
  have hbound : ‖f 0‖ ≤ t ^ p.natDegree := by
    refine Complex.norm_le_of_forall_mem_frontier_norm_le
      (U := ball (0 : ℂ) 1) isBounded_ball hf.diffContOnCl ?_
      (subset_closure (mem_ball_self zero_lt_one))
    intro z hz
    rw [frontier_ball _ one_ne_zero, mem_sphere, dist_zero_right] at hz
    have hz0 := norm_ne_zero_iff.mp (hz.trans_ne one_ne_zero)
    have he : f z = p.eval (g z / z) * z ^ p.natDegree := by
      rw [eval_eq_sum_range, Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro i hi
      rw [pow_sub₀ z hz0 (Nat.le_of_lt_succ (Finset.mem_range.mp hi)), div_pow]
      ring
    rw [he, norm_mul, norm_pow, hz, one_pow, mul_one]
    exact (hK _ (hb z hz)).le
  rw [hf0, norm_pow] at hbound
  exact (pow_lt_pow_left₀ ht' (hr.trans ht.le) hn.ne').not_ge hbound

theorem capacity_lower_segment {K : Set ℂ} {r a c : ℝ} (hr : 0 ≤ r) (ha : 0 ≤ a)
    (h : CapacityLE K r) (hs : ∀ x : ℝ, |x - c| ≤ 2 * a → (x : ℂ) ∈ K) : a ≤ r := by
  let g : ℂ → ℂ := fun z => a * (z ^ 2 + 1) + c * z
  have hg : Differentiable ℂ g := by unfold g; fun_prop
  have he : ‖g 0‖ = a := by simp [g, abs_of_nonneg ha]
  rw [← he]
  apply capacity_lower_of_boundary hr h hg
  intro z hz
  have hz0 := norm_ne_zero_iff.mp (hz.trans_ne one_ne_zero)
  have hid : g z / z = ((a * (2 * z.re) + c : ℝ) : ℂ) := by
    rw [Complex.ofReal_add, Complex.ofReal_mul, ← joukowski_unit hz]
    unfold g
    field_simp

  rw [hid]
  apply hs
  rw [add_sub_cancel_right, abs_mul, abs_mul, abs_of_nonneg ha, abs_of_pos (by norm_num : (0 : ℝ) < 2)]
  nlinarith [(Complex.abs_re_le_norm z).trans_eq hz]

/-- Sharp normalized arc capacity, including the point and full circle. -/
theorem capacityLE_arc_iff {a r : ℝ} (ha : 0 ≤ a) (ha1 : a ≤ 1) (hr : 0 ≤ r) :
    CapacityLE {z : ℂ | ‖z‖ = 1 ∧ 1 - 2 * a ^ 2 ≤ z.re} r ↔ a ≤ r := by
  refine ⟨fun h => ?_, fun h => (capacityLE_arc ha).mono (Set.Subset.refl _) h⟩
  have hi := capacityLE_joukowski_unit (E := {z : ℂ | ‖z‖ = 1 ∧ 1 - 2 * a ^ 2 ≤ z.re}) (fun z hz => hz.1) (by
    rintro z ⟨hz, hl⟩
    rw [Complex.inv_eq_conj hz]
    exact ⟨by simpa using hz, by simpa using hl⟩) hr h
  suffices a ^ 2 ≤ r ^ 2 by nlinarith
  apply capacity_lower_segment (c := 2 - 2 * a ^ 2) (sq_nonneg r) (sq_nonneg a) hi
  intro x hx
  obtain ⟨hl, hu⟩ := abs_le.mp hx
  let z := Complex.exp (Real.arccos (x / 2) * Complex.I)
  have hz : ‖z‖ = 1 := Complex.norm_exp_ofReal_mul_I _
  have he : z.re = x / 2 := by
    unfold z
    rw [Complex.exp_ofReal_mul_I_re, Real.cos_arccos (by nlinarith) (by linarith)]
  refine ⟨z, ⟨hz, by rw [he]; linarith⟩, ?_⟩
  change z + z⁻¹ = (x : ℂ)
  rw [joukowski_unit hz, he, show 2 * (x / 2) = x by ring]

end
end BoydClean.Reciprocal
