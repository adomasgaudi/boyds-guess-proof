import AnalyticTools.Rationality.Kronecker
import AnalyticTools.MahlerMeasure.Defs

open AnalyticTools

namespace BoydClean.Reciprocal

open scoped Polynomial
open Real

noncomputable section

def offCircleShare (P : ℤ[X]) : ℝ :=
  (Multiset.card ((rts P).filter (fun β => ‖β‖ ≠ 1)) : ℝ) / P.natDegree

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

end

end BoydClean.Reciprocal
