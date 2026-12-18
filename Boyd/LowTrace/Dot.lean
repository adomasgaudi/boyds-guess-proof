import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Order.Ring.Int

namespace BoydClean.LowTrace

open Finset

def dot : List ℤ → List ℤ → ℤ
  | a :: as', b :: bs => a * b + dot as' bs
  | _, _ => 0

def ss : List ℤ → List ℤ → ℤ
  | [], _ => 0
  | a :: as', x => dot (a :: as') x ^ 2 + ss as' x

def revPrefix (f : ℕ → ℤ) : ℕ → List ℤ
  | 0 => []
  | n+1 => f n :: revPrefix f n


private theorem dot_eq (a : ℕ → ℤ) (n : ℕ) (x : List ℤ) :
    dot (revPrefix a n) x =
      ∑ j ∈ range n, a (n - 1 - j) * x[j]?.getD 0 := by
  induction n generalizing x with
  | zero => simp [revPrefix, dot]
  | succ n ih =>
    cases x with
    | nil => simp [dot, revPrefix]
    | cons b bs =>
      rw [sum_range_succ', revPrefix, dot, ih, add_comm]
      simp only [Nat.add_sub_cancel, Nat.sub_zero, List.getElem?_cons_zero,
        Option.getD_some, List.getElem?_cons_succ]
      congr 1
      apply sum_congr rfl
      intro j _
      rw [Nat.sub_sub, Nat.add_comm 1]

private theorem ss_eq (a : ℕ → ℤ) (n : ℕ) (x : List ℤ) :
    ss (revPrefix a n) x =
      ∑ i ∈ range n, (∑ j ∈ range (i+1), a j * x[i-j]?.getD 0)^2 := by
  induction n with
  | zero => simp [revPrefix, ss]
  | succ n ih =>
    rw [sum_range_succ, revPrefix, ss, ih, add_comm, ← revPrefix, dot_eq]
    congr 2
    rw [← sum_range_reflect (fun j => a j * x[n-j]?.getD 0) (n+1)]
    apply sum_congr rfl
    intro j hj
    have := mem_range.mp hj
    rw [Nat.add_sub_cancel, show n - (n - j) = j by omega]
    rfl

theorem ss_le {a b : ℕ → ℤ} {n : ℕ} (h : ∀ x : ℕ → ℤ,
    ∑ i ∈ range (n+1), (∑ j ∈ range (i+1), a j * x (i-j))^2 ≤
    ∑ i ∈ range (n+1), (∑ j ∈ range (i+1), b j * x (i-j))^2) (x : List ℤ) :
    ss (revPrefix a (n+1)) x ≤ ss (revPrefix b (n+1)) x := by
  rw [ss_eq, ss_eq]
  exact h (fun i => x[i]?.getD 0)

private theorem reverse_succ (s : ℕ → ℤ) (n : ℕ) :
    (revPrefix s (n+1)).reverse = s 0 :: (revPrefix (fun i => s (i+1)) n).reverse := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [revPrefix, List.reverse_cons, ih, List.cons_append, revPrefix, List.reverse_cons]

private theorem dot_shift (s v : ℕ → ℤ) (n : ℕ) :
    dot (revPrefix v n) (revPrefix s n).reverse =
      ∑ i ∈ range n, s i * v (n - 1 - i) := by
  induction n generalizing s with
  | zero => simp [dot, revPrefix]
  | succ n ih =>
    rw [reverse_succ, revPrefix, dot, ih, sum_range_succ', add_comm, mul_comm (v n),
      Nat.add_sub_cancel, Nat.sub_zero]
    congr 1
    apply sum_congr rfl
    intro i _
    rw [Nat.sub_sub, Nat.add_comm 1]

theorem dot_newton (s v : ℕ → ℤ) (n : ℕ) :
    dot (revPrefix (fun i => v (i+1)) n) (revPrefix (fun i => s (i+1)) n).reverse =
      ∑ i ∈ Ico 1 (n+1), s i * v (n+1-i) := by
  rw [dot_shift, sum_Ico_eq_sum_range, Nat.add_sub_cancel]
  apply sum_congr rfl
  intro i hi
  have := mem_range.mp hi
  rw [Nat.add_comm 1 i, show n - 1 - i + 1 = n + 1 - (i+1) by omega]

end BoydClean.LowTrace