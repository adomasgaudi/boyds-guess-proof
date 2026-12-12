-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/ExtSurj.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib
import Vendor.MlgrahamDimitrov.ExtProper

/-!
# Everything far away is in the image

The image `W = F({|z| > 1})` is open; **and it is closed in `{|w| > M}`** once `M` exceeds the
boundary values, by the properness bound: a sequence `F(zₙ) → w` has `‖zₙ‖` bounded, so a
subsequence converges, and the limit either lies in the open exterior — giving `w ∈ W` — or on the
unit circle, which would make `‖w‖` a boundary value and hence `< M`.

`{|w| > M}` is connected (it is the image of `(M,∞) × 𝕊¹` under `(t,u) ↦ t·u`), so a non-empty
clopen subset is everything. Hence the **omitted set is bounded**, and therefore compact — which is
what the Faber estimate needs.
-/

open Set Metric Complex Filter
open scoped Topology

namespace LeanEval.ExtSurj

open LeanEval.CircleProduct LeanEval.Starlike LeanEval.ExtImage LeanEval.ExtProper

variable {n : ℕ} {zs : Fin n → ℂ} {p : Fin n → ℝ}

/-- The complement of a closed ball in `ℂ` is connected. -/
theorem isConnected_far {M : ℝ} (hM : 0 < M) : IsConnected {z : ℂ | M < ‖z‖} := by
  have hrank : 1 < Module.rank ℝ ℂ := by
    rw [Complex.rank_real_complex]
    norm_num
  have hsphere : IsConnected (sphere (0 : ℂ) 1) := isConnected_sphere hrank 0 zero_le_one
  have hIoi : IsConnected (Ioi M) := isConnected_Ioi
  have hprod : IsConnected ((Ioi M) ×ˢ (sphere (0 : ℂ) 1)) := hIoi.prod hsphere
  have hcont : Continuous fun q : ℝ × ℂ => (q.1 : ℂ) * q.2 := by fun_prop
  have himg := hprod.image _ hcont.continuousOn
  convert himg using 1
  ext z
  constructor
  · intro hz
    have hz' : M < ‖z‖ := hz
    have hz0 : z ≠ 0 := by
      intro h
      rw [h, norm_zero] at hz'
      linarith
    refine ⟨(‖z‖, z / (‖z‖ : ℂ)), ⟨hz', ?_⟩, ?_⟩
    · simp only [mem_sphere_iff_norm, sub_zero, norm_div, Complex.norm_real, Real.norm_eq_abs,
        abs_of_pos (norm_pos_iff.mpr hz0)]
      field_simp
    · have hne : ((‖z‖ : ℝ) : ℂ) ≠ 0 := by
        simpa using norm_ne_zero_iff.mpr hz0
      field_simp
  · rintro ⟨⟨t, u⟩, ⟨ht, hu⟩, rfl⟩
    have htm : M < t := ht
    have hu1 : ‖u‖ = 1 := by simpa [mem_sphere_iff_norm] using hu
    show M < ‖(t : ℂ) * u‖
    rw [norm_mul, Complex.norm_real, Real.norm_eq_abs, hu1, mul_one,
      abs_of_pos (lt_trans hM htm)]
    exact htm

/-- **Everything beyond the boundary values is in the image.** -/
theorem far_subset_image (hzs : ∀ j, ‖zs j‖ = 1) (hp : ∀ j, 0 < p j) (hsum : ∑ j, p j = 2)
    {M : ℝ} (hM : 0 < M) (hbnd : ∀ b : ℂ, ‖b‖ = 1 → ‖extC zs p b‖ < M)
    (hbig : ∃ z : ℂ, 1 < ‖z‖ ∧ M < ‖ext zs p z‖) :
    {w : ℂ | M < ‖w‖} ⊆ ext zs p '' {z : ℂ | 1 < ‖z‖} := by
  have hp' : ∀ j, 0 ≤ p j := fun j => (hp j).le
  set U : Set ℂ := {z : ℂ | 1 < ‖z‖} with hU
  set V : Set ℂ := {w : ℂ | M < ‖w‖} with hV
  set W : Set ℂ := ext zs p '' U with hW
  have hWo : IsOpen W :=
    LeanEval.HoloInverse.isOpen_image isOpen_exterior (differentiableOn_ext hzs)
      (LeanEval.Univalent.injOn_ext (p := p) hzs hp hsum) isOpen_exterior (subset_refl _)
  have hVc : IsPreconnected V := (isConnected_far hM).isPreconnected
  refine hVc.subset_of_closure_inter_subset hWo ?_ ?_
  · obtain ⟨z, hz, hzM⟩ := hbig
    exact ⟨ext zs p z, hzM, ⟨z, hz, rfl⟩⟩
  · rintro w ⟨hwcl, hwV⟩
    have hwM : M < ‖w‖ := hwV
    -- a sequence in the image converging to `w`
    obtain ⟨zsq, hzsq, hlim⟩ := mem_closure_iff_seq_limit.mp hwcl
    choose zpre hzpre hzval using hzsq
    -- the preimages are bounded
    obtain ⟨R, hR1, hRbig⟩ := norm_ext_large (p := p) hzs hp' hsum
      (show (0:ℝ) < ‖w‖ + 1 by positivity)
    have hbound : ∀ᶠ k in atTop, ‖zpre k‖ < R := by
      have hnormlim : Filter.Tendsto (fun k => ‖ext zs p (zpre k)‖) atTop (𝓝 ‖w‖) := by
        have : Filter.Tendsto (fun k => zsq k) atTop (𝓝 w) := hlim
        exact (continuous_norm.tendsto w).comp (by simpa [hzval] using this)
      have hev : ∀ᶠ k in atTop, ‖ext zs p (zpre k)‖ < ‖w‖ + 1 := by
        have := hnormlim.eventually (eventually_lt_nhds (by linarith : ‖w‖ < ‖w‖ + 1))
        exact this
      filter_upwards [hev] with k hk
      by_contra hcon
      push_neg at hcon
      exact absurd (hRbig (zpre k) hcon) (not_lt.mpr (le_of_lt hk))
    -- extract a convergent subsequence in the compact annulus
    obtain ⟨k₀, hk₀⟩ := eventually_atTop.mp hbound
    set A : Set ℂ := {z : ℂ | 1 ≤ ‖z‖ ∧ ‖z‖ ≤ R} with hA
    have hAcpt : IsCompact A := by
      have : A = closedBall (0 : ℂ) R \ ball (0 : ℂ) 1 := by
        ext z
        simp only [hA, mem_setOf_eq, mem_diff, mem_closedBall, mem_ball, dist_zero_right,
          not_lt]
        tauto
      rw [this]
      exact (isCompact_closedBall 0 R).diff isOpen_ball
    have hmemA : ∀ k, zpre (k₀ + k) ∈ A := by
      intro k
      exact ⟨le_of_lt (hzpre (k₀ + k)), le_of_lt (hk₀ (k₀ + k) (by omega))⟩
    obtain ⟨zstar, hzstar, ⟨ns, hns, htend⟩⟩ := hAcpt.tendsto_subseq hmemA
    -- the limit
    have hcontC := continuousOn_extC (p := p) hzs hp
    have hvals : ∀ k, ext zs p (zpre k) = extC zs p (zpre k) := fun k =>
      (extC_eq_ext hzs (hzpre k)).symm
    have hsub : Filter.Tendsto (fun k => extC zs p (zpre (k₀ + ns k))) atTop
        (𝓝 (extC zs p zstar)) := by
      have hwithin : Filter.Tendsto (fun k => zpre (k₀ + ns k)) atTop
          (𝓝[{z : ℂ | 1 ≤ ‖z‖}] zstar) := by
        rw [tendsto_nhdsWithin_iff]
        exact ⟨htend, Filter.Eventually.of_forall fun k => (hmemA (ns k)).1⟩
      have hcw := hcontC.continuousWithinAt (x := zstar) hzstar.1
      simpa [Function.comp_def] using hcw.tendsto.comp hwithin
    have hsub2 : Filter.Tendsto (fun k => extC zs p (zpre (k₀ + ns k))) atTop (𝓝 w) := by
      have hshift : Filter.Tendsto (fun k => zsq (k₀ + ns k)) atTop (𝓝 w) :=
        hlim.comp (by
          refine tendsto_atTop_atTop.mpr fun c => ⟨c, fun k hk => ?_⟩
          exact le_trans hk (le_trans (hns.le_apply) (Nat.le_add_left _ _)))
      simpa [← hzval, hvals] using hshift
    have hweq : extC zs p zstar = w := tendsto_nhds_unique hsub hsub2
    -- the limit cannot be on the unit circle
    rcases eq_or_lt_of_le hzstar.1 with heq | hlt
    · exact absurd (hweq ▸ hbnd zstar heq.symm) (not_lt.mpr (le_of_lt hwM))
    · exact ⟨zstar, hlt, by rw [← hweq, extC_eq_ext hzs hlt]⟩

end LeanEval.ExtSurj
