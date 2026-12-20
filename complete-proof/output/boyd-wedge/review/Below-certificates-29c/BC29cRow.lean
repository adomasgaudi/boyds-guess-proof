import BC29cHarmonic
import BC29cFactorCheck
import BC29cFactorData
import BC29cInwardCheck
import BelowCert29Rows

/-! `boyd_row NN` proves `RowCertificates row29_NN` from one Boolean check per component:
circles, factors, inward strips and scalars. Each check reads the row through `numeric%`. -/

namespace BoydClean.BelowCert29c

open Lean BoydClean.BelowCert

syntax (name := boydRow) "boyd_row " num : command

macro_rules
  | `(boyd_row $n:num) => do
    let k := n.getNat
    let nn := if k < 10 then s!"0{k}" else toString k
    let cert (s : String) := mkIdent (Name.mkStr3 "BoydClean" "BelowCert" s)
    let row := cert s!"row29_{nn}"
    let ws := cert s!"row29_{nn}Weights"
    let hs := cert s!"row29_{nn}Harmonics"
    let thm := mkIdent (Name.mkStr3 "BoydClean" "BelowCert29c" s!"row{nn}_certificate")
    `(set_option maxHeartbeats 0 in
      theorem $thm : Below.RowCertificates $row :=
        ⟨circles_of_row $row (numeric% $row) $hs rfl 12 rfl (by native_decide),
         factors_of_check $row $ws rfl auxCerts special special_facts (numeric% $row) rfl (by native_decide),
         inward_of_check $row (numeric% $row) rfl (by native_decide),
         scalar_of_check $row $ws rfl (numeric% $row) rfl (by native_decide)⟩)

end BoydClean.BelowCert29c
