import GodelMonodromy.BoydClean.Reciprocal.NeedleRay
import GodelMonodromy.BoydClean.Reciprocal.HalisteLimit
import GodelMonodromy.BoydClean.Reciprocal.HalisteSlit

namespace BoydClean.Reciprocal
open Polynomial Set Filter Metric Real
open scoped Topology
noncomputable section

/-- A continuous choice in turns near any nonzero point, with the
prescribed lift at the point, including on the negative real axis. -/
theorem local_ray_lift {x : ℂ} {t : ℝ} (hx : x ≠ 0) (ht : OnRay x t) :
    ∃ s : ℂ → ℝ, ContinuousAt s x ∧ s x = t ∧ ∀ z, OnRay z (s z) := by
  let s := fun z : ℂ => t + (z / x).arg / (2 * π)
  refine ⟨s, ?_, by simp [s, div_self hx], fun z => ?_⟩
  · have h : x / x ∈ Complex.slitPlane := by simp [div_self hx]
    have hdiv : ContinuousAt (fun z : ℂ => z / x) x := continuousAt_id.div_const x
    have ha := (Complex.continuousAt_arg h).comp (f := fun z : ℂ => z / x) hdiv
    exact continuousAt_const.add (ha.div_const _)
  · change z = (‖z‖ : ℂ) * rayPoint (t + (z / x).arg / (2 * π))
    have hh : z / x = (‖z / x‖ : ℂ) * rayPoint ((z / x).arg / (2 * π)) := by
      rw [rayPoint, mul_div_cancel₀ _ (mul_pos two_pos pi_pos).ne', Complex.norm_mul_exp_arg_mul_I]
    have hn : ‖z‖ = ‖x‖ * ‖z / x‖ := by rw [← norm_mul, mul_div_cancel₀ _ hx]
    rw [hn, Complex.ofReal_mul, rayPoint_add, mul_mul_mul_comm, ← hh,
      ← show x = (‖x‖ : ℂ) * rayPoint t from ht, mul_div_cancel₀ _ hx]

theorem forward_landing {P : ℤ[X]} {f : ℂ → ℂ}
    (hf : DifferentiableOn ℂ f (slitDomain P)) (hb : BijOn f (slitDomain P) (ball 0 1))
    {x : ℂ} (hx : ‖x‖ ≥ 1 ∨ x ∈ radialCuts P) {t : ℝ} (ht : OnRay x t)
    {a b : ℝ} {V : Set ℂ} (ho : IsOpen V) (hv : ∀ u ∈ Icc a b, rayPoint u ∈ V)
    (h : ∀ s : ℂ → ℝ, Tendsto s (𝓝[slitDomain P] x) (𝓝 t) →
      (∀ᶠ z in 𝓝[slitDomain P] x, OnRay z (s z)) →
      ∃ u : ℂ → ℝ, (∀ᶠ z in 𝓝[slitDomain P] x, OnRay (f z) (u z)) ∧
        (∀ᶠ z in 𝓝[slitDomain P] x, |u z - s z| ≤ 1/2) ∧
        ∀ l : Filter ℂ, l ≤ 𝓝[slitDomain P] x → l.NeBot →
          ∀ v, Tendsto u l (𝓝 v) → v ∈ Icc a b) :
    ∀ᶠ z in 𝓝[slitDomain P] x, f z ∈ V := by
  have hn : x ∉ slitDomain P := by
    intro hz
    exact hx.elim (fun h => h.not_gt (by simpa [mem_ball] using hz.1)) hz.2
  obtain ⟨s, hs, hsx, hsr⟩ := local_ray_lift (x := x)
    (fun hx => hn (hx.symm ▸ zero_mem_slitDomain P)) ht
  have hst : Tendsto s (𝓝[slitDomain P] x) (𝓝 t) := by
    rw [← hsx]
    exact hs.continuousWithinAt
  obtain ⟨u, hu, hd, hlim⟩ := h s hst (Eventually.of_forall hsr)
  have hc : ∀ᶠ z in 𝓝[slitDomain P] x, u z ∈ Icc (t-2) (t+2) := by
    filter_upwards [hd, hst.eventually (ball_mem_nhds _ one_pos)] with z hz hz'
    rw [abs_le] at hz
    rw [Real.dist_eq, abs_lt] at hz'
    constructor <;> linarith
  apply mem_iff_ultrafilter.mpr
  intro l hl
  have hfront : x ∈ frontier (slitDomain P) :=
    ⟨mem_closure_iff_nhdsWithin_neBot.mpr (Filter.NeBot.mono inferInstance hl),
      fun h => hn (interior_subset h)⟩
  obtain ⟨v, _, ht'⟩ := (isCompact_Icc (a := t-2) (b := t+2)).ultrafilter_le_nhds'
    (l.map u) (show ∀ᶠ z in (l : Filter ℂ), u z ∈ Icc (t-2) (t+2) from hc.filter_mono hl)
  have ht'' : Tendsto u (l : Filter ℂ) (𝓝 v) := ht'
  have hh := hv v (hlim l hl inferInstance v ht'')
  have hm := (disk_map_boundary (isOpen_slitDomain P) hf hb hfront).mono_left hl
  have he : Tendsto f (l : Filter ℂ) (𝓝 (rayPoint v)) := by
    have hh' := (Complex.continuous_ofReal.continuousAt.tendsto.comp hm).mul
      (rayPoint_cont.continuousAt.tendsto.comp ht'')
    rw [Complex.ofReal_one, one_mul] at hh'
    exact hh'.congr' ((hu.filter_mono hl).mono fun _ hz => Eq.symm hz)
  exact he.eventually (ho.mem_nhds hh)

#print axioms forward_landing
end
end BoydClean.Reciprocal
