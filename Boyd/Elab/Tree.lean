import Boyd.Elab.Gen
import Boyd.Check.Kernel.ScalarCheck
import Boyd.Check.WCheck
import Boyd.Check.InwardSplitU
import Boyd.Cert.Rows

namespace BoydClean.BC29k

open Lean Elab Command Term Meta
open BoydClean.Below BoydClean.BelowCert Nine.CircleGrid BoydClean.BelowCert.InwardCheck

def checkY (f : Formula) (lo hi : ℚ) : Tree → Bool
  | .leaf => f.positive (qbox 0) (qspan lo hi)
  | .splitY l r => checkY f lo (InwardGroup.midpoint lo hi) l && checkY f (InwardGroup.midpoint lo hi) hi r
  | .splitU .. => false

theorem checkY_sound (f : Formula) (lo hi : ℚ) (t : Tree) (h : checkY f lo hi t = true) :
    PositiveY f lo hi := by
  induction t generalizing lo hi with
  | leaf => exact positiveY_leaf (by simpa only [checkY] using h)
  | splitY l r ihL ihR =>
    simp only [checkY, Bool.and_eq_true] at h
    exact positiveY_split (ihL _ _ h.1) (ihR _ _ h.2)
  | splitU => simp [checkY] at h

def yGroupOK (f : Formula) (lo hi : ℚ) (data : String) : Bool :=
  match decode data with
  | some t => checkY f lo hi t
  | none => false

theorem yGroup_sound (f : Formula) (lo hi : ℚ) (data : String) (h : yGroupOK f lo hi data = true) :
    PositiveY f lo hi := by
  unfold yGroupOK at h
  cases hd : decode data with
  | none => rw [hd] at h; cases h
  | some t => rw [hd] at h; exact checkY_sound f lo hi t h

def scalarRest (r : Row) (ws : Weights) : Bool :=
  BelowCert29c.spectralOK r && decide (r.upper < (r.width : ℚ) / 2) && decide (1/8 < r.head) &&
    decide (0 ≤ r.carlson) && decide (r.carlson < 1) && decide (r.tilt < 4 * BelowCert29c.c) &&
    ws.all (fun p => decide (0 < p.2)) && decide (r.F ≤ r.B)

theorem scalar_of_parts (r : Row) (ws : Weights) (hw : r.auxiliary = auxData ws)
    (h : scalarRest r ws = true) (hhead : PositiveY (headGapF r) 0 (1/2))
    (he : PositiveU (ellF r) r.left r.upper) (hx : PositiveU (xPriceF r) r.left r.upper)
    (hm₁ : PositiveU (marginF r false) r.left r.upper)
    (hm₂ : PositiveU (marginF r true) r.left r.upper) : ScalarCertificates r := by
  simp only [scalarRest, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true] at h
  obtain ⟨⟨⟨⟨⟨⟨⟨hs, hu⟩, hq⟩, hc⟩, hc'⟩, ho⟩, hws⟩, hB⟩ := h
  obtain ⟨hsp, hl⟩ := BelowCert29c.spectral_of_ok hs
  have hu' := (Rat.cast_lt (K := ℝ)).mpr hu
  rw [Rat.cast_div, Rat.cast_natCast, Rat.cast_ofNat] at hu'
  have hq' := (Rat.cast_lt (K := ℝ)).mpr hq
  rw [Rat.cast_div, Rat.cast_one, Rat.cast_ofNat] at hq'
  have hh : HeadCertificate r := head_of_positive r hl hu' hq' (by exact_mod_cast hc)
    (by exact_mod_cast hc') hhead
  refine scalar_of_positive r hsp hh ?_ ?_ (by exact_mod_cast hB) he hx hm₁ hm₂
  · rw [← BelowCert29c.c_cast]; exact_mod_cast ho
  · intro q hq
    rw [hw, auxData, List.mem_map] at hq
    obtain ⟨p, hp, rfl⟩ := hq
    have := hws p hp
    exact div_pos (by exact_mod_cast this) (by norm_num)

def opens : String := "open BoydClean BoydClean.Below BoydClean.BelowCert BoydClean.Nine BoydClean.Nine.CircleGrid in\n"

def rowName (n : Nat) : String := s!"BoydClean.BelowCert.row29_{twoDigits n}"
def numericRow (n : Nat) : String := s!"(numeric% {rowName n})"
def prefixOf (n : Nat) : String := s!"BoydClean.BC29k.r{twoDigits n}"

unsafe def evalRatsUnsafe (s : String) : TermElabM (List ℚ) := do
  evalTerm (List ℚ) (mkApp (Lean.mkConst ``List [0]) (Lean.mkConst ``Rat)) (← parseTerm s)

instance : Inhabited (TermElabM (List ℚ)) := ⟨throwError "unreachable"⟩

@[implemented_by evalRatsUnsafe]
opaque evalRats (s : String) : TermElabM (List ℚ)

def positiveTree (name f fn : String) (kind : Char) (lo hi : End) (depth limit : Nat) :
    CommandElabM Nat := do
  let test := if kind == 'u' then s!"fun l r _ _ => ({fn}).positive (qspan l r) (qbox 0)"
    else s!"fun l r _ _ => ({fn}).positive (qbox 0) (qspan l r)"
  let ok ← liftTermElabM (evalTest4 (opens ++ test))
  let shape ← match search1 (fun l r => ok l r 0 0) kind lo.1 hi.1 depth with
    | .ok s => pure s
    | .error e => throwError "{name}: {e}"
  let box : Box4 := if kind == 'u' then ⟨lo, hi, lit 0, lit 0⟩ else ⟨lit 0, lit 0, lo, hi⟩
  let (term, groups) := (cut limit "positiveU_split" "positiveY_split" (fun k => s!"{name}_g{k}")
    shape box).run #[]
  let (stmt, lem) := if kind == 'u' then ("PositiveU", "InwardGroup.uGroup_sound")
    else ("PositiveY", "BoydClean.BC29k.yGroup_sound")
  let mut cmds := #[]
  for h : k in [0:groups.size] do
    let (b, code) := groups[k]
    let (l, r) := if kind == 'u' then (b.uL, b.uR) else (b.yL, b.yR)
    cmds := cmds.push (opens ++ s!"theorem {name}_g{k} : {stmt} ({f}) {l.2} {r.2} :=\n  {lem} _ _ _ \"{code}\" (by decide +kernel)")
  cmds := cmds.push (opens ++ s!"theorem {name} : {stmt} ({f}) {lo.2} {hi.2} :=\n  {term}")
  runCommands cmds
  return shape.cells

syntax (name := scalarParts) "scalar_parts " num : command

@[command_elab scalarParts] def elabScalarParts : CommandElab := fun stx => do
  let n := stx[1].toNat
  let row := rowName n
  let num := numericRow n
  let p := prefixOf n
  let [left, upper] ← liftTermElabM (evalRats s!"[{num}.left, {num}.upper]")
    | throwError "row {n}: no interval"
  let lo : End := (left, s!"{row}.left")
  let hi : End := (upper, s!"{row}.upper")
  let mut cells := 0
  cells := cells + (← positiveTree s!"{p}_head" s!"headGapF {row}" s!"headGapF {num}" 'y' (lit 0) (lit (1/2)) 24 16)
  cells := cells + (← positiveTree s!"{p}_ell" s!"ellF {row}" s!"ellF {num}" 'u' lo hi 18 16)
  cells := cells + (← positiveTree s!"{p}_xprice" s!"xPriceF {row}" s!"xPriceF {num}" 'u' lo hi 18 16)
  cells := cells + (← positiveTree s!"{p}_margin0" s!"marginF {row} false" s!"marginF {num} false" 'u' lo hi 18 16)
  cells := cells + (← positiveTree s!"{p}_margin1" s!"marginF {row} true" s!"marginF {num} true" 'u' lo hi 18 16)
  runCommands #[opens ++ s!"theorem {p}_scalar : ScalarCertificates {row} :=
  BoydClean.BC29k.scalar_of_parts {row} {row}Weights rfl (by decide +kernel) {p}_head {p}_ell {p}_xprice {p}_margin0 {p}_margin1",
    s!"#print axioms {p}_scalar"]
  logInfo m!"row {n}: scalar and head cells {cells}"

def gridOf (n : Nat) : CommandElabM (List (End × End)) := do
  let num := numericRow n
  let xs ← liftTermElabM (evalRats s!"({num}.grid.map (fun p => [p.1, p.2])).flatten")
  let rec pairs : List ℚ → List (End × End)
    | a :: b :: rest => (lit a, lit b) :: pairs rest
    | _ => []
  return pairs xs

def pairSrc (p : End × End) : String := s!"({p.1.2}, {p.2.2})"

def pairVal (p : End × End) : String := s!"({p.1.1.num} / {p.1.1.den}, {p.2.1.num} / {p.2.1.den})"

syntax (name := inwardBase) "inward_base " num : command

@[command_elab inwardBase] def elabInwardBase : CommandElab := fun stx => do
  let n := stx[1].toNat
  let row := rowName n
  let num := numericRow n
  let p := prefixOf n
  let [left, upper] ← liftTermElabM (evalRats s!"[{num}.left, {num}.upper]")
    | throwError "row {n}: no interval"
  let lo : End := (left, s!"{row}.left")
  let hi : End := (upper, s!"{row}.upper")
  let last r := s!"({r}.grid.getLast?.getD (0, {r}.F))"
  let c1 ← positiveTree s!"{p}_kappa" s!"kappaF {row}" s!"kappaF {num}" 'u' lo hi 18 16
  let c2 ← positiveTree s!"{p}_tailI" s!"tailGapF {row} {last row} false" s!"tailGapF {num} {last num} false" 'u' lo hi 18 16
  let c3 ← positiveTree s!"{p}_tailS" s!"tailGapF {row} {last row} true" s!"tailGapF {num} {last num} true" 'u' lo hi 18 16
  runCommands #[s!"#print axioms {p}_kappa", s!"#print axioms {p}_tailI", s!"#print axioms {p}_tailS"]
  logInfo m!"row {n}: kappa and tail cells {c1 + c2 + c3}"

syntax (name := inwardStrips) "inward_strips " num num num : command

@[command_elab inwardStrips] def elabInwardStrips : CommandElab := fun stx => do
  let n := stx[1].toNat
  let i := stx[2].toNat
  let j := stx[3].toNat
  let row := rowName n
  let num := numericRow n
  let p := prefixOf n
  let [left, upper] ← liftTermElabM (evalRats s!"[{num}.left, {num}.upper]")
    | throwError "row {n}: no interval"
  let grid ← gridOf n
  let mut total := 0
  for k in [i:j] do
    let some a := grid[k]? | throwError "row {n}: no strip {k}"
    let some b := grid[k+1]? | throwError "row {n}: no strip {k}"
    let ok ← liftTermElabM (evalTest4 (opens ++
      s!"fun uL uR yL yR => Wide.leafOKW {num} {pairVal a} {pairVal b} uL uR yL yR"))
    let shape ← match search2 ok left upper a.1.1 b.1.1 60 with
      | .ok s => pure s
      | .error e => throwError "row {n} strip {k}: {e}"
    total := total + shape.cells
    let name := s!"{p}_strip{k}"
    let box : Box4 := ⟨(left, s!"{row}.left"), (upper, s!"{row}.upper"), a.1, b.1⟩
    let (term, groups) := (cut 8 "strip_u_split" "strip_y_split" (fun g => s!"{name}_g{g}")
      shape box).run #[]
    let mut cmds := #[]
    for h : g in [0:groups.size] do
      let (bx, code) := groups[g]
      cmds := cmds.push (opens ++ s!"theorem {name}_g{g} : StripChecked {row} {pairSrc a} {pairSrc b} {bx.uL.2} {bx.uR.2} {bx.yL.2} {bx.yR.2} :=
  Wide.groupW_sound _ {p}_scalar.spectral {p}_kappa _ _ _ _ _ _ \"{code}\" (by decide +kernel)")
    cmds := cmds.push (opens ++ s!"theorem {name} : StripChecked {row} {pairSrc a} {pairSrc b} {row}.left {row}.upper {a.1.2} {b.1.2} :=\n  {term}")
    runCommands (cmds.push s!"#print axioms {name}")
  logInfo m!"row {n}: strips {i}–{j}, {total} wide cells"

syntax (name := inwardRow) "inward_row " num : command

@[command_elab inwardRow] def elabInwardRow : CommandElab := fun stx => do
  let n := stx[1].toNat
  let row := rowName n
  let p := prefixOf n
  let grid ← gridOf n
  let mut chain := "(InwardGroup.allStrips_single _ _)"
  for k in (List.range (grid.length - 1)).reverse do
    chain := s!"(InwardGroup.allStrips_cons {p}_strip{k} {chain})"
  runCommands #[opens ++ s!"theorem {p}_inward : InwardArithmetic {row} :=
  InwardGroup.inward_of_parts {row} {p}_scalar (by decide +kernel) (by decide)
    {p}_tailI {p}_tailS (by decide +kernel) {chain}", s!"#print axioms {p}_inward"]

end BoydClean.BC29k
