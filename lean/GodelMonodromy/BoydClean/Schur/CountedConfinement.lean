import GodelMonodromy.BoydClean.Schur.Confinement

namespace BoydClean

open Polynomial

noncomputable section

theorem map_dilate (ρ : ℝ) (u : ℝ[X]) :
    (dilate ρ u).map (algebraMap ℝ ℂ) = onRadius (u.map (algebraMap ℝ ℂ)) ρ := by
  rw [dilate, onRadius, Polynomial.map_comp, Polynomial.map_mul, Polynomial.map_C,
    Polynomial.map_X, Complex.coe_algebraMap]

theorem complexRoots_dilate (u : ℝ[X]) {ρ : ℝ} (hρ : ρ ≠ 0) :
    complexRoots (dilate ρ u) = (complexRoots u).map fun a => (ρ : ℂ)⁻¹ * a := by
  have hρ' : IsUnit (ρ : ℂ) := isUnit_iff_ne_zero.mpr (by exact_mod_cast hρ)
  have e : (dilate ρ u).map (algebraMap ℝ ℂ) =
      (u.map (algebraMap ℝ ℂ)).comp (C (ρ : ℂ) * X + C 0) := by
    rw [map_dilate, onRadius, C_0, add_zero]
  rw [complexRoots, e, roots_comp_C_mul_X_add_C _ _ _ hρ', complexRoots, Ring.inverse_eq_inv]
  simp only [sub_zero]

theorem insideCount_dilate (u : ℝ[X]) {ρ : ℝ} (hρ : 0 < ρ) :
    insideCount (dilate ρ u) = countInDisc (u.map (algebraMap ℝ ℂ)) ρ := by
  rw [insideCount_def, countInDisc_map, complexRoots_dilate u hρ.ne', Multiset.filter_map,
    Multiset.card_map]
  congr 2
  funext a
  have hn : ‖((ρ : ℂ)⁻¹ * a)‖ = ‖a‖ / ρ := by
    rw [norm_mul, norm_inv, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hρ, inv_mul_eq_div]
  simp only [Function.comp_apply, hn, div_lt_one hρ]

theorem noRootOnCircle_dilate_iff (u : ℝ[X]) {ρ : ℝ} (hρ : 0 < ρ) :
    NoRootOnCircle (dilate ρ u) ↔ NoRootOnCircleOfRadius u ρ := by
  have hρ' : (ρ : ℂ) ≠ 0 := by exact_mod_cast hρ.ne'
  have hn : ∀ z : ℂ, ‖(ρ : ℂ) * z‖ = ρ * ‖z‖ := fun z => by
    rw [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hρ]
  constructor
  · intro h z hz hzρ
    refine h ((ρ : ℂ)⁻¹ * z) ?_ ?_
    · rw [aeval_dilate, ← mul_assoc, mul_inv_cancel₀ hρ', one_mul, hz]
    · rw [norm_mul, norm_inv, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hρ, hzρ,
        inv_mul_cancel₀ hρ.ne']
  · intro h z hz hz1
    refine h ((ρ : ℂ) * z) (by rw [← aeval_dilate, hz]) ?_
    rw [hn, hz1, mul_one]

theorem dilate_ne_zero_of_noRootOnCircle {u : ℝ[X]} {ρ : ℝ}
    (h : NoRootOnCircle (dilate ρ u)) : dilate ρ u ≠ 0 := by
  intro h0
  exact h 1 (by rw [h0, map_zero]) (by simp)

theorem countInDisc_eq_chainInside {u : ℝ[X]} {ρ : ℝ} (hρ : 0 < ρ)
    (hc : NoRootOnCircleOfRadius u ρ)
    (hγ : ∀ j < u.natDegree, chainParam (dilate ρ u) j ^ 2 ≠ 1) :
    countInDisc (u.map (algebraMap ℝ ℂ)) ρ = chainInside (dilate ρ u) u.natDegree := by
  have hc' := (noRootOnCircle_dilate_iff u hρ).mpr hc
  have hd := natDegree_dilate_eq hρ.ne' u
  rw [← insideCount_dilate u hρ, ← hd]
  exact (inertia (dilate_ne_zero_of_noRootOnCircle hc') hc' (hd ▸ hγ)).1

theorem countInDisc_add_countInAnnulus {u : ℝ[X]} {ρ₁ ρ₂ : ℝ} (h₁₂ : ρ₁ ≤ ρ₂)
    (hc : NoRootOnCircleOfRadius u ρ₁) :
    countInDisc (u.map (algebraMap ℝ ℂ)) ρ₁ + countInAnnulus u ρ₁ ρ₂ =
      countInDisc (u.map (algebraMap ℝ ℂ)) ρ₂ := by
  have hsplit := Multiset.filter_add_not (fun z : ℂ => ‖z‖ < ρ₁)
    ((complexRoots u).filter fun z => ‖z‖ < ρ₂)
  rw [Multiset.filter_filter, Multiset.filter_filter] at hsplit
  rw [countInDisc_map, countInDisc_map, countInAnnulus, ← hsplit, Multiset.card_add]
  congr 2
  · apply Multiset.filter_congr
    intro z _
    have f : ‖z‖ < ρ₁ → ‖z‖ < ρ₂ := fun h => lt_of_lt_of_le h h₁₂
    tauto
  · apply Multiset.filter_congr
    intro z hz
    have hne := hc z (aeval_eq_zero_of_mem_complexRoots hz)
    have f : ¬ ‖z‖ < ρ₁ ↔ ρ₁ < ‖z‖ :=
      ⟨fun h => lt_of_le_of_ne (not_lt.mp h) (Ne.symm hne), fun h => not_lt.mpr h.le⟩
    tauto

theorem countInAnnulus_add_chainInside {u : ℝ[X]} {ρ₁ ρ₂ : ℝ} (h₁ : 0 < ρ₁) (h₁₂ : ρ₁ ≤ ρ₂)
    (hc₁ : NoRootOnCircleOfRadius u ρ₁) (hc₂ : NoRootOnCircleOfRadius u ρ₂)
    (hγ₁ : ∀ j < u.natDegree, chainParam (dilate ρ₁ u) j ^ 2 ≠ 1)
    (hγ₂ : ∀ j < u.natDegree, chainParam (dilate ρ₂ u) j ^ 2 ≠ 1) :
    countInAnnulus u ρ₁ ρ₂ + chainInside (dilate ρ₁ u) u.natDegree =
      chainInside (dilate ρ₂ u) u.natDegree := by
  rw [← countInDisc_eq_chainInside h₁ hc₁ hγ₁,
    ← countInDisc_eq_chainInside (lt_of_lt_of_le h₁ h₁₂) hc₂ hγ₂,
    ← countInDisc_add_countInAnnulus h₁₂ hc₁, add_comm]

theorem roots_in_two_annuli {u : ℝ[X]} {ρ₀ ρ₁ ρ₂ : ℝ} (h₀ : 0 < ρ₀) (h₀₁ : ρ₀ ≤ ρ₁)
    (h₁₂ : ρ₁ ≤ ρ₂)
    (hc₀ : NoRootOnCircleOfRadius u ρ₀) (hc₁ : NoRootOnCircleOfRadius u ρ₁)
    (hc₂ : NoRootOnCircleOfRadius u ρ₂)
    (hγ₀ : ∀ j < u.natDegree, chainParam (dilate ρ₀ u) j ^ 2 ≠ 1)
    (hγ₁ : ∀ j < u.natDegree, chainParam (dilate ρ₁ u) j ^ 2 ≠ 1)
    (hγ₂ : ∀ j < u.natDegree, chainParam (dilate ρ₂ u) j ^ 2 ≠ 1)
    {r s t : ℕ} (hr : chainInside (dilate ρ₀ u) u.natDegree = r)
    (hs : chainInside (dilate ρ₁ u) u.natDegree = r + s)
    (ht : chainInside (dilate ρ₂ u) u.natDegree = r + s + t) :
    countInDisc (u.map (algebraMap ℝ ℂ)) ρ₀ = r ∧ countInAnnulus u ρ₀ ρ₁ = s ∧
      countInAnnulus u ρ₁ ρ₂ = t := by
  have h₁ : 0 < ρ₁ := lt_of_lt_of_le h₀ h₀₁
  have a1 := countInAnnulus_add_chainInside h₀ h₀₁ hc₀ hc₁ hγ₀ hγ₁
  have a2 := countInAnnulus_add_chainInside h₁ h₁₂ hc₁ hc₂ hγ₁ hγ₂
  refine ⟨by rw [countInDisc_eq_chainInside h₀ hc₀ hγ₀, hr], by omega, by omega⟩

theorem rootsInAnnulus_iff_countInAnnulus {u : ℝ[X]} (hu : u ≠ 0) {ρIn ρOut : ℝ} :
    RootsInAnnulus u ρIn ρOut ↔ countInAnnulus u ρIn ρOut = u.natDegree := by
  rw [countInAnnulus, ← card_roots_map_complex u]
  constructor
  · intro h
    rw [Multiset.filter_eq_self.mpr fun z hz => h z ((mem_complexRoots_iff hu).mp hz)]
    rfl
  · intro h z hz
    have hall := Multiset.eq_of_le_of_card_le (Multiset.filter_le _ _) h.ge
    exact Multiset.filter_eq_self.mp hall z ((mem_complexRoots_iff hu).mpr hz)

theorem confined_iff_counted {u : ℝ[X]} {n : ℕ} (hn : 1 ≤ n) {ρIn ρOut : ℝ} :
    (u.natDegree = n ∧ RootsInAnnulus u ρIn ρOut) ↔
      (u.natDegree = n ∧ countInAnnulus u ρIn ρOut = n) := by
  refine and_congr_right fun hd => ?_
  have hu : u ≠ 0 := by
    rintro rfl
    rw [natDegree_zero] at hd
    omega
  rw [rootsInAnnulus_iff_countInAnnulus hu, hd]

theorem norm_lt_of_dilate_chainInside_eq {ρ : ℝ} (hρ : 0 < ρ) {u : ℝ[X]} (hu : dilate ρ u ≠ 0)
    (h : chainInside (dilate ρ u) (dilate ρ u).natDegree = (dilate ρ u).natDegree)
    {z : ℂ} (hz : aeval z u = 0) : ‖z‖ < ρ :=
  norm_lt_of_dilate_rootsInDisc hρ (rootsInDisc_of_chainInside_eq hu h) hz

end

end BoydClean
