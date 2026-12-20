import ImportGraph.Tools.MinImports

/-! Prints the result of ImportGraph's `#min_imports` computation as a plain list,
also for non-module files. Importing this module installs a module linter that
reports at the end of every file. -/

open Lean Elab Command

namespace ImportGraph.Shake

def plainMinImports (cmds : Array Syntax) : CommandElabM Unit := do
  let env ← getEnv
  let mut declNeeds : DeclNeeds := ∅
  for (decl, _) in env.constants.map₂ do
    declNeeds := calcDeclConstInfoNeeds decl env declNeeds
  for cmd in cmds do
    declNeeds ← declNeeds.calcSyntaxNeeds env (declNeeds.keysArray) cmd
  let (finalNeeds, s) ← liftCoreM <| StanceM.run <| declNeeds.calcIRNeeds
  let extra := (getNewExtraModUses env).1.filter fun u => u.module != `PlainMinImports
  let transDeps := ImportGraph.Shake.Lean.Environment.mkTransDeps env
  let importNeeds ← liftCoreM do StanceM.run' (s := s) do ImportGraph.Shake.Lean.Environment.toSimultaneousImportNeeds env finalNeeds
  let importNeeds := ImportGraph.Shake.Lean.Environment.importNeedsOfExtraModUses env extra (init := importNeeds)
  let reduced := ImportNeeds.reduceSimple importNeeds transDeps
  let imps := ImportGraph.Shake.Lean.Environment.toRawImports env reduced
  let names : List String := Array.toList (Array.map (fun (i : Import) => toString i.module) imps)
  IO.println s!"PLAIN-MIN-IMPORTS {String.intercalate " " names}"

initialize addModuleLinter { run := plainMinImports }

end ImportGraph.Shake
