-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/ArcPartition.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib
import Vendor.MlgrahamDimitrov.CircleBoundary

/-!
# Constant reduction offset on an arc

`bArg_affine` and `concaveOn_bLogMod` both need, for each spike, a **single** integer `k` with
`ε − φⱼ − 2πk ∈ (−π, π)` for every `ε` in the arc. That integer exists exactly when the arc contains
no antipode of the `j`-th spike, and the reason is elementary: the reduction offset is a floor, and a
floor is constant on any interval containing no integer.

This file proves that, and derives the offset.
-/

open Real Set

namespace LeanEval.ArcPartition

/-- **A floor is constant on an interval containing no integer.** -/
theorem floor_eq_of_Ioo_int_free {u v : ℝ} (hnone : ∀ z : ℤ, (z : ℝ) ∉ Ioo u v)
    {x y : ℝ} (hx : x ∈ Ioo u v) (hy : y ∈ Ioo u v) : ⌊x⌋ = ⌊y⌋ := by
  have key : ∀ a b : ℝ, a ∈ Ioo u v → b ∈ Ioo u v → a ≤ b → ⌊a⌋ = ⌊b⌋ := by
    intro a b ha hb hab
    refine le_antisymm (Int.floor_le_floor hab) ?_
    by_contra hlt
    push_neg at hlt
    have hab' : ⌊a⌋ < ⌊b⌋ := hlt
    have h1 : a < (⌊b⌋ : ℝ) := by
      have := Int.lt_floor_add_one a
      have hcast : ((⌊a⌋ : ℤ) : ℝ) + 1 ≤ ((⌊b⌋ : ℤ) : ℝ) := by
        exact_mod_cast Int.add_one_le_iff.mpr hab'
      linarith
    have h2 : ((⌊b⌋ : ℤ) : ℝ) ≤ b := Int.floor_le b
    rcases eq_or_lt_of_le h2 with heq | hlt2
    · exact hnone ⌊b⌋ (by rw [heq]; exact hb)
    · exact hnone ⌊b⌋ ⟨lt_trans ha.1 h1, lt_trans hlt2 hb.2⟩
  rcases le_total x y with h | h
  · exact key x y hx hy h
  · exact (key y x hy hx h).symm

/-- The reduction offset, as a floor. -/
theorem red_eq_sub_floor (x : ℝ) :
    LeanEval.CircleBoundary.red x = x - (⌈(x - π) / (2 * π)⌉ : ℤ) * (2 * π) := by
  refine LeanEval.CircleBoundary.red_eq_sub ?_
  have hpi : (0 : ℝ) < 2 * π := Real.two_pi_pos
  set k : ℤ := ⌈(x - π) / (2 * π)⌉ with hk
  have hlow : (x - π) / (2 * π) ≤ (k : ℝ) := Int.le_ceil _
  have hhigh : (k : ℝ) < (x - π) / (2 * π) + 1 := Int.ceil_lt_add_one _
  constructor
  · have : (k : ℝ) * (2 * π) < x + π := by
      rw [← sub_lt_iff_lt_add]
      calc (k : ℝ) * (2 * π) - π < ((x - π) / (2 * π) + 1) * (2 * π) - π := by nlinarith
        _ = x + π - π := by field_simp; ring
        _ = x := by ring
    linarith
  · have : (x - π) ≤ (k : ℝ) * (2 * π) := by
      rw [div_le_iff₀ hpi] at hlow
      linarith
    linarith

theorem ceil_eq_of_Ioo_int_free {u v : ℝ} (hnone : ∀ z : ℤ, (z : ℝ) ∉ Ioo u v)
    {x y : ℝ} (hx : x ∈ Ioo u v) (hy : y ∈ Ioo u v) : ⌈x⌉ = ⌈y⌉ := by
  have hneg : ∀ z : ℤ, (z : ℝ) ∉ Ioo (-v) (-u) := by
    intro z hz
    refine hnone (-z) ⟨?_, ?_⟩
    · push_cast
      linarith [hz.2]
    · push_cast
      linarith [hz.1]
  have hfl := floor_eq_of_Ioo_int_free hneg (x := -x) (y := -y)
    ⟨by linarith [hx.2], by linarith [hx.1]⟩ ⟨by linarith [hy.2], by linarith [hy.1]⟩
  have hx' : ⌊-x⌋ = -⌈x⌉ := Int.floor_neg
  have hy' : ⌊-y⌋ = -⌈y⌉ := Int.floor_neg
  rw [hx', hy'] at hfl
  omega

/-- **The reduction offset is constant on an antipode-free arc.** -/
theorem exists_offset {x y φ : ℝ} (hxy : x < y)
    (hnone : ∀ ε ∈ Ioo x y, LeanEval.CircleBoundary.red (ε - φ) ≠ π) :
    ∃ k : ℤ, ∀ ε ∈ Ioo x y, ε - φ - (k : ℝ) * (2 * π) ∈ Ioo (-π) π := by
  have hpi : (0 : ℝ) < 2 * π := Real.two_pi_pos
  set ε₀ : ℝ := (x + y) / 2 with hε₀
  have hε₀mem : ε₀ ∈ Ioo x y := ⟨by rw [hε₀]; linarith, by rw [hε₀]; linarith⟩
  refine ⟨⌈(ε₀ - φ - π) / (2 * π)⌉, fun ε hε => ?_⟩
  -- the image interval contains no integer
  have hfree : ∀ z : ℤ, (z : ℝ) ∉ Ioo ((x - φ - π) / (2 * π)) ((y - φ - π) / (2 * π)) := by
    intro z hz
    have h1 : x < φ + π + (z : ℝ) * (2 * π) := by
      have h := hz.1
      rw [div_lt_iff₀ hpi] at h
      linarith
    have h2 : φ + π + (z : ℝ) * (2 * π) < y := by
      have h := hz.2
      rw [lt_div_iff₀ hpi] at h
      linarith
    refine hnone (φ + π + (z : ℝ) * (2 * π)) ⟨h1, h2⟩ ?_
    have harg : φ + π + (z : ℝ) * (2 * π) - φ = π + (z : ℝ) * (2 * π) := by ring
    rw [harg]
    have hsub : LeanEval.CircleBoundary.red (π + (z : ℝ) * (2 * π))
        = π + (z : ℝ) * (2 * π) - (z : ℝ) * (2 * π) := by
      refine LeanEval.CircleBoundary.red_eq_sub ?_
      constructor
      · have := Real.pi_pos
        linarith
      · linarith
    rw [hsub]
    ring
  have hmem1 : (ε - φ - π) / (2 * π) ∈ Ioo ((x - φ - π) / (2 * π)) ((y - φ - π) / (2 * π)) := by
    constructor
    · rw [div_lt_div_iff₀ hpi hpi]
      nlinarith [hε.1]
    · rw [div_lt_div_iff₀ hpi hpi]
      nlinarith [hε.2]
  have hmem2 : (ε₀ - φ - π) / (2 * π) ∈ Ioo ((x - φ - π) / (2 * π)) ((y - φ - π) / (2 * π)) := by
    constructor
    · rw [div_lt_div_iff₀ hpi hpi]
      nlinarith [hε₀mem.1]
    · rw [div_lt_div_iff₀ hpi hpi]
      nlinarith [hε₀mem.2]
  have hceq : ⌈(ε - φ - π) / (2 * π)⌉ = ⌈(ε₀ - φ - π) / (2 * π)⌉ :=
    ceil_eq_of_Ioo_int_free hfree hmem1 hmem2
  have hred := red_eq_sub_floor (ε - φ)
  rw [show (ε - φ - π) = (ε - φ) - π from rfl] at hceq
  rw [hceq] at hred
  have hne := hnone ε hε
  have hmemIoc := LeanEval.CircleBoundary.red_mem (ε - φ)
  rw [hred] at hmemIoc hne
  exact ⟨hmemIoc.1, lt_of_le_of_ne hmemIoc.2 hne⟩

/-! ### Enumerating a finite set in order

The arcs are cut at the antipodes, so the partition is the sorted enumeration of a finite set of
reals with the property that **nothing lies strictly between consecutive elements** — which is what
makes each arc antipode-free, hence what `exists_offset` consumes.
-/

/-- The sorted enumeration of a finite set of reals, with the gap property. -/
theorem exists_sorted_enum (S : Finset ℝ) :
    ∃ τ : ℕ → ℝ,
      (∀ k, ∀ h : k < S.card, τ k ∈ S)
      ∧ (∀ k, k + 1 < S.card → τ k < τ (k + 1))
      ∧ (∀ x ∈ S, ∃ k, ∃ _ : k < S.card, τ k = x)
      ∧ (∀ k, k + 1 < S.card → ∀ x ∈ S, τ k < x → τ (k + 1) ≤ x)
      ∧ (∀ k, ∀ _ : k < S.card, ∀ x ∈ S, τ 0 ≤ x)
      ∧ (∀ x ∈ S, x ≤ τ (S.card - 1)) := by
  classical
  by_cases hcard : S.card = 0
  · refine ⟨fun _ => 0, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro k h
      rw [hcard] at h
      exact absurd h (by omega)
    · intro k hk
      rw [hcard] at hk
      exact absurd hk (by omega)
    · intro x hx
      rw [Finset.card_eq_zero.mp hcard] at hx
      exact absurd hx (by simp)
    · intro k hk
      rw [hcard] at hk
      exact absurd hk (by omega)
    · intro k h
      rw [hcard] at h
      exact absurd h (by omega)
    · intro x hx
      rw [Finset.card_eq_zero.mp hcard] at hx
      exact absurd hx (by simp)
  have hpos : 0 < S.card := Nat.pos_of_ne_zero hcard
  set e : Fin S.card ↪o ℝ := S.orderEmbOfFin rfl with he
  refine ⟨fun k => if h : k < S.card then e ⟨k, h⟩ else 0, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro k h
    dsimp only
    rw [dif_pos h]
    exact S.orderEmbOfFin_mem rfl ⟨k, h⟩
  · intro k hk
    dsimp only
    have hk0 : k < S.card := by omega
    rw [dif_pos hk0, dif_pos hk]
    exact e.strictMono (by simp [Fin.lt_def])
  · intro x hx
    have : x ∈ Set.range e := by
      rw [he, S.range_orderEmbOfFin rfl]
      exact hx
    obtain ⟨i, hi⟩ := this
    exact ⟨i, i.2, by dsimp only; rw [dif_pos i.2]; simpa using hi⟩
  · intro k hk x hx hlt
    dsimp only at hlt ⊢
    have hk0 : k < S.card := by omega
    have hxr : x ∈ Set.range e := by
      rw [he, S.range_orderEmbOfFin rfl]
      exact hx
    obtain ⟨i, hi⟩ := hxr
    rw [dif_pos hk0] at hlt
    rw [dif_pos hk, ← hi]
    refine e.monotone ?_
    have hki : (⟨k, hk0⟩ : Fin S.card) < i := by
      rw [← e.lt_iff_lt]
      rw [hi]
      exact hlt
    simp only [Fin.le_def]
    have := hki
    simp only [Fin.lt_def] at this
    omega
  · intro k hk x hx
    dsimp only
    have hxr : x ∈ Set.range e := by
      rw [he, S.range_orderEmbOfFin rfl]
      exact hx
    obtain ⟨i, hi⟩ := hxr
    rw [dif_pos hpos, ← hi]
    refine e.monotone ?_
    simp [Fin.le_def]
  · intro x hx
    dsimp only
    have hxr : x ∈ Set.range e := by
      rw [he, S.range_orderEmbOfFin rfl]
      exact hx
    obtain ⟨i, hi⟩ := hxr
    have hlast : S.card - 1 < S.card := by omega
    rw [dif_pos hlast, ← hi]
    refine e.monotone ?_
    simp only [Fin.le_def]
    have := i.2
    omega

/-! ### The partition of one turn

The antipodes, reduced to `(−π, π]`, form a finite set `A`. Enumerating it and appending
`min A + 2π` gives a partition of `[min A, min A + 2π]` — one full turn — whose nodes are exactly the
antipode positions in that window and whose open arcs contain none.
-/

theorem red_id {x : ℝ} (h : x ∈ Ioc (-π) π) : LeanEval.CircleBoundary.red x = x := by
  have := LeanEval.CircleBoundary.red_eq_sub (k := 0) (x := x) (by simpa using h)
  simpa using this

theorem red_sub {x : ℝ} (h : x ∈ Ioc π (3 * π)) :
    LeanEval.CircleBoundary.red x = x - 2 * π := by
  have hmem : x - (1 : ℤ) * (2 * π) ∈ Ioc (-π) π := by
    push_cast
    constructor
    · linarith [h.1]
    · linarith [h.2]
  have := LeanEval.CircleBoundary.red_eq_sub (k := 1) (x := x) hmem
  push_cast at this
  linarith [this]

/-- **The partition of one turn by the antipodes.** -/
theorem exists_partition (A : Finset ℝ) (hA : A.Nonempty) (hAsub : ∀ x ∈ A, x ∈ Ioc (-π) π) :
    ∃ (m : ℕ) (τ : ℕ → ℝ), 0 < m ∧ m = A.card
      ∧ τ m - τ 0 = 2 * π
      ∧ (∀ k < m, τ k ≤ τ (k + 1))
      ∧ (∀ k, k ≤ m → LeanEval.CircleBoundary.red (τ k) ∈ A)
      ∧ (∀ k < m, ∀ ε ∈ Ioo (τ k) (τ (k + 1)), LeanEval.CircleBoundary.red ε ∉ A) := by
  classical
  obtain ⟨σ, hmem, hstrict, hsurj, hgap, hmin, hmax⟩ := exists_sorted_enum A
  set m : ℕ := A.card with hm
  have hmpos : 0 < m := Finset.card_pos.mpr hA
  have hpi : (0 : ℝ) < π := Real.pi_pos
  set τ : ℕ → ℝ := fun k => if k < m then σ k else σ 0 + 2 * π with hτ
  have hτlt : ∀ k, k < m → τ k = σ k := fun k hk => by
    show (if k < m then σ k else σ 0 + 2 * π) = σ k
    exact if_pos hk
  have hτge : ∀ k, ¬ (k < m) → τ k = σ 0 + 2 * π := fun k hk => by
    show (if k < m then σ k else σ 0 + 2 * π) = σ 0 + 2 * π
    exact if_neg hk
  have hτ0 : τ 0 = σ 0 := hτlt 0 hmpos
  have hτm : τ m = σ 0 + 2 * π := hτge m (by omega)
  have hmin' : ∀ x ∈ A, σ 0 ≤ x := fun x hx => hmin 0 hmpos x hx
  have hmax' : ∀ x ∈ A, x ≤ σ (m - 1) := fun x hx => hmax x hx
  have hσmem : ∀ k, k < m → σ k ∈ A := fun k hk => hmem k hk
  refine ⟨m, τ, hmpos, rfl, ?_, ?_, ?_, ?_⟩
  · rw [hτ0, hτm]; ring
  · intro k hk
    rcases lt_or_ge (k + 1) m with h | h
    · rw [hτlt k hk, hτlt (k + 1) h]
      exact le_of_lt (hstrict k h)
    · rw [hτlt k hk, hτge (k + 1) (by omega)]
      have h1 : σ k ≤ π := (hAsub _ (hσmem k hk)).2
      have h2 : -π < σ 0 := (hAsub _ (hσmem 0 hmpos)).1
      linarith
  · intro k hk
    rcases lt_or_ge k m with h | h
    · rw [hτlt k h, red_id (hAsub _ (hσmem k h))]
      exact hσmem k h
    · rw [hτge k (by omega)]
      have hmem0 := hAsub _ (hσmem 0 hmpos)
      rw [red_sub ⟨by linarith [hmem0.1], by linarith [hmem0.2]⟩,
        show σ 0 + 2 * π - 2 * π = σ 0 from by ring]
      exact hσmem 0 hmpos
  · intro k hk ε hε hcon
    rcases lt_or_ge (k + 1) m with h | h
    · rw [hτlt k hk, hτlt (k + 1) h] at hε
      have h1 : -π < ε := lt_trans (hAsub _ (hσmem k hk)).1 hε.1
      have h2 : ε ≤ π := le_trans (le_of_lt hε.2) (hAsub _ (hσmem (k + 1) h)).2
      rw [red_id ⟨h1, h2⟩] at hcon
      exact absurd (hgap k h ε hcon hε.1) (not_le.mpr hε.2)
    · rw [hτlt k hk, hτge (k + 1) (by omega)] at hε
      have hkeq : k = m - 1 := by omega
      rcases le_or_gt ε π with hle | hgt
      · have h1 : -π < ε := lt_trans (hAsub _ (hσmem k hk)).1 hε.1
        rw [red_id ⟨h1, hle⟩] at hcon
        have hle2 := hmax' ε hcon
        rw [← hkeq] at hle2
        linarith [hε.1]
      · have hmem0 := hAsub _ (hσmem 0 hmpos)
        have h3 : ε ≤ 3 * π := by linarith [hε.2, hmem0.2]
        rw [red_sub ⟨hgt, h3⟩] at hcon
        have hge2 := hmin' _ hcon
        linarith [hε.2]

end LeanEval.ArcPartition
