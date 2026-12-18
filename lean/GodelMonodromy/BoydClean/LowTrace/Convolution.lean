import GodelMonodromy.BoydClean.Schur.Contraction
import Mathlib.Tactic.FieldSimp

namespace BoydClean.LowTrace

open Finset PowerSeries

/-- After scaling the test vector, each coefficient is an integer convolution. -/
private theorem scaled_coeff (a x : ℕ → ℤ) (f : ℕ → ℝ) (c : ℝ) (i : ℕ)
    (h : ∀ j ≤ i, f j * c = (a j : ℝ)) :
    coeff i (PowerSeries.mk f * PowerSeries.mk (fun k => c * (x k : ℝ))) =
      ∑ j ∈ range (i+1), ((a j * x (i-j) : ℤ) : ℝ) := by
  rw [coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk]
  push_cast
  apply sum_congr rfl
  intro j hj
  simp only [coeff_mk]
  rw [← mul_assoc, h j (Nat.le_of_lt_succ (mem_range.mp hj))]

/-- Clear both scaled series' denominators by testing against p^(2d) times x. -/
theorem integer_convolution {p q d : ℕ} {u v : ℕ → ℤ} {R : ℝ} {g : ℝ⟦X⟧}
    (hq : 0 < q) (hp : q < p) (hR : R = (p : ℝ) / q) (hg : IsSchur g)
    (he : g * PowerSeries.mk (fun n => (v n : ℝ) / R^n) =
      PowerSeries.mk (fun n => (u n : ℝ) * R^n / R^d)) :
    ∀ n : ℕ, n ≤ d → ∀ x : ℕ → ℤ,
      ∑ i ∈ range (n+1), (∑ j ∈ range (i+1), (↑(q^(d-j)*p^(d+j) : ℕ) : ℤ) * u j * x (i-j))^2 ≤
      ∑ i ∈ range (n+1), (∑ j ∈ range (i+1), (↑(q^j*p^(2*d-j) : ℕ) : ℤ) * v j * x (i-j))^2 := by
  intro n hn x
  have hp0 : (p : ℝ) ≠ 0 := by exact_mod_cast (hq.trans hp).ne'
  have hq0 : (q : ℝ) ≠ 0 := by exact_mod_cast hq.ne'
  let c := (p : ℝ) ^ (2*d)
  let t := PowerSeries.mk (fun k => c * (x k : ℝ))
  have h := hg (n+1) (PowerSeries.mk (fun j => (v j : ℝ) / R^j) * t)
  rw [← mul_assoc, he] at h
  apply (Int.cast_le (R := ℝ)).mp
  simp only [Int.cast_sum, Int.cast_pow]
  refine le_trans (le_of_eq ?_) (le_trans h (le_of_eq ?_))
  · apply sum_congr rfl
    intro i hi
    congr 1
    symm
    apply scaled_coeff (fun j => (↑(q^(d-j)*p^(d+j) : ℕ) : ℤ) * u j) x _ c i
    intro j hj
    have hjd : j ≤ d := hj.trans ((Nat.le_of_lt_succ (mem_range.mp hi)).trans hn)
    dsimp [c]
    push_cast
    rw [hR, div_pow, div_pow, pow_sub₀ _ hq0 hjd, pow_add, two_mul d, pow_add]
    field_simp
  · apply sum_congr rfl
    intro i hi
    congr 1
    apply scaled_coeff (fun j => (↑(q^j*p^(2*d-j) : ℕ) : ℤ) * v j) x _ c i
    intro j hj
    have hjd : j ≤ d := hj.trans ((Nat.le_of_lt_succ (mem_range.mp hi)).trans hn)
    dsimp [c]
    push_cast
    rw [hR, div_pow, pow_sub₀ _ hp0 (show j ≤ 2*d by omega)]
    field_simp

end BoydClean.LowTrace
