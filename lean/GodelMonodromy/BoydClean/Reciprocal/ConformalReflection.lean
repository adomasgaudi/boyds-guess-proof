import GodelMonodromy.BoydClean.Reciprocal.ConformalMorera
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import GodelMonodromy.BoydClean.Reciprocal.NeedleExtension

/-! Local reflection of J(f) across circular gaps. The logarithm straightens
the unit circle locally, turning inversion-conjugation into conjugation. -/
namespace BoydClean.Reciprocal
open Complex Metric Set Filter
open scoped Topology ComplexConjugate
noncomputable section

private def bend (x z : ℂ) := x * Complex.exp (z * I)
private def flat (x z : ℂ) := Complex.log (z / x) / I

private theorem flat_analytic {x : ℂ} (hx : x ≠ 0) : AnalyticAt ℂ (flat x) x := by
  have ha : AnalyticAt ℂ (fun z => z / x) x := analyticAt_id.div analyticAt_const hx
  have h : x / x ∈ slitPlane := by rw [div_self hx]; simp
  exact (ha.clog h).div analyticAt_const I_ne_zero

private theorem flat_conj {x z : ℂ} (hx : ‖x‖ = 1) (hz : z / x ∈ slitPlane) :
    flat x (conj z)⁻¹ = conj (flat x z) := by
  have he : (conj z)⁻¹ / x = (conj (z / x))⁻¹ := by
    rw [map_div₀, ← inv_eq_conj hx]
    simp [div_eq_mul_inv, mul_comm]
  have hs : conj (z / x) ∈ slitPlane := by
    simpa only [mem_slitPlane_iff, conj_re, conj_im, neg_ne_zero] using hz
  rw [flat, he, Complex.log_inv _ (slitPlane_arg_ne_pi hs),
    Complex.log_conj _ (slitPlane_arg_ne_pi hz), flat, map_div₀, conj_I, div_neg, neg_div]

private theorem norm_bend {x : ℂ} (hx : ‖x‖ = 1) (z : ℂ) :
    ‖bend x z‖ = Real.exp (-z.im) := by
  rw [bend, norm_mul, hx, one_mul, norm_exp_mul_I]

theorem joukowski_reflection {U : Set ℂ} {f : ℂ → ℂ} (hf : DifferentiableOn ℂ f U)
    (hb : MapsTo f U (ball 0 1)) (hlo : ∀ z ∈ U, ‖z‖ ≤ ‖f z‖)
    {x : ℂ} {r : ℝ} (hx : ‖x‖ = 1) (hr : 0 < r)
    (hu : ball x r ∩ ball 0 1 ⊆ U) :
    ∃ H : ℂ → ℂ, AnalyticAt ℂ H x ∧
      (∀ᶠ z in 𝓝 x, ‖z‖ < 1 → H z = f z + (f z)⁻¹) ∧
      (∀ᶠ z in 𝓝 x, H z = conj (H (conj z)⁻¹)) := by
  obtain ⟨g, hg, heq, hng⟩ := gap_extension hf hb hlo hx hr hu
  have hx0 := norm_ne_zero_iff.mp (hx.trans_ne one_ne_zero)
  have hzero : bend x 0 = x := by simp [bend]
  have hdb : Differentiable ℂ (bend x) := by unfold bend; fun_prop
  have hmid : ∀ᶠ z in 𝓝 (0 : ℂ), bend x z ∈ ball x (r / 2) :=
    hdb.continuous.continuousAt (by rw [hzero]; exact ball_mem_nhds _ (half_pos hr))
  obtain ⟨s, hs, hsub⟩ := Metric.mem_nhds_iff.mp hmid
  have hbend (z : ℂ) (hz : z ∈ ball (0 : ℂ) s) : bend x z ∈ ball x (r / 2) := hsub hz
  let V := ball x (r / 2) ∩ ball (0 : ℂ) 1
  have hv : V ⊆ U := fun _ h => hu ⟨ball_subset_ball (half_le_self hr.le) h.1, h.2⟩
  have hvb (z : ℂ) (hz : z ∈ ball (0 : ℂ) s) (h : 0 < z.im) : bend x z ∈ V := by
    exact ⟨hbend z hz, by rw [mem_ball, dist_zero_right, norm_bend hx, Real.exp_lt_one_iff]; linarith⟩
  have hnz (z : ℂ) (hz : z ∈ ball (0 : ℂ) s) (h : 0 ≤ z.im) : g (bend x z) ≠ 0 := by
    apply norm_pos_iff.mp
    rcases h.eq_or_lt with h | h
    · rw [hng _ (hbend z hz) (by rw [norm_bend hx, ← h, neg_zero, Real.exp_zero])]
      exact zero_lt_one
    · rw [heq (hvb z hz h)]
      exact lt_of_lt_of_le (by rw [norm_bend hx]; positivity) (hlo _ (hv (hvb z hz h)))
  let j := fun z => g (bend x z) + (g (bend x z))⁻¹
  have hjc : ContinuousOn j (ball 0 s ∩ {z | 0 ≤ z.im}) := by
    have hc : ContinuousOn (fun z => g (bend x z)) (ball 0 s ∩ {z | 0 ≤ z.im}) := by
      apply hg.comp hdb.continuous.continuousOn
      intro z hz
      exact ⟨hbend z hz.1, by rw [mem_closedBall, dist_zero_right, norm_bend hx,
        Real.exp_le_one_iff]; exact neg_nonpos.mpr hz.2⟩
    exact hc.add (hc.inv₀ (fun z hz => hnz z hz.1 hz.2))
  have hjd (z : ℂ) (hz : z ∈ ball (0 : ℂ) s) (h : 0 < z.im) : DifferentiableAt ℂ j z := by
    have hgd := ((hf.mono hv).congr heq).differentiableAt
      ((isOpen_ball.inter isOpen_ball).mem_nhds (hvb z hz h))
    have hcd := hgd.comp z (hdb z)
    exact hcd.add (hcd.inv (hnz z hz h.le))
  have hjb (z : ℂ) (hz : z ∈ ball (0 : ℂ) s) (h : z.im = 0) : j z = conj (j z) := by
    have h1 := hng _ (hbend z hz) (by rw [norm_bend hx, h, neg_zero, Real.exp_zero])
    simp [j, inv_eq_conj h1, add_comm]
  obtain ⟨G, hG, hGe, hGs⟩ := reflect_half_disk hs hjc hjd hjb
  have hflat := flat_analytic hx0
  have hfx : flat x x = 0 := by simp [flat, hx0]
  have hne : ∀ᶠ z in 𝓝 x, z / x ∈ slitPlane :=
    (continuousAt_id.div_const x).eventually (isOpen_slitPlane.mem_nhds
      (show x / x ∈ slitPlane by rw [div_self hx0]; simp))
  refine ⟨G ∘ flat x, (show AnalyticAt ℂ G (flat x x) by rw [hfx]; exact hG).comp hflat, ?_, ?_⟩
  · filter_upwards [hne, ball_mem_nhds x (half_pos hr)] with z hz hz' h
    have hpos : 0 ≤ (flat x z).im := by
      rw [flat, div_I, neg_im, mul_I_im, log_re, norm_div, hx, div_one]
      exact neg_nonneg.mpr (Real.log_nonpos (norm_nonneg _) h.le)
    have hright : bend x (flat x z) = z := by
      rw [bend, flat, div_mul_cancel₀ _ I_ne_zero, Complex.exp_log (slitPlane_ne_zero hz),
        mul_div_cancel₀ _ hx0]
    rw [Function.comp_apply, hGe _ hpos]
    unfold j
    rw [hright, heq (show z ∈ V from ⟨hz', by simpa using h⟩)]
  · have hball : ∀ᶠ z in 𝓝 x, flat x z ∈ ball (0 : ℂ) s :=
      hflat.continuousAt (by rw [hfx]; exact ball_mem_nhds _ hs)
    filter_upwards [hne, hball] with z hz hz'
    simpa only [Function.comp_apply, flat_conj hx hz] using hGs _ hz'

end
end BoydClean.Reciprocal

#print axioms BoydClean.Reciprocal.joukowski_reflection
