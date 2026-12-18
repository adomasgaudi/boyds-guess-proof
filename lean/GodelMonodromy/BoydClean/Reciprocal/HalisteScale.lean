import GodelMonodromy.BoydClean.Reciprocal.HalisteMaximum
import Mathlib.Analysis.Complex.RemovableSingularity
import GodelMonodromy.BoydClean.Reciprocal.ConformalSingle

namespace BoydClean.Reciprocal
open Polynomial Filter Metric Set
open scoped Topology
noncomputable section

/-- On the boundary of the slit disk, a product of the one-slit barriers
has upper limit at most the radius. On the outer circle all factors are
bounded by one. On an interior slit the one corresponding factor suffices. -/
theorem slit_product {P : ℤ[X]} (h : ∀ w ∈ needleTips P, Nonempty (SingleBarrier w)) :
    ∃ F : ℂ → ℂ, DifferentiableOn ℂ F (slitDomain P) ∧
      ‖F 0‖ = ((needleTips P).map singleCapacity).prod⁻¹ ∧
      ∀ x ∈ frontier (slitDomain P), ∀ b : ℝ, ‖x‖ < b →
        ∀ᶠ z in 𝓝[slitDomain P] x, ‖F z‖ < b := by
  obtain ⟨F, hd, he, hb, hf⟩ := barriers_product
    (fun _ hw => slitDomain_subset_singleDomain hw) h
  refine ⟨F, hd, he, ?_⟩
  intro x hx b hxb
  by_cases hball : ‖x‖ < 1
  · have hm : x ∈ radialCuts P := by
      by_contra hn
      exact hx.2 (subset_interior_iff_isOpen.mpr (isOpen_slitDomain P) ⟨mem_ball_zero_iff.mpr hball, hn⟩)
    obtain ⟨w, hw, hxw⟩ := mem_iUnion₂.mp hm
    have hfx : x ∈ frontier (singleDomain w) :=
      ⟨closure_mono (slitDomain_subset_singleDomain hw) hx.1,
        fun h' => (interior_subset h').2 hxw⟩
    exact hf w hw x hfx b hxb
  · filter_upwards [self_mem_nhdsWithin] with z hz
    exact (hb z hz).trans_lt ((le_of_not_gt hball).trans_lt hxb)

/-- Multiplicative bound for the conformal scale. It also holds for
non-injective maps into the disk. -/
theorem slit_scale_le {P : ℤ[X]} (h : ∀ w ∈ needleTips P, Nonempty (SingleBarrier w))
    {g : ℂ → ℂ} (hg : DifferentiableOn ℂ g (slitDomain P))
    (hb : ∀ z ∈ slitDomain P, ‖z * g z‖ ≤ 1) :
    ‖g 0‖ ≤ ((needleTips P).map singleCapacity).prod := by
  obtain ⟨F, hd, he, hf⟩ := slit_product h
  have hh : ‖g 0 * F 0‖ ≤ 1 := by
    refine norm_le_of_boundary_eventually (isOpen_slitDomain P)
      ((isBounded_ball (x := (0 : ℂ)) (r := 1)).subset (show slitDomain P ⊆ ball 0 1 from fun _ hz => hz.1)) (hg.mul hd) ?_ (zero_mem_slitDomain P)
    intro x hx c hc
    have hx0 : x ≠ 0 := by
      rintro rfl
      exact hx.2 (subset_interior_iff_isOpen.mpr (isOpen_slitDomain P) (zero_mem_slitDomain P))
    have hc' : 0 < c := zero_lt_one.trans hc
    obtain ⟨b, hb', hb''⟩ := exists_between (lt_mul_of_one_lt_left (norm_pos_iff.mpr hx0) hc)
    have ht : ∀ᶠ z in 𝓝 x, b < c * ‖z‖ :=
      (continuous_const.mul continuous_norm).continuousAt.eventually (lt_mem_nhds hb'')
    filter_upwards [self_mem_nhdsWithin, hf x hx b hb', ht.filter_mono nhdsWithin_le_nhds]
      with z hz hsmall hbig
    have hz0 : 0 < ‖z‖ := pos_of_mul_pos_right
      ((norm_nonneg x).trans_lt (hb'.trans hbig)) hc'.le
    apply lt_of_mul_lt_mul_left _ hz0.le
    rw [Pi.mul_apply, ← norm_mul, ← mul_assoc, norm_mul]
    exact (mul_le_of_le_one_left (norm_nonneg _) (hb z hz)).trans_lt
      ((hsmall.trans hbig).trans_eq (mul_comm _ _))
  have hp : 0 < ((needleTips P).map singleCapacity).prod := by
    apply Multiset.prod_pos
    intro x hx
    obtain ⟨w, _, rfl⟩ := Multiset.mem_map.mp hx
    exact pow_pos (Real.cosh_pos _) _
  rw [norm_mul, he, ← div_eq_mul_inv, div_le_one hp] at hh
  exact hh

theorem slit_scale_le_deriv {P : ℤ[X]} (h : ∀ w ∈ needleTips P, Nonempty (SingleBarrier w))
    {f : ℂ → ℂ} (hf : DifferentiableOn ℂ f (slitDomain P))
    (hm : MapsTo f (slitDomain P) (ball 0 1)) (h0 : f 0 = 0) :
    ‖deriv f 0‖ ≤ ((needleTips P).map singleCapacity).prod := by
  rw [← dslope_same]
  refine slit_scale_le h ((Complex.differentiableOn_dslope
    ((isOpen_slitDomain P).mem_nhds (zero_mem_slitDomain P))).mpr hf) ?_
  intro z hz
  have he : z * dslope f 0 z = f z := by simpa [h0] using sub_smul_dslope f 0 z
  rw [he]
  exact (mem_ball_zero_iff.mp (hm hz)).le

theorem slit_deriv_bound {P : ℤ[X]} {f : ℂ → ℂ}
    (hf : DifferentiableOn ℂ f (slitDomain P))
    (hm : MapsTo f (slitDomain P) (ball 0 1)) (h0 : f 0 = 0) :
    ‖deriv f 0‖ ≤ ((needleTips P).map singleCapacity).prod :=
  slit_scale_le_deriv (fun _ hw => singleBarrier_exists (norm_needleTip hw)) hf hm h0

#check slit_deriv_bound
#print axioms slit_deriv_bound
#print axioms slit_scale_le_deriv
end
end BoydClean.Reciprocal
