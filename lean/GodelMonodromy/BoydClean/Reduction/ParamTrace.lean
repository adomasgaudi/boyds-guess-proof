import GodelMonodromy.BoydClean.Schur.Affine
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp

namespace BoydClean

open PowerSeries Finset

noncomputable section

def paramTrace (x : ℝ) (γ : ℕ → ℝ) (n : ℕ) : ℝ :=
  logDerivCoeff (schurOfParams (Function.update γ 0 (Real.exp (-x))) n (C (γ n))) n

def paramRadiusCap (x : ℝ) (γ : ℕ → ℝ) (m : ℕ) : ℝ :=
  4 * Real.sinh x * ∏ j ∈ Ico 1 (m - 1), (1 - γ j ^ 2)

theorem paramTrace_eq (x : ℝ) (γ : ℕ → ℝ) {n : ℕ} (hn : 1 ≤ n) :
    paramTrace x γ n = logDerivCentre (Function.update γ 0 (Real.exp (-x))) n +
      2 * n * Real.sinh x * (∏ j ∈ Ico 1 n, (1 - γ j ^ 2)) * γ n := by
  have h0 : Function.update γ 0 (Real.exp (-x)) 0 ≠ 0 := by simp [(Real.exp_pos _).ne']
  rw [paramTrace, logDerivCoeff_schurOfParams hn h0, constantCoeff_C, mul_div_assoc,
    schurRadius_div_exp_neg _ hn (x := x) (by simp)]
  have hp : ∏ j ∈ Ico 1 n, (1 - Function.update γ 0 (Real.exp (-x)) j ^ 2) =
      ∏ j ∈ Ico 1 n, (1 - γ j ^ 2) := by
    apply prod_congr rfl
    intro j hj
    rw [Function.update_of_ne (by simp at hj; omega)]
  rw [hp]
  ring

theorem paramTrace_congr (x : ℝ) {γ γ' : ℕ → ℝ} {n : ℕ}
    (h : ∀ j, 1 ≤ j → j ≤ n → γ j = γ' j) : paramTrace x γ n = paramTrace x γ' n := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp [paramTrace, logDerivCoeff_zero]
  have hu : ∀ j < n, Function.update γ 0 (Real.exp (-x)) j =
      Function.update γ' 0 (Real.exp (-x)) j := by
    intro j hj
    rcases Nat.eq_zero_or_pos j with rfl | hj0
    · simp
    · rw [Function.update_of_ne (by omega), Function.update_of_ne (by omega), h j hj0 hj.le]
  rw [paramTrace, paramTrace, h n hn le_rfl, schurOfParams_congr n _ _ _ hu]

theorem paramTrace_schurParam {g : ℝ⟦X⟧} {x : ℝ} (hx : schurParam g 0 = Real.exp (-x))
    {n : ℕ} (hn : 1 ≤ n) (hγ : ∀ j < n, schurParam g j ^ 2 ≠ 1) :
    logDerivCoeff g n = paramTrace x (schurParam g) n := by
  rw [logDerivCoeff_eq_logDerivCentre_add_sinh_mul hn hγ hx, paramTrace_eq x _ hn,
    ← hx, Function.update_eq_self]

theorem radiusBound_le_paramRadiusCap {x : ℝ} (hx : 0 ≤ x) {γ : ℕ → ℝ}
    (hγ : ∀ j, |γ j| ≤ 1) {m : ℕ} (hm : 1 ≤ m) :
    4 * m * Real.sinh x * ∏ j ∈ Ico 1 m, (1 - γ j ^ 2) ≤ m * paramRadiusCap x γ m := by
  have hf : ∀ j, 0 ≤ 1 - γ j ^ 2 ∧ 1 - γ j ^ 2 ≤ 1 := fun j => by
    have := hγ j
    constructor <;> nlinarith [sq_abs (γ j), abs_nonneg (γ j), sq_nonneg (γ j)]
  have hs : 0 ≤ Real.sinh x := Real.sinh_nonneg_iff.mpr hx
  have hp : ∏ j ∈ Ico 1 m, (1 - γ j ^ 2) ≤ ∏ j ∈ Ico 1 (m - 1), (1 - γ j ^ 2) := by
    rcases Nat.lt_or_ge m 2 with h | h
    · rw [show m = 1 by omega]
      simp
    obtain ⟨k, rfl⟩ : ∃ k, m = k + 1 := ⟨m - 1, by omega⟩
    rw [prod_Ico_succ_top (by omega), Nat.add_sub_cancel]
    have h0 : 0 ≤ ∏ j ∈ Ico 1 k, (1 - γ j ^ 2) := prod_nonneg fun j _ => (hf j).1
    nlinarith [(hf k).2]
  have hm0 : (0 : ℝ) ≤ m := by positivity
  unfold paramRadiusCap
  have := mul_le_mul_of_nonneg_left hp (by positivity : (0 : ℝ) ≤ 4 * m * Real.sinh x)
  linarith

end

end BoydClean
