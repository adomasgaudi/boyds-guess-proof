import GodelMonodromy.BoydClean.Appendix.RowInputs
import GodelMonodromy.BoydClean.Appendix.DufresnoyPisotTree
import GodelMonodromy.BoydClean.Rows.Smyth.Row
import GodelMonodromy.BoydClean.Rows.NonUnit

namespace BoydClean

open Polynomial

noncomputable section

theorem ProvedRow.certificateRow {P : ℤ[X]} (h : ProvedRow P) (hrec : ¬ Reciprocal P)
    (hu : IsUnit (P.coeff 0)) (hd : ¬ P.natDegree ≤ 31) (hmany : ¬ P.natDegree ≤ 3 * kIn P)
    (h1 : kIn P ≠ 1) : CertificateRow P :=
  ((((h.resolve_left hrec).resolve_left (not_not.mpr hu)).resolve_left hd).resolve_left
    hmany).resolve_left h1

theorem mainTheorem_of_trustedInputs {trees : SplitTrees} (H : TrustedInputs trees) :
    MainTheoremStatement := by
  intro P hP hrow
  by_cases hrec : Reciprocal P
  · exact row_reciprocal H.citedTheoremT hP hrec
  by_cases hu : IsUnit (P.coeff 0)
  swap
  · exact row_nonunit hP hu
  by_cases hd : P.natDegree ≤ 31
  · exact row_small_degree H.searchClass hP hd
  have hN : NonReciprocalUnit P := ⟨hP, hu, hrec⟩
  by_cases hmany : P.natDegree ≤ 3 * kIn P
  · exact row_many_inside hN hmany
  by_cases h1 : kIn P = 1
  · exact row_one_inside_proved hN h1 (by omega)
  exact row_certificate hN
    (H.cellCertificate hN (by omega) (hrow.certificateRow hrec hu hd hmany h1))

theorem mainTheorem (H : ∃ trees, TrustedInputs trees) : MainTheoremStatement :=
  let ⟨_, h⟩ := H
  mainTheorem_of_trustedInputs h

end

end BoydClean
