import BelowCertificates29Native

/-! Declaration-level dependency scan of the final 29-row native theorem.
Follows every constant in the type and value of each reached declaration
(and the constructors of reached inductive types), then writes one JSON line
per reached constant with its module and declaration range. -/

open Lean

def jsonStr (s : String) : String := (Json.str s).compress

#eval show CoreM Unit from do
  let env ← getEnv
  let root := `BoydClean.boyd_nonreciprocal_units_29_native
  unless env.contains root do throwError "missing {root}"
  let mut seen : NameHashSet := {}
  let mut stack : Array Name := #[root]
  while !stack.isEmpty do
    let n := stack.back!
    stack := stack.pop
    if seen.contains n then continue
    seen := seen.insert n
    let some ci := env.find? n | continue
    let mut next := ci.type.getUsedConstants
    if let some v := ci.value? (allowOpaque := true) then next := next ++ v.getUsedConstants
    match ci with
    | .inductInfo iv => next := next ++ iv.ctors.toArray ++ iv.all.toArray
    | .ctorInfo cv => next := next.push cv.induct
    | .recInfo rv => next := next ++ rv.all.toArray
    | _ => pure ()
    for c in next do
      unless seen.contains c do stack := stack.push c
  let mut out : Array String := #[]
  for n in seen.toArray do
    let modName := match env.getModuleIdxFor? n with
      | some idx => env.header.moduleNames[idx.toNat]!
      | none => Name.anonymous
    -- Auxiliary declarations without their own range take their nearest named parent's range.
    let mut owner := n
    let mut ranges ← findDeclarationRanges? n
    while ranges.isNone && !owner.isAnonymous do
      owner := owner.getPrefix
      if owner.isAnonymous then break
      ranges ← findDeclarationRanges? owner
    let kind := match env.find? n with
      | some (.axiomInfo _) => "axiom" | some (.defnInfo _) => "def" | some (.thmInfo _) => "thm"
      | some (.opaqueInfo _) => "opaque" | some (.quotInfo _) => "quot" | some (.inductInfo _) => "induct"
      | some (.ctorInfo _) => "ctor" | some (.recInfo _) => "rec" | none => "missing"
    let r := match ranges with
      | some rs => s!"[{rs.range.pos.line},{rs.range.pos.column},{rs.range.endPos.line},{rs.range.endPos.column}]"
      | none => "null"
    out := out.push s!"\{\"n\":{jsonStr n.toString},\"m\":{jsonStr modName.toString},\"k\":\"{kind}\",\"o\":{jsonStr owner.toString},\"r\":{r}}"
  -- Prefix table: every proper prefix of a reached constant that is itself a declaration,
  -- so auxiliary lemmas (eq_1, congr_simp, ...) can be attributed to their parent's source.
  let mut pre : NameHashSet := {}
  for n in seen.toArray do
    let mut p := n.getPrefix
    while !p.isAnonymous do
      if !seen.contains p && !pre.contains p && env.contains p then
        pre := pre.insert p
      p := p.getPrefix
  for p in pre.toArray do
    let modName := match env.getModuleIdxFor? p with
      | some idx => env.header.moduleNames[idx.toNat]!
      | none => Name.anonymous
    let r := match (← findDeclarationRanges? p) with
      | some rs => s!"[{rs.range.pos.line},{rs.range.pos.column},{rs.range.endPos.line},{rs.range.endPos.column}]"
      | none => "null"
    out := out.push s!"\{\"n\":{jsonStr p.toString},\"m\":{jsonStr modName.toString},\"k\":\"prefix\",\"o\":{jsonStr p.toString},\"r\":{r}}"
  IO.FS.writeFile "declscan/decls.jsonl" ("\n".intercalate out.toList ++ "\n")
  IO.println s!"DECLSCAN {seen.size} constants"
