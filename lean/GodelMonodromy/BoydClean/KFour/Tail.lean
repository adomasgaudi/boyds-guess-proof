import GodelMonodromy.BoydClean.KFive.Tail

namespace BoydClean
open scoped Polynomial

/-- Boyd's inequality in degrees 60 through 123 with four interior roots. -/
theorem boyd_k_four_tail {P : ℤ[X]} (hP : Admissible P) (hn : ¬ Reciprocal P)
    (hk : kIn P = 4) (hl : 60 ≤ P.natDegree) (_hu : P.natDegree ≤ 123) :
    BoydIneq plastic P := by
  by_cases h : IsUnit (P.coeff 0)
  · have H : NonReciprocalUnit P := ⟨hP,h,hn⟩
    have hm := (index_bound H).1.trans_eq hk
    by_cases h3 : firstIndex P ≤ 3
    · exact boyd_index_le_three H h3
    exact boyd_four_five_tail H (.inl (by omega)) (by omega)
  · exact row_nonunit hP h

end BoydClean
