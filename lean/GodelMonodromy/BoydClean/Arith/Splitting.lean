import GodelMonodromy.BoydClean.Arith.LogSeries
import GodelMonodromy.BoydClean.Arith.RootSums
import GodelMonodromy.BoydClean.Basic.Roots

namespace BoydClean

open scoped Polynomial
open PowerSeries

noncomputable section

def insideTrace (P : ℤ[X]) (n : ℕ) : ℝ := (skewPowerSum (insideRoots P) n).re

def outsideTrace (P : ℤ[X]) (n : ℕ) : ℝ := (skewPowerSum (outsideRoots P) n).re

theorem logDerivCoeff_recipRatioReal (P : ℤ[X]) (n : ℕ) :
    logDerivCoeff (recipRatioReal P) n = skewTrace P n := rfl

theorem recipRatioReal_eq_C_mul_blaschke {P : ℤ[X]} (hm : P.Monic) :
    recipRatioReal P = C ((P.coeff 0 : ℤ) : ℝ) * blaschke (P.map (algebraMap ℤ ℝ)) := by
  set u : Polynomial ℝ := P.map (algebraMap ℤ ℝ)
  have hrev : ((u.reverse : Polynomial ℝ) : ℝ⟦X⟧) = map (algebraMap ℤ ℝ) (P.reverse : ℤ⟦X⟧) := by
    rw [reverse_map_of_injective _ (RingHom.injective_int (algebraMap ℤ ℝ))]
    exact Polynomial.polynomial_map_coe
  have hu : (u : ℝ⟦X⟧) = map (algebraMap ℤ ℝ) (P : ℤ⟦X⟧) := Polynomial.polynomial_map_coe
  have hB : ((u.reverse : Polynomial ℝ) : ℝ⟦X⟧) * ((u.reverse : Polynomial ℝ) : ℝ⟦X⟧)⁻¹ = 1 := by
    apply PowerSeries.mul_inv_cancel
    rw [constantCoeff_reverse_coe, (hm.map _).leadingCoeff]
    exact one_ne_zero
  have e := congrArg (map (algebraMap ℤ ℝ)) (recipRatio_mul_reverse hm)
  rw [map_mul, map_mul, map_C, ← hrev, ← hu, eq_intCast] at e
  rw [blaschke, ← mul_assoc, ← e, mul_assoc, hB, mul_one]

theorem constantCoeff_blaschke_ne_zero {u : Polynomial ℝ} (hmon : u.Monic) (h0 : u.coeff 0 ≠ 0) :
    constantCoeff (blaschke u) ≠ 0 := by
  rw [← coeff_zero_eq_constantCoeff_apply, coeff_zero_blaschke, schurCohnParam, hmon.leadingCoeff,
      div_one]
  exact h0

theorem skewTrace_eq_skewPowerSum {P : ℤ[X]} (hm : P.Monic) (hu : IsUnit (P.coeff 0)) {n : ℕ}
    (hn : 1 ≤ n) : (skewTrace P n : ℂ) = skewPowerSum (rts P) n := by
  have h0 : P.coeff 0 ≠ 0 := hu.ne_zero
  have hm' : (P.map (algebraMap ℤ ℝ)).Monic := hm.map _
  rw [skewTrace, recipRatioReal_eq_C_mul_blaschke hm, logDerivCoeff_C_mul (by exact_mod_cast h0)
    (constantCoeff_blaschke_ne_zero hm' (by simpa using h0))]
  refine logDerivCoeff_blaschke ?_ (fun ρ hρ => root_ne_zero h0 hρ) hn
  rw [Polynomial.map_map, show (algebraMap ℝ ℂ).comp (algebraMap ℤ ℝ) = algebraMap ℤ ℂ from
    RingHom.ext_int _ _, map_complex_eq_prod hm]

theorem re_skewPowerSum_split (s : Multiset ℂ) (n : ℕ) :
    (skewPowerSum s n).re = (skewPowerSum (s.filter fun β => ‖β‖ < 1) n).re +
      (skewPowerSum (s.filter fun β => 1 < ‖β‖) n).re := by
  have hcircle : ∀ β : ℂ, ‖β‖ = 1 → (β ^ n - β⁻¹ ^ n).re = 0 := by
    intro β h
    have hb : β⁻¹ = (starRingEnd ℂ) β := by
      rw [Complex.inv_def, Complex.normSq_eq_norm_sq, h]; simp
    rw [hb, ← map_pow, Complex.sub_re, Complex.conj_re, sub_self]
  induction s using Multiset.induction_on with
  | empty => simp [skewPowerSum]
  | cons a s ih =>
    simp only [skewPowerSum] at ih ⊢
    rw [Multiset.map_cons, Multiset.sum_cons, Complex.add_re, ih]
    rcases lt_trichotomy ‖a‖ 1 with h | h | h
    · rw [Multiset.filter_cons_of_pos (p := fun β : ℂ => ‖β‖ < 1) s h,
        Multiset.filter_cons_of_neg (p := fun β : ℂ => 1 < ‖β‖) s (by linarith)]
      simp only [Multiset.map_cons, Multiset.sum_cons, Complex.add_re]
      ring
    · rw [Multiset.filter_cons_of_neg (p := fun β : ℂ => ‖β‖ < 1) s (by linarith),
        Multiset.filter_cons_of_neg (p := fun β : ℂ => 1 < ‖β‖) s (by linarith), hcircle a h]
      ring
    · rw [Multiset.filter_cons_of_neg (p := fun β : ℂ => ‖β‖ < 1) s (by linarith),
        Multiset.filter_cons_of_pos (p := fun β : ℂ => 1 < ‖β‖) s h]
      simp only [Multiset.map_cons, Multiset.sum_cons, Complex.add_re]
      ring

theorem skewTrace_eq_inside_add_outside {P : ℤ[X]} (hm : P.Monic) (hu : IsUnit (P.coeff 0)) {n : ℕ}
    (hn : 1 ≤ n) : skewTrace P n = insideTrace P n + outsideTrace P n := by
  have h := congrArg Complex.re (skewTrace_eq_skewPowerSum hm hu hn)
  rw [Complex.ofReal_re] at h
  rw [h, re_skewPowerSum_split]
  rfl

end

end BoydClean
