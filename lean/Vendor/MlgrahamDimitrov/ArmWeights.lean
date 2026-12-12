-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/ArmWeights.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib

/-!
# The weights prescribed by the directions

The arcs of the omitted star meet the prescribed directions in the reverse order — the boundary
parameter runs one way and the star's argument the other — and consecutive arcs differ in direction
by `π·p_j`. So the weights are forced: `π·p_j` is the gap between consecutive directions, with the
weight at index `0` taking up the gap that closes the circle.

Everything here is bookkeeping about that assignment: the weights are positive, they sum to `2`, and
the partial sums recover the directions.
-/

open Real Finset

namespace LeanEval.ArmWeights

variable {M : ℕ}

/-- The prescribed directions, in the order the arcs meet them. -/
noncomputable def dir (θ : Fin (M + 1) → ℝ) (k : Fin (M + 1)) : ℝ := θ k.rev

/-- The directions, extended past the last index by one full turn. -/
noncomputable def dirExt (θ : Fin (M + 1) → ℝ) (i : ℕ) : ℝ :=
  if h : i < M + 1 then dir θ ⟨i, h⟩ else dir θ ⟨0, Nat.succ_pos M⟩ - 2 * π

lemma dirExt_of_lt (θ : Fin (M + 1) → ℝ) {i : ℕ} (h : i < M + 1) :
    dirExt θ i = dir θ ⟨i, h⟩ := by
  simp [dirExt, h]

lemma dirExt_last (θ : Fin (M + 1) → ℝ) :
    dirExt θ (M + 1) = dir θ ⟨0, Nat.succ_pos M⟩ - 2 * π := by
  simp [dirExt]

/-- The weights: the gaps between consecutive directions, in units of `π`. -/
noncomputable def wt (θ : Fin (M + 1) → ℝ) (i : Fin (M + 1)) : ℝ :=
  (dirExt θ ((i - 1 : Fin (M + 1)) : ℕ) - dirExt θ (((i - 1 : Fin (M + 1)) : ℕ) + 1)) / π

/-- Each step of the extended direction sequence is a genuine gap. -/
lemma dirExt_sub_pos {θ : Fin (M + 1) → ℝ} (hmono : StrictMono θ)
    (hrange : θ ⟨M, Nat.lt_succ_self M⟩ - θ ⟨0, Nat.succ_pos M⟩ < 2 * π) (i : ℕ) (hi : i < M + 1) :
    0 < dirExt θ i - dirExt θ (i + 1) := by
  rcases lt_or_ge (i + 1) (M + 1) with h | h
  · rw [dirExt_of_lt θ hi, dirExt_of_lt θ h]
    simp only [dir]
    refine sub_pos.2 (hmono ?_)
    rw [Fin.lt_def, Fin.val_rev, Fin.val_rev]
    simp only []
    omega
  · have hiM : i = M := by omega
    have hfin : (⟨i, hi⟩ : Fin (M + 1)) = ⟨M, Nat.lt_succ_self M⟩ := Fin.ext hiM
    have h2 : dirExt θ (i + 1) = dir θ ⟨0, Nat.succ_pos M⟩ - 2 * π := by
      rw [hiM]; exact dirExt_last θ
    rw [dirExt_of_lt θ hi, h2, hfin]
    simp only [dir]
    have h0 : (⟨M, Nat.lt_succ_self M⟩ : Fin (M + 1)).rev = ⟨0, Nat.succ_pos M⟩ := by
      apply Fin.ext; simp [Fin.val_rev]
    have h1 : (⟨0, Nat.succ_pos M⟩ : Fin (M + 1)).rev = ⟨M, Nat.lt_succ_self M⟩ := by
      apply Fin.ext; simp [Fin.val_rev]
    rw [h0, h1]
    linarith [hrange]

/-- The weights are positive. -/
theorem wt_pos {θ : Fin (M + 1) → ℝ} (hmono : StrictMono θ)
    (hrange : θ ⟨M, Nat.lt_succ_self M⟩ - θ ⟨0, Nat.succ_pos M⟩ < 2 * π) (i : Fin (M + 1)) :
    0 < wt θ i := by
  rw [wt]
  exact div_pos (dirExt_sub_pos hmono hrange _ (i - 1).isLt) Real.pi_pos

/-- The weights sum to `2`. -/
theorem sum_wt (θ : Fin (M + 1) → ℝ) : ∑ i, wt θ i = 2 := by
  have hbij : ∑ i : Fin (M + 1),
      (dirExt θ ((i - 1 : Fin (M + 1)) : ℕ) - dirExt θ (((i - 1 : Fin (M + 1)) : ℕ) + 1))
      = ∑ j : Fin (M + 1), (dirExt θ (j : ℕ) - dirExt θ ((j : ℕ) + 1)) :=
    Fintype.sum_equiv (Equiv.subRight (1 : Fin (M + 1))) _ _ (fun i => rfl)
  have hrange : ∑ j : Fin (M + 1), (dirExt θ (j : ℕ) - dirExt θ ((j : ℕ) + 1))
      = ∑ i ∈ Finset.range (M + 1), (dirExt θ i - dirExt θ (i + 1)) :=
    Fin.sum_univ_eq_sum_range (fun i => dirExt θ i - dirExt θ (i + 1)) (M + 1)
  have htel : ∑ i ∈ Finset.range (M + 1), (dirExt θ i - dirExt θ (i + 1))
      = dirExt θ 0 - dirExt θ (M + 1) :=
    Finset.sum_range_sub' (fun i => dirExt θ i) (M + 1)
  simp only [wt]
  rw [← Finset.sum_div, hbij, hrange, htel, dirExt_last, dirExt_of_lt θ (Nat.succ_pos M)]
  have : dir θ ⟨0, Nat.succ_pos M⟩ - (dir θ ⟨0, Nat.succ_pos M⟩ - 2 * π) = 2 * π := by ring
  rw [this]
  field_simp

/-- The weight at a nonzero index is the corresponding gap. -/
lemma wt_of_ne_zero (θ : Fin (M + 1) → ℝ) {i : Fin (M + 1)} (hi : i ≠ 0) :
    wt θ i = (dirExt θ ((i : ℕ) - 1) - dirExt θ ((i : ℕ) - 1 + 1)) / π := by
  rw [wt, Fin.coe_sub_one, if_neg hi]

/-- **The partial sums of the weights recover the directions.** -/
theorem pi_mul_sum_gt (θ : Fin (M + 1) → ℝ) (k : Fin (M + 1)) :
    π * ∑ j ∈ Finset.univ.filter (fun j : Fin (M + 1) => k < j), wt θ j
      = dir θ k - dir θ ⟨M, Nat.lt_succ_self M⟩ := by
  classical
  set F : ℕ → ℝ := fun i => dirExt θ i with hF
  -- rewrite the filtered sum over `Fin` as a filtered sum over `range`
  have h1 : ∑ j ∈ Finset.univ.filter (fun j : Fin (M + 1) => k < j), wt θ j
      = ∑ j : Fin (M + 1), (if (k : ℕ) < (j : ℕ) then (F ((j : ℕ) - 1) - F (j : ℕ)) / π else 0) := by
    rw [Finset.sum_filter]
    refine Finset.sum_congr rfl fun j _ => ?_
    by_cases hkj : (k : ℕ) < (j : ℕ)
    · have hj0 : j ≠ 0 := by
        intro h
        rw [h] at hkj
        simp at hkj
      have : k < j := by rwa [Fin.lt_def]
      rw [if_pos this, if_pos hkj, wt_of_ne_zero θ hj0]
      have hj1 : (j : ℕ) - 1 + 1 = (j : ℕ) := by omega
      rw [hj1]
    · have : ¬ k < j := by rwa [Fin.lt_def]
      rw [if_neg this, if_neg hkj]
  have h2 : ∑ j : Fin (M + 1), (if (k : ℕ) < (j : ℕ) then (F ((j : ℕ) - 1) - F (j : ℕ)) / π else 0)
      = ∑ i ∈ Finset.range (M + 1), (if (k : ℕ) < i then (F (i - 1) - F i) / π else 0) :=
    Fin.sum_univ_eq_sum_range (fun i => if (k : ℕ) < i then (F (i - 1) - F i) / π else 0) (M + 1)
  have h3 : ∑ i ∈ Finset.range (M + 1), (if (k : ℕ) < i then (F (i - 1) - F i) / π else 0)
      = ∑ i ∈ Finset.Ico ((k : ℕ) + 1) (M + 1), (F (i - 1) - F i) / π := by
    rw [← Finset.sum_filter]
    refine Finset.sum_congr ?_ fun i _ => rfl
    ext i
    simp only [Finset.mem_filter, Finset.mem_range, Finset.mem_Ico]
    omega
  have h4 : ∑ i ∈ Finset.Ico ((k : ℕ) + 1) (M + 1), (F (i - 1) - F i) / π
      = ∑ m ∈ Finset.range (M - (k : ℕ)),
          (F ((k : ℕ) + m) - F ((k : ℕ) + m + 1)) / π := by
    rw [Finset.sum_Ico_eq_sum_range]
    have hlen : M + 1 - ((k : ℕ) + 1) = M - (k : ℕ) := by omega
    rw [hlen]
    refine Finset.sum_congr rfl fun m _ => ?_
    have h5 : (k : ℕ) + 1 + m - 1 = (k : ℕ) + m := by omega
    have h6 : (k : ℕ) + 1 + m = (k : ℕ) + m + 1 := by omega
    rw [h5, h6]
  have h7 : ∑ m ∈ Finset.range (M - (k : ℕ)), (F ((k : ℕ) + m) - F ((k : ℕ) + m + 1)) / π
      = (F (k : ℕ) - F M) / π := by
    rw [← Finset.sum_div]
    congr 1
    have hts := Finset.sum_range_sub' (fun m => F ((k : ℕ) + m)) (M - (k : ℕ))
    have hend : (k : ℕ) + (M - (k : ℕ)) = M := by omega
    simp only [hend, Nat.add_zero] at hts
    exact hts
  rw [h1, h2, h3, h4, h7]
  simp only [hF]
  rw [dirExt_of_lt θ k.isLt, dirExt_of_lt θ (Nat.lt_succ_self M)]
  have hk : (⟨(k : ℕ), k.isLt⟩ : Fin (M + 1)) = k := Fin.ext rfl
  rw [hk]
  field_simp

end LeanEval.ArmWeights
