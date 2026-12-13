import GodelMonodromy.BoydClean.Arith.ResultantLog

namespace BoydClean.Explore

open Polynomial BoydClean

noncomputable section

def chargeEnergy (P F : ℤ[X]) : ℝ :=
  ((rts P).map (fun β => Real.log ‖(F.map (algebraMap ℤ ℂ)).eval β‖)).sum

def IsGroundState (F : ℤ[X]) (S : Set ℤ[X]) : Prop := ∀ P ∈ S, chargeEnergy P F = 0

theorem chargeEnergy_eq_log_abs_resultant {P F : ℤ[X]} (hm : P.Monic)
    (hF : ∀ β ∈ rts P, (F.map (algebraMap ℤ ℂ)).eval β ≠ 0) :
    chargeEnergy P F = Real.log |((resultant P F P.natDegree F.natDegree : ℤ) : ℝ)| :=
  sum_log_norm_eval_eq_log_abs_resultant hm hF

theorem chargeEnergy_eq_zero_iff {P F : ℤ[X]} (hm : P.Monic)
    (hF : ∀ β ∈ rts P, (F.map (algebraMap ℤ ℂ)).eval β ≠ 0) :
    chargeEnergy P F = 0 ↔ IsUnit (resultant P F P.natDegree F.natDegree) := by
  rw [chargeEnergy_eq_log_abs_resultant hm hF, Int.isUnit_iff_abs_eq]
  have hpos : (0 : ℝ) < |((resultant P F P.natDegree F.natDegree : ℤ) : ℝ)| := by
    exact_mod_cast abs_pos.mpr (resultant_ne_zero_of_eval_ne_zero hm hF)
  constructor
  · intro h
    exact_mod_cast Real.eq_one_of_pos_of_log_eq_zero hpos h
  · intro h
    have : |((resultant P F P.natDegree F.natDegree : ℤ) : ℝ)| = 1 := by exact_mod_cast h
    rw [this, Real.log_one]

theorem chargeEnergy_quantised {P F : ℤ[X]} (hm : P.Monic)
    (hF : ∀ β ∈ rts P, (F.map (algebraMap ℤ ℂ)).eval β ≠ 0) :
    chargeEnergy P F = 0 ∨ Real.log 2 ≤ chargeEnergy P F := by
  rw [chargeEnergy_eq_log_abs_resultant hm hF]
  have h1 := Int.one_le_abs (resultant_ne_zero_of_eval_ne_zero hm hF)
  rcases h1.eq_or_lt with h | h
  · left
    rw [← Int.cast_abs, ← h, Int.cast_one, Real.log_one]
  · right
    apply Real.log_le_log two_pos
    rw [← Int.cast_abs]
    exact_mod_cast h

theorem log_two_le_chargeEnergy_of_not_isGroundState {F : ℤ[X]} {S : Set ℤ[X]}
    (hS : ∀ P ∈ S, P.Monic ∧ ∀ β ∈ rts P, (F.map (algebraMap ℤ ℂ)).eval β ≠ 0)
    (h : ¬ IsGroundState F S) : ∃ P ∈ S, Real.log 2 ≤ chargeEnergy P F := by
  obtain ⟨P, hP, hne⟩ := not_forall₂.mp h
  exact ⟨P, hP, (chargeEnergy_quantised (hS P hP).1 (hS P hP).2).resolve_left hne⟩

end

end BoydClean.Explore
