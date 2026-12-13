/-
T7 (Lean team, AI-written, 13 Dec 2026, unrefereed).  The box-tree checker for ANY pair of expressions
(objective Φ, cap), used for m = 4, 5 (Rem3 is the m = 3 special case written earlier).

`leafE eP eC T B`: the verified upper bound of Φ on B is < T, or that of the cap is < 1 (grid units: < 2^40).
`checkTE eP eC T t B`: every leaf of the tree t passes (leaf boxes are literals, `subL`).
`checkTE_sound`: then at every point v of B,  (Φ(v) < T and no denominator of Φ vanishes at v)
or (cap(v) < 1 and no denominator of the cap vanishes at v).
-/
import GodelMonodromy.BoydTeam.T7.Rem3
import GodelMonodromy.BoydTeam.T7.SlopeDen

namespace BoydTeam.T7.Rem3

open BoydTeam.T7

def leafE (eP eC : Ex) (T : ℚ) (B : Box) : Bool :=
  (match ub B eP with | some u => decide ((u : ℚ) < T * D) | none => false) ||
  (match ub B eC with | some u => decide (u < D) | none => false)

def checkTE (eP eC : Ex) (T : ℚ) : BTree → Box → Bool
  | .leaf B', B => subL B B' && leafE eP eC T B'
  | .node i c l r, B => checkTE eP eC T l (lhalf B i c) && checkTE eP eC T r (rhalf B i c)

/-- What a passing box gives at each of its points. -/
def GoodE (eP eC : Ex) (T : ℚ) (v : ℕ → ℝ) : Prop :=
  (eP.eval v [] < (T : ℝ) ∧ DenOK v [] eP) ∨ (eC.eval v [] < 1 ∧ DenOK v [] eC)

theorem leafE_sound {eP eC : Ex} {T : ℚ} {B : Box} (h : leafE eP eC T B = true) {v : ℕ → ℝ}
    (hv : InBox B v) : GoodE eP eC T v := by
  unfold leafE at h
  rw [Bool.or_eq_true] at h
  rcases h with h | h
  · left
    rcases hu : ub B eP with _ | u <;> rw [hu] at h <;> simp only [Bool.false_eq_true] at h
    simp only [decide_eq_true_eq] at h
    exact ⟨lt_of_le_of_lt (ub_sound hu hv) (val_lt_of h), ub_den hu hv⟩
  · right
    rcases hu : ub B eC with _ | u <;> rw [hu] at h <;> simp only [Bool.false_eq_true] at h
    simp only [decide_eq_true_eq] at h
    exact ⟨lt_of_le_of_lt (ub_sound hu hv) (val_lt_one h), ub_den hu hv⟩

theorem checkTE_sound {eP eC : Ex} {T : ℚ} : ∀ (t : BTree) (B : Box), checkTE eP eC T t B = true →
    ∀ v, InBox B v → GoodE eP eC T v
  | .leaf B', B, h, v, hv => by
    unfold checkTE at h; rw [Bool.and_eq_true] at h
    exact leafE_sound h.2 (subL_inBox B B' h.1 v hv)
  | .node i c l r, B, h, v, hv => by
    unfold checkTE at h
    rw [Bool.and_eq_true] at h
    rcases halves_cover hv i c with h' | h'
    · exact checkTE_sound l _ h.1 v h'
    · exact checkTE_sound r _ h.2 v h'

/-- Generator (compiled code only): bisect the widest coordinate. -/
def genTE (eP eC : Ex) (T : ℚ) : ℕ → Box → Option BTree
  | 0, B => if leafE eP eC T B then some (.leaf B) else none
  | n + 1, B =>
    if leafE eP eC T B then some (.leaf B) else
      let i := widest B
      let c := (B.get i).mid
      match genTE eP eC T n (lhalf B i c) with
      | none => none
      | some l => match genTE eP eC T n (rhalf B i c) with
        | none => none
        | some r => some (.node i c l r)

end BoydTeam.T7.Rem3
