import GodelMonodromy.BoydClean.Rows.Reciprocal.Row
import GodelMonodromy.BoydClean.Rows.Reciprocal.CutSystems
import GodelMonodromy.BoydClean.Rows.Reciprocal.DimitrovIrrational
import GodelMonodromy.BoydClean.Rows.Reciprocal.EvenReduction

namespace BoydClean

open Polynomial Real

noncomputable section

def PotentialTheoryInput : Prop :=
  ∀ P : ℤ[X], Admissible P → Reciprocal P → P.comp (-X) ≠ P →
    (offCircleShare P < 1 →
      Nonempty (CutSystems (offCircleShare P) (P.natDegree * Real.log (house P)) P.natDegree
        (DimitrovSqrtRational P))) ∧
    (offCircleShare P = 1 →
      Nonempty (CutSystem (P.natDegree * Real.log (house P)) P.natDegree
        (DimitrovSqrtRational P)))

theorem theoremTInequality_of_potentialTheory (H : PotentialTheoryInput) {P : ℤ[X]}
    (hP : Admissible P) (hrec : Reciprocal P) (hodd : P.comp (-X) ≠ P) :
    TheoremTInequality (offCircleShare P) (P.natDegree * Real.log (house P)) := by
  have hd : (0 : ℝ) < P.natDegree := by exact_mod_cast hP.natDegree_pos
  have hQ := not_dimitrovSqrtRational hP hodd
  obtain ⟨h1, h2⟩ := H P hP hrec hodd
  refine ⟨fun hlt => ?_, fun heq => ?_⟩
  · obtain ⟨D⟩ := h1 hlt
    exact D.inequality hd hQ
  · obtain ⟨D⟩ := h2 heq
    exact D.inequality hd hQ

theorem citedTheoremT_of_potentialTheory (H : PotentialTheoryInput) : CitedTheoremT := by
  suffices h : ∀ n : ℕ, ∀ P : ℤ[X], P.natDegree = n → Admissible P → Reciprocal P →
      TheoremTInequality (offCircleShare P) (P.natDegree * Real.log (house P)) from
    fun P hP hrec => h _ P rfl hP hrec
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro P hn hP hrec
    by_cases heven : P.comp (-X) = P
    · obtain ⟨R, hPR⟩ := exists_expand_of_comp_neg_X_eq heven
      rw [offCircleShare_of_expand hP hPR, natDegree_mul_log_house_of_expand hP hPR]
      exact ih R.natDegree (hn ▸ natDegree_lt_of_expand hP hPR) R rfl (hP.of_expand hPR)
        (hrec.of_expand hPR)
    · exact theoremTInequality_of_potentialTheory H hP hrec heven

theorem row_reciprocal_of_potentialTheory (H : PotentialTheoryInput) {P : ℤ[X]}
    (hP : Admissible P) (hrec : Reciprocal P) : BoydIneq plastic P :=
  row_reciprocal (citedTheoremT_of_potentialTheory H) hP hrec

end

end BoydClean
