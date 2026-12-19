import BelowCertTaylorCompute

namespace BoydClean.BelowCert.Taylor

/-- Binary search for the exponent of a positive fixed-point endpoint. -/
def searchLog2 (w lo : Nat) : Nat → Nat
  | 0 => lo
  | n+1 =>
    let mid := lo + 2^n
    searchLog2 w (if 2^mid ≤ w then mid else lo) n

theorem searchLog2_eq {w lo n : Nat} (hw : w ≠ 0)
    (hl : lo ≤ w.log2) (hu : w.log2 < lo+2^n) : searchLog2 w lo n = w.log2 := by
  induction n generalizing lo with
  | zero =>
    simp only [Nat.pow_zero] at hu
    change lo = w.log2
    exact Nat.le_antisymm hl (by omega)
  | succ n ih =>
    simp only [searchLog2]
    rw [Nat.pow_succ] at hu
    split
    · rename_i h
      apply ih ((Nat.le_log2 hw).mpr h)
      omega
    · rename_i h
      have h' : ¬ lo + 2^n ≤ w.log2 := fun hk => h ((Nat.le_log2 hw).mp hk)
      apply ih hl
      omega

def fastLog2 (w : Nat) : Nat :=
  if w = 0 then 0 else if w < 2^256 then searchLog2 w 0 8 else w.log2

theorem fastLog2_eq (w : Nat) : fastLog2 w = w.log2 := by
  unfold fastLog2
  split
  · next hw => subst w; rfl
  · next hw =>
    split
    · next hu => exact searchLog2_eq hw (Nat.zero_le _) ((Nat.log2_lt hw).mpr hu)
    · rfl

def fastLogUpper (w : Int) : Int :=
  let k := fastLog2 w.toNat
  let e := (k : Int) - 112
  let p := (2 : Int)^k
  let a := w - p
  let b := w + p
  let gap := b^2 - a^2
  let c := if 0 ≤ e then 6931471808 else 6931471803
  let den := 45045 * b^15 * gap
  let series := 45045*a*b^14 + 15015*a^3*b^12 + 9009*a^5*b^10 +
    6435*a^7*b^8 + 5005*a^9*b^6 + 4095*a^11*b^4 + 3465*a^13*b^2
  let num := 2 * (series * gap + 45045 * a^15 * b^2)
  ceilDiv ((10000000000 * num + e * c * den)*unit) (10000000000 * den)

theorem fastLogUpper_eq (w : Int) : fastLogUpper w = logUpper w := by
  simp only [fastLogUpper, fastLog2_eq, logUpper, logFraction]

def fastLogModel (m : Model) : Model :=
  let a := m.coeff.c0
  if a ≤ 0 then Model.point (fastLogUpper (max 1 m.upper)) else
    let eta := ((m.scale unit).div a).add (Model.point (-unit))
    let rho := eta.mag
    if rho*4 ≤ unit then
      let p := (Model.point (fastLogUpper a)).add (logPoly eta)
      ⟨p.coeff,p.err+ceilDiv (2*rho^6) (unit^5)⟩
    else Model.point (fastLogUpper (max 1 m.upper))

theorem fastLogModel_eq (m : Model) : fastLogModel m = logModel m := by
  simp only [fastLogModel, logModel, fastLogUpper_eq]

def fastEstimate (harmonic : FixedPoly) (weights : List (FixedPoly × Nat)) (c h : Int) : Int :=
  (weights.foldl (fun m (p,w) => m.add ((fastLogModel (translated p c h)).scale w))
    (translated harmonic c h)).upper

theorem fastEstimate_eq (harmonic : FixedPoly) (weights : List (FixedPoly × Nat)) (c h : Int) :
    fastEstimate harmonic weights c h = estimate harmonic weights c h := by
  simp only [fastEstimate, estimate, fastLogModel_eq]

def fastCellsOK (harmonic : FixedPoly) (weights : List (FixedPoly × Nat)) (target : Int)
    (cells : List (Int × Int)) : Bool :=
  cells.all fun (l,u) =>
    let c := (l+u)/2
    let h := u-c
    decide (l ≤ u) && decide (fastEstimate harmonic weights c h ≤ target)

theorem fastCellsOK_eq (harmonic : FixedPoly) (weights : List (FixedPoly × Nat)) (target : Int)
    (cells : List (Int × Int)) :
    fastCellsOK harmonic weights target cells = cellsOK harmonic weights target cells := by
  simp only [fastCellsOK, cellsOK, fastEstimate_eq]

end BoydClean.BelowCert.Taylor

#print axioms BoydClean.BelowCert.Taylor.fastCellsOK_eq
