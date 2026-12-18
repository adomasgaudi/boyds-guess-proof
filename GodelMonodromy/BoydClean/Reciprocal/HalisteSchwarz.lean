import GodelMonodromy.BoydClean.Reciprocal.HalisteMaximum
import GodelMonodromy.BoydClean.Reciprocal.HalisteLimit
import Mathlib.Analysis.Complex.Schwarz

namespace BoydClean.Reciprocal
open Filter Metric Set
open scoped Topology ComplexConjugate
noncomputable section

/-- Comparison with an arbitrary holomorphic map of the same domain into
the disk. The quotient is regularized at zero by divided differences. -/
theorem disk_map_compare {U : Set ℂ} (ho : IsOpen U) (hu : Bornology.IsBounded U)
    (hz : 0 ∈ U) {f : ℂ → ℂ} (hf : DifferentiableOn ℂ f U)
    (hb : BijOn f U (ball 0 1)) (h0 : f 0 = 0) (hd : deriv f 0 ≠ 0)
    {g : ℂ → ℂ} (hg : DifferentiableOn ℂ g U) (hg0 : g 0 = 0)
    (hgb : ∀ z ∈ U, ‖g z‖ ≤ 1) {z : ℂ} (h : z ∈ U) : ‖g z‖ ≤ ‖f z‖ := by
  let q := dslope g 0 / dslope f 0
  have he (x : ℂ) : x * dslope f 0 x = f x := by simpa [h0] using sub_smul_dslope f 0 x
  have he' (x : ℂ) : x * dslope g 0 x = g x := by simpa [hg0] using sub_smul_dslope g 0 x
  have hn : ∀ x ∈ U, dslope f 0 x ≠ 0 := by
    intro x hx h'
    have hfx : f x = f 0 := by rw [← he, h', mul_zero, h0]
    obtain rfl := hb.injOn hx hz hfx
    exact hd ((dslope_same _ _).symm.trans h')
  have hq : DifferentiableOn ℂ q U :=
    ((Complex.differentiableOn_dslope (ho.mem_nhds hz)).mpr hg).div
      ((Complex.differentiableOn_dslope (ho.mem_nhds hz)).mpr hf) hn
  have hmul (x : ℂ) (hx : x ∈ U) : ‖q x‖ * ‖f x‖ = ‖g x‖ := by
    rw [← norm_mul, ← he, ← he', show q x = dslope g 0 x / dslope f 0 x from rfl,
      mul_left_comm, div_mul_cancel₀ _ (hn x hx)]
  have hq1 : ‖q z‖ ≤ 1 := by
    refine norm_le_of_boundary_eventually ho hu hq ?_ h
    intro x hx c hc
    have hc0 := zero_lt_one.trans hc
    have ht := (disk_map_boundary ho hf hb hx).eventually
      (lt_mem_nhds ((div_lt_one hc0).mpr hc))
    filter_upwards [self_mem_nhdsWithin, ht] with y hy hy'
    have hpos := (div_pos one_pos hc0).trans hy'
    apply lt_of_mul_lt_mul_right _ hpos.le
    rw [hmul y hy]
    exact (hgb y hy).trans_lt (((div_lt_iff₀ hc0).mp hy').trans_eq (mul_comm _ _))
  rw [← hmul z h]
  exact mul_le_of_le_one_left (norm_nonneg _) hq1

theorem disk_map_norm_ge {U : Set ℂ} (ho : IsOpen U) (hu : U ⊆ ball 0 1) (hz : 0 ∈ U)
    {f : ℂ → ℂ} (hf : DifferentiableOn ℂ f U) (hb : BijOn f U (ball 0 1))
    (h0 : f 0 = 0) (hd : deriv f 0 ≠ 0) {z : ℂ} (h : z ∈ U) : ‖z‖ ≤ ‖f z‖ :=
  disk_map_compare ho (isBounded_ball.subset hu) hz hf hb h0 hd (g := id)
    differentiableOn_id rfl (fun _ hw => (mem_ball_zero_iff.mp (hu hw)).le) h

private theorem disk_quotient_lt {a b : ℂ} (ha : ‖a‖ < 1) (hb : ‖b‖ < 1) :
    ‖a - b‖ < ‖1 - conj b * a‖ := by
  have hpos := mul_pos
    (sub_pos.mpr (pow_lt_one₀ (norm_nonneg a) ha (by decide : (2 : ℕ) ≠ 0)))
    (sub_pos.mpr (pow_lt_one₀ (norm_nonneg b) hb (by decide : (2 : ℕ) ≠ 0)))
  apply lt_of_pow_lt_pow_left₀ 2 (norm_nonneg _)
  rw [← Complex.normSq_eq_norm_sq, ← Complex.normSq_eq_norm_sq,
    Complex.normSq_sub, Complex.normSq_sub, one_mul, Complex.conj_re, mul_comm (conj b) a]
  simp only [Complex.normSq_eq_norm_sq, norm_mul, Complex.norm_conj, norm_one]
  nlinarith

theorem disk_deriv_bound {U : Set ℂ} {f : ℂ → ℂ} (hf : DifferentiableOn ℂ f U)
    (hb : MapsTo f U (ball 0 1)) (hlo : ∀ z ∈ U, ‖z‖ ≤ ‖f z‖)
    {x : ℂ} {r : ℝ} (hx : ‖x‖ = 1) (hr : 0 < r)
    (hu : ball x r ∩ ball 0 1 ⊆ U) {z : ℂ} (hz : z ∈ ball x (r / 2) ∩ ball 0 1) :
    ‖deriv f z‖ ≤ 2 := by
  have hzx : dist z x < r / 2 := hz.1
  have hz0 := mem_ball_zero_iff.mp hz.2
  have hR : 0 < 1 - ‖z‖ := sub_pos.mpr hz0
  have hRr : 1 - ‖z‖ < r / 2 := by
    have := norm_sub_norm_le x z
    rw [hx, ← dist_eq_norm, dist_comm] at this
    exact this.trans_lt hzx
  have hzu : ball z (1 - ‖z‖) ⊆ U := by
    intro w hw
    have hdz : dist w z < 1 - ‖z‖ := hw
    apply hu
    constructor
    · exact (dist_triangle w z x).trans_lt (by linarith)
    · apply mem_ball_zero_iff.mpr
      exact (norm_le_norm_sub_add w z).trans_lt (by rw [← dist_eq_norm]; linarith)
  have hzU := hzu (mem_ball_self hR)
  have hft := mem_ball_zero_iff.mp (hb hzU)
  let g (w : ℂ) := (f w - f z) / (1 - conj (f z) * f w)
  have hne (w : ℂ) (hw : w ∈ ball z (1 - ‖z‖)) : 1 - conj (f z) * f w ≠ 0 :=
    norm_pos_iff.mp ((norm_nonneg _).trans_lt (disk_quotient_lt (mem_ball_zero_iff.mp (hb (hzu hw))) hft))
  have hg : DifferentiableOn ℂ g (ball z (1 - ‖z‖)) := by
    have hf' := hf.mono hzu
    exact (hf'.sub_const _).div (differentiableOn_const _ |>.sub (hf'.const_mul _)) hne
  have hm : MapsTo g (ball z (1 - ‖z‖)) (closedBall (g z) 1) := by
    intro w hw
    rw [show g z = 0 by simp [g], mem_closedBall_zero_iff]
    unfold g
    rw [norm_div]
    exact ((div_lt_one (norm_pos_iff.mpr (hne w hw))).mpr
      (disk_quotient_lt (mem_ball_zero_iff.mp (hb (hzu hw))) hft)).le
  have h := Complex.norm_deriv_le_div_of_mapsTo_ball hg hm hR
  have hd := (hf.mono hzu).differentiableAt (isOpen_ball.mem_nhds (mem_ball_self hR))
  have hne' := hne z (mem_ball_self hR)
  have he : deriv g z = deriv f z / (1 - conj (f z) * f z) := by
    have hden : DifferentiableAt ℂ (fun w => 1 - conj (f z) * f w) z := by fun_prop
    have hh := ((hd.hasDerivAt.sub_const (f z)).div hden.hasDerivAt hne').deriv
    refine hh.trans ?_
    simp only [sub_self, zero_mul, sub_zero]
    field_simp
  have hp : 0 < 1 - ‖f z‖ ^ 2 := sub_pos.mpr (pow_lt_one₀ (norm_nonneg _) hft (by decide))
  rw [he, norm_div, Complex.conj_mul', ← Complex.ofReal_pow, ← Complex.ofReal_one,
    ← Complex.ofReal_sub, Complex.norm_real, Real.norm_of_nonneg hp.le,
    div_le_div_iff₀ hp hR] at h
  apply le_of_mul_le_mul_right _ hR
  nlinarith [pow_le_pow_left₀ (norm_nonneg z) (hlo z hzU) 2, sq_nonneg (1 - ‖z‖)]

#print axioms disk_map_norm_ge
#print axioms disk_deriv_bound
end
end BoydClean.Reciprocal
