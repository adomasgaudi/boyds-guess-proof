-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/Realize.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Vendor.MlgrahamDimitrov.MaxInterior

/-!
# Nearby positions come from a configuration

The equalisation argument needs the optimum to be a local maximum in the **positions**, which range
over an open subset of `ℝⁿ` — not over the `(n−1)`-dimensional family of gap vectors. The two are
reconciled by rotation: an arbitrary increasing tuple `y` is the position vector of the gap
configuration built from its own successive differences, rotated so that `y 0` sits at the origin.

The successive differences are uniform — including the one that closes the circle — once `y` is
extended past the last index by `y 0 + 2π`.
-/

open Real

namespace LeanEval.Realize

variable {n : ℕ}

/-- `y`, extended past the last index by one full turn. -/
noncomputable def ext (hz : 0 < n) (y : Fin n → ℝ) (i : ℕ) : ℝ :=
  if h : i < n then y ⟨i, h⟩ else 2 * π + y ⟨0, hz⟩

/-- The gaps of `y`: its successive differences, the last one closing the circle. -/
noncomputable def gaps (hz : 0 < n) (y : Fin n → ℝ) (k : Fin n) : ℝ :=
  ext hz y ((k : ℕ) + 1) - ext hz y (k : ℕ)

lemma ext_of_lt (hz : 0 < n) (y : Fin n → ℝ) {i : ℕ} (h : i < n) :
    ext hz y i = y ⟨i, h⟩ := by
  simp [ext, h]

lemma ext_n (hz : 0 < n) (y : Fin n → ℝ) : ext hz y n = 2 * π + y ⟨0, hz⟩ := by
  simp [ext]

/-- The gaps sum to a full turn. -/
theorem sum_gaps (hz : 0 < n) (y : Fin n → ℝ) : ∑ k, gaps hz y k = 2 * π := by
  have h1 : ∑ k : Fin n, gaps hz y k
      = ∑ i ∈ Finset.range n, (ext hz y (i + 1) - ext hz y i) := by
    simp only [gaps]
    exact Fin.sum_univ_eq_sum_range (fun i => ext hz y (i + 1) - ext hz y i) n
  rw [h1, Finset.sum_range_sub (fun i => ext hz y i) n, ext_n, ext_of_lt hz y hz]
  ring

/-- The positions of the gap configuration are `y`, rotated to start at the origin. -/
theorem pos_gaps (hz : 0 < n) (y : Fin n → ℝ) (k : Fin n) :
    Config.pos (gaps hz y) k = y k - y ⟨0, hz⟩ := by
  obtain ⟨i, hi⟩ := k
  induction i with
  | zero =>
      rw [Config.pos_zero hz]
      simp
  | succ m ih =>
      have hm : m < n := Nat.lt_of_succ_lt hi
      have h1 : Config.pos (gaps hz y) ⟨m + 1, hi⟩
          = Config.pos (gaps hz y) ⟨m, hm⟩ + gaps hz y ⟨m, hm⟩ :=
        Config.pos_succ (k := ⟨m, hm⟩) hi
      rw [h1, ih hm]
      simp only [gaps]
      rw [ext_of_lt hz y hm, ext_of_lt hz y hi]
      ring

/-- The neighbourhood of a position vector on which realisation works. -/
def near (η : ℝ) (x : Fin n → ℝ) : Set (Fin n → ℝ) := {y | ∀ j, |y j - x j| < η}

lemma isOpen_near (η : ℝ) (x : Fin n → ℝ) : IsOpen (near η x) := by
  have : near η x = ⋂ j : Fin n, {y : Fin n → ℝ | |y j - x j| < η} := by
    ext y; simp [near, Set.mem_iInter]
  rw [this]
  refine isOpen_iInter_of_finite fun j => ?_
  exact isOpen_lt (by fun_prop) continuous_const

lemma mem_near_self {η : ℝ} (hη : 0 < η) (x : Fin n → ℝ) : x ∈ near η x := by
  intro j; simpa using hη

/-- **The rotated tips stay strictly inside the arcs of the nearby configuration.** -/
theorem offsets_mem (hz : 0 < n) {g s : Fin n → ℝ} (hg : ∀ k, 0 < g k)
    (hgsum : ∑ k, g k = 2 * π) {η : ℝ} (hη : 0 < η)
    (hηs : ∀ k, 2 * η ≤ s k) (hηg : ∀ k, 2 * η ≤ g k - s k)
    {y : Fin n → ℝ} (hy : y ∈ near η (Config.pos g)) (k : Fin n) :
    0 < Config.tip g s k - y k ∧ Config.tip g s k - y k < gaps hz y k := by
  have hyk := hy k
  rw [abs_lt] at hyk
  constructor
  · have := hηs k
    simp only [Config.tip]
    linarith [hyk.1, hyk.2]
  · rcases lt_or_ge ((k : ℕ) + 1) n with hnext | hnext
    · have hyk1 := hy ⟨(k : ℕ) + 1, hnext⟩
      rw [abs_lt] at hyk1
      have hposn : Config.pos g ⟨(k : ℕ) + 1, hnext⟩ = Config.pos g k + g k :=
        Config.pos_succ hnext
      have hgapeq : gaps hz y k = y ⟨(k : ℕ) + 1, hnext⟩ - y k := by
        simp only [gaps]
        rw [ext_of_lt hz y hnext, ext_of_lt hz y k.isLt]
      rw [hgapeq]
      simp only [Config.tip]
      rw [hposn] at hyk1
      linarith [hηg k, hyk1.1]
    · have hlast : (k : ℕ) + 1 = n := le_antisymm k.isLt hnext
      have hy0 := hy ⟨0, hz⟩
      rw [abs_lt, Config.pos_zero hz] at hy0
      have hgapeq : gaps hz y k = 2 * π + y ⟨0, hz⟩ - y k := by
        simp only [gaps, hlast]
        rw [ext_n hz y, ext_of_lt hz y k.isLt]
      have hend : Config.pos g k + g k = 2 * π := Config.pos_add_eq_two_pi hgsum hlast
      rw [hgapeq]
      simp only [Config.tip]
      linarith [hηg k, hy0.1, hend]

end LeanEval.Realize
