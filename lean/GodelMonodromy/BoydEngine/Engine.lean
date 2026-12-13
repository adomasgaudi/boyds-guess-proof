/-
Lean agent B (AI-written, 12 Dec 2026, unrefereed).  Soundness of the GENERIC box branch-and-bound engine
`boyd-cowork/explore/unified/engine.py` (`prove`), and of the adaptive cell cover used by the region check.

Nothing about polynomials here.  The engine is modelled at the level of its control flow:
* `mem B v`       : the point v lies in the box B (any notion of box: rational products, balls, cells);
* `feas v`        : v is feasible (satisfies the spec's constraints);
* `goal v`        : the statement to prove at v (e.g. f v < c).
The two numerical subroutines enter ONLY through named soundness hypotheses (never axioms):
* `ContractSound` : contract B = none → B has no feasible point;  contract B = some B' → every feasible point of B
                    lies in B'.   (Python: `contract(lo, hi)`.)
* `EncSound`      : enc B = true → goal holds at every feasible point of B.   (Python: `enc(lo, hi)`, i.e. an Arb
                    upper bound of f − c over a superset of B is < 0.)
* `SplitSound`    : split B = some (B₁, B₂) → every point of B lies in B₁ or B₂.   (Python: bisection at `mid`;
                    `none` = width below `minw` or no splittable coordinate, where the engine gives up.)
`Bisect.lean`-style facts about rational boxes are proved below (`bisect_cover`), so SplitSound is a theorem for the
engine's bisection, not an assumption.
-/
import Mathlib.Order.Basic
import Mathlib.Data.List.Basic
import Mathlib.Data.Rat.Defs
import Mathlib.Order.Interval.Set.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Algebra.Order.Floor.Semiring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Push

namespace BoydEngine

universe u v

section Abstract

variable {α : Type u} {Box : Type v}
variable (mem : Box → α → Prop) (feas : α → Prop) (goal : α → Prop)

/-- One step of `engine.prove`, with fuel.  The stack is a list of boxes; the head is popped.
Python order (engine.py `prove`): contract, then `enc` on the contracted box, else bisect the contracted box and push
both halves.  Fuel 0 corresponds to `maxboxes` being exhausted: the engine answers `false` ("not proved"). -/
def run (contract : Box → Option Box) (enc : Box → Bool) (split : Box → Option (Box × Box)) :
    ℕ → List Box → Bool
  | 0, [] => true
  | 0, _ :: _ => false
  | _ + 1, [] => true
  | n + 1, B :: rest =>
    match contract B with
    | none => run contract enc split n rest
    | some B' =>
      if enc B' then run contract enc split n rest
      else match split B' with
        | none => false
        | some (B₁, B₂) => run contract enc split n (B₁ :: B₂ :: rest)

/-- Soundness of the contraction step (named hypothesis on the spec's `contract`). -/
def ContractSound (contract : Box → Option Box) : Prop :=
  ∀ B, (contract B = none → ∀ v, mem B v → ¬ feas v) ∧
       (∀ B', contract B = some B' → ∀ v, mem B v → feas v → mem B' v)

/-- Soundness of the enclosure test (named hypothesis on the spec's `enc`). -/
def EncSound (enc : Box → Bool) : Prop :=
  ∀ B, enc B = true → ∀ v, mem B v → feas v → goal v

/-- Soundness of the split (proved below for rational bisection). -/
def SplitSound (split : Box → Option (Box × Box)) : Prop :=
  ∀ B B₁ B₂, split B = some (B₁, B₂) → ∀ v, mem B v → mem B₁ v ∨ mem B₂ v

/-- **Engine soundness.**  If `run` answers `true`, the goal holds at every feasible point of every box on the
initial stack.  Invariant (README.md §1, (I)): every feasible point of an original box lies in a box on the stack or
in a closed box. -/
theorem run_sound (contract : Box → Option Box) (enc : Box → Bool) (split : Box → Option (Box × Box))
    (hC : ContractSound mem feas contract) (hE : EncSound mem feas goal enc) (hS : SplitSound mem split) :
    ∀ (n : ℕ) (stack : List Box), run contract enc split n stack = true →
      ∀ B ∈ stack, ∀ v, mem B v → feas v → goal v := by
  intro n
  induction n with
  | zero =>
    intro stack h B hB
    cases stack with
    | nil => simp at hB
    | cons _ _ => simp [run] at h
  | succ n ih =>
    intro stack h B hB v hv hf
    cases stack with
    | nil => simp at hB
    | cons B0 rest =>
      simp only [run] at h
      rcases List.mem_cons.mp hB with rfl | hBr
      · -- the popped box
        cases hc : contract B with
        | none => exact absurd hf ((hC B).1 hc v hv)
        | some B' =>
          rw [hc] at h
          have hv' : mem B' v := (hC B).2 B' hc v hv hf
          by_cases he : enc B' = true
          · exact hE B' he v hv' hf
          · simp only [he] at h
            cases hs : split B' with
            | none => rw [hs] at h; simp at h
            | some p =>
              obtain ⟨B₁, B₂⟩ := p
              rw [hs] at h
              rcases hS B' B₁ B₂ hs v hv' with h1 | h2
              · exact ih _ h B₁ (by simp) v h1 hf
              · exact ih _ h B₂ (by simp) v h2 hf
      · -- a box further down the stack
        cases hc : contract B0 with
        | none => rw [hc] at h; exact ih rest h B hBr v hv hf
        | some B' =>
          rw [hc] at h
          by_cases he : enc B' = true
          · simp only [he, ite_true] at h; exact ih rest h B hBr v hv hf
          · simp only [he] at h
            cases hs : split B' with
            | none => rw [hs] at h; simp at h
            | some p =>
              obtain ⟨B₁, B₂⟩ := p
              rw [hs] at h
              exact ih _ h B (by simp [hBr]) v hv hf

/-- The form in which the engine is called: one root box. -/
theorem prove_sound (contract : Box → Option Box) (enc : Box → Bool) (split : Box → Option (Box × Box))
    (hC : ContractSound mem feas contract) (hE : EncSound mem feas goal enc) (hS : SplitSound mem split)
    (n : ℕ) (B : Box) (h : run contract enc split n [B] = true) :
    ∀ v, mem B v → feas v → goal v :=
  run_sound mem feas goal contract enc split hC hE hS n [B] h B (by simp)

/-- A spec without constraints uses `contract = some` (Python: `contract=None`); it is sound for any `feas`. -/
theorem contract_id_sound : ContractSound mem feas (fun B => some B) := by
  intro B; exact ⟨fun h => by simp at h, fun B' h v hv _ => by simp at h; exact h ▸ hv⟩

end Abstract

/-! ## Rational boxes and the engine's bisection -/

section Boxes

variable {n : ℕ}

/-- A box with rational corners, as in engine.py (`lo`, `hi` lists of Fractions); points are real vectors. -/
structure QBox (n : ℕ) where
  lo : Fin n → ℚ
  hi : Fin n → ℚ

/-- Membership: lo i ≤ v i ≤ hi i for every coordinate (closed box). -/
def QBox.mem (B : QBox n) (v : Fin n → ℝ) : Prop := ∀ i, (B.lo i : ℝ) ≤ v i ∧ v i ≤ (B.hi i : ℝ)

/-- engine.py bisection of coordinate `i` at `mid`: (lo, h2) with h2 i = mid, and (l2, hi) with l2 i = mid.
Any `mid` (rational) gives a cover; the engine also rounds `mid` with `limit_denominator`, which only moves it. -/
def bisect (B : QBox n) (i : Fin n) (mid : ℚ) : QBox n × QBox n :=
  (⟨B.lo, Function.update B.hi i mid⟩, ⟨Function.update B.lo i mid, B.hi⟩)

/-- **Bisection covers the box**, for ANY rational `mid` (so the rounding of `mid` in engine.py is harmless). -/
theorem bisect_cover (B : QBox n) (i : Fin n) (mid : ℚ) (v : Fin n → ℝ) (hv : B.mem v) :
    (bisect B i mid).1.mem v ∨ (bisect B i mid).2.mem v := by
  by_cases h : v i ≤ (mid : ℝ)
  · left
    intro j
    by_cases hj : j = i
    · subst hj; simp [bisect, Function.update_self]; exact ⟨(hv j).1, h⟩
    · simp [bisect, Function.update_of_ne hj]; exact hv j
  · right
    push Not at h
    intro j
    by_cases hj : j = i
    · subst hj; simp [bisect, Function.update_self]; exact ⟨h.le, (hv j).2⟩
    · simp [bisect, Function.update_of_ne hj]; exact hv j

/-- The engine's split, abstracted: it picks some coordinate and some midpoint, or gives up.  Whatever the choice
functions are (the Python `weight` priority, `minw`, `limit_denominator`), the split is sound. -/
theorem engine_split_sound (choose : QBox n → Option (Fin n × ℚ)) :
    SplitSound (QBox.mem (n := n)) (fun B => (choose B).map (fun p => bisect B p.1 p.2)) := by
  intro B B₁ B₂ h v hv
  simp only at h
  cases hc : choose B with
  | none => rw [hc] at h; simp at h
  | some p =>
    rw [hc] at h
    simp only [Option.map_some, Option.some.injEq] at h
    have := bisect_cover B p.1 p.2 v hv
    rw [h] at this
    exact this

/-- **The engine theorem** for rational boxes: only the spec's `contract` and `enc` remain as hypotheses. -/
theorem engine_sound (feas goal : (Fin n → ℝ) → Prop)
    (contract : QBox n → Option (QBox n)) (enc : QBox n → Bool) (choose : QBox n → Option (Fin n × ℚ))
    (hC : ContractSound (QBox.mem (n := n)) feas contract) (hE : EncSound (QBox.mem (n := n)) feas goal enc)
    (fuel : ℕ) (B : QBox n)
    (h : run contract enc (fun B => (choose B).map (fun p => bisect B p.1 p.2)) fuel [B] = true) :
    ∀ v, B.mem v → feas v → goal v :=
  prove_sound _ feas goal contract enc _ hC hE (engine_split_sound choose) fuel B h

end Boxes

/-! ## Adaptive cell cover (region check: a failing x-cell is split in two, recursively, up to depth `maxd`) -/

section Cells

/-- `check d x₁ x₂`: accept the cell [x₁, x₂] if `cellOK x₁ x₂`, else (depth permitting) split it at the midpoint
and accept both halves.  This is the control flow of the adaptive x-cells of f7_region.py / spec_region.py. -/
def adaptive (cellOK : ℚ → ℚ → Bool) : ℕ → ℚ → ℚ → Bool
  | 0, x₁, x₂ => cellOK x₁ x₂
  | d + 1, x₁, x₂ => cellOK x₁ x₂ || (adaptive cellOK d x₁ ((x₁ + x₂) / 2) && adaptive cellOK d ((x₁ + x₂) / 2) x₂)

/-- **Adaptive cover lemma.**  If every accepted cell gives the statement Q on all of it, then an accepted adaptive
check gives Q on the whole cell [x₁, x₂] (the halves cover the cell, both ends included). -/
theorem adaptive_sound (cellOK : ℚ → ℚ → Bool) (Q : ℝ → Prop)
    (hOK : ∀ a b : ℚ, cellOK a b = true → ∀ x : ℝ, (a : ℝ) ≤ x → x ≤ b → Q x) :
    ∀ (d : ℕ) (x₁ x₂ : ℚ), adaptive cellOK d x₁ x₂ = true → ∀ x : ℝ, (x₁ : ℝ) ≤ x → x ≤ x₂ → Q x := by
  intro d
  induction d with
  | zero => intro x₁ x₂ h x h1 h2; exact hOK x₁ x₂ h x h1 h2
  | succ d ih =>
    intro x₁ x₂ h x h1 h2
    simp only [adaptive, Bool.or_eq_true, Bool.and_eq_true] at h
    rcases h with h | ⟨hl, hr⟩
    · exact hOK x₁ x₂ h x h1 h2
    · by_cases hx : x ≤ (((x₁ + x₂) / 2 : ℚ) : ℝ)
      · exact ih _ _ hl x h1 hx
      · exact ih _ _ hr x (le_of_lt (not_le.mp hx)) h2

/-- The uniform grid of a stage: cells [x_top·j/N, x_top·(j+1)/N], j < N, cover [0, x_top] (closed). -/
theorem grid_cover (N : ℕ) (hN : 0 < N) (xtop : ℝ) (hx : 0 ≤ xtop) (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ xtop) :
    ∃ j : ℕ, j < N ∧ xtop * j / N ≤ x ∧ x ≤ xtop * (j + 1) / N := by
  rcases eq_or_lt_of_le hx with hz | hpos
  · refine ⟨0, hN, ?_, ?_⟩ <;> · subst hz; simp; linarith
  · have hNr : (0 : ℝ) < N := by exact_mod_cast hN
    -- j = min(N-1, ⌊x N / xtop⌋)
    set t := x * N / xtop with ht
    have ht0 : 0 ≤ t := by positivity
    have htN : t ≤ N := by rw [ht, div_le_iff₀ hpos]; nlinarith
    let j := min (N - 1) (Nat.floor t)
    have hjN : j < N := lt_of_le_of_lt (min_le_left _ _) (Nat.sub_lt hN one_pos)
    refine ⟨j, hjN, ?_, ?_⟩
    · have hj : (j : ℝ) ≤ t := le_trans (by exact_mod_cast min_le_right _ _) (Nat.floor_le ht0)
      rw [div_le_iff₀ hNr]
      have : xtop * j ≤ xtop * t := mul_le_mul_of_nonneg_left hj hx
      rw [ht] at this; field_simp at this; nlinarith
    · rw [le_div_iff₀ hNr]
      have key : t ≤ (j : ℝ) + 1 := by
        rcases le_total (N - 1) (Nat.floor t) with hc | hc
        · have : (j : ℝ) = (N - 1 : ℕ) := by simp [j, min_eq_left hc]
          rw [this, Nat.cast_sub (Nat.one_le_iff_ne_zero.mpr (Nat.pos_iff_ne_zero.mp hN))]; push_cast; linarith
        · have : (j : ℝ) = Nat.floor t := by simp [j, min_eq_right hc]
          rw [this]; exact (Nat.lt_floor_add_one t).le
      have : xtop * t ≤ xtop * ((j : ℝ) + 1) := mul_le_mul_of_nonneg_left key hx
      rw [ht] at this; field_simp at this; nlinarith

end Cells

end BoydEngine
