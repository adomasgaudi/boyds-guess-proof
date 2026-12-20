import Boyd.Elab.Tree
import Boyd.Check.Kernel.Harmonic
import Boyd.Check.TKData
import Boyd.Check.TKSplit

namespace BoydClean.BC29k

open Lean Elab Command Term Meta
open BoydClean.Below BoydClean.BelowCert BoydClean.Nine BoydClean.Nine.CircleGrid

theorem cells_nil (H : TK.FixedPoly) (W : TK.Weights) (T : TK.Signed) : TK.cellsOK H W T [] = true := rfl

theorem cells_cons {H : TK.FixedPoly} {W : TK.Weights} {T : TK.Signed} {c : TK.Cell} {cs : List TK.Cell}
    (h : TK.cellsOK H W T [c] = true) (t : TK.cellsOK H W T cs = true) :
    TK.cellsOK H W T (c :: cs) = true := by
  simp only [TK.cellsOK, List.all_cons, List.all_nil, Bool.and_true] at h t ⊢
  rw [h, t]; rfl

theorem box_ok (x : ℚ) (lo hi : ℤ)
    (h : (decide (|x / BelowCert29c.expN x| ≤ 1) && decide ((BelowCert29c.expBox x).lo = lo) &&
      decide ((BelowCert29c.expBox x).hi = hi)) = true) :
    (⟨lo, hi⟩ : Box).Holds (Real.exp x) := by
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨hx, hl⟩, hh⟩ := h
  have := BelowCert29c.expBox_holds x hx
  unfold Box.Holds at this ⊢
  rw [hl, hh] at this
  exact this

theorem target_ok (c : ℚ) (N : ℕ) (h : decide ((N : ℚ) ≤ 200000000 * c * 2 ^ 112) = true) :
    ((TK.Signed.pos N).val : ℝ) / Taylor.unit ≤ 200000000 * (c : ℝ) := by
  have h' := of_decide_eq_true h
  have hc : ((N : ℚ) : ℝ) ≤ ((200000000 * c * 2 ^ 112 : ℚ) : ℝ) := by exact_mod_cast h'
  push_cast at hc
  simp only [TK.Signed.val, Taylor.unit]
  rw [div_le_iff₀ (by positivity)]
  push_cast
  linarith

theorem all_nil {α : Type} (P : α → Prop) : ∀ x ∈ ([] : List α), P x := by simp

theorem all_cons {α : Type} {P : α → Prop} {a : α} {l : List α} (h : P a) (t : ∀ x ∈ l, P x) :
    ∀ x ∈ a :: l, P x := List.forall_mem_cons.mpr ⟨h, t⟩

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

def toSigned (a : Int) : TK.Signed := if 0 ≤ a then .pos a.toNat else .neg a.natAbs

def signedSrc : TK.Signed → String
  | .pos n => s!".pos {n}"
  | .neg n => s!".neg {n}"

def toFixed (p : Taylor.FixedPoly) : TK.FixedPoly := p.map fun (a, e) => (toSigned a, e.toNat)

def fixedSrc (p : TK.FixedPoly) : String :=
  "[" ++ ", ".intercalate (p.map fun (a, e) => s!"({signedSrc a}, {e})") ++ "]"

def weightsSrc (ws : TK.Weights) : String :=
  "[" ++ ",\n  ".intercalate (ws.map fun (p, w) => s!"({fixedSrc p}, {w})") ++ "]"

def offset (l : Int) : Int :=
  (((0x9E3779B97F4A7C15 * ((l % 2^64).toNat + 1)) % 2^59) ||| 2^59 ||| 1 : Nat)

partial def tkSplit (ok : Int → Int → Bool) (l u : Int) : Nat → Option (List (Int × Int))
  | 0 => if ok l u then some [(l, u)] else none
  | d + 1 =>
    if ok l u then some [(l, u)] else do
      let m := (l + u) / 2 + offset l
      let a ← tkSplit ok l m d
      let b ← tkSplit ok m u d
      pure (a ++ b)

def capPlan (gs : List Int) (ws : BelowCert.Weights) (lo hi : Int) (N : Nat) (depth : Nat) : String :=
  let n := ws.foldl (fun m pw => max m pw.1.length) gs.length
  let P := TK.radiusPowers (Taylor.radiusBall ⟨lo, hi⟩) n
  let H := toFixed (TK.harmonicData P gs)
  let W : TK.Weights := ws.map fun pw => let q := TK29.oneWeight P pw; (toFixed q.1, q.2)
  let T : TK.Signed := .pos N
  let ok l u := TK.cellsOK H W T [(toSigned l, toSigned u)]
  match tkSplit ok (-Taylor.unit) Taylor.unit depth with
  | none => "FAIL"
  | some cells =>
    s!"{n}@@@{fixedSrc H}@@@{weightsSrc W}@@@" ++
      ";".intercalate (cells.map fun (l, u) => s!"({signedSrc (toSigned l)}, {signedSrc (toSigned u)})")

unsafe def evalStrExprUnsafe (e : Expr) : MetaM String := evalExpr String (Lean.mkConst ``String) e

@[implemented_by evalStrExprUnsafe]
opaque evalStrExpr (e : Expr) : MetaM String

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

def setOpts : String := "set_option maxHeartbeats 0 in\nset_option maxRecDepth 100000 in\n"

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
      s!"[((BelowCert29c.expBox {ratLit x}).lo : ℚ), ((BelowCert29c.expBox {ratLit x}).hi : ℚ)]")
    | throwError "row {n} cap {k}: no box"
  unless c > 0 do throwError "row {n} cap {k}: nonpositive bound"
  let N : Nat := ((200000000 * 2 ^ 112 * c.num) / c.den).toNat
  let ws ← liftTermElabM (inlinedValue (.str `BoydClean.BelowCert s!"row29_{twoDigits n}Weights"))
  let gs ← liftTermElabM (inlinedValue (.str `BoydClean.BelowCert s!"row29_{twoDigits n}Harmonics"))
  let plan ← liftTermElabM <| evalStrExpr (mkAppN (Lean.mkConst ``capPlan)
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
  let mut chain := s!"(BoydClean.BC29k.cells_nil _ _ _)"
  for i in (List.range cells.length).reverse do
    chain := s!"(BoydClean.BC29k.cells_cons {P}.cell{i} {chain})"
  cmds := cmds.push (pre ++ s!"theorem {P}.arith : TK.cellsOK {P}.harm {P}.weights {P}.target [{", ".intercalate cells}] = true :=\n  {chain}")
  cmds := cmds.push (pre ++ s!"theorem {P}.harm_eq : TK.harmonicData {P}.powers {row}Harmonics = TK.FixedPoly.val {P}.harm := by\n  decide +kernel")
  for j in [0:m] do
    cmds := cmds.push (pre ++ s!"theorem {P}.w{j} : TK29.weightAt {P}.powers {row}Weights {P}.weights {j} = true := by\n  decide +kernel")
  let mut wchain := "TK29.forall_lt_zero"
  for j in [0:m] do
    wchain := s!"(TK29.forall_lt_succ (P := fun j => TK29.weightAt {P}.powers {row}Weights {P}.weights j = true) {wchain} {P}.w{j})"
  cmds := cmds.push (pre ++ s!"theorem {P}.weights_eq : TK.weightData {P}.powers {row}Weights = TK.weightsVal {P}.weights :=\n  TK29.weightData_of_each _ _ _ {m} (by decide +kernel) {wchain}")
  cmds := cmds.push (pre ++ s!"theorem {P}.box : (⟨{lo.num}, {hi.num}⟩ : Box).Holds (Real.exp ({xsrc} : ℝ)) :=\n  BoydClean.BC29k.box_ok _ _ _ (by decide +kernel)")
  cmds := cmds.push (pre ++ s!"theorem {P}.cap : LogCircleCap {row} (Real.exp ({xsrc} : ℝ)) (({csrc} : ℚ) : ℝ) := by
  have hHarm := (TK.harmonicData_eq (Taylor.radiusBall ⟨{lo.num}, {hi.num}⟩) {nsrc} {row}Harmonics (by decide +kernel)).symm.trans {P}.harm_eq
  have hWeights := (TK.weightData_eq (Taylor.radiusBall ⟨{lo.num}, {hi.num}⟩) {nsrc} {row}Weights (by decide +kernel)).symm.trans {P}.weights_eq
  exact TK.cap_of_ball {row} rfl (BelowCert29c.harmonic_of_list {row} {row}Harmonics (by decide +kernel))
    (Taylor.radiusBall_holds {P}.box) (Real.exp_pos _)
    (BoydClean.BC29k.target_ok _ _ (by decide +kernel)) hHarm hWeights (by decide +kernel) {P}.arith")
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
  let mut chain := "(BoydClean.BC29k.all_nil _)"
  for k in (List.range grid.length).reverse do
    chain := s!"(BoydClean.BC29k.all_cons {p}c{twoDigits (k + 1)}.cap {chain})"
  runCommands #[opens ++ setOpts ++ s!"theorem {p}_circles : LogCircleCertificates {row} :=
  BoydClean.BC29k.circles_of_caps {row} {p}c00.cap {chain}", s!"#print axioms {p}_circles"]

end BoydClean.BC29k
