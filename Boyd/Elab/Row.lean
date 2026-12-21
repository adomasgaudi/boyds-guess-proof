import Boyd.Elab.Factor

open AnalyticTools CertCheck

namespace BoydClean.BC29k

open Lean Elab Command

syntax (name := rowCert) "row_cert " num : command

@[command_elab rowCert] def elabRowCert : CommandElab := fun stx => do
  let n := stx[1].toNat
  let p := prefixOf n
  runCommands #[s!"circle_row {n}", s!"inward_row {n}"]
  runCommands #[opens ++ s!"theorem BoydClean.BC29k.row29_{twoDigits n}_certificate : RowCertificates {rowName n} :=
  ⟨{p}_circles, {p}_factors, {p}_inward, {p}_scalar⟩",
    s!"#print axioms BoydClean.BC29k.row29_{twoDigits n}_certificate"]

syntax (name := rows29k) "rows_29k " ident : command

@[command_elab rows29k] def elabRows29k : CommandElab := fun stx => do
  let cases := (List.range 29).map fun i =>
    s!"    · exact BoydClean.BC29k.row29_{twoDigits (i + 1)}_certificate"
  runCommands #[s!"theorem {stx[1].getId} : BoydClean.BC29k.FrozenRows where
  row := by
    intro i
    fin_cases i
" ++ "\n".intercalate cases]

end BoydClean.BC29k
