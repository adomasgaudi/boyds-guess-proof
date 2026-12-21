import Boyd.Wedge.Interfaces

open AnalyticTools CertCheck

namespace BoydClean.Below

open scoped Polynomial

theorem C_pos : 0 < C := by norm_num [C, BoydNine.C]

theorem d_pos {P : ℤ[X]} (hP : NonReciprocalUnit P) : 0 < d P := by
  exact_mod_cast hP.admissible.natDegree_pos

theorem one_lt_rho {P : ℤ[X]} (hP : NonReciprocalUnit P) : 1 < rho P :=
  Real.one_lt_exp_iff.mpr (div_pos C_pos (d_pos hP))

theorem sign_cases (P : ℤ[X]) : sign P = 1 ∨ sign P = -1 := by
  unfold sign
  split <;> simp

end BoydClean.Below
