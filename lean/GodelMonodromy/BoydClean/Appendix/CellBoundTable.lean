import GodelMonodromy.BoydTeam.T7.Region3Std
import GodelMonodromy.BoydClean.Appendix.ProgramDefinitions

namespace BoydClean

open BoydTeam.T2 (CellQ CertRaw)

def certificateBound (a : CertRaw) (k : ℕ) (s x : ℚ) : ℚ :=
  a.outerSlopeQ * x +
    certL0q * max 0 (a.outerLevelQ * (1 - k * s) + s * (k * a.innerLevelQ + a.innerSlopeQ * x))

def cornerBound (a : CertRaw) (k : ℕ) (c : CellQ) : ℚ :=
  max (max (certificateBound a k c.s1 c.x1) (certificateBound a k c.s1 c.x2))
    (max (certificateBound a k c.s2 c.x1) (certificateBound a k c.s2 c.x2))

def sinhRatioUpper (y : ℚ) : ℚ := 1 + y ^ 2 / 6 + y ^ 4 / 120 + 2 * y ^ 6 / 5040

def trivialBound (n : ℕ) (c : CellQ) : ℚ := 2 * n * sinhRatioUpper (n * certL0q * c.s2) * c.x2

def certificateApplies (n : ℕ) (sg : ℤ) (c : CellQ) (a : CertRaw) : Bool :=
  decide (a.n = n) && (decide (a.sign = sg) && (decide (c.s2 * a.minDegree ≤ 1) &&
    a.annulusRadii.isNone))

def tableBound (certs : List CertRaw) (k : ℕ) (c : CellQ) (n : ℕ) (sg : ℤ) : ℚ :=
  roundUp7 (((certs.filter (certificateApplies n sg c)).map (cornerBound · k c)).foldl min
    (trivialBound n c))

def annulusCornerBound (a : CertRaw) (k : ℕ) (c : CellQ) : ℚ := roundUp7 (cornerBound a k c)

theorem tableBound_eq_cellBQstd (certs : List CertRaw) (k : ℕ) (c : CellQ) (n : ℕ) (sg : ℤ) :
    tableBound certs k c n sg =
      BoydTeam.T7.Region3.cellBQstd certs k c.s1 c.s2 c.x1 c.x2 n sg := by
  have hmax : BoydTeam.T7.Region3.qmax = max := by
    funext a b; rw [BoydTeam.T7.Region3.qmax, max_def]
  have hmin : BoydTeam.T7.Region3.qmin = min := by
    funext a b; rw [BoydTeam.T7.Region3.qmin, min_def]
  have hc : ∀ a, cornerBound a k c = BoydTeam.T7.Region3.cornerQ a k c.s1 c.s2 c.x1 c.x2 := by
    intro a
    simp only [cornerBound, certificateBound, BoydTeam.T7.Region3.cornerQ,
      BoydTeam.T7.Region3.certBoundQ, hmax]
    rfl
  unfold tableBound BoydTeam.T7.Region3.cellBQstd BoydTeam.T7.Region3.cellBQ
    BoydTeam.T7.Region3.stdCerts
  rw [List.foldl_map, List.filter_filter, hmin]
  simp only [hc, trivialBound, sinhRatioUpper, BoydTeam.T7.Region3.shcUpQ, Bool.and_assoc]
  rfl

end BoydClean
