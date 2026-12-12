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

def ContractSound (contract : Box → Option Box) : Prop :=
  ∀ B, (contract B = none → ∀ v, mem B v → ¬ feas v) ∧
       (∀ B', contract B = some B' → ∀ v, mem B v → feas v → mem B' v)

def EncSound (enc : Box → Bool) : Prop :=
  ∀ B, enc B = true → ∀ v, mem B v → feas v → goal v

def SplitSound (split : Box → Option (Box × Box)) : Prop :=
  ∀ B B₁ B₂, split B = some (B₁, B₂) → ∀ v, mem B v → mem B₁ v ∨ mem B₂ v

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
      ·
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
      ·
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

theorem prove_sound (contract : Box → Option Box) (enc : Box → Bool) (split : Box → Option (Box × Box))
    (hC : ContractSound mem feas contract) (hE : EncSound mem feas goal enc) (hS : SplitSound mem split)
    (n : ℕ) (B : Box) (h : run contract enc split n [B] = true) :
    ∀ v, mem B v → feas v → goal v :=
  run_sound mem feas goal contract enc split hC hE hS n [B] h B (by simp)

theorem contract_id_sound : ContractSound mem feas (fun B => some B) := by
  intro B; exact ⟨fun h => by simp at h, fun B' h v hv _ => by simp at h; exact h ▸ hv⟩

end Abstract

section Boxes

variable {n : ℕ}

structure QBox (n : ℕ) where
  lo : Fin n → ℚ
  hi : Fin n → ℚ

def QBox.mem (B : QBox n) (v : Fin n → ℝ) : Prop := ∀ i, (B.lo i : ℝ) ≤ v i ∧ v i ≤ (B.hi i : ℝ)

def bisect (B : QBox n) (i : Fin n) (mid : ℚ) : QBox n × QBox n :=
  (⟨B.lo, Function.update B.hi i mid⟩, ⟨Function.update B.lo i mid, B.hi⟩)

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

theorem engine_sound (feas goal : (Fin n → ℝ) → Prop)
    (contract : QBox n → Option (QBox n)) (enc : QBox n → Bool) (choose : QBox n → Option (Fin n × ℚ))
    (hC : ContractSound (QBox.mem (n := n)) feas contract) (hE : EncSound (QBox.mem (n := n)) feas goal enc)
    (fuel : ℕ) (B : QBox n)
    (h : run contract enc (fun B => (choose B).map (fun p => bisect B p.1 p.2)) fuel [B] = true) :
    ∀ v, B.mem v → feas v → goal v :=
  prove_sound _ feas goal contract enc _ hC hE (engine_split_sound choose) fuel B h

end Boxes

section Cells

def adaptive (cellOK : ℚ → ℚ → Bool) : ℕ → ℚ → ℚ → Bool
  | 0, x₁, x₂ => cellOK x₁ x₂
  | d + 1, x₁, x₂ => cellOK x₁ x₂ || (adaptive cellOK d x₁ ((x₁ + x₂) / 2) && adaptive cellOK d ((x₁ + x₂) / 2) x₂)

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

theorem grid_cover (N : ℕ) (hN : 0 < N) (xtop : ℝ) (hx : 0 ≤ xtop) (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ xtop) :
    ∃ j : ℕ, j < N ∧ xtop * j / N ≤ x ∧ x ≤ xtop * (j + 1) / N := by
  rcases eq_or_lt_of_le hx with hz | hpos
  · refine ⟨0, hN, ?_, ?_⟩ <;> · subst hz; simp; linarith
  · have hNr : (0 : ℝ) < N := by exact_mod_cast hN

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
