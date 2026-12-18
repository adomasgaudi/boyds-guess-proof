import GodelMonodromy.BoydClean.Reciprocal.NeedleSystems

namespace BoydClean.Reciprocal
open Polynomial Real
noncomputable section

/-- Cosine parametrization of the real Joukowski segment for one radial
slit, in coordinates rotated so the tip lies on the positive real axis.
The slit starts at 2; the unslit circle projects onto [-2, 2]. -/
def slitCoordinate (z : ℂ) (t : ℝ) : ℝ :=
  -2 + 2 * singleCapacity z * (1 + cos (π * t))

theorem slitCoordinate_zero {z : ℂ} (hz : z ≠ 0) :
    slitCoordinate z 0 = ‖z‖ + ‖z‖⁻¹ := by
  rw [slitCoordinate, singleCapacity_eq hz, mul_zero, cos_zero]
  have hp := norm_pos_iff.mpr hz
  field_simp
  ring

theorem slitCoordinate_one (z : ℂ) : slitCoordinate z 1 = -2 := by
  simp [slitCoordinate]

theorem slitCoordinate_at_measure (z : ℂ) : slitCoordinate z (singleMeasure z) = 2 := by
  unfold slitCoordinate
  have he := cos_two_mul (π * singleMeasure z / 2)
  rw [mul_div_cancel₀ _ (by norm_num : (2 : ℝ) ≠ 0), cos_singleMeasure] at he
  rw [he, singleCapacity]
  have hp := cosh_pos (log ‖z‖ / 2)
  field_simp
  ring

theorem singleMeasure_nonneg {z : ℂ} (hz : 1 ≤ ‖z‖) : 0 ≤ singleMeasure z := by
  have h := arctan_nonneg.mpr (sinh_nonneg_iff.mpr
    (div_nonneg (log_nonneg hz) (by norm_num : (0 : ℝ) ≤ 2)))
  unfold singleMeasure
  positivity

theorem singleMeasure_lt_one (z : ℂ) : singleMeasure z < 1 := by
  rw [singleMeasure, div_lt_one pi_pos]
  linarith [arctan_lt_pi_div_two (sinh (log ‖z‖ / 2))]

theorem slitCoordinate_iff {z : ℂ} (hz : 1 ≤ ‖z‖) {t : ℝ} (ht : t ∈ Set.Icc (0 : ℝ) 1) :
    2 ≤ slitCoordinate z t ↔ t ≤ singleMeasure z := by
  have hm := singleMeasure_nonneg hz
  have hl := singleMeasure_lt_one z
  have hp : 0 < 2 * singleCapacity z := mul_pos two_pos (pow_pos (cosh_pos _) _)
  rw [← slitCoordinate_at_measure z]
  unfold slitCoordinate
  rw [add_le_add_iff_left, mul_le_mul_iff_right₀ hp, add_le_add_iff_left,
    strictAntiOn_cos.le_iff_ge
      ⟨mul_nonneg pi_pos.le hm, mul_le_of_le_one_right pi_pos.le hl.le⟩
      ⟨mul_nonneg pi_pos.le ht.1, mul_le_of_le_one_right pi_pos.le ht.2⟩,
    mul_le_mul_iff_right₀ pi_pos]

theorem GapEvent.Ordered.widths {x y : ℝ} {es : List GapEvent} (h : GapEvent.Ordered x es y) :
    x ≤ y ∧ ∀ e ∈ es, e.right - e.left ≤ y - x := by
  induction es generalizing x with
  | nil => change x = y at h; simp [h]
  | cons e es ih =>
    obtain ⟨hl, hr⟩ := h
    obtain ⟨hle, hwidth⟩ := ih hr
    have := e.ordered
    refine ⟨by linarith, ?_⟩
    intro w hw
    rcases List.mem_cons.mp hw with rfl | hw
    · linarith
    · linarith [hwidth w hw]

namespace BoundaryPartition

variable {P : ℤ[X]} (b : BoundaryPartition P)

theorem mass_le_of_event_le
    (h : ∀ e ∈ b.events, 1 < ‖e.tip‖ → e.right - e.left ≤ singleMeasure e.tip) :
    GapEvent.slitMass b.events ≤ ((needleTips P).map singleMeasure).sum := by
  have hi : ∀ e ∈ b.events, e.right - e.left ≤ singleMeasure e.tip := by
    intro e he
    have hm : e.tip ∈ circleTips P + needleTips P := by
      rw [← b.tips_eq]
      exact Multiset.mem_coe.mpr (List.mem_map.mpr ⟨e, he, rfl⟩)
    rcases Multiset.mem_add.mp hm with hc | hn
    · rw [e.point (norm_circleTip hc), sub_self]
      exact singleMeasure_nonneg (norm_circleTip hc).ge
    exact h e he (norm_needleTip hn)
  have he : ((circleTips P).map singleMeasure).sum = 0 := by
    apply Multiset.sum_eq_zero
    intro x hx
    obtain ⟨z, hz, rfl⟩ := Multiset.mem_map.mp hx
    simp [singleMeasure, norm_circleTip hz]
  have hsum : ∀ es : List GapEvent, (∀ e ∈ es, e.right - e.left ≤ singleMeasure e.tip) →
      GapEvent.slitMass es ≤ ((es.map GapEvent.tip).map singleMeasure).sum := by
    intro es
    induction es with
    | nil => simp [GapEvent.slitMass]
    | cons e es ih =>
      intro hall
      simp only [GapEvent.slitMass, List.map_cons, List.sum_cons]
      exact add_le_add (hall e (by simp)) (ih (fun w hw => hall w (by simp [hw])))
  have h' := hsum b.events hi
  rw [← Multiset.sum_coe, ← Multiset.map_coe, b.tips_eq, Multiset.map_add, Multiset.sum_add,
    he, zero_add] at h'
  exact h'

/-- It suffices to compare each actual slit width separately to the
one-slit coordinate threshold. -/
theorem mass_le_of_coordinate
    (h : ∀ e ∈ b.events, 1 < ‖e.tip‖ → 2 ≤ slitCoordinate e.tip (e.right - e.left)) :
    GapEvent.slitMass b.events ≤ ((needleTips P).map singleMeasure).sum := by
  apply b.mass_le_of_event_le
  intro e he hz
  have hw := b.ordered.widths.2 e he
  exact (slitCoordinate_iff hz.le ⟨sub_nonneg.mpr e.ordered, by linarith⟩).mp (h e he hz)

end BoundaryPartition
end
end BoydClean.Reciprocal
#print axioms BoydClean.Reciprocal.slitCoordinate_zero
#print axioms BoydClean.Reciprocal.BoundaryPartition.mass_le_of_coordinate