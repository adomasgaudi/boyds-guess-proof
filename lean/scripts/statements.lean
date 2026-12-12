import GodelMonodromy

/-! Statement graph export: one JSON object per theorem/definition in every
`GodelMonodromy.*` module, with its module, kind, pretty-printed statement, docstring,
project dependencies and axioms. Consumed by `scripts/statements.mjs`, which writes
`STATEMENTS.md`. Run via `scripts/check_all.sh` (or
`lake env lean scripts/statements.lean`). -/

open Lean Elab Command Meta

#eval show CommandElabM Unit from do
  let env ← getEnv
  let mut items : Array (Name × Name × ConstantInfo) := #[]
  for (n, c) in env.constants.map₁.toList do
    if n.isInternalDetail then continue
    let some idx := env.getModuleIdxFor? n | continue
    let mod := env.allImportedModuleNames[idx.toNat]!
    unless (`GodelMonodromy).isPrefixOf mod do continue
    match c with
    | .thmInfo _ | .defnInfo _ => items := items.push (n, mod, c)
    | _ => pure ()
  items := items.qsort (fun a b => a.1.toString < b.1.toString)
  let projSet : NameSet := items.foldl (fun s x => s.insert x.1) {}
  for (n, mod, c) in items do
    let ty ← liftTermElabM <| do
      let f ← ppExpr c.type
      pure (f.pretty 100000)
    let doc ← findDocString? env n
    let deps := (c.getUsedConstantsAsSet.toList.filter (fun d => projSet.contains d && d != n)).map (·.toString)
    let axs ← liftCoreM <| collectAxioms n
    let kind := match c with | .thmInfo _ => "theorem" | _ => "def"
    let j := Json.mkObj [
      ("name", toJson n.toString), ("module", toJson mod.toString), ("kind", toJson kind),
      ("type", toJson ty), ("doc", toJson (doc.getD "")),
      ("deps", toJson deps), ("axioms", toJson (axs.toList.map (·.toString)))]
    IO.println s!"STMT {j.compress}"
