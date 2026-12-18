import Boyd.Reciprocal.HalisteSchwarz
import Mathlib.Analysis.Convex.PathConnected
import Mathlib.Analysis.SpecialFunctions.Complex.Arg

namespace BoydClean.Reciprocal
open Set Metric Filter
open scoped ComplexConjugate Topology
noncomputable section

/-- A disk parametrization of a bounded starlike domain, normalized at zero. -/
structure PolarMap (U : Set ℂ) (f : ℂ → ℂ) : Prop where
  isOpen : IsOpen U
  zero : 0 ∈ U
  bounded : U ⊆ ball 0 1
  radial : StarConvex ℝ (0 : ℂ) U
  symmetric : ∀ z ∈ U, conj z ∈ U
  diff : DifferentiableOn ℂ f U
  bij : BijOn f U (ball 0 1)
  fixed : f 0 = 0
  ne : deriv f 0 ≠ 0
  positive : deriv f 0 = (‖deriv f 0‖ : ℂ)
  reflection : ∀ z ∈ U, f (conj z) = conj (f z)

namespace PolarMap
variable {U : Set ℂ} {f : ℂ → ℂ} (m : PolarMap U f) {z w : ℂ}

include m

theorem scale_mem (hz : z ∈ U) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) :
    (t : ℂ) * z ∈ U := by
  simpa [Complex.real_smul] using m.radial hz (sub_nonneg.mpr ht.2) ht.1 (sub_add_cancel 1 t)

theorem nonzero (hz : z ∈ U) (hne : z ≠ 0) : f z ≠ 0 :=
  fun h => hne (m.bij.injOn hz m.zero (h.trans m.fixed.symm))

theorem radial_lt (hz : z ∈ U) (hne : z ≠ 0) {t : ℝ} (ht : 0 ≤ t) (ht' : t < 1) :
    ‖f ((t : ℂ) * z)‖ < ‖f z‖ := by
  let s (w : ℂ) := (t : ℂ) * w
  have hs : MapsTo s U U := fun _ h => m.scale_mem h ⟨ht, ht'.le⟩
  obtain ⟨q, hq, hm, hq0, he, hdq⟩ := disk_reparametrize m.isOpen
    (m.radial.isPathConnected m.zero).isConnected.isPreconnected m.zero m.diff m.bij
    m.fixed m.ne (m.diff.comp (by unfold s; fun_prop) hs)
    (by simp [s, m.fixed]) (fun _ hw => ball_subset_closedBall (m.bij.mapsTo (hs hw)))
  have hscale : deriv (f ∘ s) 0 = deriv f 0 * (t : ℂ) := by
    have hds : HasDerivAt s t 0 := by
      simpa [s] using (hasDerivAt_id' (0 : ℂ)).const_mul (t : ℂ)
    have hdf : HasDerivAt f (deriv f 0) (s 0) := by
      simpa [s] using (m.diff.differentiableAt (m.isOpen.mem_nhds m.zero)).hasDerivAt
    exact (hdf.comp 0 hds).deriv
  have hq' : deriv q 0 = t := (mul_left_inj' m.ne).mp (by rwa [hscale, mul_comm (deriv f 0)] at hdq)
  have hw := m.bij.mapsTo hz
  have hlt : ‖dslope q 0 (f z)‖ < 1 := by
    apply lt_of_le_of_ne (disk_dslope_le hq hm hq0 hw)
    intro heq
    have hd := disk_dslope_eq hq hm hq0 hw heq hw
    rw [hd, hq', Complex.norm_real, Real.norm_of_nonneg ht] at heq
    exact ht'.ne heq
  have hg : f z * dslope q 0 (f z) = f (s z) := by
    simpa [hq0, show q (f z) = f (s z) from he hz] using sub_smul_dslope q 0 (f z)
  change ‖f (s z)‖ < ‖f z‖
  rw [← hg, norm_mul]
  exact mul_lt_of_lt_one_right (norm_pos_iff.mpr (m.nonzero hz hne)) hlt

theorem same_ray (hz : z ∈ U) (hw : w ∈ U) (he : ‖f z‖ = ‖f w‖)
    (ha : z.arg = w.arg) : z = w := by
  suffices h : ∀ {a b : ℂ}, a ∈ U → b ∈ U → ‖f a‖ = ‖f b‖ → a.arg = b.arg → ¬ ‖a‖ < ‖b‖ from
    Complex.ext_norm_arg (le_antisymm (not_lt.mp (h hw hz he.symm ha.symm))
      (not_lt.mp (h hz hw he ha))) ha
  intro a b _ hb he' ha' hlt
  have hp := lt_of_le_of_lt (norm_nonneg _) hlt
  have hk := m.radial_lt hb (norm_pos_iff.mp hp) (div_nonneg (norm_nonneg a) hp.le)
    ((div_lt_one hp).mpr hlt)
  have he'' : ((‖a‖ / ‖b‖ : ℝ) : ℂ) * b = a := by
    calc _ = ((‖a‖ / ‖b‖ : ℝ) : ℂ) * ((‖b‖ : ℂ) * Complex.exp (b.arg * Complex.I)) := by
              rw [Complex.norm_mul_exp_arg_mul_I]
      _ = a := by
        rw [← mul_assoc, Complex.ofReal_div, div_mul_cancel₀ _ (Complex.ofReal_ne_zero.mpr hp.ne'),
          ← ha', Complex.norm_mul_exp_arg_mul_I]
  rw [he'', he'] at hk
  exact lt_irrefl _ hk

end PolarMap
end
end BoydClean.Reciprocal
