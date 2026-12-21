import Boyd.Wedge.ScaledJet
import AnalyticTools.RealAnalysis.Fejer
import AnalyticTools.MahlerMeasure.Trace
import AnalyticTools.MahlerMeasure.TraceExclusion
import AnalyticTools.CertifiedArithmetic.SchurCohnTest
import AnalyticTools.SchurFunctions.BlaschkeFactor
import AnalyticTools.Smyth.Core
import AnalyticTools.MahlerMeasure.IndexBound
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.Calculus.MeanValue
import AnalyticTools.MahlerMeasure.Plastic
import AnalyticTools.MahlerMeasure.NonUnit

open AnalyticTools CertCheck

namespace BoydClean.Below

open scoped Classical Polynomial Topology
open Filter Finset PowerSeries

noncomputable section

abbrev C : ℝ := BoydNine.C
abbrev d (P : ℤ[X]) : ℝ := P.natDegree
abbrev m (P : ℤ[X]) : ℕ := firstIndex P
def u (P : ℤ[X]) : ℝ := (m P : ℝ) / d P
def s (P : ℤ[X]) : ℝ := (kIn P : ℝ) / d P
def rho (P : ℤ[X]) : ℝ := Real.exp (C / d P)
def v (u : ℝ) : ℝ := C * u
def c : ℝ := Real.exp (-C)
def depth (P : ℤ[X]) (a : ℂ) : ℝ := -(d P * Real.log ‖a‖)
def height (P : ℤ[X]) (a : ℂ) : ℝ := d P * Real.log ‖a‖
def rootAvg (P : ℤ[X]) (roots : Multiset ℂ) (f : ℂ → ℝ) : ℝ :=
  (roots.map f).sum / d P

def SmallHouse (P : ℤ[X]) : Prop := ∀ a ∈ rts P, ‖a‖ ≤ rho P

def mismatch (P : ℤ[X]) : ℝ := skewTrace P (m P) / m P
def sign (P : ℤ[X]) : ℤ := if mismatch P < 0 then -1 else 1
def beta (P : ℤ[X]) (a : ℂ) : ℂ := (sign P : ℂ) * a ^ m P
def moment (P : ℤ[X]) (j : ℕ) : ℝ := rootAvg P (rts P) (fun a => ((beta P a) ^ j).re)

def reflectedGreen (a b : ℂ) : ℝ :=
  Real.log (‖1 - b / a‖ / ‖1 - (starRingEnd ℂ) a * b‖) + Real.log ‖a‖

def spectralWeight (L : ℕ) (h t : ℝ) : ℝ := 1 - h * t * max 0 (1 - t / L)
def energyTerm (P : ℤ[X]) (n : ℕ) : ℝ :=
  let t := (n : ℝ) / d P
  Real.exp (-4 * C * t) * (Nine.trace P n / d P) ^ 2 / t

def weightedTerm (P : ℤ[X]) (L : ℕ) (h : ℝ) (n : ℕ) : ℝ :=
  spectralWeight L h ((n : ℝ) / d P) * energyTerm P n

def weightedEnergy (P : ℤ[X]) (L : ℕ) (h : ℝ) : ℝ :=
  ∑' n : ℕ, weightedTerm P L h (n + 1)

def pairSum (a b : Multiset ℂ) (f : ℂ → ℂ → ℝ) : ℝ :=
  (a.map (fun z => (b.map (f z)).sum)).sum

def resultantKernel (r : ℝ) (z : ℂ) : ℝ :=
  Real.log (r ^ 2 * ‖1 - z / (r : ℂ) ^ 4‖ / ‖1 - z‖)

def pairCost (P : ℤ[X]) (L : ℕ) (h : ℝ) (a b : ℂ) : ℝ :=
  let z := a * (starRingEnd ℂ) b
  resultantKernel (rho P) z + h / (2 * d P) * fejer (L * P.natDegree) (z / (rho P : ℂ) ^ 4)

def fejerFactor (L : ℕ) (X : ℝ) : ℝ :=
  1 - (1 + Real.exp (-(L : ℝ) * X)) / ((L : ℝ) * X)

def Gamma (L : ℕ) (h w : ℝ) : ℝ :=
  if w ≤ C then 1 else
    let t := 2 * C / (w + C)
    let X := w + 3 * C
    1 + (Real.log (1 + t) + h * fejerFactor L X / X) / (-Real.log (1 - t))

def diagonalIn (L : ℕ) (h w : ℝ) : ℝ := Real.log (1 + 2 * C / w) + h / 2 * J L (2 * C + w)
def fIn (L : ℕ) (h w u : ℝ) : ℝ :=
  diagonalIn L h w + 2 * Gamma L h w * Real.log (Real.cosh (u * w))
def fOut (L : ℕ) (h xi : ℝ) : ℝ :=
  Real.log ((2 * C - xi) / xi) + h / 2 * J L (2 * C - xi)

def Spectral (L : ℕ) (h : ℝ) : Prop :=
  0 < L ∧ 0 ≤ h ∧ h < 4 / (L : ℝ) ∧ 0 ≤ fejerFactor L (3 * C)

theorem spectralWeight_pos {L : ℕ} {h t : ℝ} (hs : Spectral L h) :
    0 < spectralWeight L h t := by
  have hL : 0 < (L : ℝ) := by exact_mod_cast hs.1
  have hlim := (lt_div_iff₀ hL).mp hs.2.2.1
  unfold spectralWeight
  by_cases ht : 0 ≤ 1 - t / L
  · rw [max_eq_right ht]
    have hquad : t * (1 - t / L) ≤ L / 4 := by
      apply (le_of_mul_le_mul_right _ hL)
      calc
        t * (1 - t / L) * (L : ℝ) = t * L - t ^ 2 := by field_simp [hL.ne']
        _ ≤ L / 4 * (L : ℝ) := by nlinarith only [sq_nonneg (t - (L : ℝ) / 2)]
    have h := mul_le_mul_of_nonneg_left hquad hs.2.1
    linarith only [h, hlim]
  · simp [max_eq_left (le_of_not_ge ht)]

def energyBudget (P : ℤ[X]) (L : ℕ) (h : ℝ) : ℝ :=
  2 * C + h / 2 - rootAvg P (insideRoots P) (fun b => fIn L h (depth P b) (u P)) -
    rootAvg P (outsideRoots P) (fun a => fOut L h (height P a))

structure Auxiliary where
  polynomial : ℤ[X]
  weight : ℚ

structure Row where
  left : ℚ
  upper : ℚ
  openUpper : Bool
  width : ℕ
  tilt : ℚ
  head : ℚ
  carlson : ℚ
  anchor : ℚ
  a : ℚ
  aSlope : ℚ
  b : ℚ
  F : ℚ
  B : ℚ
  inwardCaps : List (ℚ × ℚ)
  harmonics : List ℚ
  auxiliary : List Auxiliary

def Row.InClosed (r : Row) (u : ℝ) : Prop := (r.left : ℝ) ≤ u ∧ u ≤ (r.upper : ℝ)
def Row.Admits (r : Row) (u : ℝ) : Prop :=
  r.InClosed u ∧ (r.openUpper = true → u < (r.upper : ℝ))
def Row.grid (r : Row) : List (ℚ × ℚ) := (0, r.F) :: r.inwardCaps
def Row.N (r : Row) : ℕ := r.harmonics.length + 1
def Row.gamma (r : Row) (j : ℕ) : ℝ := (r.harmonics[j - 2]?.getD 0 : ℚ)
def Row.A (r : Row) (u : ℝ) : ℝ := (r.a : ℝ) + (r.aSlope : ℝ) * ((r.upper : ℝ) - u)
def Row.W (r : Row) : ℝ → ℝ := spectralWeight r.width r.tilt
def K (u : ℝ) : ℝ := 2 * Real.sinh (v u) / u
def Row.p (r : Row) : ℝ := (r.head : ℝ) * Real.exp C / 2
def Row.D (r : Row) (u : ℝ) : ℝ := r.p * u * Real.exp (4 * v u) * K u ^ 2 / r.W u
def Row.modeWeight (r : Row) (u : ℝ) (j : ℕ) : ℝ :=
  Real.exp (-4 * v u * ((j : ℝ) - 1)) * r.W (j * u) / ((j : ℝ) * r.W u)
def Row.ell (r : Row) (u : ℝ) : ℝ := 1 - 2 * r.p * K u * (r.anchor : ℝ)
def Row.g0 (r : Row) (u : ℝ) : ℝ := r.p * K u / r.ell u
def Row.kappa (r : Row) (u : ℝ) : ℝ := r.D u / (K u * r.ell u)
def Row.cost (r : Row) (u : ℝ) : ℝ :=
  r.g0 u * (r.anchor : ℝ) ^ 2 +
    ∑ j ∈ Icc 2 r.N, r.gamma j ^ 2 / (4 * r.g0 u * r.modeWeight u j)
def Row.derivUpper (r : Row) : ℝ := -2 / C + (r.tilt : ℝ) / (2 * C ^ 2)
def Row.outLogPrice (r : Row) (u : ℝ) : ℝ := ((r.B : ℝ) - r.F) * u / (C * r.upper)
def Row.xPrice (r : Row) (u : ℝ) : ℝ := (r.b : ℝ) + r.outLogPrice u - r.kappa u * r.derivUpper
def Row.outBase (r : Row) (u : ℝ) : ℝ :=
  (r.F : ℝ) - r.kappa u * fOut r.width r.tilt C + r.kappa u * C * r.derivUpper
def Row.outAtCap (r : Row) (u : ℝ) : ℝ :=
  (r.F : ℝ) + ((r.B : ℝ) - r.F) * u / r.upper - r.kappa u * fOut r.width r.tilt C + (r.b : ℝ) * C
def Row.affineValue (r : Row) (u s : ℝ) : ℝ :=
  s * r.A u + (1 - s) * r.outAtCap u + r.cost u
def Row.margin (r : Row) (u s : ℝ) : ℝ :=
  Real.exp (v u) - 2 * Real.sinh C - r.D u * (2 * C + (r.tilt : ℝ) / 2) -
    K u * r.ell u * r.affineValue u s

def Row.headTilt (r : Row) : ℝ :=
  (r.left : ℝ) * (4 * C + (r.tilt : ℝ) * (1 - 2 * (r.upper : ℝ) / r.width)) +
    (C * r.left) ^ 2 / (3 * AnalyticTools.sinhc (C * r.upper))
def Row.penalty (r : Row) (t : ℝ) : ℝ :=
  if t < 1 / 2 then 1 + (r.carlson : ℝ) else if 1 / 2 < t then 1 - (r.carlson : ℝ) else
    1 + (r.carlson : ℝ) * (2 / (1 + c) - 1)
def Row.transport (r : Row) (t : ℝ) : ℝ :=
  if t < 1 / 2 then t * max 0 ((1 - t) ^ 3 * Real.exp (-r.headTilt * t) / r.head - 1 - r.carlson)
  else 0
def Row.headMultiplier (r : Row) (t : ℝ) : ℝ :=
  r.transport t + t ^ 3 / (r.penalty (1 - t) + r.transport (1 - t) / (1 - t))
structure HeadCertificate (r : Row) : Prop where
  left_pos : 0 < (r.left : ℝ)
  upper_lt : (r.upper : ℝ) < (r.width : ℝ) / 2
  head_gt : (1 / 8 : ℝ) < r.head
  carlson_nonneg : 0 ≤ r.carlson
  carlson_lt : r.carlson < 1
  first_half : ∀ t : ℝ, 0 < t → t < 1 / 2 →
    r.headMultiplier t ≤ (r.head : ℝ) * Real.exp (r.headTilt * (1 - t))

def Row.AuxNonzero (r : Row) (z : ℂ) : Prop :=
  ∀ q ∈ r.auxiliary, AnalyticTools.Trace.evalAux q.polynomial z ≠ 0

def Row.V (r : Row) (z : ℂ) : ℝ :=
  (z + ∑ j ∈ Icc 2 r.N, (r.gamma j : ℂ) * z ^ j).re +
    (r.auxiliary.map (fun q => (q.weight : ℝ) * Real.log ‖AnalyticTools.Trace.evalAux q.polynomial z‖)).sum

def LogCircleCap (r : Row) (radius cap : ℝ) : Prop :=
  ∀ z : ℂ, ‖z‖ = radius → r.AuxNonzero z → r.V z ≤ cap

structure LogCircleCertificates (r : Row) : Prop where
  outer : LogCircleCap r (Real.exp (C * r.upper)) r.B
  inward : ∀ yCap ∈ r.grid, LogCircleCap r (Real.exp (-(yCap.1 : ℝ))) yCap.2

def FactorExclusion (r : Row) (f : ℤ[X]) : Prop :=
  (((f.natDegree : ℚ) * r.upper < 1) ∨
    (r.openUpper = true ∧ (f.natDegree : ℚ) * r.upper ≤ 1)) ∨
    (¬ f.Monic ∨ ¬ IsUnit (f.coeff 0)) ∨
    f.coeff (f.natDegree - 1) * f.coeff 0 = f.coeff 1 ∨
    (∃ z : ℂ, AnalyticTools.Trace.evalAux f z = 0 ∧ Real.exp (C * r.upper) < ‖z‖) ∨
    (∃ z : ℂ, AnalyticTools.Trace.evalAux f z = 0 ∧ ‖z‖ = 1)

structure FactorCertificates (r : Row) : Prop where
  cover : ∀ q ∈ r.auxiliary, ∀ z : ℂ, AnalyticTools.Trace.evalAux q.polynomial z = 0 →
    ∃ f : ℤ[X], f.IsPrimitive ∧ 0 < f.leadingCoeff ∧ Irreducible (f.map (algebraMap ℤ ℚ)) ∧
      AnalyticTools.Trace.evalAux f z = 0 ∧ FactorExclusion r f

def linearBetween (a b A B t : ℝ) : ℝ := A + (B - A) * (t - a) / (b - a)

structure InwardArithmetic (r : Row) : Prop where
  ordered : r.grid.Pairwise (fun a b => a.1 < b.1)
  nonempty : r.inwardCaps ≠ []
  strips : ∀ {u : ℝ}, r.InClosed u → ∀ (i : ℕ), i + 1 < r.grid.length →
    let lo := r.grid[i]?.getD (0, r.F)
    let hi := r.grid[i + 1]?.getD (0, r.F)
    ∀ y : ℝ, (lo.1 : ℝ) ≤ y → y ≤ (hi.1 : ℝ) → 0 < y →
      linearBetween lo.1 hi.1 lo.2 hi.2 y ≤
        r.A u + (r.b : ℝ) * (y / u) + r.kappa u * fIn r.width r.tilt (y / u) u
  tail : ∀ {u : ℝ}, r.InClosed u →
    let last := r.grid.getLast?.getD (0, r.F)
    let w := (last.1 : ℝ) / u
    let g := 2 * Gamma r.width r.tilt w
    (last.2 : ℝ) ≤ r.A u + (r.b : ℝ) * w + r.kappa u * g * ((last.1 : ℝ) - Real.log 2) ∧
      0 ≤ (r.b : ℝ) + r.kappa u * g * u

structure ScalarCertificates (r : Row) : Prop where
  spectral : Spectral r.width r.tilt
  head : HeadCertificate r
  outward_tilt : (r.tilt : ℝ) < 4 * C
  weights_pos : ∀ q ∈ r.auxiliary, 0 < q.weight
  cap_order : r.F ≤ r.B
  ell_pos : ∀ {u : ℝ}, r.InClosed u → 0 < r.ell u
  x_price_pos : ∀ {u : ℝ}, r.InClosed u → 0 < r.xPrice u
  margin_left : ∀ {u : ℝ}, r.InClosed u → 0 < r.margin u u
  margin_right : ∀ {u : ℝ}, r.InClosed u → 0 < r.margin u (1 - u)

structure RowCertificates (r : Row) : Prop where
  circles : LogCircleCertificates r
  factors : FactorCertificates r
  inward : InwardArithmetic r
  scalar : ScalarCertificates r

structure Certificates (rows : Fin 65 → Row) : Prop where
  row : ∀ i, RowCertificates (rows i)
  cover : ∀ u : ℝ, 1 / 9 ≤ u → u < 1 / 3 → ∃ i, (rows i).Admits u

end
end BoydClean.Below
