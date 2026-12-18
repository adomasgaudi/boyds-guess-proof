import Boyd.Regen.Quote
import Boyd.Regen.Search

namespace BoydClean.LowTrace.Regen
open Lean Elab Term

/-- Only certificate data are elaborated. The Boolean checker is reduced by
the kernel at the use site, independently of these term elaborators. -/
elab "regenTree% " m:num d:num : term => do
  let c := params m.getNat d.getNat
  quoteTree (c.d+4) (generate c)

elab "regenBranches% " m:num d:num : term => do
  let c := params m.getNat d.getNat
  return quoteList ``Tree (← (branches c).mapM (quoteTree (c.d+4)))

elab "regenBranch% " m:num d:num i:num : term => do
  let c := params m.getNat d.getNat
  let some t := (branches c)[i.getNat]? | throwError "branch index out of range"
  quoteTree (c.d+4) t

end BoydClean.LowTrace.Regen
