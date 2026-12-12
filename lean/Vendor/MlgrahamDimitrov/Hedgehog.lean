-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/Hedgehog.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib
import Vendor.MlgrahamDimitrov.TransfiniteDiameter

/-!
# Hedgehogs

The set Dimitrov's argument runs on is a **hedgehog**: a finite union of straight segments from the
origin,

  `K(b₁, …, b_N) = ⋃ⱼ [0, bⱼ]`.

Several later phases need its basic topology — compactness (for the Fekete quantities and for
tightness of the empirical measures), connectedness and `0 ∈ K` (for the complement to be simply
connected), and a diameter bound (for the `diam ≤ 1` normalisation the logarithmic kernel assumes).
None of it is deep; all of it is needed, and it is cheaper to have it once than to rebuild it in
each phase.
-/

open Set Metric

namespace LeanEval.Hedgehog

/-- The hedgehog with spikes reaching `b j`. -/
noncomputable def hedgehog {ι : Type*} (b : ι → ℂ) : Set ℂ := ⋃ j, segment ℝ 0 (b j) -- PORT: needs noncomputable on 4.36 (Complex.instRCLike)

@[simp] theorem mem_hedgehog {ι : Type*} {b : ι → ℂ} {z : ℂ} :
    z ∈ hedgehog b ↔ ∃ j, z ∈ segment ℝ 0 (b j) := by
  simp [hedgehog]

theorem zero_mem_hedgehog {ι : Type*} [Nonempty ι] (b : ι → ℂ) : (0 : ℂ) ∈ hedgehog b := by
  obtain ⟨j⟩ := (inferInstance : Nonempty ι)
  exact mem_hedgehog.mpr ⟨j, left_mem_segment ℝ 0 _⟩

theorem hedgehog_nonempty {ι : Type*} [Nonempty ι] (b : ι → ℂ) : (hedgehog b).Nonempty :=
  ⟨0, zero_mem_hedgehog b⟩

theorem isCompact_hedgehog {ι : Type*} [Finite ι] (b : ι → ℂ) : IsCompact (hedgehog b) := by
  have : Fintype ι := Fintype.ofFinite ι
  refine isCompact_iUnion fun j => ?_
  rw [segment_eq_image]
  exact isCompact_Icc.image (by fun_prop)

/-- Every spike contains the origin, so a hedgehog is connected. -/
theorem isConnected_hedgehog {ι : Type*} [Nonempty ι] (b : ι → ℂ) : IsConnected (hedgehog b) := by
  refine ⟨hedgehog_nonempty b, ?_⟩
  refine isPreconnected_iUnion ⟨0, ?_⟩ fun j => (convex_segment (0 : ℂ) (b j)).isPreconnected
  simp only [Set.mem_iInter]
  exact fun j => left_mem_segment ℝ 0 _

/-- Points of a hedgehog are bounded by the longest spike. -/
theorem norm_le_of_mem_hedgehog {ι : Type*} {b : ι → ℂ} {z : ℂ} (hz : z ∈ hedgehog b)
    {r : ℝ} (hr : ∀ j, ‖b j‖ ≤ r) : ‖z‖ ≤ r := by
  obtain ⟨j, hj⟩ := mem_hedgehog.mp hz
  obtain ⟨s, t, hs, ht, hst, rfl⟩ := hj
  have hs' : s • (0 : ℂ) + t • b j = t • b j := by simp
  rw [hs', norm_smul, Real.norm_eq_abs, abs_of_nonneg ht]
  calc t * ‖b j‖ ≤ 1 * ‖b j‖ := by
        refine mul_le_mul_of_nonneg_right (by linarith) (norm_nonneg _)
    _ = ‖b j‖ := one_mul _
    _ ≤ r := hr j

/-- The `diam ≤ 1` normalisation used by the logarithmic kernel: spikes of length at most `1/2`
give mutual distances at most `1`. -/
theorem dist_le_one_of_mem {ι : Type*} {b : ι → ℂ} (hb : ∀ j, ‖b j‖ ≤ 1 / 2)
    {z w : ℂ} (hz : z ∈ hedgehog b) (hw : w ∈ hedgehog b) : ‖z - w‖ ≤ 1 := by
  have h1 := norm_le_of_mem_hedgehog hz hb
  have h2 := norm_le_of_mem_hedgehog hw hb
  calc ‖z - w‖ ≤ ‖z‖ + ‖w‖ := norm_sub_le z w
    _ ≤ 1 / 2 + 1 / 2 := add_le_add h1 h2
    _ = 1 := by norm_num

/-! ### The complement

`ExteriorEscape.exists_annulus_norm_le` requires `frontier V ⊆ K` for the region `V` the exterior
map lands in. For a hedgehog this is immediate from closedness, and worth recording once. -/

theorem isClosed_hedgehog {ι : Type*} [Finite ι] (b : ι → ℂ) : IsClosed (hedgehog b) :=
  (isCompact_hedgehog b).isClosed

theorem isOpen_compl_hedgehog {ι : Type*} [Finite ι] (b : ι → ℂ) : IsOpen (hedgehog b)ᶜ :=
  (isClosed_hedgehog b).isOpen_compl

/-- The frontier of the complement lands back in the hedgehog — the hypothesis the boundary-escape
argument consumes. -/
theorem frontier_compl_subset {ι : Type*} [Finite ι] (b : ι → ℂ) :
    frontier (hedgehog b)ᶜ ⊆ hedgehog b := by
  rw [frontier_compl]
  exact (isClosed_hedgehog b).frontier_subset

/-! ### The approximation machinery, specialised to hedgehogs

Everything `TransfiniteDiameter` needs — compactness and non-emptiness — a hedgehog has, so the
polynomial bound that discharges the arithmetic-algebraization hypothesis specialises directly. -/

open LeanEval.TransfiniteDiameter Polynomial

/-- **A hedgehog with a non-degenerate spike carries arbitrarily many distinct points**, so its
Fekete quantities are strictly positive. This discharges the positivity hypothesis that
`exists_monic_le_pow` carries. -/
theorem fekete_hedgehog_pos {ι : Type*} [Finite ι] {b : ι → ℂ} {j : ι} (hj : b j ≠ 0) (n : ℕ) :
    0 < fekete (hedgehog b) n := by
  refine fekete_pos (isCompact_hedgehog b)
    (a := fun i : Fin n => (((i : ℕ) : ℝ) / (n : ℝ)) • b j) ?_ ?_
  · intro i i' h
    simp only at h
    have hsub : ((((i : ℕ) : ℝ) / (n : ℝ)) - (((i' : ℕ) : ℝ) / (n : ℝ))) • b j = 0 := by
      rw [sub_smul, h, sub_self]
    rcases smul_eq_zero.mp hsub with hz | hz
    · have hn : (n : ℝ) ≠ 0 := by
        rcases Nat.eq_zero_or_pos n with rfl | hpos
        · exact absurd i.isLt (by simp)
        · exact_mod_cast ne_of_gt hpos
      have : ((i : ℕ) : ℝ) = ((i' : ℕ) : ℝ) := by
        field_simp at hz
        linarith [hz]
      exact Fin.ext (by exact_mod_cast this)
    · exact absurd hz hj
  · intro i
    refine mem_hedgehog.mpr ⟨j, ?_⟩
    have hn : (0 : ℝ) < (n : ℝ) := by
      rcases Nat.eq_zero_or_pos n with rfl | hpos
      · exact absurd i.isLt (by simp)
      · exact_mod_cast hpos
    have h0 : (0 : ℝ) ≤ ((i : ℕ) : ℝ) / (n : ℝ) := by positivity
    have h1 : ((i : ℕ) : ℝ) / (n : ℝ) ≤ 1 := by
      rw [div_le_one hn]
      exact_mod_cast le_of_lt i.isLt
    exact ⟨1 - ((i : ℕ) : ℝ) / (n : ℝ), ((i : ℕ) : ℝ) / (n : ℝ), by linarith, h0, by ring, by simp⟩

/-- **Monic polynomials small on a hedgehog**, from a bound on its Fekete quantity. This is the
hypothesis a Pólya–Bertrandias rationality theorem consumes, stated for the set Dimitrov's argument
actually runs on. -/
theorem exists_monic_le_pow_hedgehog {ι : Type*} [Finite ι] [Nonempty ι] {b : ι → ℂ} {j : ι}
    (hj : b j ≠ 0) {ρ : ℝ} (hρ : 0 ≤ ρ) (n : ℕ)
    (hfek : fekete (hedgehog b) (n + 1) ^ 2 ≤ ρ ^ (n * (n + 1))) :
    ∃ p : ℂ[X], p.Monic ∧ p.natDegree = n ∧ ∀ z ∈ hedgehog b, ‖p.eval z‖ ≤ ρ ^ n :=
  exists_monic_le_pow (isCompact_hedgehog b) (hedgehog_nonempty b) hρ n
    (fekete_hedgehog_pos hj (n + 1)) hfek

end LeanEval.Hedgehog
