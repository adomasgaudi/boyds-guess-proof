import GodelMonodromy.BoydClean.Appendix.DufresnoyPisotCheck
import GodelMonodromy.BoydClean.Rows.OneInsideRoot.Row
import GodelMonodromy.BoydTeam.T8.DPTreeProof

namespace BoydClean

open scoped Polynomial
open PowerSeries
open BoydTeam.T8.DPT (CI nodeChk facs I1 I2 I3 I4 I5 I6 I7 I8 Tb1 Tb2 Tb3 Tb4 Tb5 Tb6 Tb7 Tb8
  chk1 chk2 chk3 chk4 chk5 chk6 chk7 chk8)

noncomputable section

theorem false_of_checkedInterval (I : CI) (tbl : List (List ℤ × ℤ × ℕ))
    (h : nodeChk I facs tbl 8 [1] = true) (u : ℕ → ℤ) (hu0 : u 0 = 1) (c : ℝ) (hc0 : 0 < c)
    (h1 : I.lo ≤ c) (h2 : c ≤ I.hi) (ha : InsideThroughSeven u c) : False :=
  false_of_nodeChk I facs tbl hc0 h1 h2 8 [1] (by simp) h u
    (by intro i hi; simp at hi; subst hi; simp [hu0]) ha

theorem not_insideThroughSeven (u : ℕ → ℤ) (hu0 : u 0 = 1) (c : ℝ) (hc1 : 40 / 61 < c)
    (hc2 : c < 1) : ¬ InsideThroughSeven u c := by
  intro ha
  have hc0 : 0 < c := by linarith
  by_cases e1 : c ≤ 21825 / 2 ^ 15
  · exact false_of_checkedInterval I1 Tb1 chk1 u hu0 c hc0 (by norm_num [CI.lo, I1]; linarith)
      (by norm_num [CI.hi, I1]; linarith) ha
  by_cases e2 : c ≤ 22178 / 2 ^ 15
  · exact false_of_checkedInterval I2 Tb2 chk2 u hu0 c hc0 (by norm_num [CI.lo, I2]; linarith)
      (by norm_num [CI.hi, I2]; linarith) ha
  by_cases e3 : c ≤ 11442 / 2 ^ 14
  · exact false_of_checkedInterval I3 Tb3 chk3 u hu0 c hc0 (by norm_num [CI.lo, I3]; linarith)
      (by norm_num [CI.hi, I3]; linarith) ha
  by_cases e4 : c ≤ 6074 / 2 ^ 13
  · exact false_of_checkedInterval I4 Tb4 chk4 u hu0 c hc0 (by norm_num [CI.lo, I4]; linarith)
      (by norm_num [CI.hi, I4]; linarith) ha
  by_cases e5 : c ≤ 12501 / 2 ^ 14
  · exact false_of_checkedInterval I5 Tb5 chk5 u hu0 c hc0 (by norm_num [CI.lo, I5]; linarith)
      (by norm_num [CI.hi, I5]; linarith) ha
  by_cases e6 : c ≤ 12854 / 2 ^ 14
  · exact false_of_checkedInterval I6 Tb6 chk6 u hu0 c hc0 (by norm_num [CI.lo, I6]; linarith)
      (by norm_num [CI.hi, I6]; linarith) ha
  by_cases e7 : c ≤ 6780 / 2 ^ 13
  · exact false_of_checkedInterval I7 Tb7 chk7 u hu0 c hc0 (by norm_num [CI.lo, I7]; linarith)
      (by norm_num [CI.hi, I7]; linarith) ha
  · exact false_of_checkedInterval I8 Tb8 chk8 u hu0 c hc0 (by norm_num [CI.lo, I8]; linarith)
      (by norm_num [CI.hi, I8]; linarith) ha

theorem dufresnoyPisotDepthBound : DufresnoyPisotDepthBound := by
  intro f c g hf0 hc1 hc2 hrel _ hall
  exact not_insideThroughSeven (fun j => coeff j f) (by simpa using hf0) c hc1 hc2
    (insideThroughSeven_of_schurParams f c g hrel hall)

theorem row_one_inside_proved {P : ℤ[X]} (hP : NonReciprocalUnit P) (hk : kIn P = 1)
    (hd : 9 ≤ P.natDegree) : BoydIneq plastic P :=
  row_one_inside dufresnoyPisotDepthBound hP hk hd

end

end BoydClean
