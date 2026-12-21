import Boyd.Check.InwardGroup
import AnalyticTools.CertifiedArithmetic.MeanValue

open AnalyticTools CertCheck CertCheck.CircleGrid

namespace BoydClean.BelowCert.Wide

open CertCheck.Wide BoydClean.Below Bisect InwardGroup Formula AnalyticTools CertCheck.CircleGrid

def stripGapWF (r : Row) (a b : ℚ × ℚ) (wUpper : Option ℚ) (strongGamma : Bool) : Formula :=
  let D := match wUpper with
    | none => diagonalF r wF
    | some W => .log (1 + 2 * cF/.const W)
  let G := if strongGamma then gammaF r wF else 1
  aF r + .const r.b * wF + kappaF r * (D + 2 * G*.log ((.y : Formula).cosh)) - stripCapF a b

def leafOKW (r : Row) (a b : ℚ × ℚ) (uL uR yL yR : ℚ) : Bool :=
  if r.left ≤ uL ∧ uR ≤ r.upper ∧ 0 < uL ∧ 0 ≤ yL then
    dOK (stripGapWF r a b (if decide (yL = 0) then some (yR / uL) else none)
        (decide (InwardGroup.c < yL / uR))) &&
      hasY (stripGapWF r a b (if decide (yL = 0) then some (yR / uL) else none)
        (decide (InwardGroup.c < yL / uR))) &&
      mvtOK (stripGapWF r a b (if decide (yL = 0) then some (yR / uL) else none)
        (decide (InwardGroup.c < yL / uR))) (qspan uL uR) yL yR
  else false

def checkStripW (r : Row) (a b : ℚ × ℚ) (uL uR yL yR : ℚ) : Tree → Bool
  | .leaf => leafOKW r a b uL uR yL yR
  | .splitU left right =>
    checkStripW r a b uL (Bisect.midpoint uL uR) yL yR left &&
    checkStripW r a b (Bisect.midpoint uL uR) uR yL yR right
  | .splitY left right =>
    checkStripW r a b uL uR yL (Bisect.midpoint yL yR) left &&
    checkStripW r a b uL uR (Bisect.midpoint yL yR) yR right

def groupOKW (r : Row) (a b : ℚ × ℚ) (uL uR yL yR : ℚ) (data : String) : Bool :=
  match decode data with
  | some tree => checkStripW r a b uL uR yL yR tree
  | none => false

theorem checkStripW_sound (r : Row) (a b : ℚ × ℚ)
    (hs : Spectral r.width r.tilt) (hk : PositiveU (kappaF r) r.left r.upper)
    (uL uR yL yR : ℚ) (tree : Tree) (h : checkStripW r a b uL uR yL yR tree = true) :
    StripChecked r a b uL uR yL yR := by
  induction tree generalizing uL uR yL yR with
  | leaf =>
    unfold checkStripW leafOKW at h
    split at h
    swap; · cases h
    rename_i hbox
    simp only [Bool.and_eq_true] at h
    exact strip_of_shape hs hk hbox .y (fun _ _ _ => le_rfl)
      fun u y hul hur hyl hyr => mvt_sound h.1.1 h.1.2 h.2 (qspan_holds hul hur) hyl hyr
  | splitU left right ihL ihR =>
    simp only [checkStripW, Bool.and_eq_true] at h
    exact strip_u_split (ihL _ _ _ _ h.1) (ihR _ _ _ _ h.2)
  | splitY left right ihL ihR =>
    simp only [checkStripW, Bool.and_eq_true] at h
    exact strip_y_split (ihL _ _ _ _ h.1) (ihR _ _ _ _ h.2)

theorem groupW_sound (r : Row) (hs : Spectral r.width r.tilt)
    (hk : PositiveU (kappaF r) r.left r.upper) (a b : ℚ × ℚ) (uL uR yL yR : ℚ)
    (data : String) (h : groupOKW r a b uL uR yL yR data = true) :
    StripChecked r a b uL uR yL yR :=
  of_decode (checkStripW_sound r a b hs hk uL uR yL yR) h

end BoydClean.BelowCert.Wide
