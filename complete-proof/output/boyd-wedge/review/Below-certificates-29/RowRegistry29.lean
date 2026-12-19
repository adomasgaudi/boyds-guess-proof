import BelowCert29Coverage

namespace BoydClean.Below

/-- Proofs for the 29 frozen candidate rows in source order. -/
structure FrozenRowProofs29 : Prop where
  row : ∀ i : Fin 29, RowCertificates (BelowCert.rows29 i)

/-- The existing proof chain takes a 65-slot interface. Repeat the first candidate
row in the unused slots. Coverage always chooses one of the first 29 slots. -/
noncomputable def rows29ForProofChain (i : Fin 65) : Row :=
  if h : i.val < 29 then BelowCert.rows29 ⟨i.val, h⟩ else BelowCert.rows29 0

theorem frozenCertificates29 (proofs : FrozenRowProofs29) : Certificates rows29ForProofChain where
  row i := by
    unfold rows29ForProofChain
    split
    · exact proofs.row _
    · exact proofs.row 0
  cover u hlo hhi := by
    obtain ⟨i, hi⟩ := BelowCert.rows_cover29 u hlo hhi
    refine ⟨⟨i.val, i.isLt.trans (by decide)⟩, ?_⟩
    simpa [rows29ForProofChain, i.isLt] using hi

end BoydClean.Below

#print axioms BoydClean.Below.frozenCertificates29
