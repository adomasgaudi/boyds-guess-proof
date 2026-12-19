import GodelMonodromy.BoydClean.Statement
import Mathlib.RingTheory.Polynomial.Resultant.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic

namespace BoydClean

open Polynomial

theorem sum_log_eq_log_prod (s : Multiset ℝ) (hs : ∀ x ∈ s, 0 < x) :
    (s.map Real.log).sum = Real.log s.prod := by
  induction s using Multiset.induction_on with
  | empty => simp
  | cons a s ih =>
    simp only [Multiset.map_cons, Multiset.sum_cons, Multiset.prod_cons]
    have ha := hs a (Multiset.mem_cons_self a s)
    have hp : 0 < s.prod := Multiset.prod_pos (fun x hx => hs x (Multiset.mem_cons_of_mem hx))
    rw [Real.log_mul ha.ne' hp.ne', ih (fun x hx => hs x (Multiset.mem_cons_of_mem hx))]

theorem resultant_eq_prod_eval_roots {P F : ℤ[X]} (hm : P.Monic) :
    ((resultant P F P.natDegree F.natDegree : ℤ) : ℂ) =
      ((rts P).map (F.map (algebraMap ℤ ℂ)).eval).prod := by
  have hs : (P.map (algebraMap ℤ ℂ)).Splits := IsAlgClosed.splits _
  have hres := resultant_eq_prod_eval (P.map (algebraMap ℤ ℂ)) (F.map (algebraMap ℤ ℂ))
    F.natDegree natDegree_map_le hs
  rw [(hm.map _).leadingCoeff, one_pow, one_mul, hm.natDegree_map, resultant_map_map] at hres
  rw [rts, aroots_def, ← hres]
  simp

theorem resultant_ne_zero_of_eval_ne_zero {P F : ℤ[X]} (hm : P.Monic)
    (hF : ∀ β ∈ rts P, (F.map (algebraMap ℤ ℂ)).eval β ≠ 0) :
    resultant P F P.natDegree F.natDegree ≠ 0 := by
  intro h
  have hprod := resultant_eq_prod_eval_roots (F := F) hm
  rw [h, Int.cast_zero] at hprod
  obtain ⟨β, hβ, h0⟩ := Multiset.mem_map.mp (Multiset.prod_eq_zero_iff.mp hprod.symm)
  exact hF β hβ h0

theorem sum_log_norm_eval_eq_log_abs_resultant {P F : ℤ[X]} (hm : P.Monic)
    (hF : ∀ β ∈ rts P, (F.map (algebraMap ℤ ℂ)).eval β ≠ 0) :
    ((rts P).map (fun β => Real.log ‖(F.map (algebraMap ℤ ℂ)).eval β‖)).sum =
      Real.log |((resultant P F P.natDegree F.natDegree : ℤ) : ℝ)| := by
  have hpos : ∀ x ∈ (rts P).map (fun β => ‖(F.map (algebraMap ℤ ℂ)).eval β‖), 0 < x := by
    intro x hx
    obtain ⟨β, hβ, rfl⟩ := Multiset.mem_map.mp hx
    exact norm_pos_iff.mpr (hF β hβ)
  have h := sum_log_eq_log_prod _ hpos
  rw [Multiset.map_map] at h
  rw [show ((rts P).map (fun β => Real.log ‖(F.map (algebraMap ℤ ℂ)).eval β‖)) =
    (rts P).map (Real.log ∘ fun β => ‖(F.map (algebraMap ℤ ℂ)).eval β‖) from rfl, h,
    ← Complex.norm_intCast, resultant_eq_prod_eval_roots hm, Multiset.norm_prod, Multiset.map_map]
  rfl

theorem sum_log_norm_eval_nonneg {P F : ℤ[X]} (hm : P.Monic)
    (hF : ∀ β ∈ rts P, (F.map (algebraMap ℤ ℂ)).eval β ≠ 0) :
    0 ≤ ((rts P).map (fun β => Real.log ‖(F.map (algebraMap ℤ ℂ)).eval β‖)).sum := by
  rw [sum_log_norm_eval_eq_log_abs_resultant hm hF]
  exact Real.log_nonneg (by exact_mod_cast Int.one_le_abs (resultant_ne_zero_of_eval_ne_zero hm hF))

end BoydClean
