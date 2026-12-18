import Boyd.Reciprocal.HalisteMaximum
import Boyd.Reciprocal.HalisteLimit
import Mathlib.Analysis.Complex.Schwarz
import Vendor.MlgrahamDimitrov.HoloInverse

namespace BoydClean.Reciprocal
open Filter Metric Set
open scoped Topology ComplexConjugate
noncomputable section

/-- Transfer a map on the slit domain to the disk via the holomorphic inverse. -/
theorem disk_reparametrize {U : Set ℂ} (ho : IsOpen U) (hc : IsPreconnected U) (hz : 0 ∈ U)
    {f : ℂ → ℂ} (hf : DifferentiableOn ℂ f U) (hb : BijOn f U (ball 0 1))
    (h0 : f 0 = 0) (hd : deriv f 0 ≠ 0) {g : ℂ → ℂ} (hg : DifferentiableOn ℂ g U)
    (hg0 : g 0 = 0) (hgb : MapsTo g U (closedBall 0 1)) :
    ∃ q : ℂ → ℂ, DifferentiableOn ℂ q (ball 0 1) ∧ MapsTo q (ball 0 1) (closedBall 0 1) ∧
      q 0 = 0 ∧ EqOn (q ∘ f) g U ∧ deriv q 0 * deriv f 0 = deriv g 0 := by
  let p := Function.invFunOn f U
  have hp := LeanEval.HoloInverse.differentiableOn_invFunOn ho hc isOpen_ball hf hb hz hd
  have hleft := hb.injOn.leftInvOn_invFunOn
  have hm := hb.surjOn.mapsTo_invFunOn
  have he : EqOn ((g ∘ p) ∘ f) g U := fun z hz => congrArg g (hleft hz)
  have he0 : (g ∘ p) 0 = 0 := by simpa only [Function.comp_apply, h0] using (he hz).trans hg0
  refine ⟨g ∘ p, hg.comp hp hm, hgb.comp hm, he0, he, ?_⟩
  have hq := (hg.comp hp hm).differentiableAt
    (ball_mem_nhds (0 : ℂ) (zero_lt_one : (0 : ℝ) < 1))
  have hq' : HasDerivAt (g ∘ p) (deriv (g ∘ p) 0) (f 0) := by
    rw [h0]
    exact hq.hasDerivAt
  have hd' := hq'.comp 0 (hf.differentiableAt (ho.mem_nhds hz)).hasDerivAt
  refine (hd'.congr_of_eventuallyEq ?_).deriv.symm
  filter_upwards [ho.mem_nhds hz] with w hw using (he hw).symm

theorem disk_dslope_le {q : ℂ → ℂ} (hq : DifferentiableOn ℂ q (ball 0 1))
    (hm : MapsTo q (ball 0 1) (closedBall 0 1)) (h0 : q 0 = 0) {z : ℂ}
    (hz : z ∈ ball 0 1) : ‖dslope q 0 z‖ ≤ 1 := by
  simpa [h0] using Complex.norm_dslope_le_div_of_mapsTo_ball hq (by simpa [h0] using hm) hz

theorem disk_dslope_eq {q : ℂ → ℂ} (hq : DifferentiableOn ℂ q (ball 0 1))
    (hm : MapsTo q (ball 0 1) (closedBall 0 1)) (h0 : q 0 = 0) {z : ℂ}
    (hz : z ∈ ball 0 1) (he : ‖dslope q 0 z‖ = 1) :
    EqOn (dslope q 0) (fun _ => deriv q 0) (ball 0 1) := by
  have hmax : IsMaxOn (norm ∘ dslope q 0) (ball 0 1) z :=
    fun w hw => (disk_dslope_le hq hm h0 hw).trans_eq he.symm
  have hd := (Complex.differentiableOn_dslope
    (ball_mem_nhds (0 : ℂ) (zero_lt_one : (0 : ℝ) < 1))).mpr hq
  have heq := Complex.eqOn_of_isPreconnected_of_isMaxOn_norm
    (convex_ball (0 : ℂ) (1 : ℝ)).isPreconnected isOpen_ball hd hz hmax
  intro w hw
  exact (heq hw).trans ((heq (mem_ball_self zero_lt_one)).symm.trans (dslope_same q 0))

theorem disk_map_norm_ge {U : Set ℂ} (ho : IsOpen U) (hu : U ⊆ ball 0 1)
    (hc : IsPreconnected U) (hz : 0 ∈ U) {f : ℂ → ℂ} (hf : DifferentiableOn ℂ f U)
    (hb : BijOn f U (ball 0 1)) (h0 : f 0 = 0) (hd : deriv f 0 ≠ 0)
    {z : ℂ} (h : z ∈ U) : ‖z‖ ≤ ‖f z‖ := by
  obtain ⟨q, hq, hm, hq0, he, _⟩ :=
    disk_reparametrize ho hc hz hf hb h0 hd (g := id) differentiableOn_id rfl
      (fun _ hw => ball_subset_closedBall (hu hw))
  calc
    ‖z‖ = ‖q (f z)‖ := congrArg norm (he h).symm
    _ ≤ ‖f z‖ := Complex.norm_le_norm_of_mapsTo_ball hq hm hq0
      (mem_ball_zero_iff.mp (hb.mapsTo h))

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

end
end BoydClean.Reciprocal
