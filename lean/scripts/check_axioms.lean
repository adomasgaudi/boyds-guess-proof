import GodelMonodromy

open Lean Elab Command

#eval show CommandElabM Unit from do
  let env ← getEnv
  let allowed : List Name := [``propext, ``Classical.choice, ``Quot.sound]
  let mut names : Array Name := #[]
  for (n, c) in env.constants.map₁.toList do
    if n.isInternalDetail then continue
    let some idx := env.getModuleIdxFor? n | continue
    let mod := env.allImportedModuleNames[idx.toNat]!
    unless (`GodelMonodromy).isPrefixOf mod do continue
    match c with
    | .thmInfo _ | .defnInfo _ => names := names.push n
    | _ => pure ()
  names := names.qsort (·.toString < ·.toString)
  let mut bad : Array Name := #[]
  for n in names do
    let axs ← liftCoreM <| collectAxioms n
    let axsL := axs.toList
    let ok := axsL.all (allowed.contains ·)
    logInfo m!"{if ok then "OK " else "BAD"} {n}: {axsL}"
    unless ok do bad := bad.push n
  if names.isEmpty then throwError "no GodelMonodromy declarations found"
  if bad.isEmpty then
    logInfo m!"AXIOMS CLEAN: {names.size} declarations, all within {allowed}"
  else
    throwError m!"AXIOMS NOT CLEAN: {bad}"
