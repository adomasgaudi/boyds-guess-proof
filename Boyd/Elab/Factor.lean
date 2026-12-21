import Boyd.Elab.Circle
import Boyd.Check.Kernel.FactorCheck
import Boyd.Cert.FactorData
import AnalyticTools.CertifiedArithmetic.ModularSteps
import Mathlib.Tactic.NormNum.Prime

open AnalyticTools CertCheck

namespace BoydClean.BC29k

open Lean Elab Command Term Meta
open BoydClean.Below BoydClean.BelowCert BoydClean.Nine Polynomial AnalyticTools CertCheck

def FactorEntry (r : Row) (pw : List ℤ × ℕ) : Prop :=
  (Schur.poly pw.1).IsPrimitive ∧ 0 < (Schur.poly pw.1).leadingCoeff ∧
    Irreducible ((Schur.poly pw.1).map (algebraMap ℤ ℚ)) ∧ FactorExclusion r (Schur.poly pw.1)

open BelowCert29c in
def cert (k j : ℕ) : ModCert := ((auxCerts.getD k ([], [])).2).getD j ⟨2, 1, []⟩

def auxName (e : Expr) : MetaM Name := do
  let some c := e.constName? | throwError "not an auxiliary constant: {e}"
  return c

def modCmds (k jj : Nat) : CommandElabM (Array String) := do
  let certs ← liftTermElabM (do listElems (← constValue ``BelowCert29c.auxCerts))
  let e := certs[k]!
  let c ← liftTermElabM (auxName e.appFn!.appArg!)
  let a := s!"BoydClean.BC29k.{c.getString!}"
  let mods ← liftTermElabM (listElems e.appArg!)
  let m := mods[jj]!
  let pre := opens ++ setOpts
  let q ← liftTermElabM (natLit m.getAppArgs[0]!)
  let fs ← liftTermElabM (listElems m.getAppArgs[2]!)
  let cert := s!"(BoydClean.BC29k.cert {k} {jj})"
  let mut cmds := #[]
  let mut fchain := "TKSplit.forall_lt_zero"
  for ii in [0:fs.length] do
    let fsrc := s!"({cert}.factors.getD {ii} [])"
    let deg ← liftTermElabM (do pure ((← listElems fs[ii]!).length))
    if deg > 12 then
      let parts := (← liftTermElabM (evalString (opens ++ s!"CertCheck.stepParts {cert}.q {fsrc}"))).splitOn ";"
      let d := deg - 1
      let mut chain := "(CertCheck.steps_nil (by decide +kernel))"
      let mut sts := #[]
      for h : t in [0:parts.length] do
        let [inc, st] := parts[t].splitOn "|" | throwError "bad step"
        sts := sts.push st
        cmds := cmds.push (pre ++ s!"theorem {a}_m{jj}_f{ii}_s{t} : CertCheck.stepOK {cert}.q {d} {t} {fsrc} {inc} {st} = true := by decide +kernel")
      for t in (List.range parts.length).reverse do
        chain := s!"(CertCheck.steps_cons {a}_m{jj}_f{ii}_s{t} {chain})"
      cmds := cmds.push (pre ++ s!"theorem {a}_m{jj}_f{ii} : CertCheck.FactorIrr {cert}.q {fsrc} :=
  CertCheck.factor_of_split _ (show Nat.Prime {q} by norm_num) _ [{", ".intercalate sts.toList}] (by decide +kernel) {chain}")
    else
      let steps ← liftTermElabM (evalString (opens ++ s!"CertCheck.stepsSrc {cert}.q {fsrc}"))
      cmds := cmds.push (pre ++ s!"theorem {a}_m{jj}_f{ii} : CertCheck.FactorIrr {cert}.q {fsrc} :=
  CertCheck.factor_of_steps _ (show Nat.Prime {q} by norm_num) _ {steps} (by decide +kernel)")
    fchain := s!"(TKSplit.forall_lt_succ (P := fun i => CertCheck.FactorIrr {cert}.q ({cert}.factors.getD i [])) {fchain} {a}_m{jj}_f{ii})"
  cmds := cmds.push (pre ++ s!"theorem {a}_m{jj} : {c}.getD ({c}.length - 1) 0 ≠ 0 → ModDegreePattern (Schur.poly {c}) ({cert}.fs.map (·.length - 1)) :=
  fun hl => CertCheck.pattern_of _ _ hl (show Nat.Prime {q} by norm_num) (by decide +kernel) {fs.length} (by decide +kernel) {fchain}")
  return cmds

syntax (name := auxMod) "aux_mod " num num : command

@[command_elab auxMod] def elabAuxMod : CommandElab := fun stx => do
  runCommands (← modCmds stx[1].toNat stx[2].toNat)

syntax (name := auxIrr) "aux_irr" (num num)? : command

@[command_elab auxIrr] def elabAuxIrr : CommandElab := fun stx => do
  let certs ← liftTermElabM (do listElems (← constValue ``BelowCert29c.auxCerts))
  let special ← liftTermElabM (do listElems (← constValue ``BelowCert29c.special))
  let (i, j) := if stx[1].getNumArgs == 2 then (stx[1][0].toNat, stx[1][1].toNat) else (0, certs.length)
  let special := if j < certs.length then [] else special
  let mut cmds := #[]
  for k in [i:min j certs.length] do
    let e := certs[k]!
    let c ← liftTermElabM (auxName e.appFn!.appArg!)
    let a := s!"BoydClean.BC29k.{c.getString!}"
    let mods ← liftTermElabM (listElems e.appArg!)
    let pre := opens ++ setOpts
    cmds := cmds.push (pre ++ s!"theorem {a}_head : CertCheck.irrHead {c} = true := by decide +kernel")
    cmds := cmds.push (pre ++ s!"theorem {a}_tail : CertCheck.irrTail {c} (BelowCert29c.auxCerts.getD {k} ([], [])).2 = true := by decide +kernel")
    let mut mchain := "TKSplit.forall_lt_zero"
    for jj in [0:mods.length] do
      unless (← getEnv).contains s!"{a}_m{jj}".toName do
        cmds := cmds ++ (← modCmds k jj)
      mchain := s!"(TKSplit.forall_lt_succ (P := fun j => {c}.getD ({c}.length - 1) 0 ≠ 0 → ModDegreePattern (Schur.poly {c}) (((BelowCert29c.auxCerts.getD {k} ([], [])).2.getD j ⟨2, 1, []⟩).fs.map (·.length - 1))) {mchain} {a}_m{jj})"
    cmds := cmds.push (pre ++ s!"theorem {a}_irr : CertCheck.IrrFacts {c} :=
  CertCheck.irr_of_patterns _ _ {a}_head {mods.length} (by decide +kernel) {mchain} {a}_tail")
  for e in special do
    let c ← liftTermElabM (auxName e)
    cmds := cmds.push (opens ++ setOpts ++ s!"theorem BoydClean.BC29k.{c.getString!}_irr : CertCheck.IrrFacts {c} :=
  BelowCert29c.special_facts _ (by simp [BelowCert29c.special])")
  runCommands cmds
  logInfo m!"{certs.length + special.length} auxiliaries"

syntax (name := factorParts) "factor_parts " num : command

@[command_elab factorParts] def elabFactorParts : CommandElab := fun stx => do
  let n := stx[1].toNat
  let row := rowName n
  let p := prefixOf n
  let ws ← liftTermElabM (do listElems (← constValue (.str `BoydClean.BelowCert s!"row29_{twoDigits n}Weights")))
  let mut cmds := #[]
  let mut chain := "(CertCheck.all_nil _)"
  let mut entries := #[]
  for h : j in [0:ws.length] do
    let e := ws[j]
    let args := e.getAppArgs
    let c ← liftTermElabM (auxName args[2]!)
    let w ← liftTermElabM (natLit args[3]!)
    let a := c.getString!
    entries := entries.push s!"{p}_f{j}"
    cmds := cmds.push (opens ++ setOpts ++ s!"theorem {p}_f{j} : BoydClean.BC29k.FactorEntry {row} ({c}, {w}) :=
  BoydClean.BC29k.factor_entry {w} BoydClean.BC29k.{a}_irr (by decide +kernel)")
  for name in entries.toList.reverse do
    chain := s!"(CertCheck.all_cons {name} {chain})"
  cmds := cmds.push (opens ++ setOpts ++ s!"theorem {p}_factors : FactorCertificates {row} :=
  BoydClean.BC29k.factors_of_entries {row} {row}Weights rfl {chain}")
  cmds := cmds.push s!"#print axioms {p}_factors"
  runCommands cmds

end BoydClean.BC29k
