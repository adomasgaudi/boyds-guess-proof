import Mathlib.Analysis.Complex.HasPrimitives
import Mathlib.Analysis.Calculus.Deriv.Star

/-! Gluing across the real axis by splitting rectangles in Morera's theorem. -/
namespace BoydClean.Reciprocal
open Complex MeasureTheory Metric Set
open scoped Topology Interval ComplexConjugate
noncomputable section

theorem differentiable_across_real {U : Set ℂ} (ho : IsOpen U) {F : ℂ → ℂ}
    (hc : ContinuousOn F U) (hd : ∀ z ∈ U, z.im ≠ 0 → DifferentiableAt ℂ F z) :
    DifferentiableOn ℂ F U := by
  refine (isConservativeOn_and_continuousOn_iff_isDifferentiableOn ho).mp ⟨?_, hc⟩
  intro z w hzw
  rw [← add_eq_zero_iff_eq_neg, wedgeIntegral_add_wedgeIntegral_eq]
  have aux (a b : ℝ) (hab : [[a,b]] ⊆ [[z.im,w.im]]) (hn : 0 ∉ Ioo (min a b) (max a b)) :
      (∫ x : ℝ in z.re..w.re, F (x + a * I)) - (∫ x : ℝ in z.re..w.re, F (x + b * I)) +
        I • (∫ y : ℝ in a..b, F (w.re + y * I)) -
        I • (∫ y : ℝ in a..b, F (z.re + y * I)) = 0 := by
    refine integral_boundary_rect_eq_zero_of_continuousOn_of_differentiableOn
      F ⟨z.re,a⟩ ⟨w.re,b⟩ (hc.mono ?_) ?_
    · exact fun p hp => hzw ⟨hp.1, hab hp.2⟩
    · intro p hp
      refine (hd p (hzw ⟨⟨hp.1.1.le, hp.1.2.le⟩, hab ⟨hp.2.1.le, hp.2.2.le⟩⟩) ?_).differentiableWithinAt
      exact fun he => hn (he ▸ hp.2)
  by_cases h : 0 ∈ Ioo (min z.im w.im) (max z.im w.im)
  · have h0 : (0 : ℝ) ∈ [[z.im,w.im]] := ⟨h.1.le, h.2.le⟩
    have ha := aux z.im 0 (uIcc_subset_uIcc_left h0) (by simp; exact le_of_lt)
    have hb := aux 0 w.im (uIcc_subset_uIcc_right h0) (by simp; exact le_of_lt)
    have hi (x : ℝ) (hx : x ∈ [[z.re,w.re]]) (a b : ℝ) (hab : [[a,b]] ⊆ [[z.im,w.im]]) :
        IntervalIntegrable (fun y : ℝ => F (x + y * I)) volume a b := by
      apply ContinuousOn.intervalIntegrable
      refine hc.comp (f := fun y : ℝ => (x : ℂ) + y * I) (by fun_prop) ?_
      intro y hy
      apply hzw
      simpa [Rectangle, mem_reProdIm] using And.intro hx (hab hy)
    have he (x : ℝ) (hx : x ∈ [[z.re,w.re]]) :=
      intervalIntegral.integral_add_adjacent_intervals
        (hi x hx _ _ (uIcc_subset_uIcc_left h0)) (hi x hx _ _ (uIcc_subset_uIcc_right h0))
    rw [← he w.re right_mem_uIcc, ← he z.re left_mem_uIcc, smul_add, smul_add]
    linear_combination (norm := ring) ha + hb
  · exact aux _ _ (Subset.refl _) h

end
end BoydClean.Reciprocal

namespace BoydClean.Reciprocal
open Complex Metric Set Filter
open scoped Topology ComplexConjugate
noncomputable section

/-- Schwarz reflection on a half disk. -/
theorem reflect_half_disk {r : ℝ} (hr : 0 < r) {g : ℂ → ℂ}
    (hc : ContinuousOn g (ball 0 r ∩ {z | 0 ≤ z.im}))
    (hd : ∀ z ∈ ball (0 : ℂ) r, 0 < z.im → DifferentiableAt ℂ g z)
    (hb : ∀ z ∈ ball (0 : ℂ) r, z.im = 0 → g z = conj (g z)) :
    ∃ G : ℂ → ℂ, AnalyticAt ℂ G 0 ∧ (∀ z, 0 ≤ z.im → G z = g z) ∧
      ∀ z ∈ ball (0 : ℂ) r, G z = conj (G (conj z)) := by
  let G := fun z : ℂ => if 0 ≤ z.im then g z else conj (g (conj z))
  have hm (z : ℂ) (hz : z ∈ ball (0 : ℂ) r) : conj z ∈ ball (0 : ℂ) r := by
    simpa [mem_ball] using hz
  have he (z : ℂ) (hz : z ∈ ball (0 : ℂ) r) (hz0 : z.im = 0) : g z = conj (g (conj z)) := by
    rw [show conj z = z by apply Complex.ext <;> simp [hz0]]
    exact hb z hz hz0
  have hGc : ContinuousOn G (ball 0 r) := by
    have hu : IsClosed {z : ℂ | 0 ≤ z.im} := isClosed_le continuous_const continuous_im
    have hl : closure {z : ℂ | ¬0 ≤ z.im} ⊆ {z | z.im ≤ 0} :=
      closure_minimal (fun _ hz => le_of_not_ge hz) (isClosed_le continuous_im continuous_const)
    apply ContinuousOn.if
    · intro z hz
      have hp : 0 ≤ z.im := (hu.closure_eq ▸ hz.2.1 : z ∈ {z : ℂ | 0 ≤ z.im})
      exact he z hz.1 (le_antisymm (hl (by rw [← frontier_compl] at hz; exact hz.2.1)) hp)
    · rw [hu.closure_eq]
      exact hc
    · refine continuous_conj.continuousOn.comp (hc.comp continuous_conj.continuousOn ?_)
        (mapsTo_univ _ _)
      intro z hz
      exact ⟨hm _ hz.1, by change 0 ≤ (conj z).im; rw [conj_im]; exact neg_nonneg.mpr (hl hz.2)⟩
  have hGd : DifferentiableOn ℂ G (ball 0 r) := by
    refine differentiable_across_real isOpen_ball hGc ?_
    intro z hz hne
    rcases lt_or_gt_of_ne hne with hn | hp
    · have h := (hd _ (hm _ hz) (by simpa using hn)).conj_conj
      rw [conj_conj] at h
      apply h.congr_of_eventuallyEq
      filter_upwards [continuous_im.continuousAt.eventually (gt_mem_nhds hn)] with w hw
      exact if_neg (not_le.mpr hw)
    · apply (hd z hz hp).congr_of_eventuallyEq
      filter_upwards [continuous_im.continuousAt.eventually (lt_mem_nhds hp)] with w hw
      exact if_pos (le_of_lt hw)
  refine ⟨G, hGd.analyticAt (ball_mem_nhds _ hr), fun _ hz => if_pos hz, ?_⟩
  intro z hz
  rcases lt_trichotomy z.im 0 with hn | heq | hp
  · simp [G, hn, hn.le, hn.not_ge]
  · simpa [G, heq] using he z hz heq
  · simp [G, hp, hp.le, hp.not_ge]

end
end BoydClean.Reciprocal
