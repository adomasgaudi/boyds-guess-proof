import GodelMonodromy.BoydClean.Rows.CertRow.Cell
import GodelMonodromy.BoydClean.Reduction.ParamTrace

namespace BoydClean

open Polynomial Finset

noncomputable section

def ParamVerdict (m : ℕ) (sig : ℤ) (x : ℝ) (γ : ℕ → ℝ) (T : ℝ) : Prop :=
  (sig : ℝ) * paramTrace x γ m - 2 * m * Real.sinh x < T ∨ paramRadiusCap x γ m < 1

def ParamBoxBound (m : ℕ) (sig : ℤ) (x1 x2 : ℝ) (lo hi : ℕ → ℝ) (T : ℝ) : Prop :=
  ∀ (x : ℝ) (γ : ℕ → ℝ), x1 ≤ x → x ≤ x2 → (∀ j, 1 ≤ j → j ≤ m → |γ j| ≤ 1) →
    (∀ n, 1 ≤ n → n < m → lo n ≤ paramTrace x γ n ∧ paramTrace x γ n ≤ hi n) →
    ParamVerdict m sig x γ T

theorem insideTrace_eq_paramTrace {P : ℤ[X]} (hP : NonReciprocalUnit P) {n : ℕ} (h1 : 1 ≤ n)
    (hn : n ≤ firstIndex P) : insideTrace P n = paramTrace (logMahler P) (schurParamIn P) n := by
  rw [← logDerivCoeff_blaschkeIn hP.toCircleFreeUnit h1]
  exact paramTrace_schurParam (schurParamIn_zero hP.toCircleFreeUnit) h1
    (fun j hj => sq_schurParamIn_ne_one hP (by omega))

theorem verdict_of_paramVerdict {P : ℤ[X]} (hP : NonReciprocalUnit P) {sh B T : ℝ}
    (h : ParamVerdict (firstIndex P) (skewSign P) (logMahler P) (schurParamIn P) T)
    (hT : T = firstIndex P - B - 2 * firstIndex P * sh) : CellVerdict P sh B := by
  have hC := hP.toCircleFreeUnit
  have hm1 := hP.one_le_firstIndex
  rcases h with h | h
  · rw [← insideTrace_eq_paramTrace hP hm1 le_rfl] at h
    refine CellVerdict.remainder (((skewSign P : ℤ) : ℝ) * insideTrace P (firstIndex P) -
        2 * firstIndex P * Real.sinh (logMahler P)) ?_ (by rw [← hT]; exact h)
    unfold RemainderBound
    linarith
  · refine CellVerdict.belowQuantum ?_
    have hS := abs_skewTrace_firstIndex_le_sharedRadius hP
    have hc := radiusBound_le_paramRadiusCap (logMahler_pos hP).le (abs_schurParamIn_le hC) hm1
    have hm : (0 : ℝ) < firstIndex P := by exact_mod_cast hm1
    have hlt := mul_lt_of_lt_one_right hm h
    unfold sharedRadius at hS
    linarith

theorem verdict_of_box {P : ℤ[X]} (hP : NonReciprocalUnit P) {sh B x1 x2 T : ℝ} {lo hi : ℕ → ℝ}
    (hbox : ParamBoxBound (firstIndex P) (skewSign P) x1 x2 lo hi T)
    (hx1 : x1 ≤ logMahler P) (hx2 : logMahler P ≤ x2)
    (hI : ∀ n, 1 ≤ n → n < firstIndex P → lo n ≤ insideTrace P n ∧ insideTrace P n ≤ hi n)
    (hT : T = firstIndex P - B - 2 * firstIndex P * sh) : CellVerdict P sh B :=
  verdict_of_paramVerdict hP (hbox (logMahler P) (schurParamIn P) hx1 hx2
    (fun j _ _ => abs_schurParamIn_le hP.toCircleFreeUnit j)
    (fun n h1 h2 => by rw [← insideTrace_eq_paramTrace hP h1 h2.le]; exact hI n h1 h2)) hT

end

end BoydClean
