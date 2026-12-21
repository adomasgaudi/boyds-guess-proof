import Boyd.Wedge.ProofChain
import Boyd.Elab.Cover

open AnalyticTools CertCheck

namespace BoydClean.BC29k

open BoydClean.Below AnalyticTools
open scoped Polynomial

structure FrozenRows : Prop where
  row : ∀ i : Fin 29, RowCertificates (BelowCert.rows29 i)

noncomputable def chainRows (i : Fin 65) : Row :=
  if h : i.val < 29 then BelowCert.rows29 ⟨i.val, h⟩ else BelowCert.rows29 0

theorem frozenCertificates (proofs : FrozenRows) : Certificates chainRows where
  row i := by
    unfold chainRows
    split
    · exact proofs.row _
    · exact proofs.row 0
  cover u hlo hhi := by
    obtain ⟨i, hi⟩ := rows_cover (by decide +kernel) u hlo hhi
    refine ⟨⟨i.val, i.isLt.trans (by decide)⟩, ?_⟩
    simpa [chainRows, i.isLt] using hi

theorem boyd_of_rows (rows : FrozenRows) : ∀ P : ℤ[X], NonReciprocalUnit P → BoydIneq plastic P :=
  boyd_nonreciprocal_units_of_certificates (frozenCertificates rows)

end BoydClean.BC29k
