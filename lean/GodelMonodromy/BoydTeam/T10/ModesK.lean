import Mathlib
import GodelMonodromy.BoydTeam.T10.RowsQ
import GodelMonodromy.BoydTeam.T3.DatumBB

/-!
# T10: the program's acceptance of a leaf gives the chain's mode (rows k = 2..5)

AI-only (Lean team member T10, integrator, 13 Dec 2026), unrefereed.  New file; edits nothing.

`AccMS m sg sh x1 x2 B` is what `unified/spec_region.py` `cell_ok` checks for one `(m, sig)` on a leaf with rational
data `sh = R(sinh_up(x2))`, cell bounds `B n sg` (`cell_B`), threshold `T = m − B(m, sg) − 2 m sh`:
* `m = 1`: `0 < T`;  `m = 2, sg = +1`: `0 < T`;  `m = 2, sg = −1`: `(x2/2) Bmax_1² < T`;
* `m ≥ 3`: the crude remainder `qrem Bmax m < T` (BOYD-F Lemma 4), or the Schur box branch and bound result
  `RemBound_m sg x1 x2 (box lo_n = −B(n,+), hi_n = B(n,−)) T` (T7 `RemBound3`, T3 `RemBound4/5`).
`LeafAccept k` = `4 sh < 1` (skip) or `AccMS` for every `1 ≤ m ≤ k`, both signs.

`leaf_mode` (PROVED): for the datum built from `P` (`T10.datum`), if `x = log M(P)` lies in `[x1, x2]`, the bounds
bound the actual outside sums (`sg · Oout P n ≤ B(n, sg)`, `n ≤ k`), and the leaf is accepted, then the leaf is in a
mode of `BoydF345Chain.Mode` for `P` with the bound `B(m, sig)`.  It combines T10 `mode_k2` (m ≤ 2), T3
`datum_mode_direct` (crude, m ≥ 3) and T3 `datum_bb3/4/5` (branch and bound).
-/

namespace BoydTeam.T10

open Polynomial BoydAssembly BoydTeam.T2 BoydF345Chain

noncomputable section

/-- `Bmax_n = max(B(n,+), B(n,−))`. -/
def bmaxQ (B : ℕ → ℤ → ℚ) (n : ℕ) : ℚ := max (B n 1) (B n (-1))

/-- The program's acceptance of `(m, sg)` on a leaf. -/
def AccMS (m : ℕ) (sg : ℤ) (sh x1 x2 : ℚ) (B : ℕ → ℤ → ℚ) : Prop :=
  (m = 1 ∧ 0 < (m : ℚ) - B m sg - 2 * m * sh) ∨
  (m = 2 ∧ sg = 1 ∧ 0 < (m : ℚ) - B m sg - 2 * m * sh) ∨
  (m = 2 ∧ sg = -1 ∧ x2 / 2 * bmaxQ B 1 ^ 2 < (m : ℚ) - B m sg - 2 * m * sh) ∨
  (3 ≤ m ∧ BoydTeam.T3.qrem (fun n => ((bmaxQ B n : ℚ) : ℝ)) m < (((m : ℚ) - B m sg - 2 * m * sh : ℚ) : ℝ)) ∨
  (m = 3 ∧ BoydTeam.T7.Rem3.RemBound3 sg x1 x2 (-B 1 1) (B 1 (-1)) (-B 2 1) (B 2 (-1))
    ((m : ℚ) - B m sg - 2 * m * sh)) ∨
  (m = 4 ∧ BoydTeam.T3.RemBound4 sg x1 x2 (-B 1 1) (B 1 (-1)) (-B 2 1) (B 2 (-1)) (-B 3 1) (B 3 (-1))
    ((m : ℚ) - B m sg - 2 * m * sh)) ∨
  (m = 5 ∧ BoydTeam.T3.RemBound5 sg x1 x2 (-B 1 1) (B 1 (-1)) (-B 2 1) (B 2 (-1)) (-B 3 1) (B 3 (-1))
    (-B 4 1) (B 4 (-1)) ((m : ℚ) - B m sg - 2 * m * sh))

/-- The program's acceptance of a leaf for row `k` (`spec_region.cell_ok`). -/
def LeafAccept (k : ℕ) (sh x1 x2 : ℚ) (B : ℕ → ℤ → ℚ) : Prop :=
  4 * sh < 1 ∨ ∀ m, 1 ≤ m → m ≤ k → ∀ sg : ℤ, (sg = 1 ∨ sg = -1) → AccMS m sg sh x1 x2 B

/-- The real-valued bound with a real sign, as in `progB`. -/
def BR (B : ℕ → ℤ → ℚ) (n : ℕ) (sg : ℝ) : ℝ := ((B n (if sg = 1 then 1 else -1) : ℚ) : ℝ)

theorem BR_one (B : ℕ → ℤ → ℚ) (n : ℕ) : BR B n 1 = B n 1 := by simp [BR]
theorem BR_neg (B : ℕ → ℤ → ℚ) (n : ℕ) : BR B n (-1) = B n (-1) := by
  simp [BR, show (-1 : ℝ) ≠ 1 by norm_num]

/-- `K2Schur` for the datum of any row `k ≤ 5` when its first index is `≤ 2`. -/
theorem datum_k2schur_of {k : ℕ} (hk : k ≤ 5) (P : ℤ[X]) hP hu hr hkP
    (hm2 : (datum k hk P hP hu hr hkP).m ≤ 2) : K2Schur (datum k hk P hP hu hr hkP) := by
  have h4 : (BoydTeam.T4.schurChooser k P hP hu hr hkP).m ≤ 4 := le_trans hm2 (by norm_num)
  unfold datum chooserRD5
  rw [toRD5_eq_toRD4 _ h4]
  exact k2schur_toRD4 _ h4

theorem accMS_le2 {m : ℕ} {sg : ℤ} {sh x1 x2 : ℚ} {B : ℕ → ℤ → ℚ} (h : AccMS m sg sh x1 x2 B) (hm : m ≤ 2) :
    (m = 1 ∧ 0 < (m : ℚ) - B m sg - 2 * m * sh) ∨ (m = 2 ∧ sg = 1 ∧ 0 < (m : ℚ) - B m sg - 2 * m * sh) ∨
    (m = 2 ∧ sg = -1 ∧ x2 / 2 * bmaxQ B 1 ^ 2 < (m : ℚ) - B m sg - 2 * m * sh) := by
  rcases h with h | h | h | h | h | h | h
  · exact Or.inl h
  · exact Or.inr (Or.inl h)
  · exact Or.inr (Or.inr h)
  all_goals (exfalso; omega)

/-- **Program acceptance of a leaf ⟹ mode of the chain**, for the datum built from `P`. -/
theorem leaf_mode {k : ℕ} (hk : k ≤ 5) (hk2 : 2 ≤ k) (P : ℤ[X]) hP hu hr hkP (sh x1 x2 : ℚ) (B : ℕ → ℤ → ℚ)
    (hx1 : (x1 : ℝ) ≤ xOut P) (hx2 : xOut P ≤ (x2 : ℝ))
    (hO : ∀ n, 1 ≤ n → n ≤ k → ∀ sg : ℤ, (sg = 1 ∨ sg = -1) → (sg : ℝ) * BoydTeam.T4.Oout P n ≤ B n sg)
    (hacc : LeafAccept k sh x1 x2 B) :
    Mode (datum k hk P hP hu hr hkP).m (xOut P) (sh : ℝ)
      (BR B (datum k hk P hP hu hr hkP).m (sigOf (datum k hk P hP hu hr hkP)))
      ((((datum k hk P hP hu hr hkP).S (datum k hk P hP hu hr hkP).m : ℚ)) : ℝ)
      ((datum k hk P hP hu hr hkP).I (datum k hk P hP hu hr hkP).m) (sigOf (datum k hk P hP hu hr hkP)) := by
  set D := datum k hk P hP hu hr hkP with hD
  rcases hacc with hskip | hall
  · exact Mode.skip (by exact_mod_cast hskip)
  have hm1 : 1 ≤ D.m := D.hm1
  have hmk : D.m ≤ k := datum_index hk P hP hu hr hkP
  have hx0 := BoydTeam.T3.xOut_pos_of hP hu hr
  -- the bounds on the actual outside sums, in the forms used below
  have hOp : ∀ n, 1 ≤ n → n ≤ k → BoydTeam.T4.Oout P n ≤ B n 1 := fun n h1 h2 => by
    have := hO n h1 h2 1 (Or.inl rfl); simpa using this
  have hOm : ∀ n, 1 ≤ n → n ≤ k → -BoydTeam.T4.Oout P n ≤ B n (-1) := fun n h1 h2 => by
    have := hO n h1 h2 (-1) (Or.inr rfl); push_cast at this; linarith
  -- the sign as an integer
  obtain ⟨sgZ, hsgZ, hsigR⟩ : ∃ sgZ : ℤ, (sgZ = 1 ∨ sgZ = -1) ∧ sigOf D = (sgZ : ℝ) := by
    rcases (sigOf_spec D).1 with h | h
    · exact ⟨1, Or.inl rfl, by rw [h]; simp⟩
    · exact ⟨-1, Or.inr rfl, by rw [h]; simp⟩
  have hBR : BR B D.m (sigOf D) = B D.m sgZ := by
    rcases hsgZ with rfl | rfl
    · rw [hsigR]; exact_mod_cast BR_one B D.m
    · rw [hsigR]; push_cast; exact BR_neg B D.m
  by_cases hm2 : D.m ≤ 2
  · -- m = 1, 2: the closed forms (T10 `mode_k2`)
    have a11 := accMS_le2 (hall 1 le_rfl (by omega) 1 (Or.inl rfl)) (by norm_num)
    have a1m := accMS_le2 (hall 1 le_rfl (by omega) (-1) (Or.inr rfl)) (by norm_num)
    have a21 := accMS_le2 (hall 2 (by norm_num) hk2 1 (Or.inl rfl)) le_rfl
    have a2m := accMS_le2 (hall 2 (by norm_num) hk2 (-1) (Or.inr rfl)) le_rfl
    have c11 : 0 < (1 : ℚ) - B 1 1 - 2 * sh := by
      rcases a11 with ⟨-, h⟩ | ⟨h, -⟩ | ⟨h, -⟩ <;> [push_cast at h; exact absurd h (by norm_num);
        exact absurd h (by norm_num)]
      linarith
    have c1m : 0 < (1 : ℚ) - B 1 (-1) - 2 * sh := by
      rcases a1m with ⟨-, h⟩ | ⟨h, -⟩ | ⟨h, -⟩ <;> [push_cast at h; exact absurd h (by norm_num);
        exact absurd h (by norm_num)]
      linarith
    have c21 : 0 < (2 : ℚ) - B 2 1 - 4 * sh := by
      rcases a21 with ⟨h, -⟩ | ⟨-, -, h⟩ | ⟨-, h, -⟩
      · exact absurd h (by norm_num)
      · push_cast at h; linarith
      · exact absurd h (by norm_num)
    have c2m : x2 / 2 * bmaxQ B 1 ^ 2 < (2 : ℚ) - B 2 (-1) - 4 * sh := by
      rcases a2m with ⟨h, -⟩ | ⟨-, h, -⟩ | ⟨-, -, h⟩
      · exact absurd h (by norm_num)
      · exact absurd h (by norm_num)
      · push_cast at h; linarith
    have hK : K2Accept (sh : ℝ) (x2 : ℝ) (BR B) := by
      right
      rw [BR_one, BR_one, BR_neg, BR_neg]
      refine ⟨by exact_mod_cast c11, by exact_mod_cast c1m, by exact_mod_cast c21, ?_⟩
      have : ((x2 / 2 * bmaxQ B 1 ^ 2 : ℚ) : ℝ) < (((2 : ℚ) - B 2 (-1) - 4 * sh : ℚ) : ℝ) := by
        exact_mod_cast c2m
      simpa [bmaxQ] using this
    have hO2 : ∀ n, 1 ≤ n → n ≤ 2 → ∀ sg : ℝ, (sg = 1 ∨ sg = -1) → sg * D.O n ≤ BR B n sg := by
      intro n h1 h2 sg hsg
      rw [datum_O]
      rcases hsg with rfl | rfl
      · rw [BR_one]; simpa using hOp n h1 (by omega)
      · rw [BR_neg]; have := hOm n h1 (by omega); linarith
    exact mode_k2 D (datum_k2schur_of hk P hP hu hr hkP hm2) hm2 hx0 hx2 hO2 hK
  · -- m ≥ 3: crude remainder or branch and bound
    push Not at hm2
    have hacc := hall D.m hm1 hmk sgZ hsgZ
    rw [hBR, hsigR]
    have hbox : ∀ n, 1 ≤ n → n < D.m →
        ((-B n 1 : ℚ) : ℝ) ≤ -BoydTeam.T4.Oout P n ∧ -BoydTeam.T4.Oout P n ≤ ((B n (-1) : ℚ) : ℝ) := by
      intro n h1 h2
      refine ⟨?_, hOm n h1 (by omega)⟩
      push_cast; linarith [hOp n h1 (by omega)]
    have hT : (((D.m : ℚ) - B D.m sgZ - 2 * D.m * sh : ℚ) : ℝ) = D.m - (B D.m sgZ : ℝ) - 2 * D.m * sh := by
      push_cast; ring
    rcases hacc with h | h | h | ⟨-, h⟩ | ⟨h3, h⟩ | ⟨h4, h⟩ | ⟨h5, h⟩
    · exact absurd h.1 (by omega)
    · exact absurd h.1 (by omega)
    · exact absurd h.1 (by omega)
    · -- crude remainder (T3 `datum_mode_direct`)
      refine BoydTeam.T3.datum_mode_direct hk P hP hu hr hkP (fun n => ((bmaxQ B n : ℚ) : ℝ)) ?_ ?_ ?_
      · intro n h1 h2
        obtain ⟨a, b⟩ := hbox n h1 h2
        rw [abs_le]
        simp only [bmaxQ]
        push_cast at a b ⊢
        constructor
        · linarith [le_max_right ((B n 1 : ℚ) : ℝ) ((B n (-1) : ℚ) : ℝ)]
        · linarith [le_max_left ((B n 1 : ℚ) : ℝ) ((B n (-1) : ℚ) : ℝ)]
      · rcases hsgZ with rfl | rfl <;> simp
      · rw [← hT]; exact h
    · obtain ⟨a1, b1⟩ := hbox 1 le_rfl (by omega)
      obtain ⟨a2, b2⟩ := hbox 2 (by norm_num) (by omega)
      exact BoydTeam.T3.datum_bb3 hk P hP hu hr hkP h3 h hx1 hx2 a1 b1 a2 b2 hT
    · obtain ⟨a1, b1⟩ := hbox 1 le_rfl (by omega)
      obtain ⟨a2, b2⟩ := hbox 2 (by norm_num) (by omega)
      obtain ⟨a3, b3⟩ := hbox 3 (by norm_num) (by omega)
      exact BoydTeam.T3.datum_bb4 hk P hP hu hr hkP h4 h hx1 hx2 a1 b1 a2 b2 a3 b3 hT
    · obtain ⟨a1, b1⟩ := hbox 1 le_rfl (by omega)
      obtain ⟨a2, b2⟩ := hbox 2 (by norm_num) (by omega)
      obtain ⟨a3, b3⟩ := hbox 3 (by norm_num) (by omega)
      obtain ⟨a4, b4⟩ := hbox 4 (by norm_num) (by omega)
      exact BoydTeam.T3.datum_bb5 hk P hP hu hr hkP h5 h hx1 hx2 a1 b1 a2 b2 a3 b3 a4 b4 hT

end

end BoydTeam.T10

#print axioms BoydTeam.T10.leaf_mode
