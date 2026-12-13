import GodelMonodromy.BoydClean.Arith.ResultantLog
import GodelMonodromy.BoydClean.Basic.ComplexEval
import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic

namespace BoydClean.Explore

open Polynomial BoydClean

noncomputable section

def omega3 : ℂ := ⟨-1 / 2, Real.sqrt 3 / 2⟩

theorem sqrt_three_sq : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)

theorem omega3_sq : omega3 ^ 2 = -1 - omega3 := by
  apply Complex.ext
  · simp only [omega3, sq, Complex.mul_re, Complex.sub_re, Complex.neg_re, Complex.one_re]
    linear_combination (-1 / 4 : ℝ) * sqrt_three_sq
  · simp only [omega3, sq, Complex.mul_im, Complex.sub_im, Complex.neg_im, Complex.one_im]
    ring

theorem omega3_add_conj : omega3 + (starRingEnd ℂ) omega3 = -1 := by
  apply Complex.ext <;> simp [omega3]

theorem omega3_mul_conj : omega3 * (starRingEnd ℂ) omega3 = 1 := by
  apply Complex.ext
  · simp only [omega3, Complex.mul_re, Complex.conj_re, Complex.conj_im, Complex.one_re]
    linear_combination (1 / 4 : ℝ) * sqrt_three_sq
  · simp only [omega3, Complex.mul_im, Complex.conj_re, Complex.conj_im, Complex.one_im]
    ring

theorem omega3_pow_int (n : ℕ) : ∃ a b : ℤ, omega3 ^ n = a + b * omega3 := by
  induction n with
  | zero => exact ⟨1, 0, by simp⟩
  | succ n ih =>
    obtain ⟨a, b, h⟩ := ih
    refine ⟨-b, a - b, ?_⟩
    rw [pow_succ, h]
    push_cast
    linear_combination (b : ℂ) * omega3_sq

theorem aeval_omega3_int (P : ℤ[X]) : ∃ a b : ℤ, aeval omega3 P = a + b * omega3 := by
  induction P using Polynomial.induction_on' with
  | add p q hp hq =>
    obtain ⟨a, b, h⟩ := hp
    obtain ⟨c, e, h'⟩ := hq
    exact ⟨a + c, b + e, by rw [map_add, h, h']; push_cast; ring⟩
  | monomial n c =>
    obtain ⟨a, b, h⟩ := omega3_pow_int n
    refine ⟨c * a, c * b, ?_⟩
    rw [aeval_monomial, h]
    simp only [algebraMap_int_eq, eq_intCast]
    push_cast
    ring

theorem normSq_int_add_int_mul_omega3 (a b : ℤ) :
    Complex.normSq ((a : ℂ) + b * omega3) = (a : ℝ) ^ 2 - a * b + (b : ℝ) ^ 2 := by
  simp only [Complex.normSq_apply, Complex.add_re, Complex.add_im, Complex.mul_re, Complex.mul_im,
    Complex.intCast_re, Complex.intCast_im, omega3]
  linear_combination ((b : ℝ) ^ 2 / 4) * sqrt_three_sq

theorem eval_cyclotomic_three (β : ℂ) :
    ((cyclotomic 3 ℤ).map (algebraMap ℤ ℂ)).eval β =
      (omega3 - β) * ((starRingEnd ℂ) omega3 - β) := by
  rw [cyclotomic_three]
  simp only [Polynomial.map_add, Polynomial.map_pow, Polynomial.map_X, Polynomial.map_one, eval_add,
    eval_pow, eval_X, eval_one]
  linear_combination β * omega3_add_conj - omega3_mul_conj

theorem aeval_eq_prod_of_monic {P : ℤ[X]} (hm : P.Monic) (z : ℂ) :
    aeval z P = ((rts P).map fun β => z - β).prod := by
  have h := prod_multiset_X_sub_C_of_monic_of_roots_card_eq (hm.map (algebraMap ℤ ℂ))
    (IsAlgClosed.card_roots_eq_natDegree)
  rw [aeval_def, ← eval_map, ← h, eval_multiset_prod, Multiset.map_map]
  simp [rts, aroots_def]

theorem abs_resultant_cyclotomic_three {P : ℤ[X]} (hm : P.Monic) :
    ∃ a b : ℤ, |resultant P (cyclotomic 3 ℤ) P.natDegree (cyclotomic 3 ℤ).natDegree| =
      a ^ 2 - a * b + b ^ 2 := by
  obtain ⟨a, b, hab⟩ := aeval_omega3_int P
  refine ⟨a, b, ?_⟩
  have hres := resultant_eq_prod_eval_roots (F := cyclotomic 3 ℤ) hm
  have hnorm := congrArg (fun w : ℂ => ‖w‖) hres
  rw [Multiset.map_congr rfl (fun β _ => eval_cyclotomic_three β), Multiset.prod_map_mul,
    norm_mul, ← aeval_eq_prod_of_monic hm, ← aeval_eq_prod_of_monic hm, aeval_conj P omega3,
    Complex.norm_conj, Complex.norm_intCast] at hnorm
  have hsq : ‖aeval omega3 P‖ * ‖aeval omega3 P‖ = (a : ℝ) ^ 2 - a * b + (b : ℝ) ^ 2 := by
    rw [← sq, Complex.sq_norm, hab, normSq_int_add_int_mul_omega3]
  have hR : ((|resultant P (cyclotomic 3 ℤ) P.natDegree (cyclotomic 3 ℤ).natDegree| : ℤ) : ℝ) =
      ((a ^ 2 - a * b + b ^ 2 : ℤ) : ℝ) := by
    push_cast
    rw [hnorm, hsq]
  exact_mod_cast hR

theorem int_sq_sub_mul_add_sq_ne_two (a b : ℤ) : a ^ 2 - a * b + b ^ 2 ≠ 2 := by
  intro h
  have ha2 : a ^ 2 ≤ 2 := by nlinarith [sq_nonneg (2 * b - a)]
  have hb2 : b ^ 2 ≤ 2 := by nlinarith [sq_nonneg (2 * a - b)]
  have ha : -1 ≤ a ∧ a ≤ 1 := ⟨by nlinarith, by nlinarith⟩
  have hb : -1 ≤ b ∧ b ≤ 1 := ⟨by nlinarith, by nlinarith⟩
  obtain ⟨ha1, ha2'⟩ := ha
  obtain ⟨hb1, hb2'⟩ := hb
  interval_cases a <;> interval_cases b <;> norm_num at h

theorem cyclotomic_three_energy_gap {P : ℤ[X]} (hm : P.Monic)
    (hF : ∀ β ∈ rts P, ((cyclotomic 3 ℤ).map (algebraMap ℤ ℂ)).eval β ≠ 0) :
    ((rts P).map (fun β => Real.log ‖((cyclotomic 3 ℤ).map (algebraMap ℤ ℂ)).eval β‖)).sum = 0 ∨
      Real.log 3 ≤
        ((rts P).map (fun β => Real.log ‖((cyclotomic 3 ℤ).map (algebraMap ℤ ℂ)).eval β‖)).sum := by
  rw [sum_log_norm_eval_eq_log_abs_resultant hm hF]
  have hne := resultant_ne_zero_of_eval_ne_zero hm hF
  obtain ⟨a, b, hab⟩ := abs_resultant_cyclotomic_three hm
  have h2 := int_sq_sub_mul_add_sq_ne_two a b
  have h1 := Int.one_le_abs hne
  rcases (show |resultant P (cyclotomic 3 ℤ) P.natDegree (cyclotomic 3 ℤ).natDegree| = 1 ∨
      3 ≤ |resultant P (cyclotomic 3 ℤ) P.natDegree (cyclotomic 3 ℤ).natDegree| by omega) with h | h
  · left
    rw [← Int.cast_abs, h, Int.cast_one, Real.log_one]
  · right
    apply Real.log_le_log (by norm_num)
    rw [← Int.cast_abs]
    exact_mod_cast h

def MinNormAboveOne (q n : ℕ) : Prop :=
  ∀ P : ℤ[X], P.Monic → resultant P (cyclotomic q ℤ) P.natDegree (cyclotomic q ℤ).natDegree ≠ 0 →
    |resultant P (cyclotomic q ℤ) P.natDegree (cyclotomic q ℤ).natDegree| = 1 ∨
      (n : ℤ) ≤ |resultant P (cyclotomic q ℤ) P.natDegree (cyclotomic q ℤ).natDegree|

theorem minNormAboveOne_three : MinNormAboveOne 3 3 := by
  intro P hm hne
  obtain ⟨a, b, hab⟩ := abs_resultant_cyclotomic_three hm
  have h2 := int_sq_sub_mul_add_sq_ne_two a b
  have h1 := Int.one_le_abs hne
  push_cast
  omega

def claim_minNormAboveOne_table : Prop :=
  MinNormAboveOne 1 2 ∧ MinNormAboveOne 2 2 ∧ MinNormAboveOne 3 3 ∧ MinNormAboveOne 4 2 ∧
    MinNormAboveOne 5 5 ∧ MinNormAboveOne 6 3 ∧ MinNormAboveOne 7 7 ∧ MinNormAboveOne 8 2 ∧
      MinNormAboveOne 9 3 ∧ MinNormAboveOne 10 5 ∧ MinNormAboveOne 11 11 ∧ MinNormAboveOne 12 4

end

end BoydClean.Explore
