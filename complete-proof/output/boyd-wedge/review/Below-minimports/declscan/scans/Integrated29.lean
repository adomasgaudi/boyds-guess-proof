import Integrated29

open Lean

def jsonStr (s : String) : String := (Json.str s).compress

#eval show CoreM Unit from do
  let env ← getEnv
  let roots : Array Name := #[`BoydClean.boyd_nonreciprocal_units_29, `BoydClean.BelowCert.row29_03_certificate_native, `BoydClean.boyd_nonreciprocal_units_29, `Finset, `BoydClean.BelowCert.row29_13_certificate_native, `Membership.mem, `Fin, `False.elim, `BoydClean.BoydIneq, `BoydClean.NonReciprocalUnit, `BoydClean.BelowCert.row29_17_certificate_native, `eq_of_heq, `BoydClean.BelowCert.row29_25_certificate_native, `List.Mem.casesOn, `Eq.ndrec, `List.cons, `BoydClean.BelowCert.row29_14_certificate_native, `BoydClean.BelowCert.row29_21_certificate_native, `BoydClean.BelowCert.row29_29_certificate_native, `BoydClean.BelowCert.row29_20_certificate_native, `SetLike.instMembership, `BoydClean.Below.RowCertificates, `BoydClean.BelowCert.row29_27_certificate_native, `BoydClean.BelowCert.row29_24_certificate_native, `BoydClean.BelowCert.row29_09_certificate_native, `Polynomial, `Nat, `Eq.refl, `BoydClean.BelowCert.row29_08_certificate_native, `HEq, `BoydClean.BelowCert.row29_10_certificate_native, `BoydClean.BelowCert.row29_11_certificate_native, `Nat.le_of_lt, `Finset.instSetLike, `BoydClean.BelowCert.row29_07_certificate_native, `List.ctorIdx, `List.Mem.head, `List.Mem, `BoydClean.BelowCert.row29_05_certificate_native, `noConfusion_of_Nat, `BoydClean.BelowCert.rows29, `List, `Nat.le_refl, `Fintype.elems, `BoydClean.BelowCert.row29_12_certificate_native, `Fin.fintype, `BoydClean.BelowCert.row29_26_certificate_native, `BoydClean.Below.verifiedRows29Native, `BoydClean.BelowCert.row29_22_certificate_native, `List.cons.noConfusion, `instOfNatNat, `BoydClean.plastic, `Fintype.complete, `Fin.mk, `BoydClean.Below.FrozenRowProofs29, `Eq, `List.Mem.tail, `BoydClean.Below.FrozenRowProofs29.mk, `BoydClean.BelowCert.row29_18_certificate_native, `List.nil, `BoydClean.BelowCert.row29_16_certificate_native, `BoydClean.BelowCert.row29_06_certificate_native, `BoydClean.BelowCert.row29_19_certificate_native, `HEq.refl, `BoydClean.BelowCert.row29_23_certificate_native, `BoydClean.BelowCert.row29_02_certificate_native, `BoydClean.BelowCert.row29_28_certificate_native, `BoydClean.BelowCert.row29_01_certificate_native, `OfNat.ofNat, `Int, `BoydClean.BelowCert.row29_15_certificate_native, `List.finRange, `BoydClean.BelowCert.row29_04_certificate_native, `Int.instSemiring, `BoydClean.boyd_nonreciprocal_units_29_native]
  let mut seen : NameHashSet := {}
  let mut stack : Array Name := roots.filter env.contains
  for r in roots do unless env.contains r do IO.println s!"ROOT-MISSING {r}"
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
  IO.FS.writeFile "declscan/parts/Integrated29.jsonl" ("\n".intercalate out.toList ++ "\n")
  IO.println s!"DECLSCAN {seen.size} constants"
