import Mathlib.Analysis.Complex.RemovableSingularity
import Mathlib.Analysis.Complex.AbsMax

namespace BoydClean.Reciprocal
open Set Metric Filter
open scoped ComplexConjugate Topology
noncomputable section

variable {U : Set ℂ} {f : ℂ → ℂ} {x d : ℂ}

def reflected (f : ℂ → ℂ) (z : ℂ) := conj (f (conj z))

theorem reflected_deriv (h : HasDerivAt f d (conj x)) :
    HasDerivAt (reflected f) (conj d) x := by
  have hc : Tendsto (starRingEnd ℂ) (𝓝[≠] x) (𝓝[≠] (conj x)) := by
    refine tendsto_nhdsWithin_iff.mpr ⟨Complex.continuous_conj.continuousAt.continuousWithinAt, ?_⟩
    filter_upwards [self_mem_nhdsWithin] with z hz
    exact fun he => hz ((starRingEnd ℂ).injective he)
  rw [hasDerivAt_iff_tendsto_slope]
  have ht := (Complex.continuous_conj.tendsto d).comp (h.tendsto_slope.comp hc)
  apply ht.congr'
  filter_upwards with z
  simp [Function.comp_def, slope_def_field, reflected]

theorem rotate_disk_map (ho : IsOpen U) (hz : 0 ∈ U)
    (hf : DifferentiableOn ℂ f U) (hb : BijOn f U (ball 0 1))
    (h0 : f 0 = 0) (hd : deriv f 0 ≠ 0) :
    ∃ g : ℂ → ℂ, DifferentiableOn ℂ g U ∧ BijOn g U (ball 0 1) ∧ g 0 = 0 ∧
      deriv g 0 ≠ 0 ∧ deriv g 0 = (‖deriv g 0‖ : ℂ) := by
  let c : ℂ := (‖deriv f 0‖ : ℂ) / deriv f 0
  have hn : ‖c‖ = 1 := by
    unfold c
    rw [norm_div, Complex.norm_real, Real.norm_eq_abs,
      abs_of_nonneg (norm_nonneg _), div_self (norm_ne_zero_iff.mpr hd)]
  have hc := norm_ne_zero_iff.mp (hn.trans_ne one_ne_zero)
  let g : ℂ → ℂ := fun z => c * f z
  have hg : deriv g 0 = (‖deriv f 0‖ : ℂ) := by
    rw [show deriv g 0 = c * deriv f 0 from
      ((hf.differentiableAt (ho.mem_nhds hz)).hasDerivAt.const_mul c).deriv]
    exact div_mul_cancel₀ _ hd
  refine ⟨g, (differentiableOn_const _).mul hf, ⟨?_, ?_, ?_⟩, by simp [g, h0], ?_, ?_⟩
  · intro z hz'
    simpa [g, mem_ball, dist_zero_right, norm_mul, hn] using hb.mapsTo hz'
  · intro z hz' w hw' he
    exact hb.injOn hz' hw' (mul_left_cancel₀ hc he)
  · intro y hy
    have hm : y / c ∈ ball (0 : ℂ) 1 := by
      simpa [mem_ball, dist_zero_right, norm_div, hn] using hy
    obtain ⟨z, hz', he⟩ := hb.surjOn hm
    exact ⟨z, hz', by rw [show g z = c * f z from rfl, he, mul_div_cancel₀ _ hc]⟩
  · rw [hg]
    exact Complex.ofReal_ne_zero.mpr (norm_ne_zero_iff.mpr hd)
  · rw [hg, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (norm_nonneg _)]

theorem reflected_disk_map (ho : IsOpen U) (hz : 0 ∈ U)
    (hs : ∀ z ∈ U, conj z ∈ U)
    (hf : DifferentiableOn ℂ f U) (hb : BijOn f U (ball 0 1))
    (h0 : f 0 = 0) (hd : deriv f 0 = (‖deriv f 0‖ : ℂ)) :
    DifferentiableOn ℂ (reflected f) U ∧ MapsTo (reflected f) U (ball 0 1) ∧
    reflected f 0 = 0 ∧ deriv (reflected f) 0 = deriv f 0 := by
  have hd' (z : ℂ) (h : z ∈ U) :=
    reflected_deriv (x := z) (hf.differentiableAt (ho.mem_nhds (hs z h))).hasDerivAt
  refine ⟨fun z h => (hd' z h).differentiableAt.differentiableWithinAt, ?_,
    by simp [reflected, h0], ?_⟩
  · intro z h
    simpa [reflected, mem_ball, dist_zero_right] using hb.mapsTo (hs z h)
  · rw [(hd' 0 hz).deriv, map_zero, hd, Complex.conj_ofReal]

end
end BoydClean.Reciprocal
#print axioms BoydClean.Reciprocal.rotate_disk_map
#print axioms BoydClean.Reciprocal.reflected_disk_map