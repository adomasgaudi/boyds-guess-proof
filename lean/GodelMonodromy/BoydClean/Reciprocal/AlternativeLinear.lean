import GodelMonodromy.BoydClean.Reciprocal.AlternativeMoment
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.Tactic.Ring

namespace BoydClean.Reciprocal

open Set Metric

noncomputable section

private def punctured : Submodule ℂ (ℂ → ℂ) where
  carrier := {f | DifferentiableOn ℂ f {(0 : ℂ)}ᶜ}
  zero_mem' := differentiableOn_const _
  add_mem' := fun {_ _} hf hg => DifferentiableOn.add hf hg
  smul_mem' := fun a _ hf => DifferentiableOn.const_smul hf a

private theorem circle_factor {F f : ℂ → ℂ} {ρ : ℝ} (hρ : 0 < ρ)
    (hF : ContinuousOn F (sphere 0 ρ)) (hf : DifferentiableOn ℂ f {(0 : ℂ)}ᶜ) :
    CircleIntegrable (fun z => F z * f z / z) 0 ρ := by
  have hn : ∀ z ∈ sphere (0 : ℂ) ρ, z ≠ 0 := by
    rintro _ hz rfl
    simp [hρ.ne] at hz
  exact ContinuousOn.circleIntegrable hρ.le
    ((hF.mul (hf.continuousOn.mono (fun {z} hz => hn z hz))).div continuousOn_id hn)

theorem exists_linear_contourMoment {E : Set ℂ} {F : ℂ → ℂ} {r R : ℝ}
    (hr : 0 < r) (hrR : r ≤ R) (hA : ∀ z ∈ E, r < ‖z‖ ∧ ‖z‖ < R)
    (hF : DifferentiableOn ℂ F Eᶜ) :
    ∃ L : (ℂ → ℂ) →ₗ[ℂ] ℂ, ∀ f : ℂ → ℂ, DifferentiableOn ℂ f {(0 : ℂ)}ᶜ →
      L f = contourMoment F r R f := by
  have hr' : ContinuousOn F (sphere 0 r) := hF.continuousOn.mono (by
    intro z hz h
    exact (hA z h).1.ne' (by simpa using hz))
  have hR' : ContinuousOn F (sphere 0 R) := hF.continuousOn.mono (by
    intro z hz h
    exact (hA z h).2.ne (by simpa using hz))
  let T : punctured →ₗ[ℂ] ℂ := {
    toFun := fun f => contourMoment F r R f
    map_add' := by
      intro f g
      have hf : DifferentiableOn ℂ f.val {(0 : ℂ)}ᶜ := f.property
      have hg : DifferentiableOn ℂ g.val {(0 : ℂ)}ᶜ := g.property
      simp only [contourMoment, Submodule.coe_add, Pi.add_apply, mul_add, add_div]
      rw [circleIntegral.integral_add (circle_factor (hr.trans_le hrR) hR' hf)
          (circle_factor (hr.trans_le hrR) hR' hg),
        circleIntegral.integral_add (circle_factor hr hr' hf) (circle_factor hr hr' hg)]
      ring
    map_smul' := by
      intro a f
      have eq : ∀ z : ℂ, F z * (a • f.val z) / z = a • (F z * f.val z / z) := by
        intro z
        simp only [smul_eq_mul]
        ring
      simp only [contourMoment, Submodule.coe_smul, Pi.smul_apply, eq,
        circleIntegral.integral_smul, RingHom.id_apply]
      simp only [smul_eq_mul]
      ring }
  obtain ⟨L, hL⟩ := T.exists_extend
  exact ⟨L, fun f hf => DFunLike.congr_fun hL (⟨f, hf⟩ : punctured)⟩

end

end BoydClean.Reciprocal