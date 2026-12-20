import Lean
open Lean
/-! Reads the final module's own olean and lists the constants its declarations use. -/
#eval show IO Unit from do
  let path := "../../Below-certificates-29/objects-native/BelowCertificates29Native.olean"
  let (md, _) ← readModuleData path
  let mut used : NameHashSet := {}
  for ci in md.constants do
    IO.println s!"OWN {ci.name}"
    used := used.insert ci.name
    for c in ci.type.getUsedConstants do used := used.insert c
    if let some v := ci.value? (allowOpaque := true) then
      for c in v.getUsedConstants do used := used.insert c
  IO.FS.writeFile "glue.txt" ("\n".intercalate (used.toList.map toString))
  IO.println s!"GLUE {used.size}"
