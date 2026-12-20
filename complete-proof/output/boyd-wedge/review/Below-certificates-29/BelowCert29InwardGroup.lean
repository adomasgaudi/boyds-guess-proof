import BelowCertInwardCheck

/-! Bounded kernel inward checks.

`InwardCheck.check` decides a whole row in one kernel reduction, whose cache grows with
the row. Here each strip tree is cut into subtrees. Every subtree is decided in its own
declaration, and the subtrees are joined by `strip_u_split` and `strip_y_split`. -/

namespace BoydClean.BelowCert.InwardGroup

open BoydClean.Below Nine.CircleGrid InwardCheck

def midpoint (lo hi : ℚ) : ℚ := (lo + hi) / 2
def c : ℚ := 421807 / 1000000

theorem c_cast : (c : ℝ) = C := by norm_num [c, BoydNine.C]

def checkU (f : Formula) (lo hi : ℚ) : Tree → Bool
  | .leaf => f.positive (qspan lo hi) (qbox 0)
  | .splitU left right =>
    checkU f lo (midpoint lo hi) left && checkU f (midpoint lo hi) hi right
  | .splitY .. => false

theorem checkU_sound (f : Formula) (lo hi : ℚ) (tree : Tree)
    (h : checkU f lo hi tree = true) : PositiveU f lo hi := by
  induction tree generalizing lo hi with
  | leaf => exact positiveU_leaf (by simpa only [checkU] using h)
  | splitU left right ihL ihR =>
    simp only [checkU, Bool.and_eq_true] at h
    exact positiveU_split (ihL _ _ h.1) (ihR _ _ h.2)
  | splitY => simp [checkU] at h

/-- The leaf test is the one in `InwardCheck.check`, without diagnostics. -/
def leafOK (r : Row) (a b : ℚ × ℚ) (uL uR yL yR : ℚ) : Bool :=
  if r.left ≤ uL ∧ uR ≤ r.upper ∧ 0 < uL ∧ 0 ≤ yL then
    (stripGapF r a b (if decide (yL = 0) then some (yR / uL) else none)
      (decide (c < yL / uR)) yL).positive (qspan uL uR) (qspan yL yR)
  else false

def checkStrip (r : Row) (a b : ℚ × ℚ) (uL uR yL yR : ℚ) : Tree → Bool
  | .leaf => leafOK r a b uL uR yL yR
  | .splitU left right =>
    checkStrip r a b uL (midpoint uL uR) yL yR left &&
    checkStrip r a b (midpoint uL uR) uR yL yR right
  | .splitY left right =>
    checkStrip r a b uL uR yL (midpoint yL yR) left &&
    checkStrip r a b uL uR (midpoint yL yR) yR right

theorem leafOK_sound (r : Row) (a b : ℚ × ℚ)
    (hs : Spectral r.width r.tilt) (hk : PositiveU (kappaF r) r.left r.upper)
    (uL uR yL yR : ℚ) (h : leafOK r a b uL uR yL yR = true) :
    StripChecked r a b uL uR yL yR := by
  unfold leafOK at h
  by_cases hbox : r.left ≤ uL ∧ uR ≤ r.upper ∧ 0 < uL ∧ 0 ≤ yL
  · rw [if_pos hbox] at h
    have hleft : (r.left : ℝ) ≤ uL := by exact_mod_cast hbox.1
    have hright : (uR : ℝ) ≤ r.upper := by exact_mod_cast hbox.2.1
    apply strip_checked (dropD := decide (yL = 0)) (strong := decide (c < yL / uR)) hs
    · exact_mod_cast hbox.2.2.1
    · exact_mod_cast hbox.2.2.2
    · intro hstrong
      have hrat := of_decide_eq_true hstrong
      rw [← c_cast]
      exact_mod_cast hrat
    · exact fun u hu hv => hk u (hleft.trans hu) (hv.trans hright)
    · exact h
  · rw [if_neg hbox] at h
    cases h

theorem checkStrip_sound (r : Row) (a b : ℚ × ℚ)
    (hs : Spectral r.width r.tilt) (hk : PositiveU (kappaF r) r.left r.upper)
    (uL uR yL yR : ℚ) (tree : Tree) (h : checkStrip r a b uL uR yL yR tree = true) :
    StripChecked r a b uL uR yL yR := by
  induction tree generalizing uL uR yL yR with
  | leaf => exact leafOK_sound r a b hs hk uL uR yL yR h
  | splitU left right ihL ihR =>
    simp only [checkStrip, Bool.and_eq_true] at h
    exact strip_u_split (ihL _ _ _ _ h.1) (ihR _ _ _ _ h.2)
  | splitY left right ihL ihR =>
    simp only [checkStrip, Bool.and_eq_true] at h
    exact strip_y_split (ihL _ _ _ _ h.1) (ihR _ _ _ _ h.2)

/-- One bounded group: a postorder subtree over an explicit box. -/
def groupOK (r : Row) (a b : ℚ × ℚ) (uL uR yL yR : ℚ) (data : String) : Bool :=
  match decode data with
  | some tree => checkStrip r a b uL uR yL yR tree
  | none => false

theorem group_sound (r : Row) (hs : Spectral r.width r.tilt)
    (hk : PositiveU (kappaF r) r.left r.upper) (a b : ℚ × ℚ) (uL uR yL yR : ℚ)
    (data : String) (h : groupOK r a b uL uR yL yR data = true) :
    StripChecked r a b uL uR yL yR := by
  unfold groupOK at h
  cases hd : decode data with
  | none => rw [hd] at h; cases h
  | some tree =>
    rw [hd] at h
    exact checkStrip_sound r a b hs hk uL uR yL yR tree h

def kappaOK (r : Row) (ratio : String) : Bool :=
  match decode ratio with
  | some tree => checkU (kappaF r) r.left r.upper tree
  | none => false

theorem kappa_sound (r : Row) (ratio : String) (h : kappaOK r ratio = true) :
    PositiveU (kappaF r) r.left r.upper := by
  unfold kappaOK at h
  cases hd : decode ratio with
  | none => rw [hd] at h; cases h
  | some tree =>
    rw [hd] at h
    exact checkU_sound _ _ _ tree h

def tailOK (r : Row) (ratio : String) : Bool :=
  let last := r.grid.getLast?.getD (0, r.F)
  match decode ratio with
  | some tree =>
    checkU (tailGapF r last false) r.left r.upper tree &&
    checkU (tailGapF r last true) r.left r.upper tree &&
    decide (0 ≤ last.1 ∧ c < last.1 / r.upper)
  | none => false

/-- Every consecutive pair of a cap list is checked across the whole ratio range. -/
def AllStrips (r : Row) (caps : List (ℚ × ℚ)) : Prop :=
  ∀ i : ℕ, i + 1 < caps.length →
    StripChecked r (caps[i]?.getD (0, r.F)) (caps[i+1]?.getD (0, r.F)) r.left r.upper
      (caps[i]?.getD (0, r.F)).1 (caps[i+1]?.getD (0, r.F)).1

theorem allStrips_single (r : Row) (a : ℚ × ℚ) : AllStrips r [a] := by
  intro i hi
  simp at hi

theorem allStrips_cons {r : Row} {a b : ℚ × ℚ} {rest : List (ℚ × ℚ)}
    (h : StripChecked r a b r.left r.upper a.1 b.1) (t : AllStrips r (b :: rest)) :
    AllStrips r (a :: b :: rest) := by
  intro i hi
  cases i with
  | zero => simpa using h
  | succ i =>
    have hi' : i + 1 < (b :: rest).length := by simpa using hi
    simpa using t i hi'

theorem inward_of_groups (r : Row) (ratio : String) (hs : ScalarCertificates r)
    (ho : r.grid.Pairwise (fun a b => a.1 < b.1)) (hn : r.inwardCaps ≠ [])
    (htail : tailOK r ratio = true) (hall : AllStrips r r.grid) : InwardArithmetic r := by
  have hl : 0 < (r.left : ℝ) := hs.head.left_pos
  unfold tailOK at htail
  cases hd : decode ratio with
  | none => rw [hd] at htail; cases htail
  | some tree =>
    rw [hd] at htail
    simp only [Bool.and_eq_true, decide_eq_true_eq] at htail
    rcases htail with ⟨⟨hI, hS⟩, hlast⟩
    refine ⟨ho, hn, ?_, ?_⟩
    · intro u hu i hi
      dsimp only
      intro y
      exact hall i hi u y hu.1 hu.2
    · intro u hu
      apply tail_checked (hl.trans_le hu.1) hu.2
      · exact_mod_cast hlast.1
      · rw [← c_cast]
        exact_mod_cast hlast.2
      · exact checkU_sound _ _ _ tree hI u hu.1 hu.2
      · exact checkU_sound _ _ _ tree hS u hu.1 hu.2

#print axioms group_sound
#print axioms kappa_sound
#print axioms inward_of_groups

end BoydClean.BelowCert.InwardGroup
