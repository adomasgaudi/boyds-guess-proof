import GodelMonodromy.BoydClean.Rows.CertRow.Cell

namespace BoydClean

open Polynomial

noncomputable section

def CertificateRow (P : ℤ[X]) : Prop :=
  kIn P = 2 ∨ kIn P = 3 ∨ (kIn P = 4 ∧ 44 ≤ P.natDegree) ∨ (kIn P = 5 ∧ 75 ≤ P.natDegree)

def CellCertificate (P : ℤ[X]) : Prop :=
  ∃ sh B : ℝ, Real.sinh (logMahler P) ≤ sh ∧
    ((skewSign P : ℤ) : ℝ) * outsideTrace P (firstIndex P) ≤ B ∧ CellVerdict P sh B

theorem row_certificate {P : ℤ[X]} (hP : NonReciprocalUnit P)
    (h : ¬ BoydIneq plastic P → CellCertificate P) : BoydIneq plastic P := by
  by_contra hB
  obtain ⟨sh, B, hsh, hBO, hv⟩ := h hB
  exact hv.false hP hsh hBO

end

end BoydClean
