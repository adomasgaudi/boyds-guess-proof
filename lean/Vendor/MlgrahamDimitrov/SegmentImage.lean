-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/SegmentImage.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib

/-!
# A segment is covered by an arc whose modulus starts at zero

On each boundary arc the exterior map has **constant direction** and a modulus that starts at `0`
(the antipode) and reaches the arm length at the tip. So the intermediate value theorem fills in the
whole segment: every point of `[0, ℓ·e^{iψ}]` is a boundary value.

This is the step that turns "the arc maps into a ray" into "the arc maps onto the segment", and it
is what lets a containment of stars be checked one arm at a time.
-/

open Set Complex

namespace LeanEval.SegmentImage

/-- **The segment is in the image.** -/
theorem segment_subset_of_ivt {x y : ℝ} (hxy : x ≤ y) {f : ℝ → ℝ}
    (hcont : ContinuousOn f (Icc x y)) (hx : f x = 0) {t : ℝ} (ht : t ∈ Icc x y)
    (hft : 0 ≤ f t) {B : ℝ → ℂ} {ψ : ℝ}
    (hB : ∀ θ ∈ Icc x y, B θ = ((f θ : ℝ) : ℂ) * Complex.exp ((ψ : ℂ) * Complex.I))
    {S : Set ℂ} (himg : ∀ θ ∈ Icc x y, B θ ∈ S) :
    segment ℝ 0 (((f t : ℝ) : ℂ) * Complex.exp ((ψ : ℂ) * Complex.I)) ⊆ S := by
  intro z hz
  rw [segment_eq_image] at hz
  obtain ⟨s, hs, hval⟩ := hz
  -- the value `s · f t` is attained on `[x, t]`
  have hsub : Icc x t ⊆ Icc x y := Icc_subset_Icc (le_refl x) ht.2
  have hcont' : ContinuousOn f (Icc x t) := hcont.mono hsub
  have hmem : s * f t ∈ Icc (f x) (f t) := by
    rw [hx]
    constructor
    · exact mul_nonneg hs.1 hft
    · nlinarith [hs.1, hs.2, hft]
  obtain ⟨θ, hθmem, hθval⟩ := intermediate_value_Icc ht.1 hcont' hmem
  have hθ : θ ∈ Icc x y := hsub hθmem
  have hzval : z = ((f θ : ℝ) : ℂ) * Complex.exp ((ψ : ℂ) * Complex.I) := by
    rw [hθval, ← hval]
    simp only [smul_zero, zero_add, Complex.real_smul]
    push_cast
    ring
  rw [hzval, ← hB θ hθ]
  exact himg θ hθ

/-- A shorter arm's segment sits inside a longer one's. -/
theorem segment_mono {u : ℂ} {c l : ℝ} (h0 : 0 ≤ c) (hcl : c ≤ l) :
    segment ℝ 0 ((c : ℂ) * u) ⊆ segment ℝ 0 ((l : ℂ) * u) := by
  rcases eq_or_lt_of_le (le_trans h0 hcl) with hl | hl
  · have hc0 : c = 0 := le_antisymm (by linarith [hcl, hl]) h0
    rw [hc0]
    intro z hz
    simp only [Complex.ofReal_zero, zero_mul, segment_same, mem_singleton_iff] at hz
    rw [hz]
    exact left_mem_segment ℝ 0 _
  · intro z hz
    rw [segment_eq_image] at hz ⊢
    obtain ⟨s, hs, hval⟩ := hz
    refine ⟨s * (c / l), ⟨mul_nonneg hs.1 (by positivity), ?_⟩, ?_⟩
    · have h1 : c / l ≤ 1 := by
        rw [div_le_one hl]
        exact hcl
      nlinarith [hs.1, hs.2, h1, div_nonneg h0 (le_of_lt hl)]
    · rw [← hval]
      simp only [smul_zero, zero_add, Complex.real_smul]
      have hlne : ((l : ℝ) : ℂ) ≠ 0 := by exact_mod_cast ne_of_gt hl
      push_cast
      field_simp

end LeanEval.SegmentImage
