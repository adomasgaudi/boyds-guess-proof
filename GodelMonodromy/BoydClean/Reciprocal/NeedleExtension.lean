import GodelMonodromy.BoydClean.Reciprocal.HalisteSchwarz
import Mathlib.Analysis.Calculus.MeanValue

namespace BoydClean.Reciprocal
open Set Metric
noncomputable section

/-- On a circular boundary gap the inverse Schwarz estimate and derivative
bound give continuous extension, with circle-valued boundary data. -/
theorem gap_extension {U : Set ℂ} {f : ℂ → ℂ} (hf : DifferentiableOn ℂ f U)
    (hb : MapsTo f U (ball 0 1)) (hlo : ∀ z ∈ U, ‖z‖ ≤ ‖f z‖)
    {x : ℂ} {r : ℝ} (hx : ‖x‖ = 1) (hr : 0 < r)
    (hu : ball x r ∩ ball 0 1 ⊆ U) :
    ∃ g : ℂ → ℂ, ContinuousOn g (ball x (r / 2) ∩ closedBall 0 1) ∧
      EqOn g f (ball x (r / 2) ∩ ball 0 1) ∧ ∀ z ∈ ball x (r / 2), ‖z‖ = 1 → ‖g z‖ = 1 := by
  let V := ball x (r / 2) ∩ ball (0 : ℂ) 1
  have hsub : V ⊆ U :=
    fun _ h => hu ⟨ball_subset_ball (half_le_self hr.le) h.1, h.2⟩
  have ho : IsOpen V := isOpen_ball.inter isOpen_ball
  have hconv : Convex ℝ V := (convex_ball _ _).inter (convex_ball _ _)
  have hl : LipschitzOnWith 2 f V := by
    refine hconv.lipschitzOnWith_of_nnNorm_deriv_le
      (fun z hz => (hf.mono hsub).differentiableAt (ho.mem_nhds hz)) ?_
    intro z hz
    exact_mod_cast disk_deriv_bound hf hb hlo hx hr hu hz
  obtain ⟨a, ha, hra⟩ := (Complex.reCLM.lipschitzWith.comp_lipschitzOnWith hl).extend_real
  obtain ⟨b, hb', hib⟩ := (Complex.imCLM.lipschitzWith.comp_lipschitzOnWith hl).extend_real
  let g := fun z => (a z : ℂ) + (b z : ℂ) * Complex.I
  have hg : Continuous g := (Complex.continuous_ofReal.comp ha.continuous).add
    ((Complex.continuous_ofReal.comp hb'.continuous).mul continuous_const)
  have he : EqOn g f V := by
    intro z hz
    unfold g
    rw [← hra hz, ← hib hz]
    exact Complex.re_add_im _
  refine ⟨g, hg.continuousOn, he, ?_⟩
  intro z hz hz1
  have hz' : z ∈ closure (ball (0 : ℂ) 1) := by
    rw [closure_ball _ one_ne_zero, mem_closedBall_zero_iff]
    exact hz1.le
  have hcl : z ∈ closure V := by
    rw [_root_.mem_closure_iff]
    intro W hW hw
    obtain ⟨w, ⟨h1, h2⟩, h3⟩ := _root_.mem_closure_iff.mp hz' (W ∩ ball x (r / 2))
      (hW.inter isOpen_ball) ⟨hw, hz⟩
    exact ⟨w, h1, h2, h3⟩
  have hbound : closure V ⊆ {w | ‖w‖ ≤ ‖g w‖ ∧ ‖g w‖ ≤ 1} := by
    apply closure_minimal
    · intro w hw
      change ‖w‖ ≤ ‖g w‖ ∧ ‖g w‖ ≤ 1
      rw [he hw]
      exact ⟨hlo w (hsub hw), (mem_ball_zero_iff.mp (hb (hsub hw))).le⟩
    exact (isClosed_le continuous_norm hg.norm).inter (isClosed_le hg.norm continuous_const)
  exact le_antisymm (hbound hcl).2 (hz1.ge.trans (hbound hcl).1)

end
end BoydClean.Reciprocal
#print axioms BoydClean.Reciprocal.gap_extension