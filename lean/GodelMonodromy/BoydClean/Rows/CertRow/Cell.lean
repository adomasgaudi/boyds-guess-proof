import GodelMonodromy.BoydClean.Reduction.Remainder

namespace BoydClean

open Polynomial

noncomputable section

def skewSign (P : ℤ[X]) : ℤˣ := if 0 ≤ skewTrace P (firstIndex P) then 1 else -1

theorem skewSign_mul_skewTrace (P : ℤ[X]) :
    ((skewSign P : ℤ) : ℝ) * skewTrace P (firstIndex P) = |skewTrace P (firstIndex P)| := by
  unfold skewSign
  split_ifs with h
  · simp [abs_of_nonneg h]
  · push Not at h
    simp [abs_of_neg h]

inductive CellVerdict (P : ℤ[X]) (sh B : ℝ) : Prop
  | skip (h : 4 * sh < 1)
  | remainder (rem : ℝ) (hrem : RemainderBound P (firstIndex P) (skewSign P) rem)
      (hlt : rem < firstIndex P - B - 2 * firstIndex P * sh)
  | belowQuantum (h : |skewTrace P (firstIndex P)| < firstIndex P)

theorem CellVerdict.false {P : ℤ[X]} (hP : NonReciprocalUnit P) {sh B : ℝ}
    (hsh : Real.sinh (logMahler P) ≤ sh)
    (hB : ((skewSign P : ℤ) : ℝ) * outsideTrace P (firstIndex P) ≤ B)
    (hv : CellVerdict P sh B) : False := by
  have hm1 := hP.one_le_firstIndex
  have hq := firstIndex_le_abs_skewTrace hP.monic hP.unit hP.notReciprocal
  have hS0 := abs_skewTrace_firstIndex_le hP
  have hm : (1 : ℝ) ≤ firstIndex P := by exact_mod_cast hm1
  have hsplit : |skewTrace P (firstIndex P)| =
      ((skewSign P : ℤ) : ℝ) * insideTrace P (firstIndex P) +
        ((skewSign P : ℤ) : ℝ) * outsideTrace P (firstIndex P) := by
    rw [← skewSign_mul_skewTrace, skewTrace_eq_inside_add_outside hP.monic hP.unit hm1]
    ring
  cases hv with
  | skip h => nlinarith
  | remainder rem hrem hlt =>
    unfold RemainderBound at hrem
    nlinarith
  | belowQuantum h => linarith

theorem verdict_of_one {P : ℤ[X]} (hP : NonReciprocalUnit P) (hm : firstIndex P = 1) {sh B : ℝ}
    (h : 0 < 1 - B - 2 * sh) : CellVerdict P sh B :=
  CellVerdict.remainder 0 (hm ▸ remainderBound_one hP (skewSign P))
    (by rw [hm]; push_cast; linarith)

theorem insideTrace_eq_neg_outsideTrace {P : ℤ[X]} (hP : NonReciprocalUnit P) {n : ℕ}
    (h1 : 1 ≤ n) (hn : n < firstIndex P) : insideTrace P n = -outsideTrace P n := by
  have h := skewTrace_eq_inside_add_outside hP.monic hP.unit h1
  rw [skewTrace_of_lt (hP.one_le_firstIndex) hn] at h
  linarith

theorem verdict_of_two {P : ℤ[X]} (hP : NonReciprocalUnit P) (hm : firstIndex P = 2)
    {sh B x2 B1 : ℝ} (hx2 : logMahler P ≤ x2) (hB1 : |outsideTrace P 1| ≤ B1)
    (hplus : skewSign P = 1 → 0 < 2 - B - 4 * sh)
    (hminus : skewSign P = -1 → x2 / 2 * B1 ^ 2 < 2 - B - 4 * sh) : CellVerdict P sh B := by
  have hs : skewSign P = 1 ∨ skewSign P = -1 := by
    unfold skewSign; split_ifs <;> simp
  rcases hs with h | h
  · refine CellVerdict.remainder 0 ?_ (by rw [hm]; push_cast; linarith [hplus h])
    rw [h, hm]; exact remainderBound_two_plus hP hm
  · refine CellVerdict.remainder (x2 / 2 * B1 ^ 2) ?_ (by rw [hm]; push_cast; linarith [hminus h])
    have hrem := remainderBound_two_minus_le hP hm
    have hx0 := (logMahler_pos hP).le
    have hI : |insideTrace P 1| ≤ B1 := by
      rw [insideTrace_eq_neg_outsideTrace hP le_rfl (by omega), abs_neg]; exact hB1
    have hsq : insideTrace P 1 ^ 2 ≤ B1 ^ 2 := by
      rw [← sq_abs]; exact pow_le_pow_left₀ (abs_nonneg _) hI 2
    rw [h, hm]
    unfold RemainderBound at hrem ⊢
    have : insideTrace P 1 ^ 2 * (logMahler P / 2) ≤ x2 / 2 * B1 ^ 2 := by
      have hB1sq : 0 ≤ B1 ^ 2 := sq_nonneg _
      nlinarith [sq_nonneg (insideTrace P 1)]
    linarith

theorem verdict_of_crude {P : ℤ[X]} (hP : NonReciprocalUnit P) {sh B : ℝ} (Bmax : ℕ → ℝ)
    (hB : ∀ n, 1 ≤ n → n < firstIndex P → |outsideTrace P n| ≤ Bmax n)
    (h : crudeRemainder Bmax (firstIndex P) < firstIndex P - B - 2 * firstIndex P * sh) :
    CellVerdict P sh B := by
  refine CellVerdict.remainder _ (remainderBound_crude hP.toCircleFreeUnit
    (hP.one_le_firstIndex) Bmax (fun n h1 h2 => ?_) (skewSign P)) h
  rw [insideTrace_eq_neg_outsideTrace hP h1 h2, abs_neg]
  exact hB n h1 h2

end

end BoydClean
