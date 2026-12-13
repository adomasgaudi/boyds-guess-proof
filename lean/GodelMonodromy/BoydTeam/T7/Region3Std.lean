/-
T7 (Lean team, AI-written, 12 Dec 2026, unrefereed).  `cellBQstd`: `Region3.cellBQ` restricted to the STANDARD
certificates (`ann = none`), as suggested by T9 (concern C8): `fc_region.py`'s `cell_B` uses only the standard
certificates; the confinement-annulus certificates (k = 4, d = 44..48) enter only `prove_box_ann`.
`cellBQstd_eq`: on a certificate list without annulus certificates it is `cellBQ` (so nothing changes for
k = 2, 3, 5 and for the other k = 4 stages).
-/
import GodelMonodromy.BoydTeam.T7.Region3

namespace BoydTeam.T7.Region3

open BoydTeam.T2

/-- The standard (non-annulus) certificates of a list. -/
def stdCerts (certs : List CertRaw) : List CertRaw := certs.filter (fun c => c.ann.isNone)

/-- `cell_B` over the standard certificates only. -/
def cellBQstd (certs : List CertRaw) (k : ℕ) (s1 s2 x1 x2 : ℚ) (n : ℕ) (sg : ℤ) : ℚ :=
  cellBQ (stdCerts certs) k s1 s2 x1 x2 n sg

theorem stdCerts_of_none {certs : List CertRaw} (h : certs.all (fun c => c.ann.isNone) = true) :
    stdCerts certs = certs := by
  unfold stdCerts; rw [List.filter_eq_self]; simpa using h

theorem cellBQstd_eq {certs : List CertRaw} (h : certs.all (fun c => c.ann.isNone) = true)
    (k : ℕ) (s1 s2 x1 x2 : ℚ) (n : ℕ) (sg : ℤ) :
    cellBQstd certs k s1 s2 x1 x2 n sg = cellBQ certs k s1 s2 x1 x2 n sg := by
  unfold cellBQstd; rw [stdCerts_of_none h]

end BoydTeam.T7.Region3
