import Lean
open Lean

def quotTag : QuotKind → String
  | .type => "type" | .ctor => "ctor" | .lift => "lift" | .ind => "ind"

def safetyTag : DefinitionSafety → String
  | .safe => "safe" | .unsafe => "unsafe" | .partial => "partial"

/-- Every kernel-relevant field of a declaration. -/
def kernelView : ConstantInfo → String
  | .axiomInfo v => s!"axiom {v.isUnsafe}"
  | .defnInfo v => s!"def {safetyTag v.safety} {v.all}"
  | .thmInfo v => s!"thm {v.all}"
  | .opaqueInfo v => s!"opaque {v.isUnsafe} {v.all}"
  | .quotInfo v => s!"quot {quotTag v.kind}"
  | .inductInfo v => s!"ind {v.numParams} {v.numIndices} {v.all} {v.ctors} {v.numNested} {v.isRec} {v.isUnsafe} {v.isReflexive}"
  | .ctorInfo v => s!"ctor {v.induct} {v.cidx} {v.numParams} {v.numFields} {v.isUnsafe}"
  | .recInfo v => s!"rec {v.all} {v.numParams} {v.numIndices} {v.numMotives} {v.numMinors} {v.k} {v.isUnsafe} {v.rules.map (fun r => (r.ctor, r.nfields))}"

def ruleRhs : ConstantInfo → List Expr
  | .recInfo v => v.rules.map (·.rhs)
  | _ => []

def same (a b : ConstantInfo) : Bool :=
  a.name == b.name && a.levelParams == b.levelParams && a.type == b.type &&
  a.value? (allowOpaque := true) == b.value? (allowOpaque := true) &&
  kernelView a == kernelView b && ruleRhs a == ruleRhs b

/-- Usage: lean --run CompareOleans.lean heavy1.olean light1.olean [heavy2 light2 ...] -/
def main (args : List String) : IO UInt32 := do
  let mut ok := true
  let mut rest := args
  while true do
    match rest with
    | a :: b :: tl =>
      rest := tl
      let (ma, _) ← readModuleData a
      let (mb, _) ← readModuleData b
      let pairs := ma.constants.zip mb.constants
      let bad := pairs.filter (fun (x, y) => !same x y)
      let good := ma.constNames == mb.constNames && ma.constants.size == mb.constants.size && bad.isEmpty
      IO.println s!"{if good then "IDENTICAL" else "DIFFERENT"} {a} vs {b}: {ma.constants.size} vs {mb.constants.size} declarations, {bad.size} differ; imports {ma.imports.map (·.module)} vs {mb.imports.map (·.module)}"
      for (x, _) in bad.toList.take 5 do
        IO.println s!"  differs: {x.name}"
      ok := ok && good
    | _ => break
  return if ok then 0 else 1
