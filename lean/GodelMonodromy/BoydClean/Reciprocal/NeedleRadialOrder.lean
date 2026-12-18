import GodelMonodromy.BoydClean.Reciprocal.HalisteSchwarz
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
  let g := fun w : ℂ => f ((t : ℂ) * w)
  have hsub : MapsTo (fun w : ℂ => (t : ℂ) * w) U U :=
    fun _ h => m.scale_mem h ⟨ht, ht'.le⟩
  have hg : DifferentiableOn ℂ g U := m.diff.comp (by fun_prop) hsub
  have hg0 : g 0 = 0 := by simp [g, m.fixed]
  have hgd : deriv g 0 = deriv f 0 * (t : ℂ) := by
    have hm : HasDerivAt (fun w : ℂ => (t : ℂ) * w) t 0 := by
      simpa using (hasDerivAt_id' (0 : ℂ)).const_mul (t : ℂ)
    have hdf : HasDerivAt f (deriv f 0) ((t : ℂ) * 0) := by
      rw [mul_zero]
      exact (m.diff.differentiableAt (m.isOpen.mem_nhds m.zero)).hasDerivAt
    exact (hdf.comp 0 hm).deriv
  let q := dslope g 0 / dslope f 0
  have hn : ∀ x ∈ U, dslope f 0 x ≠ 0 := by
    intro x hx
    by_cases h : x = 0
    · simpa [h] using m.ne
    rw [dslope_of_ne _ h, slope_def_field, m.fixed, sub_zero, sub_zero]
    exact div_ne_zero (m.nonzero hx h) h
  have hq : DifferentiableOn ℂ q U :=
    ((Complex.differentiableOn_dslope (m.isOpen.mem_nhds m.zero)).mpr hg).div
      ((Complex.differentiableOn_dslope (m.isOpen.mem_nhds m.zero)).mpr m.diff) hn
  have hq0 : ‖q 0‖ = t := by
    simp [q, hgd, m.ne, abs_of_nonneg ht]
  have hmul {x : ℂ} (h : x ≠ 0) : q x = g x / f x := by
    simp only [q, Pi.div_apply, dslope_of_ne _ h, slope_def_field, m.fixed, hg0, sub_zero]
    exact div_div_div_cancel_right₀ h _ _
  have hle (x : ℂ) (hx : x ∈ U) : ‖q x‖ ≤ 1 := by
    by_cases h : x = 0
    · rw [h, hq0]; exact ht'.le
    rw [hmul h, norm_div, div_le_one (norm_pos_iff.mpr (m.nonzero hx h))]
    exact disk_map_compare m.isOpen (isBounded_ball.subset m.bounded) m.zero m.diff m.bij
      m.fixed m.ne hg hg0 (fun _ hw => (mem_ball_zero_iff.mp (m.bij.mapsTo (hsub hw))).le) hx
  have hlt : ‖q z‖ < 1 := by
    by_contra! h
    have hm : IsMaxOn (norm ∘ q) U z := fun x hx => (hle x hx).trans h
    have he := Complex.eqOn_of_isPreconnected_of_isMaxOn_norm
      (m.radial.isPathConnected m.zero).isConnected.isPreconnected m.isOpen hq hz hm
    have he0 : q 0 = q z := he m.zero
    rw [he0] at hq0
    linarith
  rw [hmul hne, norm_div, div_lt_one (norm_pos_iff.mpr (m.nonzero hz hne))] at hlt
  exact hlt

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
#print axioms BoydClean.Reciprocal.PolarMap.same_ray