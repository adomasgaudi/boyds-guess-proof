-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/ExtImage.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib
import Vendor.MlgrahamDimitrov.Univalent
import Vendor.MlgrahamDimitrov.HoloInverse

/-!
# The boundary values are omitted

`F` is injective and holomorphic on the open exterior, hence a **homeomorphism onto its (open)
image**. A boundary value is a limit of interior values along a radial sequence; if it were also an
interior value, the continuous inverse would force that radial sequence to converge to an interior
point as well, and a sequence cannot have two limits.

So `F({|z| > 1})` misses every boundary value — which is the statement that the hedgehog traced out
by `F` on `|z| = 1` lies in the **omitted set**. That is what the capacity bound is applied to.
-/

open Set Filter Metric Complex
open scoped Topology

namespace LeanEval.ExtImage

open LeanEval.CircleProduct LeanEval.Starlike LeanEval.Univalent

variable {n : ℕ} {zs : Fin n → ℂ} {p : Fin n → ℝ}

/-- The exterior map, extended continuously to the closed exterior. -/
noncomputable def extC (zs : Fin n → ℂ) (p : Fin n → ℝ) (z : ℂ) : ℂ :=
  z * liftC zs p z⁻¹

theorem inv_mem_closedBall {z : ℂ} (hz : 1 ≤ ‖z‖) : z⁻¹ ∈ closedBall (0 : ℂ) 1 := by
  simp only [mem_closedBall, dist_zero_right, norm_inv]
  rw [inv_le_one_iff₀]
  exact Or.inr hz

theorem extC_eq_ext (hzs : ∀ j, ‖zs j‖ = 1) {z : ℂ} (hz : 1 < ‖z‖) :
    extC zs p z = ext zs p z := by
  have hnr : ¬ ∃ j, zs j + z⁻¹ = 0 := by
    rintro ⟨j, hj⟩
    have hzinv : ‖z⁻¹‖ < 1 := by
      rw [norm_inv, inv_lt_one_iff₀]
      exact Or.inr hz
    have : ‖z⁻¹‖ = 1 := by
      have hzeq : z⁻¹ = -zs j := by linear_combination hj
      rw [hzeq, norm_neg, hzs j]
    linarith
  rw [extC, Starlike.ext, liftC, if_neg hnr]

theorem continuousOn_extC (hzs : ∀ j, ‖zs j‖ = 1) (hp : ∀ j, 0 < p j) :
    ContinuousOn (extC zs p) {z : ℂ | 1 ≤ ‖z‖} := by
  refine continuousOn_id.mul (ContinuousOn.comp (continuousOn_liftC hzs hp) ?_ ?_)
  · refine ContinuousOn.inv₀ continuousOn_id fun z hz => ?_
    intro hcon
    have : (1 : ℝ) ≤ ‖z‖ := hz
    rw [hcon, norm_zero] at this
    linarith
  · intro z hz
    exact inv_mem_closedBall hz

theorem isOpen_exterior : IsOpen {z : ℂ | 1 < ‖z‖} :=
  isOpen_lt continuous_const continuous_norm

theorem differentiableOn_ext (hzs : ∀ j, ‖zs j‖ = 1) :
    DifferentiableOn ℂ (ext zs p) {z : ℂ | 1 < ‖z‖} := fun z hz =>
  (hasDerivAt_ext (p := p) hzs hz).differentiableAt.differentiableWithinAt

/-- **A boundary value is never an interior value.** -/
theorem boundary_notMem_image (hzs : ∀ j, ‖zs j‖ = 1) (hp : ∀ j, 0 < p j) (hsum : ∑ j, p j = 2)
    {b : ℂ} (hb : ‖b‖ = 1) : extC zs p b ∉ ext zs p '' {z : ℂ | 1 < ‖z‖} := by
  rintro ⟨z₀, hz₀, hval⟩
  set U : Set ℂ := {z : ℂ | 1 < ‖z‖} with hU
  set F : ℂ → ℂ := ext zs p with hF
  have hinj : InjOn F U := injOn_ext (p := p) hzs hp hsum
  have hbij : BijOn F U (F '' U) := hinj.bijOn_image
  have hVo : IsOpen (F '' U) :=
    LeanEval.HoloInverse.isOpen_image isOpen_exterior (differentiableOn_ext hzs) hinj
      isOpen_exterior (subset_refl _)
  have hg := LeanEval.HoloInverse.continuousOn_invFunOn isOpen_exterior hVo
    (differentiableOn_ext hzs) hbij
  set g := Function.invFunOn F U with hgdef
  -- the radial sequence
  set zseq : ℕ → ℂ := fun k => ((1 + 1 / (k + 1 : ℝ) : ℝ) : ℂ) * b with hzseq
  have hbne : b ≠ 0 := by
    intro h
    rw [h, norm_zero] at hb
    linarith
  have hnormseq : ∀ k : ℕ, ‖zseq k‖ = 1 + 1 / (k + 1 : ℝ) := by
    intro k
    have hpos : (0 : ℝ) < 1 + 1 / (k + 1 : ℝ) := by positivity
    rw [hzseq]
    simp only [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hpos, hb, mul_one]
  have hmemseq : ∀ k : ℕ, zseq k ∈ U := by
    intro k
    show 1 < ‖zseq k‖
    rw [hnormseq k]
    have : (0 : ℝ) < 1 / (k + 1 : ℝ) := by positivity
    linarith
  have htend : Filter.Tendsto zseq Filter.atTop (𝓝 b) := by
    have h1 : Filter.Tendsto (fun k : ℕ => (1 + 1 / (k + 1 : ℝ) : ℝ)) Filter.atTop (𝓝 (1 + 0)) :=
      tendsto_const_nhds.add tendsto_one_div_add_atTop_nhds_zero_nat
    rw [add_zero] at h1
    have h2 : Filter.Tendsto (fun k : ℕ => (((1 + 1 / (k + 1 : ℝ) : ℝ)) : ℂ)) Filter.atTop
        (𝓝 (1 : ℂ)) := by
      have h3 := (Complex.continuous_ofReal.tendsto (1 : ℝ)).comp h1
      simpa [Function.comp_def] using h3
    simpa [hzseq] using h2.mul_const b
  -- the images converge to the boundary value
  have hFseq : ∀ k, F (zseq k) = extC zs p (zseq k) := fun k =>
    (extC_eq_ext hzs (hmemseq k)).symm
  have htendF : Filter.Tendsto (fun k => F (zseq k)) Filter.atTop (𝓝 (extC zs p b)) := by
    have hcont := (continuousOn_extC hzs hp).continuousWithinAt (x := b)
      (by show (1 : ℝ) ≤ ‖b‖; rw [hb])
    have hwithin : Filter.Tendsto zseq Filter.atTop (𝓝[{z : ℂ | 1 ≤ ‖z‖}] b) := by
      rw [tendsto_nhdsWithin_iff]
      refine ⟨htend, Filter.Eventually.of_forall fun k => ?_⟩
      show (1 : ℝ) ≤ ‖zseq k‖
      exact le_of_lt (hmemseq k)
    have hc := hcont.tendsto.comp hwithin
    simpa [hFseq, Function.comp_def] using hc
  -- but the continuous inverse forces the sequence to converge to `z₀`
  have hz₀img : F z₀ ∈ F '' U := ⟨z₀, hz₀, rfl⟩
  have hvalmem : extC zs p b ∈ F '' U := by rw [← hval]; exact hz₀img
  have hgz₀ : g (F z₀) = z₀ := hbij.injOn.leftInvOn_invFunOn hz₀
  have htendg : Filter.Tendsto (fun k => g (F (zseq k))) Filter.atTop (𝓝 (g (extC zs p b))) := by
    have hcw := hg.continuousWithinAt hvalmem
    have hwithin : Filter.Tendsto (fun k => F (zseq k)) Filter.atTop
        (𝓝[F '' U] (extC zs p b)) := by
      rw [tendsto_nhdsWithin_iff]
      exact ⟨htendF, Filter.Eventually.of_forall fun k => ⟨zseq k, hmemseq k, rfl⟩⟩
    exact hcw.tendsto.comp hwithin
  have hgseq : ∀ k, g (F (zseq k)) = zseq k := fun k =>
    hbij.injOn.leftInvOn_invFunOn (hmemseq k)
  rw [funext hgseq] at htendg
  have hlim : b = g (extC zs p b) := tendsto_nhds_unique htend htendg
  rw [← hval, hgz₀] at hlim
  rw [← hlim] at hz₀
  have : (1 : ℝ) < ‖b‖ := hz₀
  rw [hb] at this
  linarith

end LeanEval.ExtImage
