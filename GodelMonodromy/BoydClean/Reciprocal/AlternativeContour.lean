import GodelMonodromy.BoydClean.Reciprocal.AlternativeMoment
import Mathlib.Geometry.Manifold.PartitionOfUnity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

namespace BoydClean.Reciprocal

open Complex Set Filter MeasureTheory
open scoped Real Topology Interval

noncomputable section

private def defect (g : ℂ → ℂ) (z : ℂ) : ℂ :=
  I • fderiv ℝ g z 1 - fderiv ℝ g z I

private theorem defect_zero {g : ℂ → ℂ} {z : ℂ} (hg : DifferentiableAt ℂ g z) :
    defect g z = 0 := by
  rw [defect, (hg.hasFDerivAt.restrictScalars ℝ).fderiv]
  simp

private theorem defect_mul {g h : ℂ → ℂ} {z : ℂ} (hg : DifferentiableAt ℝ g z)
    (hh : DifferentiableAt ℂ h z) : defect (g * h) z = defect g z * h z := by
  have he := defect_zero hh
  simp only [defect, fderiv_mul hg (hh.restrictScalars ℝ), add_apply,
    smul_apply, smul_eq_mul] at he ⊢
  rw [sub_eq_zero.mp he |>.symm]
  ring

private theorem smooth_cutoff {E U : Set ℂ} {F : ℂ → ℂ} (hE : IsClosed E)
    (hU : IsOpen U) (hEU : E ⊆ U) (hF : DifferentiableOn ℂ F Eᶜ) :
    ∃ G : ℂ → ℂ, ContDiff ℝ 1 G ∧ EqOn G F Uᶜ ∧
      ∀ z ∉ U, DifferentiableAt ℂ G z := by
  obtain ⟨V, hV, hEV, hVU⟩ := normal_exists_closure_subset hE hU hEU
  obtain ⟨W, hW, hEW, hWV⟩ := normal_exists_closure_subset hE hV hEV
  obtain ⟨φ, hφ, _, h₀, h₁⟩ :=
    exists_contDiff_zero_iff_one_iff_of_isClosed (n := 1) (isClosed_closure (s := W))
      hV.isClosed_compl (disjoint_compl_right.mono_left hWV)
  let G := fun z => (φ z : ℂ) * F z
  have hGF : EqOn G F Vᶜ := by
    intro z hz
    simp [G, (h₁ z).mp hz]
  refine ⟨G, ?_, hGF.mono (compl_subset_compl.mpr (subset_closure.trans hVU)), ?_⟩
  · apply contDiff_iff_contDiffAt.mpr
    intro z
    by_cases hz : z ∈ E
    · have he : G =ᶠ[𝓝 z] fun _ => 0 := by
        filter_upwards [hW.mem_nhds (hEW hz)] with w hw
        simp [G, (h₀ w).mp (subset_closure hw)]
      exact contDiffAt_const.congr_of_eventuallyEq he
    · exact (ofRealCLM.contDiff.comp hφ).contDiffAt.mul
        ((hF.analyticAt (hE.isOpen_compl.mem_nhds hz)).contDiffAt.restrict_scalars ℝ)
  · intro z hz
    have he : G =ᶠ[𝓝 z] F := by
      filter_upwards [isClosed_closure.isOpen_compl.mem_nhds
        (show z ∈ (closure V)ᶜ from fun h => hz (hVU h))] with w hw
      exact hGF (fun hw' => hw (subset_closure hw'))
    exact (hF.differentiableAt (hE.isOpen_compl.mem_nhds
      (show z ∈ Eᶜ from fun h => hz (hEU h)))).congr_of_eventuallyEq he

private theorem integral_log (G : ℂ → ℂ) (b : ℝ) :
    (∮ z in C(0, Real.exp b), G z / z) =
      I • ∫ y in (0 : ℝ)..(2 * π), G (exp (b + y * I)) := by
  rw [← intervalIntegral.integral_smul]
  unfold circleIntegral
  congr 1
  funext y
  have hn := circleMap_ne_center (c := (0 : ℂ)) (θ := y) (Real.exp_pos b).ne'
  have he : circleMap 0 (Real.exp b) y = exp (b + y * I) := by
    simp [circleMap, exp_add]
  rw [deriv_circleMap, ← he, smul_eq_mul, smul_eq_mul]
  field_simp

private theorem boundary_log {G : ℂ → ℂ} (hc : ContDiff ℝ 1 (G ∘ exp)) (a b : ℝ) :
    (∮ z in C(0, Real.exp b), G z / z) - (∮ z in C(0, Real.exp a), G z / z) =
      ∫ x in a..b, ∫ y in (0 : ℝ)..(2 * π), defect (G ∘ exp) (x + y * I) := by
  have hc' : Continuous (defect (G ∘ exp)) :=
    ((hc.continuous_fderiv one_ne_zero).clm_apply continuous_const).const_smul I |>.sub
      ((hc.continuous_fderiv one_ne_zero).clm_apply continuous_const)
  have h := integral_boundary_rect_of_differentiableOn_real (G ∘ exp)
    ⟨a, 0⟩ ⟨b, 2 * π⟩ (hc.differentiable one_ne_zero).differentiableOn
    (hc'.continuousOn.integrableOn_compact (isCompact_uIcc.reProdIm isCompact_uIcc))
  rw [integral_log, integral_log]
  simpa [Function.comp_def, exp_periodic _, defect] using h

theorem contourMoment_bound {E U : Set ℂ} {F : ℂ → ℂ} {r R : ℝ} (hE : IsClosed E)
    (hU : IsOpen U) (hEU : E ⊆ U) (hr : 0 < r) (hrR : r ≤ R)
    (hA : ∀ z ∈ E, r < ‖z‖ ∧ ‖z‖ < R) (hF : DifferentiableOn ℂ F Eᶜ) :
    ∃ C : ℝ, ∃ K : Set ℂ, IsCompact K ∧ (0 : ℂ) ∉ K ∧ K ⊆ U ∧
      ∀ f : ℂ → ℂ, DifferentiableOn ℂ f {(0 : ℂ)}ᶜ → ∀ B : ℝ, 0 ≤ B →
        (∀ z ∈ K, ‖f z‖ ≤ B) → ‖contourMoment F r R f‖ ≤ C * B := by
  obtain ⟨a, rfl⟩ : ∃ a, Real.exp a = r := ⟨Real.log r, Real.exp_log hr⟩
  obtain ⟨b, rfl⟩ : ∃ b, Real.exp b = R := ⟨Real.log R, Real.exp_log (hr.trans_le hrR)⟩
  obtain ⟨V, hV, hEV, hVU⟩ := normal_exists_closure_subset hE
    (hU.inter (isOpen_lt continuous_const continuous_norm |>.inter
      (isOpen_lt continuous_norm continuous_const)))
      (show E ⊆ U ∩ ({z | Real.exp a < ‖z‖} ∩ {z | ‖z‖ < Real.exp b}) from
        fun z hz => ⟨hEU hz, hA z hz⟩)
  obtain ⟨G, hG, heq, hd⟩ := smooth_cutoff hE hV hEV hF
  let D : Set ℂ := [[a, b]] ×ℂ [[0, 2 * π]]
  have hD : IsCompact D := isCompact_uIcc.reProdIm isCompact_uIcc
  have hc : ContDiff ℝ 1 (G ∘ exp) :=
    hG.comp Complex.contDiff_exp
  have hc' : Continuous (defect (G ∘ exp)) :=
    ((hc.continuous_fderiv one_ne_zero).clm_apply continuous_const).const_smul I |>.sub
      ((hc.continuous_fderiv one_ne_zero).clm_apply continuous_const)
  obtain ⟨M, hM⟩ := hD.exists_bound_of_continuousOn hc'.continuousOn
  let K := exp '' D ∩ closure V
  refine ⟨max M 0 * |2 * π - 0| * |b - a| / ‖(2 * π * I : ℂ)‖, K,
    (hD.image continuous_exp).inter_right isClosed_closure, ?_, ?_, ?_⟩
  · rintro ⟨⟨z, _, he⟩, _⟩
    exact exp_ne_zero z he
  · exact fun z hz => (hVU hz.2).1
  intro f hf B hB hbound
  have hf' : Differentiable ℂ (f ∘ exp) := fun z =>
    (hf.differentiableAt (isClosed_singleton.isOpen_compl.mem_nhds
      (show exp z ∈ {(0 : ℂ)}ᶜ from exp_ne_zero z))).comp z (differentiable_exp z)
  have hb : ∀ z ∈ D, ‖defect ((G * f) ∘ exp) z‖ ≤ max M 0 * B := by
    intro z hz
    change ‖defect ((G ∘ exp) * (f ∘ exp)) z‖ ≤ _
    rw [defect_mul (hc.differentiable one_ne_zero z) (hf' z)]
    by_cases h : exp z ∈ V
    · rw [norm_mul]
      exact mul_le_mul ((hM z hz).trans (le_max_left _ _))
        (hbound _ ⟨mem_image_of_mem _ hz, subset_closure h⟩) (norm_nonneg _) (le_max_right _ _)
    · rw [defect_zero ((hd _ h).comp z (differentiable_exp z)), zero_mul, norm_zero]
      exact mul_nonneg (le_max_right _ _) hB
  have he : ∀ t : ℝ, t = a ∨ t = b →
      (∮ z in C(0, Real.exp t), F z * f z / z) =
        ∮ z in C(0, Real.exp t), (G * f) z / z := by
    intro t ht
    apply circleIntegral.integral_congr (Real.exp_pos t).le
    intro z hz
    have hn : ‖z‖ = Real.exp t := by simpa using hz
    have hv : z ∉ V := by
      intro h
      obtain ⟨_, hl, hu⟩ := hVU (subset_closure h)
      change Real.exp a < ‖z‖ at hl
      change ‖z‖ < Real.exp b at hu
      rcases ht with rfl | rfl
      · exact hl.ne' hn
      · exact hu.ne hn
    simp only [Pi.mul_apply, heq hv]
  have hgf : ContDiff ℝ 1 ((G * f) ∘ exp) :=
    hc.mul (hf'.contDiff.restrict_scalars ℝ)
  rw [contourMoment, he _ (.inr rfl), he _ (.inl rfl), boundary_log hgf, norm_div]
  rw [div_mul_eq_mul_div, show max M 0 * |2 * π - 0| * |b - a| * B =
      (max M 0 * B * |2 * π - 0|) * |b - a| by ring]
  apply div_le_div_of_nonneg_right _ (norm_nonneg _)
  apply intervalIntegral.norm_integral_le_of_norm_le_const
  intro x hx
  apply intervalIntegral.norm_integral_le_of_norm_le_const
  intro y hy
  apply hb
  constructor
  · simpa using uIoc_subset_uIcc hx
  · simpa using uIoc_subset_uIcc hy

end

end BoydClean.Reciprocal

#print axioms BoydClean.Reciprocal.contourMoment_bound