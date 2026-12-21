import AnalyticTools.CertifiedArithmetic.Horner
import Boyd.Check.Kernel.ScalarCheck

open AnalyticTools CertCheck

namespace BoydClean.BelowCert29c

open BoydClean.Below BoydClean.Nine BoydClean.BelowCert Polynomial AnalyticTools CertCheck

theorem harmonic_of_list (r : Row) (gs : List ℤ)
    (h : gs.map (fun k : ℤ => (k : ℚ)) = 0 :: 200000000 :: r.harmonics.map (fun q => 200000000 * q))
    (z : ℂ) : polyValue gs z = (200000000 : ℂ) *
      (z + ∑ j ∈ Finset.Icc 2 r.N, (r.gamma j : ℂ) * z ^ j) := by
  match gs, h with
  | a :: b :: ks, h =>
    simp only [List.map_cons, List.cons.injEq] at h
    obtain ⟨ha, hb, hks⟩ := h
    have ha' : a = 0 := by exact_mod_cast ha
    have hb' : b = 200000000 := by exact_mod_cast hb
    subst ha' hb'
    have hsum : ∑ j ∈ Finset.Icc 2 r.N, (r.gamma j : ℂ) * z ^ j = z ^ 2 * hornerC r.harmonics z := by
      have hI : Finset.Icc 2 (r.harmonics.length + 1) = Finset.Ico 2 (2 + r.harmonics.length) := by
        ext j
        simp only [Finset.mem_Icc, Finset.mem_Ico]
        omega
      rw [← sum_horner r.harmonics 2 z, Row.N, hI, Finset.sum_Ico_eq_sum_range, Nat.add_sub_cancel_left]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [Row.gamma, Nat.add_sub_cancel_left, Nat.add_comm 2 i]
      norm_num
    rw [polyValue, aeval_poly_cons, aeval_poly_cons, aeval_poly_scaled ks _ hks, hsum]
    push_cast
    ring

end BoydClean.BelowCert29c
