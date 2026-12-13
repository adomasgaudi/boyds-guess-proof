/-
T7 (Lean team, AI-written, 12 Dec 2026, unrefereed).  Rational enclosures of sinh and cosh on an x-cell.

For 0 ≤ a ≤ x ≤ b ≤ 1:   sinhLo a ≤ sinh x ≤ sinhHi b   and   coshLo a ≤ cosh x ≤ coshHi b,
where the four bounds are rationals computed from the Taylor polynomial of exp with NT terms and Mathlib's
remainder bound `Real.exp_bound`  (|exp y − Σ_{i<n} y^i/i!| ≤ |y|^n (n+1)/(n!·n) for |y| ≤ 1),
(exact rationals, computed once per x-cell).  sinh is increasing and cosh is increasing on [0, ∞).
-/
import GodelMonodromy.BoydTeam.T7.Itv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.Complex.Exponential

namespace BoydTeam.T7

open Finset

/-- Σ_{i<n} q^i / i!  (computed in ℚ). -/
def tsumQ (q : ℚ) : ℕ → ℚ
  | 0 => 0
  | n + 1 => tsumQ q n + q ^ n / (n.factorial : ℚ)

def qabs (q : ℚ) : ℚ := if 0 ≤ q then q else -q

theorem qabs_eq (q : ℚ) : qabs q = |q| := by
  unfold qabs; split_ifs with h
  · exact (abs_of_nonneg h).symm
  · exact (abs_of_neg (not_le.mp h)).symm

/-- Remainder bound |q|^n (n+1)/(n!·n). -/
def errQ (q : ℚ) (n : ℕ) : ℚ := qabs q ^ n * (((n : ℚ) + 1) / ((n.factorial : ℚ) * n))

theorem tsumQ_cast (q : ℚ) (n : ℕ) :
    ((tsumQ q n : ℚ) : ℝ) = ∑ m ∈ range n, (q : ℝ) ^ m / (m.factorial : ℝ) := by
  induction n with
  | zero => simp [tsumQ]
  | succ n ih => rw [tsumQ, Finset.sum_range_succ, ← ih]; push_cast; ring

theorem exp_mem (q : ℚ) (hq : |q| ≤ 1) (n : ℕ) (hn : 0 < n) :
    ((tsumQ q n - errQ q n : ℚ) : ℝ) ≤ Real.exp q ∧ Real.exp q ≤ ((tsumQ q n + errQ q n : ℚ) : ℝ) := by
  have hq' : |(q : ℝ)| ≤ 1 := by rw [← Rat.cast_abs]; exact_mod_cast hq
  have h := Real.exp_bound hq' hn
  have he : ((errQ q n : ℚ) : ℝ) = |(q : ℝ)| ^ n * (n.succ / (n.factorial * n)) := by
    unfold errQ; rw [qabs_eq]; push_cast; simp
  rw [← tsumQ_cast, ← he] at h
  rw [abs_le] at h
  constructor <;> push_cast <;> linarith [h.1, h.2]

/-- Number of Taylor terms. -/
def NT : ℕ := 14

def sinhLo (a : ℚ) : ℚ := (tsumQ a NT - errQ a NT - (tsumQ (-a) NT + errQ (-a) NT)) / 2
def sinhHi (b : ℚ) : ℚ := (tsumQ b NT + errQ b NT - (tsumQ (-b) NT - errQ (-b) NT)) / 2
def coshLo (a : ℚ) : ℚ := (tsumQ a NT - errQ a NT + (tsumQ (-a) NT - errQ (-a) NT)) / 2
def coshHi (b : ℚ) : ℚ := (tsumQ b NT + errQ b NT + (tsumQ (-b) NT + errQ (-b) NT)) / 2

theorem sinh_cosh_mem {a b : ℚ} {x : ℝ} (ha : 0 ≤ a) (hax : (a : ℝ) ≤ x) (hxb : x ≤ (b : ℝ)) (hb : b ≤ 1) :
    ((sinhLo a : ℚ) : ℝ) ≤ Real.sinh x ∧ Real.sinh x ≤ ((sinhHi b : ℚ) : ℝ) ∧
    ((coshLo a : ℚ) : ℝ) ≤ Real.cosh x ∧ Real.cosh x ≤ ((coshHi b : ℚ) : ℝ) := by
  have hab : a ≤ b := by exact_mod_cast le_trans hax hxb
  have ha1 : |a| ≤ 1 := by rw [abs_of_nonneg ha]; linarith
  have ha1' : |-a| ≤ 1 := by rw [abs_neg]; exact ha1
  have hb1 : |b| ≤ 1 := by rw [abs_of_nonneg (le_trans ha hab)]; exact hb
  have hb1' : |-b| ≤ 1 := by rw [abs_neg]; exact hb1
  have hNT : 0 < NT := by decide
  obtain ⟨ea1, ea2⟩ := exp_mem a ha1 NT hNT
  obtain ⟨ea3, ea4⟩ := exp_mem (-a) ha1' NT hNT
  obtain ⟨eb1, eb2⟩ := exp_mem b hb1 NT hNT
  obtain ⟨eb3, eb4⟩ := exp_mem (-b) hb1' NT hNT
  push_cast at ea1 ea2 ea3 ea4 eb1 eb2 eb3 eb4
  have ha0 : (0 : ℝ) ≤ a := by exact_mod_cast ha
  have sa : Real.sinh a ≤ Real.sinh x := Real.sinh_le_sinh.mpr hax
  have sb : Real.sinh x ≤ Real.sinh b := Real.sinh_le_sinh.mpr hxb
  have ca : Real.cosh a ≤ Real.cosh x := Real.cosh_le_cosh.mpr (by
    rw [abs_of_nonneg ha0, abs_of_nonneg (by linarith)]; exact hax)
  have cb : Real.cosh x ≤ Real.cosh b := Real.cosh_le_cosh.mpr (by
    rw [abs_of_nonneg (by linarith : (0:ℝ) ≤ x), abs_of_nonneg (by linarith : (0:ℝ) ≤ (b:ℝ))]; exact hxb)
  have e1 := Real.sinh_eq (a : ℝ); have e2 := Real.sinh_eq (b : ℝ)
  have e3 := Real.cosh_eq (a : ℝ); have e4 := Real.cosh_eq (b : ℝ)
  unfold sinhLo sinhHi coshLo coshHi
  refine ⟨?_, ?_, ?_, ?_⟩ <;> push_cast <;> linarith

end BoydTeam.T7
