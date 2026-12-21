import Boyd.Elab.Tree
import Boyd.Check.Kernel.Harmonic
import Boyd.Check.CircleSound

open AnalyticTools CertCheck CertCheck.CircleGrid

namespace BoydClean.BC29k

open Lean Elab Command Term Meta
open BoydClean.Below BoydClean.BelowCert BoydClean.Nine AnalyticTools CertCheck CertCheck.CircleGrid

theorem circles_of_caps (r : Row)
    (h0 : LogCircleCap r (Real.exp ((421807 / 1000000 * r.upper : ℚ) : ℝ)) (r.B : ℝ))
    (h : ∀ p ∈ r.grid, LogCircleCap r (Real.exp ((-p.1 : ℚ) : ℝ)) (p.2 : ℝ)) :
    LogCircleCertificates r := by
  refine ⟨?_, ?_⟩
  · have hx : (((421807 / 1000000 * r.upper : ℚ)) : ℝ) = C * r.upper := by
      rw [C, BoydNine.C]; push_cast; ring
    rw [hx] at h0
    exact h0
  · intro p hp
    have hc := h p hp
    push_cast at hc
    exact hc

def inlinedValue (c : Name) : MetaM Expr := do
  let some (.defnInfo d) := (← getEnv).find? c | throwError "{c} is not a definition"
  let mut v := d.value
  for _ in [0:3] do
    let consts := v.getUsedConstants.filter fun n =>
      match n with
      | .str _ s => s.startsWith "aux" && (s.drop 3).all Char.isDigit
      | _ => false
    if consts.isEmpty then break
    for k in consts do
      let some (.defnInfo dk) := (← getEnv).find? k | throwError "{k} is not a definition"
      v := v.replace fun e => if e.isConstOf k then some dk.value else none
  return v

def capSpec (n k : Nat) : CommandElabM (ℚ × ℚ × String × String) := do
  let row := rowName n
  let num := numericRow n
  if k = 0 then
    let [x, c] ← liftTermElabM (evalRats s!"[421807 / 1000000 * {num}.upper, {num}.B]")
      | throwError "row {n}: no outer cap"
    return (x, c, s!"(421807 / 1000000 * {row}.upper : ℚ)", s!"{row}.B")
  else
    let grid ← gridOf n
    let some p := grid[k - 1]? | throwError "row {n}: no cap {k}"
    return (-p.1.1, p.2.1, s!"(-({pairSrc p}).1 : ℚ)", s!"({pairSrc p}).2")

def tkCap (n k : Nat) : CommandElabM Nat := do
  let row := rowName n
  let P := s!"{prefixOf n}c{twoDigits k}"
  let (x, c, xsrc, csrc) ← capSpec n k
  let [lo, hi] ← liftTermElabM (evalRats <| opens ++
      s!"[((RatExp.expBox {ratLit x}).lo : ℚ), ((RatExp.expBox {ratLit x}).hi : ℚ)]")
    | throwError "row {n} cap {k}: no box"
  unless c > 0 do throwError "row {n} cap {k}: nonpositive bound"
  let N : Nat := ((200000000 * 2 ^ 112 * c.num) / c.den).toNat
  let ws ← liftTermElabM (inlinedValue (.str `BoydClean.BelowCert s!"row29_{twoDigits n}Weights"))
  let gs ← liftTermElabM (inlinedValue (.str `BoydClean.BelowCert s!"row29_{twoDigits n}Harmonics"))
  let plan ← liftTermElabM <| evalStrExpr (mkAppN (Lean.mkConst ``CertCheck.capPlan)
    #[gs, ws, toExpr lo.num, toExpr hi.num, toExpr N, toExpr (14 : Nat)])
  let [nsrc, harm, weights, cellsSrc] := plan.splitOn "@@@"
    | throwError "row {n} cap {k}: no partition ({plan})"
  let cells := cellsSrc.splitOn ";"
  let m := (weights.splitOn "),\n").length
  let pre := opens ++ setOpts
  let mut cmds := #[
    pre ++ s!"def {P}.harm : TK.FixedPoly := {harm}",
    pre ++ s!"def {P}.weights : TK.Weights := {weights}",
    pre ++ s!"def {P}.target : TK.Signed := .pos {N}",
    pre ++ s!"def {P}.powers : List Taylor.Ball := TK.radiusPowers (Taylor.radiusBall ⟨{lo.num}, {hi.num}⟩) {nsrc}"]
  for h : i in [0:cells.length] do
    cmds := cmds.push (pre ++ s!"theorem {P}.cell{i} : TK.cellsOK {P}.harm {P}.weights {P}.target [{cells[i]}] = true := by\n  decide +kernel")
  let mut chain := s!"(CertCheck.cells_nil _ _ _)"
  for i in (List.range cells.length).reverse do
    chain := s!"(CertCheck.cells_cons {P}.cell{i} {chain})"
  cmds := cmds.push (pre ++ s!"theorem {P}.arith : TK.cellsOK {P}.harm {P}.weights {P}.target [{", ".intercalate cells}] = true :=\n  {chain}")
  cmds := cmds.push (pre ++ s!"theorem {P}.harm_eq : TK.harmonicData {P}.powers {row}Harmonics = TK.FixedPoly.val {P}.harm := by\n  decide +kernel")
  for j in [0:m] do
    cmds := cmds.push (pre ++ s!"theorem {P}.w{j} : TKSplit.weightAt {P}.powers {row}Weights {P}.weights {j} = true := by\n  decide +kernel")
  let mut wchain := "TKSplit.forall_lt_zero"
  for j in [0:m] do
    wchain := s!"(TKSplit.forall_lt_succ (P := fun j => TKSplit.weightAt {P}.powers {row}Weights {P}.weights j = true) {wchain} {P}.w{j})"
  cmds := cmds.push (pre ++ s!"theorem {P}.weights_eq : TK.weightData {P}.powers {row}Weights = TK.weightsVal {P}.weights :=\n  TKSplit.weightData_of_each _ _ _ {m} (by decide +kernel) {wchain}")
  cmds := cmds.push (pre ++ s!"theorem {P}.box : (⟨{lo.num}, {hi.num}⟩ : Box).Holds (Real.exp ({xsrc} : ℝ)) :=\n  CertCheck.box_ok _ _ _ (by decide +kernel)")
  cmds := cmds.push (pre ++ s!"theorem {P}.cap : LogCircleCap {row} (Real.exp ({xsrc} : ℝ)) (({csrc} : ℚ) : ℝ) := by
  have hHarm := (TK.harmonicData_eq (Taylor.radiusBall ⟨{lo.num}, {hi.num}⟩) {nsrc} {row}Harmonics (by decide +kernel)).symm.trans {P}.harm_eq
  have hWeights := (TK.weightData_eq (Taylor.radiusBall ⟨{lo.num}, {hi.num}⟩) {nsrc} {row}Weights (by decide +kernel)).symm.trans {P}.weights_eq
  exact TK.cap_of_ball {row} rfl (BelowCert29c.harmonic_of_list {row} {row}Harmonics (by decide +kernel))
    (Taylor.radiusBall_holds {P}.box) (Real.exp_pos _)
    (CertCheck.target_ok _ _ (by decide +kernel)) hHarm hWeights (by decide +kernel) {P}.arith")
  cmds := cmds.push s!"#print axioms {P}.cap"
  runCommands cmds
  return cells.length

syntax (name := tkCaps) "tk_caps " num num* : command

@[command_elab tkCaps] def elabTkCaps : CommandElab := fun stx => do
  let n := stx[1].toNat
  for k in stx[2].getArgs do
    let cells ← tkCap n k.toNat
    logInfo m!"row {n} cap {k.toNat}: {cells} cells"

syntax (name := circleRow) "circle_row " num : command

@[command_elab circleRow] def elabCircleRow : CommandElab := fun stx => do
  let n := stx[1].toNat
  let row := rowName n
  let p := prefixOf n
  let grid ← gridOf n
  let mut chain := "(CertCheck.all_nil _)"
  for k in (List.range grid.length).reverse do
    chain := s!"(CertCheck.all_cons {p}c{twoDigits (k + 1)}.cap {chain})"
  runCommands #[opens ++ setOpts ++ s!"theorem {p}_circles : LogCircleCertificates {row} :=
  BoydClean.BC29k.circles_of_caps {row} {p}c00.cap {chain}", s!"#print axioms {p}_circles"]

end BoydClean.BC29k
