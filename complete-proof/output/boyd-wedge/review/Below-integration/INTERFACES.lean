import NineFactors
import GodelMonodromy.BoydClean.Schur.Complex.BlaschkeFactor
import GodelMonodromy.BoydClean.SmythRow

/-! Interfaces for the proximity proof of Boyd's house inequality. -/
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

/-! L1. Function-level Blaschke products and the polynomial specialization. -/

def blaschkeValue (roots : Multiset ℂ) (phase z : ℂ) : ℂ :=
  phase * (roots.map (fun b => (z - b) / (1 - (starRingEnd ℂ) b * z))).prod

def IsFiniteBlaschke (A : ℂ → ℂ) : Prop :=
  ∃ (roots : Multiset ℂ) (phase : ℂ), ‖phase‖ = 1 ∧
    (∀ a ∈ roots, ‖a‖ < 1) ∧ ∀ z, ‖z‖ ≤ 1 → A z = blaschkeValue roots phase z

def SharedJet (A H : ℂ → ℂ) (m : ℕ) : Prop :=
  ∃ J : ℂ → ℂ, AnalyticAt ℂ J 0 ∧
    (fun z => A z - H z) =ᶠ[𝓝 (0 : ℂ)] (fun z => z ^ m * J z)

def reflectedGreen (a b : ℂ) : ℝ :=
  Real.log (‖1 - b / a‖ / ‖1 - (starRingEnd ℂ) a * b‖) + Real.log ‖a‖

structure Proximity : Prop where
  zero_bound : ∀ {A H : ℂ → ℂ} {m : ℕ}, IsFiniteBlaschke A → IsFiniteBlaschke H →
    A 0 = H 0 → SharedJet A H m → ∀ {b : ℂ}, ‖b‖ < 1 → A b = 0 →
    ‖H b‖ ≤ 2 * ‖b‖ ^ m / (1 + ‖b‖ ^ (2 * m))
  root_products : ∀ {P : ℤ[X]}, NonReciprocalUnit P →
    ∃ (A H : ℂ → ℂ), IsFiniteBlaschke A ∧ IsFiniteBlaschke H ∧
      A 0 = Real.exp (-logMahler P) ∧ H 0 = A 0 ∧ SharedJet A H (m P) ∧
      ∀ b ∈ insideRoots P, A b = 0 ∧ H b ≠ 0 ∧
        -Real.log ‖H b‖ = ((outsideRoots P).map (fun a => reflectedGreen a b)).sum
  root_potential : ∀ {P : ℤ[X]}, NonReciprocalUnit P → ∀ b ∈ insideRoots P,
    Real.log (Real.cosh (u P * depth P b)) ≤
      ((outsideRoots P).map (fun a => reflectedGreen a b)).sum

/-! L2. Resultant and Fejér accounting. -/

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

def fejer (N : ℕ) (z : ℂ) : ℝ :=
  1 + 2 * ∑ n ∈ Ico 1 N, (1 - (n : ℝ) / N) * (z ^ n).re

def pairCost (P : ℤ[X]) (L : ℕ) (h : ℝ) (a b : ℂ) : ℝ :=
  let z := a * (starRingEnd ℂ) b
  resultantKernel (rho P) z + h / (2 * d P) * fejer (L * P.natDegree) (z / (rho P : ℂ) ^ 4)

def J (L : ℕ) (X : ℝ) : ℝ :=
  let t := 2 * (L : ℝ) * X
  2 * (L : ℝ) * (t - 1 + Real.exp (-t)) / t ^ 2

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

def energyBudget (P : ℤ[X]) (L : ℕ) (h : ℝ) : ℝ :=
  2 * C + h / 2 - rootAvg P (insideRoots P) (fun b => fIn L h (depth P b) (u P)) -
    rootAvg P (outsideRoots P) (fun a => fOut L h (height P a))

structure Energy : Prop where
  summable : ∀ {P : ℤ[X]} {L : ℕ} {h : ℝ}, NonReciprocalUnit P → SmallHouse P →
    Spectral L h → Summable (fun n => weightedTerm P L h (n + 1))
  weight_pos : ∀ {L : ℕ} {h t : ℝ}, Spectral L h → 0 ≤ t → 0 < spectralWeight L h t
  fejer_nonneg : ∀ {N : ℕ} {z : ℂ}, 0 < N → ‖z‖ ≤ 1 → 0 ≤ fejer N z
  fejer_expansion : ∀ {P : ℤ[X]} {L : ℕ}, NonReciprocalUnit P → SmallHouse P → 0 < L →
    pairSum (rts P) (rts P)
        (fun a b => fejer (L * P.natDegree) (a * (starRingEnd ℂ) b / (rho P : ℂ) ^ 4)) /
      d P ^ 2 =
    1 + 2 * ∑ n ∈ Ico 1 (L * P.natDegree),
      ((n : ℝ) / d P) * (1 - (n : ℝ) / (L * P.natDegree)) * energyTerm P n
  exact_resultant : ∀ {P : ℤ[X]} {L : ℕ} {h : ℝ}, NonReciprocalUnit P → SmallHouse P →
    Spectral L h →
    Real.log |(P.resultant P.reverse : ℝ)| / d P =
      2 * C + h / 2 - weightedEnergy P L h -
      pairSum (rts P) (rts P) (fun a b => resultantKernel (rho P) (a * (starRingEnd ℂ) b)) / d P -
      h / (2 * d P ^ 2) * pairSum (rts P) (rts P)
        (fun a b => fejer (L * P.natDegree) (a * (starRingEnd ℂ) b / (rho P : ℂ) ^ 4))
  pair_decomposition : ∀ {P : ℤ[X]} {L : ℕ} {h : ℝ}, NonReciprocalUnit P →
    let f := pairCost P L h
    let I := insideRoots P
    let O := outsideRoots P
    pairSum (rts P) (rts P) f =
      ((rts P).map (fun a => f a a)).sum + 2 * pairSum I O f +
      (I.map (fun a => ((I.erase a).map (f a)).sum)).sum +
      (O.map (fun a => ((O.erase a).map (f a)).sum)).sum
  pair_nonneg : ∀ {P : ℤ[X]} {L : ℕ} {h : ℝ}, NonReciprocalUnit P → SmallHouse P →
    Spectral L h → ∀ a ∈ rts P, ∀ b ∈ rts P, 0 ≤ pairCost P L h a b
  diagonal_in : ∀ {P : ℤ[X]} {L : ℕ} {h : ℝ}, NonReciprocalUnit P → SmallHouse P →
    Spectral L h → ∀ b ∈ insideRoots P, diagonalIn L h (depth P b) ≤ pairCost P L h b b
  diagonal_out : ∀ {P : ℤ[X]} {L : ℕ} {h : ℝ}, NonReciprocalUnit P → SmallHouse P →
    Spectral L h → ∀ a ∈ outsideRoots P, fOut L h (height P a) ≤ pairCost P L h a a
  gamma_mono : ∀ {L : ℕ} {h : ℝ}, Spectral L h → MonotoneOn (Gamma L h) (Set.Ioi 0)
  gamma_one_le : ∀ {L : ℕ} {h w : ℝ}, Spectral L h → 0 < w → 1 ≤ Gamma L h w
  cross : ∀ {P : ℤ[X]} {L : ℕ} {h : ℝ}, NonReciprocalUnit P → SmallHouse P →
    Spectral L h → ∀ a ∈ outsideRoots P, ∀ b ∈ insideRoots P,
    Gamma L h (depth P b) * reflectedGreen a b ≤ pairCost P L h b a
  weighted_bound : Proximity → ∀ {P : ℤ[X]} {L : ℕ} {h : ℝ}, NonReciprocalUnit P →
    SmallHouse P → Spectral L h → weightedEnergy P L h ≤ energyBudget P L h

/-! L5 shared exact data. Coefficient lists in JSON are in descending order. -/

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

/-! L3. Formal quotient, Carlson and transport. -/

def scaledQuotient (P : ℤ[X]) : ℝ⟦X⟧ :=
  let q := P.map (algebraMap ℤ ℝ)
  let rev := P.reverse.map (algebraMap ℤ ℝ)
  PowerSeries.C (c * (P.coeff 0 : ℝ)) *
    (q.comp (Polynomial.C (rho P) * Polynomial.X)).toPowerSeries *
    ((rev.comp (Polynomial.C (rho P)⁻¹ * Polynomial.X)).toPowerSeries)⁻¹

def inverseTrace (P : ℤ[X]) (n : ℕ) : ℝ := ((rts P).map (fun a => (a⁻¹) ^ n)).sum.re
def Row.headTilt (r : Row) : ℝ :=
  (r.left : ℝ) * (4 * C + (r.tilt : ℝ) * (1 - 2 * (r.upper : ℝ) / r.width)) +
    (C * r.left) ^ 2 / (3 * Nine.sinhc (C * r.upper))
def Row.penalty (r : Row) (t : ℝ) : ℝ :=
  if t < 1 / 2 then 1 + (r.carlson : ℝ) else if 1 / 2 < t then 1 - (r.carlson : ℝ) else
    1 + (r.carlson : ℝ) * (2 / (1 + c) - 1)
def Row.transport (r : Row) (t : ℝ) : ℝ :=
  if t < 1 / 2 then t * max 0 ((1 - t) ^ 3 * Real.exp (-r.headTilt * t) / r.head - 1 - r.carlson)
  else 0
def Row.headMultiplier (r : Row) (t : ℝ) : ℝ :=
  r.transport t + t ^ 3 / (r.penalty (1 - t) + r.transport (1 - t) / (1 - t))
def Row.headConversion (r : Row) (u t : ℝ) : ℝ :=
  4 * u * C ^ 2 * Real.exp (4 * C * t) * Nine.sinhc (C * t) ^ 2 / r.W t

structure HeadCertificate (r : Row) : Prop where
  left_pos : 0 < (r.left : ℝ)
  upper_lt : (r.upper : ℝ) < (r.width : ℝ) / 2
  head_gt : (1 / 8 : ℝ) < r.head
  carlson_nonneg : 0 ≤ r.carlson
  carlson_lt : r.carlson < 1
  first_half : ∀ t : ℝ, 0 < t → t < 1 / 2 →
    r.headMultiplier t ≤ (r.head : ℝ) * Real.exp (r.headTilt * (1 - t))

structure Coefficients : Prop where
  quotient_contracts : ∀ {P : ℤ[X]}, NonReciprocalUnit P → SmallHouse P →
    IsSchur (scaledQuotient P) ∧ coeff 0 (scaledQuotient P) = c
  exact_head : ∀ {P : ℤ[X]}, NonReciprocalUnit P → SmallHouse P →
    ∀ j ∈ Ico 1 (m P),
      (j : ℝ) * coeff j (scaledQuotient P) =
        ∑ n ∈ Icc 1 j, (Nine.trace P n / rho P ^ n - inverseTrace P n * rho P ^ n) *
          coeff (j - n) (scaledQuotient P)
  mismatch_recursion : ∀ {P : ℤ[X]}, NonReciprocalUnit P → SmallHouse P →
    1 ≤ |mismatch P| ∧ c * (Real.exp (v (u P)) * mismatch P) =
      coeff (m P) (scaledQuotient P) + c * Nine.h P (rho P) (m P) (m P) +
        ∑ i ∈ Ico 1 (m P), Nine.h P (rho P) (m P) i * coeff (m P - i) (scaledQuotient P)
  carlson_even : ∀ {g : ℂ⟦X⟧} {k : ℕ}, IsSchurC g → 0 < k →
    ‖coeff (2 * k) g‖ ≤ 1 - (∑ j ∈ range k, ‖coeff j g‖ ^ 2) -
      ‖coeff k g‖ ^ 2 / (1 + ‖coeff 0 g‖)
  carlson_odd : ∀ {g : ℂ⟦X⟧} (k : ℕ), IsSchurC g →
    ‖coeff (2 * k + 1) g‖ ≤ 1 - ∑ j ∈ range (k + 1), ‖coeff j g‖ ^ 2
  head_penalty : ∀ {r : Row} {g : ℝ⟦X⟧} {m : ℕ}, HeadCertificate r → IsSchur g →
    coeff 0 g = c → 0 < m →
    |coeff m g| ≤ 1 - c ^ 2 -
      (∑ j ∈ Ico 1 m, r.penalty (NineWeighted.x m j) * (coeff j g) ^ 2) / 2
  weighted_transport : ∀ {P : ℤ[X]} {r : Row}, NonReciprocalUnit P → SmallHouse P →
    Spectral r.width r.tilt → HeadCertificate r →
    (∑ j ∈ Ico 1 (m P), r.transport (NineWeighted.x (m P) j) / NineWeighted.x (m P) j *
      (coeff j (scaledQuotient P)) ^ 2) ≤
    ∑ j ∈ Ico 1 (m P), r.transport (NineWeighted.x (m P) j) / (NineWeighted.x (m P) j) ^ 3 *
      (Nine.h P (rho P) (m P) j) ^ 2
  conversion_le : ∀ {r : Row} {u x : ℝ}, Spectral r.width r.tilt → HeadCertificate r →
    r.InClosed u → 0 < x → x ≤ 1 →
    r.headConversion u (u * x) ≤
      Real.exp (-r.headTilt * (1 - x)) * r.headConversion u u
  inequality_four : Energy → ∀ {P : ℤ[X]} {r : Row}, NonReciprocalUnit P → SmallHouse P →
    r.InClosed (u P) → Spectral r.width r.tilt → HeadCertificate r →
    weightedEnergy P r.width r.tilt ≤ energyBudget P r.width r.tilt →
    Real.exp (v (u P)) ≤ 2 * Real.sinh C + r.D (u P) * energyBudget P r.width r.tilt +
      K (u P) * (moment P 1 - r.p * K (u P) *
        ∑ j ∈ Icc 1 r.N, r.modeWeight (u P) j * moment P j ^ 2)

/-! L4 and L5. Circle witnesses, factor certificates and radial analysis. -/

def Row.AuxNonzero (r : Row) (z : ℂ) : Prop :=
  ∀ q ∈ r.auxiliary, NineTrace.evalAux q.polynomial z ≠ 0

def Row.V (r : Row) (z : ℂ) : ℝ :=
  (z + ∑ j ∈ Icc 2 r.N, (r.gamma j : ℂ) * z ^ j).re +
    (r.auxiliary.map (fun q => (q.weight : ℝ) * Real.log ‖NineTrace.evalAux q.polynomial z‖)).sum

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
    (∃ z : ℂ, NineTrace.evalAux f z = 0 ∧ Real.exp (C * r.upper) < ‖z‖) ∨
    (∃ z : ℂ, NineTrace.evalAux f z = 0 ∧ ‖z‖ = 1)

structure FactorCertificates (r : Row) : Prop where
  cover : ∀ q ∈ r.auxiliary, ∀ z : ℂ, NineTrace.evalAux q.polynomial z = 0 →
    ∃ f : ℤ[X], f.IsPrimitive ∧ 0 < f.leadingCoeff ∧ Irreducible (f.map (algebraMap ℤ ℚ)) ∧
      NineTrace.evalAux f z = 0 ∧ FactorExclusion r f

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

structure RadialCaps : Prop where
  circle_interp : ∀ {r : Row} {l U A B : ℝ}, (∀ q ∈ r.auxiliary, 0 < q.weight) →
    l < U → LogCircleCap r (Real.exp l) A → LogCircleCap r (Real.exp U) B →
    ∀ z : ℂ, Real.exp l ≤ ‖z‖ → ‖z‖ ≤ Real.exp U → r.AuxNonzero z →
      r.V z ≤ linearBetween l U A B (Real.log ‖z‖)
  disc_cap : ∀ {r : Row} {radius cap : ℝ}, (∀ q ∈ r.auxiliary, 0 < q.weight) →
    0 < radius → LogCircleCap r radius cap →
    ∀ z : ℂ, ‖z‖ ≤ radius → r.AuxNonzero z → r.V z ≤ cap
  nonvanishing : ∀ {P : ℤ[X]} {r : Row}, NonReciprocalUnit P → SmallHouse P →
    r.Admits (u P) → FactorCertificates r → ∀ a ∈ rts P, r.AuxNonzero (beta P a)
  inside_cap : Energy → ∀ {r : Row} {u w : ℝ} {z : ℂ}, r.InClosed u → 0 < w →
    RowCertificates r → ‖z‖ = Real.exp (-u * w) → r.AuxNonzero z →
    r.V z - r.kappa u * fIn r.width r.tilt w u ≤ r.A u + (r.b : ℝ) * w
  outside_tangent : ∀ {L : ℕ} {h xi : ℝ}, Spectral L h → 0 < xi → xi ≤ C →
    fOut L h C + (-2 / C + h / (2 * C ^ 2)) * (xi - C) ≤ fOut L h xi
  outside_cap : ∀ {r : Row} {u xi : ℝ} {z : ℂ}, r.InClosed u → 0 < xi → xi ≤ C →
    RowCertificates r → ‖z‖ = Real.exp (u * xi) → r.AuxNonzero z →
    r.V z - r.kappa u * fOut r.width r.tilt xi ≤
      r.outBase u + (r.outLogPrice u - r.kappa u * r.derivUpper) * xi
  log_average : ∀ {P : ℤ[X]} {r : Row}, NonReciprocalUnit P →
    (∀ q ∈ r.auxiliary, 0 < q.weight) → (∀ a ∈ rts P, r.AuxNonzero (beta P a)) →
    moment P 1 + (∑ j ∈ Icc 2 r.N, r.gamma j * moment P j) ≤
      rootAvg P (rts P) (fun a => r.V (beta P a))

/-! L6. Existing Smyth theorem and the endpoint interface. -/

def SmythMahler : Prop :=
  ∀ {P : ℤ[X]}, Admissible P → ¬ Reciprocal P → plastic ≤ Real.exp (logMahler P)

end
end BoydClean.Below

