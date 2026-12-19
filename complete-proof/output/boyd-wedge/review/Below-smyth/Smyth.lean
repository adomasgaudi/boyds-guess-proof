import Mathlib.Analysis.Polynomial.MahlerMeasure
import GodelMonodromy.BoydClean.Rows.Smyth.Core
import GodelMonodromy.BoydClean.Rows.NonUnit
import GodelMonodromy.BoydClean.Basic.ComplexEval
import GodelMonodromy.BoydTeam.T1.NoUnimodular

/-!
# Smyth's Mahler-measure lower bound

This module connects the project's formal-power-series proof of Smyth's
coefficient inequalities to Mathlib's Mahler measure and its root product.
-/

open Polynomial
open scoped PowerSeries

namespace BelowSmyth

noncomputable section

open BoydClean

/-- The plastic number, constructed by the intermediate value theorem. -/
abbrev theta : ℝ := plastic

theorem theta_unique : ∃! t : ℝ, 1 < t ∧ t ^ 3 = t + 1 :=
  ⟨theta, ⟨plastic_gt_one, plastic_cube⟩, fun _ ht => eq_plastic ht.2⟩

/-- The root-product definition of complex Mahler measure, with multiplicity. -/
def mahler (p : ℂ[X]) : ℝ :=
  ‖p.leadingCoeff‖ * (p.roots.map (fun z => max 1 ‖z‖)).prod

theorem mahler_eq_mathlib (p : ℂ[X]) : mahler p = p.mahlerMeasure :=
  (Polynomial.mahlerMeasure_eq_leadingCoeff_mul_prod_roots p).symm

private theorem prod_max_one_norm_eq_outside (s : Multiset ℂ) :
    (s.map (fun z => max 1 ‖z‖)).prod =
      ((s.filter (fun z => 1 < ‖z‖)).map (fun z => ‖z‖)).prod := by
  induction s using Multiset.induction_on with
  | empty => simp
  | cons z s ih =>
    by_cases hz : 1 < ‖z‖
    · simp [hz, max_eq_right hz.le, ih]
    · simp [hz, max_eq_left (le_of_not_gt hz), ih]

theorem mahler_eq_exp_logMahler {P : ℤ[X]} (hm : P.Monic) :
    mahler (P.map (algebraMap ℤ ℂ)) = Real.exp (logMahler P) := by
  have h := exp_neg_logMahler P
  rw [Real.exp_neg, Multiset.prod_map_inv] at h
  rw [mahler, (hm.map (algebraMap ℤ ℂ)).leadingCoeff, norm_one, one_mul,
    prod_max_one_norm_eq_outside]
  exact (inv_injective h).symm

/-- The normalized quotient is a nonconstant series over the integers. -/
theorem integer_quotient {P : ℤ[X]} (hm : P.Monic) (hu : IsUnit (P.coeff 0))
    (hn : ¬ Reciprocal P) :
    ∃ F : ℤ⟦X⟧,
      F * (P.reverse : ℤ⟦X⟧) = PowerSeries.C (P.coeff 0) * (P : ℤ⟦X⟧) ∧
      PowerSeries.coeff 0 F = 1 ∧ ∃ n : ℕ, 1 ≤ n ∧ 1 ≤ |PowerSeries.coeff n F| ∧
        ∀ j : ℕ, 0 < j → j < n → PowerSeries.coeff j F = 0 := by
  refine ⟨recipRatio P, recipRatio_mul_reverse hm,
    (PowerSeries.coeff_zero_eq_constantCoeff_apply _).trans (constantCoeff_recipRatio hu),
    firstIndex P, one_le_firstIndex hm hu hn, Int.one_le_abs (firstCoeff_ne_zero hm hu hn), ?_⟩
  intro j hj hjn
  have h := PowerSeries.coeff_of_lt_order_toNat
    (φ := recipRatio P - 1) j hjn
  simpa [map_sub, PowerSeries.coeff_one, Nat.ne_of_gt hj] using h

/-- The signed interior and reflected exterior Blaschke products give the quotient. -/
theorem blaschke_quotient {P : ℤ[X]} (hP : CircleFreeUnit P) :
    SchurTriple (recipRatio P) (blaschkeOut P) (blaschkeIn P)
      ((mahler (P.map (algebraMap ℤ ℂ)))⁻¹) := by
  rw [mahler_eq_exp_logMahler hP.monic, ← Real.exp_neg]
  exact schurTriple_of_unit hP

/-- Smyth's two coefficient cases give the cubic for the inverse measure. -/
theorem inverse_mahler_cubic {P : ℤ[X]} (hP : CircleFreeUnit P) (hn : ¬ Reciprocal P) :
    let c := (mahler (P.map (algebraMap ℤ ℂ)))⁻¹
    c ^ 3 + c ^ 2 ≤ 1 := by
  exact smyth_core (blaschke_quotient hP)
    (by rw [mahler_eq_exp_logMahler hP.monic, ← Real.exp_neg]; exact Real.exp_pos _)
    ⟨firstIndex P, one_le_firstIndex hP.monic hP.unit hn,
      firstCoeff_ne_zero hP.monic hP.unit hn⟩

private theorem noCircleRoot {P : ℤ[X]} (hm : P.Monic) (hi : Irreducible P)
    (h0 : P.coeff 0 ≠ 0) (hn : ¬ Reciprocal P) : NoCircleRoot P := by
  intro z hz hnorm
  have hroot : aeval z P = 0 := (mem_aroots.mp hz).2
  have hrev : aeval z P.reverse = 0 := by
    rw [aeval_reverse_of_norm_eq_one P hnorm, hroot, map_zero, mul_zero]
  exact hn (BoydTeam.T1.reciprocal_of_common_root hm hi h0 hroot hrev)

/-- Smyth's bound for a nonzero algebraic integer given by its minimal polynomial. -/
theorem smyth_mahler {P : ℤ[X]} (hm : P.Monic) (hi : Irreducible P)
    (h0 : P.coeff 0 ≠ 0) (hn : ¬ Reciprocal P) :
    theta ≤ mahler (P.map (algebraMap ℤ ℂ)) := by
  by_cases hu : IsUnit (P.coeff 0)
  · have hc := inverse_mahler_cubic ⟨hm, hu, noCircleRoot hm hi h0 hn⟩ hn
    set M := mahler (P.map (algebraMap ℤ ℂ))
    change (M⁻¹) ^ 3 + (M⁻¹) ^ 2 ≤ 1 at hc
    have hM : 0 < M := by
      change 0 < mahler (P.map (algebraMap ℤ ℂ))
      rw [mahler_eq_exp_logMahler hm]
      exact Real.exp_pos _
    have h3 : (M⁻¹) ^ 3 * M ^ 3 = 1 := by field_simp
    have h2 : (M⁻¹) ^ 2 * M ^ 3 = M := by field_simp
    apply plastic_le_of_cubic hM.le
    nlinarith [mul_le_mul_of_nonneg_right hc (pow_nonneg hM.le 3)]
  · calc
      theta ≤ 2 := by linarith [plastic_lt]
      _ ≤ |(P.coeff 0 : ℝ)| := two_le_abs_of_not_isUnit h0 hu
      _ ≤ mahler (P.map (algebraMap ℤ ℂ)) := by
        rw [abs_coeff_zero_eq_prod hm, mahler, (hm.map (algebraMap ℤ ℂ)).leadingCoeff,
          norm_one, one_mul]
        exact Multiset.prod_map_le_prod_map₀ _ _ (fun _ _ => norm_nonneg _)
          (fun _ _ => le_max_right _ _)

theorem smyth_mahler_mathlib {P : ℤ[X]} (hm : P.Monic) (hi : Irreducible P)
    (h0 : P.coeff 0 ≠ 0) (hn : ¬ Reciprocal P) :
    theta ≤ (P.map (algebraMap ℤ ℂ)).mahlerMeasure := by
  rw [← mahler_eq_mathlib]
  exact smyth_mahler hm hi h0 hn

/-- The project statement required at the below-nine endpoint. -/
theorem smythMahler {P : ℤ[X]} (hP : Admissible P) (hn : ¬ Reciprocal P) :
    plastic ≤ Real.exp (logMahler P) := by
  rw [← mahler_eq_exp_logMahler hP.monic]
  exact smyth_mahler hP.monic hP.irred hP.coeff0 hn

end

end BelowSmyth

#check @BelowSmyth.theta_unique
#check @BelowSmyth.mahler_eq_mathlib
#check @BelowSmyth.mahler_eq_exp_logMahler
#check @BelowSmyth.integer_quotient
#check @BelowSmyth.blaschke_quotient
#check @BoydClean.IsSchur.abs_coeff_le_one_sub_sq
#check @BoydClean.SchurTriple.coeff_zero_h
#check @BoydClean.smyth_regular
#check @BoydClean.smyth_irregular
#check @BelowSmyth.inverse_mahler_cubic
#check @BelowSmyth.smyth_mahler
#check @BelowSmyth.smyth_mahler_mathlib
#check @BelowSmyth.smythMahler

#print axioms BelowSmyth.theta_unique
#print axioms BelowSmyth.mahler_eq_mathlib
#print axioms BelowSmyth.mahler_eq_exp_logMahler
#print axioms BelowSmyth.integer_quotient
#print axioms BelowSmyth.blaschke_quotient
#print axioms BoydClean.IsSchur.abs_coeff_le_one_sub_sq
#print axioms BoydClean.smyth_regular
#print axioms BoydClean.smyth_irregular
#print axioms BoydClean.smyth_core
#print axioms BelowSmyth.inverse_mahler_cubic
#print axioms BelowSmyth.smyth_mahler
#print axioms BelowSmyth.smyth_mahler_mathlib
#print axioms BelowSmyth.smythMahler

open Lean in
run_cmd do
  let allowed := [``propext, ``Classical.choice, ``Quot.sound]
  for decl in [``BelowSmyth.theta_unique, ``BelowSmyth.mahler_eq_mathlib,
      ``BelowSmyth.mahler_eq_exp_logMahler, ``BelowSmyth.integer_quotient,
      ``BelowSmyth.blaschke_quotient, ``BelowSmyth.inverse_mahler_cubic,
      ``BelowSmyth.smyth_mahler_mathlib, ``BelowSmyth.smythMahler] do
    for dependency in ← collectAxioms decl do
      unless allowed.contains dependency do
        throwError "{decl} depends on the unexpected axiom {dependency}"
