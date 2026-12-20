import BelowCert29InwardGroup

/-! Bounded ratio-range checks: kappa and the two tail formulas are decided on subtrees
of the ratio tree and joined with `positiveU_split`. -/

namespace BoydClean.BelowCert.InwardGroup

open BoydClean.Below Nine.CircleGrid InwardCheck

def uGroupOK (f : Formula) (lo hi : ℚ) (data : String) : Bool :=
  match decode data with
  | some tree => checkU f lo hi tree
  | none => false

theorem uGroup_sound (f : Formula) (lo hi : ℚ) (data : String)
    (h : uGroupOK f lo hi data = true) : PositiveU f lo hi := by
  unfold uGroupOK at h
  cases hd : decode data with
  | none => rw [hd] at h; cases h
  | some tree =>
    rw [hd] at h
    exact checkU_sound f lo hi tree h

theorem inward_of_parts (r : Row) (hs : ScalarCertificates r)
    (ho : r.grid.Pairwise (fun a b => a.1 < b.1)) (hn : r.inwardCaps ≠ [])
    (hI : PositiveU (tailGapF r (r.grid.getLast?.getD (0, r.F)) false) r.left r.upper)
    (hS : PositiveU (tailGapF r (r.grid.getLast?.getD (0, r.F)) true) r.left r.upper)
    (hlast : decide (0 ≤ (r.grid.getLast?.getD (0, r.F)).1 ∧
      c < (r.grid.getLast?.getD (0, r.F)).1 / r.upper) = true)
    (hall : AllStrips r r.grid) : InwardArithmetic r := by
  have hl : 0 < (r.left : ℝ) := hs.head.left_pos
  have hlast' := of_decide_eq_true hlast
  refine ⟨ho, hn, ?_, ?_⟩
  · intro u hu i hi
    dsimp only
    intro y
    exact hall i hi u y hu.1 hu.2
  · intro u hu
    apply tail_checked (hl.trans_le hu.1) hu.2
    · exact_mod_cast hlast'.1
    · rw [← c_cast]
      exact_mod_cast hlast'.2
    · exact hI u hu.1 hu.2
    · exact hS u hu.1 hu.2

#print axioms uGroup_sound
#print axioms inward_of_parts

end BoydClean.BelowCert.InwardGroup
