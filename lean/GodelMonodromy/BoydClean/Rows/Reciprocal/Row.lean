import GodelMonodromy.BoydClean.Rows.Reciprocal.Numerics
import GodelMonodromy.BoydClean.Rows.Reciprocal.Kronecker

namespace BoydClean

open scoped Polynomial
open Real

noncomputable section

def offCircleShare (P : ℤ[X]) : ℝ :=
  (Multiset.card ((rts P).filter (fun β => ‖β‖ ≠ 1)) : ℝ) / P.natDegree

def CitedTheoremT : Prop :=
  ∀ P : ℤ[X], Admissible P → Reciprocal P →
    TheoremTInequality (offCircleShare P) (P.natDegree * Real.log (house P))

theorem offCircleShare_pos {P : ℤ[X]} (hP : Admissible P) : 0 < offCircleShare P := by
  obtain ⟨β, hβ, h1⟩ := exists_root_off_circle hP
  have hc : 0 < Multiset.card ((rts P).filter (fun β => ‖β‖ ≠ 1)) :=
    Multiset.card_pos_iff_exists_mem.mpr ⟨β, Multiset.mem_filter.mpr ⟨hβ, h1⟩⟩
  have hd : (0 : ℝ) < P.natDegree := by exact_mod_cast hP.natDegree_pos
  exact div_pos (by exact_mod_cast hc) hd

theorem offCircleShare_le_one {P : ℤ[X]} (hP : Admissible P) : offCircleShare P ≤ 1 := by
  have hd : (0 : ℝ) < P.natDegree := by exact_mod_cast hP.natDegree_pos
  have hc : Multiset.card ((rts P).filter (fun β => ‖β‖ ≠ 1)) ≤ P.natDegree := by
    rw [← card_rts hP.monic]; exact Multiset.card_le_card (Multiset.filter_le _ _)
  rw [offCircleShare, div_le_one hd]
  exact_mod_cast hc

theorem row_reciprocal (hT : CitedTheoremT) {P : ℤ[X]} (hP : Admissible P) (hrec : Reciprocal P) :
    BoydIneq plastic P := by
  rw [boydIneq_iff_house hP]
  by_contra hB
  push Not at hB
  have hR1 := one_le_house hP
  have hc0 : 0 ≤ (P.natDegree : ℝ) * Real.log (house P) :=
    mul_nonneg (Nat.cast_nonneg _) (Real.log_nonneg hR1)
  have hc : (P.natDegree : ℝ) * Real.log (house P) ≤ 0.423 := by
    have h1 := Real.log_lt_log (pow_pos (by linarith) _) hB
    rw [Real.log_pow, Real.log_rpow plastic_pos] at h1
    linarith [log_plastic_lt]
  exact not_theoremTInequality (offCircleShare_pos hP).le (offCircleShare_le_one hP) hc0 hc
    (hT P hP hrec)

end

end BoydClean
