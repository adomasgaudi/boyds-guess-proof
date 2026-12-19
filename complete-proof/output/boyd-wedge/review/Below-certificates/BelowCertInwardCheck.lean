import BelowCertInward

namespace BoydClean.BelowCert.InwardCheck

open BoydClean.Below Nine.CircleGrid

/-- Midpoint subdivisions in the ratio and depth coordinates. -/
inductive Tree where
  | leaf
  | splitU (left right : Tree)
  | splitY (left right : Tree)

/-- Postorder: a leaf pushes a cell, and a split combines the top two cells. -/
def decode (data : String) : Option Tree := do
  let stack ← data.toList.foldlM (fun stack token =>
    match token, stack with
    | '.', _ => some (Tree.leaf :: stack)
    | 'u', right :: left :: rest => some (Tree.splitU left right :: rest)
    | 'y', right :: left :: rest => some (Tree.splitY left right :: rest)
    | _, _ => none) []
  match stack with
  | [tree] => some tree
  | _ => none

private def midpoint (lo hi : ℚ) : ℚ := (lo + hi) / 2
private def c : ℚ := 421807 / 1000000

private theorem c_cast : (c : ℝ) = C := by norm_num [c, BoydNine.C]

/-- On failure print the fixed-point lower endpoint used by the checker. -/
private def positive (label : Unit → String) (f : Formula) (u y : Box) : Bool :=
  if f.positive u y then true
  else
    dbg_trace "{label ()}, computed lower bound {(f.bounds u y).map (·.lo)}, target > 0 in fixed-point units"
    false

private theorem positive_eq (label : Unit → String) (f : Formula) (u y : Box) :
    positive label f u y = f.positive u y := by
  unfold positive
  cases f.positive u y <;> rfl

private def checkU (label : String) (f : Formula) (lo hi : ℚ) : Tree → Bool
  | .leaf => positive (fun _ => s!"{label}, ratio [{lo}, {hi}]") f (qspan lo hi) (qbox 0)
  | .splitU left right =>
    checkU label f lo (midpoint lo hi) left && checkU label f (midpoint lo hi) hi right
  | .splitY .. => false

private theorem checkU_sound (label : String) (f : Formula) (lo hi : ℚ) (tree : Tree)
    (h : checkU label f lo hi tree = true) : PositiveU f lo hi := by
  induction tree generalizing lo hi with
  | leaf =>
    exact positiveU_leaf (by simpa only [checkU, positive_eq] using h)
  | splitU left right ihL ihR =>
    simp only [checkU, Bool.and_eq_true] at h
    exact positiveU_split (ihL _ _ h.1) (ihR _ _ h.2)
  | splitY => simp [checkU] at h

private def checkStrip (r : Row) (i : Nat) (a b : ℚ × ℚ) (uL uR yL yR : ℚ) :
    Tree → Bool
  | .leaf =>
    let strong := decide (c < yL / uR)
    let w := if decide (yL = 0) then some (yR / uL) else none
    if r.left ≤ uL ∧ uR ≤ r.upper ∧ 0 < uL ∧ 0 ≤ yL then
      positive (fun _ => s!"strip {i}, ratio [{uL}, {uR}], depth [{yL}, {yR}]")
        (stripGapF r a b w strong yL) (qspan uL uR) (qspan yL yR)
    else
      dbg_trace "strip {i}, ratio [{uL}, {uR}], depth [{yL}, {yR}], target [{r.left}, {r.upper}] with positive ratio and nonnegative depth"
      false
  | .splitU left right =>
    checkStrip r i a b uL (midpoint uL uR) yL yR left &&
    checkStrip r i a b (midpoint uL uR) uR yL yR right
  | .splitY left right =>
    checkStrip r i a b uL uR yL (midpoint yL yR) left &&
    checkStrip r i a b uL uR (midpoint yL yR) yR right

private theorem checkStrip_sound (r : Row) (i : Nat) (a b : ℚ × ℚ)
    (hs : Spectral r.width r.tilt) (hk : PositiveU (kappaF r) r.left r.upper)
    (uL uR yL yR : ℚ) (tree : Tree) (h : checkStrip r i a b uL uR yL yR tree = true) :
    StripChecked r a b uL uR yL yR := by
  induction tree generalizing uL uR yL yR with
  | leaf =>
    by_cases hbox : r.left ≤ uL ∧ uR ≤ r.upper ∧ 0 < uL ∧ 0 ≤ yL
    · have hleft : (r.left : ℝ) ≤ uL := by exact_mod_cast hbox.1
      have hright : (uR : ℝ) ≤ r.upper := by exact_mod_cast hbox.2.1
      apply strip_checked (dropD := decide (yL = 0)) (strong := decide (c < yL / uR)) hs
      · exact_mod_cast hbox.2.2.1
      · exact_mod_cast hbox.2.2.2
      · intro hstrong
        have hrat := of_decide_eq_true hstrong
        rw [← c_cast]
        exact_mod_cast hrat
      · exact fun u hu hv => hk u (hleft.trans hu) (hv.trans hright)
      · simpa only [checkStrip, ite_eq_left hbox, positive_eq] using h
    · have impossible : false = true := by
        simpa only [checkStrip, ite_eq_right hbox, dbgTrace] using h
      cases impossible
  | splitU left right ihL ihR =>
    simp only [checkStrip, Bool.and_eq_true] at h
    exact strip_u_split (ihL _ _ _ _ h.1) (ihR _ _ _ _ h.2)
  | splitY left right ihL ihR =>
    simp only [checkStrip, Bool.and_eq_true] at h
    exact strip_y_split (ihL _ _ _ _ h.1) (ihR _ _ _ _ h.2)

private def checkStrips (r : Row) (i : Nat) :
    List (ℚ × ℚ) → List String → Bool
  | a :: b :: caps, data :: rest =>
    (match decode data with
     | some tree => checkStrip r i a b r.left r.upper a.1 b.1 tree
     | none => false) && checkStrips r (i+1) (b :: caps) rest
  | [_], [] => true
  | _, _ => false

private theorem checkStrips_sound (r : Row)
    (hs : Spectral r.width r.tilt) (hk : PositiveU (kappaF r) r.left r.upper)
    (caps : List (ℚ × ℚ)) (data : List String) (offset : Nat)
    (h : checkStrips r offset caps data = true) (i : Nat) (hi : i+1 < caps.length) :
    let a := caps[i]?.getD (0, r.F)
    let b := caps[i+1]?.getD (0, r.F)
    StripChecked r a b r.left r.upper a.1 b.1 := by
  induction data generalizing caps offset i with
  | nil =>
    cases caps with
    | nil => simp at hi
    | cons a rest =>
      cases rest with
      | nil => simp at hi
      | cons b tail => simp [checkStrips] at h
  | cons encoded rest ih =>
    cases caps with
    | nil => simp at hi
    | cons a remaining =>
      cases remaining with
      | nil => simp at hi
      | cons b tail =>
        simp only [checkStrips, Bool.and_eq_true] at h
        cases i with
        | zero =>
          cases hd : decode encoded with
          | none => simp [hd] at h
          | some tree =>
            simpa using checkStrip_sound r offset a b hs hk _ _ _ _ tree (by simpa [hd] using h.1)
        | succ i =>
          have hi' : i+1 < (b :: tail).length := by simpa using hi
          simpa using ih (b :: tail) (offset+1) h.2 i hi'

def check (r : Row) (ratioData : String) (strips : List String) : Bool :=
  let last := r.grid.getLast?.getD (0, r.F)
  match decode ratioData with
  | none => false
  | some tree =>
    checkU "kappa" (kappaF r) r.left r.upper tree &&
    checkU "tail intercept" (tailGapF r last false) r.left r.upper tree &&
    checkU "tail slope" (tailGapF r last true) r.left r.upper tree &&
    decide (0 ≤ last.1 ∧ c < last.1 / r.upper) &&
    checkStrips r 0 r.grid strips

private theorem sound (r : Row) (ratioData : String) (strips : List String)
    (hs : Spectral r.width r.tilt) (hl : 0 < (r.left : ℝ))
    (ho : r.grid.Pairwise (fun a b => a.1 < b.1)) (hn : r.inwardCaps ≠ [])
    (h : check r ratioData strips = true) : InwardArithmetic r := by
  cases hd : decode ratioData with
  | none => simp [check, hd] at h
  | some tree =>
    simp only [check, hd, Bool.and_eq_true, decide_eq_true_eq] at h
    rcases h with ⟨⟨⟨⟨hk, hI⟩, hS⟩, hlast⟩, hstrips⟩
    refine ⟨ho, hn, ?_, ?_⟩
    · intro u hu i hi
      dsimp only
      intro y
      exact checkStrips_sound r hs (checkU_sound _ _ _ _ tree hk) _ _ _ hstrips i hi u y
        hu.1 hu.2
    · intro u hu
      apply tail_checked (hl.trans_le hu.1) hu.2
      · exact_mod_cast hlast.1
      · rw [← c_cast]
        exact_mod_cast hlast.2
      · exact checkU_sound _ _ _ _ tree hI u hu.1 hu.2
      · exact checkU_sound _ _ _ _ tree hS u hu.1 hu.2

/-- The auxiliary polynomials are erased from the computable row because inward
    arithmetic depends only on the numerical row fields. -/
theorem inward_of_check (r : Row) (ratioData : String) (strips : List String)
    (hs : ScalarCertificates r)
    (ho : r.grid.Pairwise (fun a b => a.1 < b.1)) (hn : r.inwardCaps ≠ [])
    (h : check {r with auxiliary := []} ratioData strips = true) : InwardArithmetic r := by
  let accepted := sound {r with auxiliary := []} ratioData strips hs.spectral hs.head.left_pos ho hn h
  exact ⟨accepted.ordered, accepted.nonempty, accepted.strips, accepted.tail⟩

#print axioms inward_of_check

end BoydClean.BelowCert.InwardCheck
