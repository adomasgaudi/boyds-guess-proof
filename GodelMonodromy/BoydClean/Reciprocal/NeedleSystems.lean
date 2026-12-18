import GodelMonodromy.BoydClean.Reciprocal.Gaps
import GodelMonodromy.BoydClean.Reciprocal.NeedleBounds
import GodelMonodromy.BoydClean.Rows.Reciprocal.CutSystems

namespace BoydClean.Reciprocal.BoundaryPartition
open Polynomial Real
noncomputable section

variable {P : ℤ[X]} {Q : Prop} (b : BoundaryPartition P)

/-- Assemble the two systems from the same boundary. The indices count
positive gaps, hence may be smaller than the event counts. -/
def toCutSystems (hP : Admissible P) (hr : Reciprocal P) {J₁ J₂ : ℕ} {u v : ℝ}
    (hj₁ : 1 ≤ J₁) (hj₁' : J₁ ≤ b.first.length)
    (hj₂ : 1 ≤ J₂) (hj₂' : J₂ ≤ b.second.length)
    (hu : 0 ≤ u) (hv : 0 ≤ v)
    (hm : GapEvent.slitMass b.events ≤ ((needleTips P).map singleMeasure).sum)
    (hr₁ : ((needleTips P).map singleCapacity).prod * u ^ 2 < 1 → Q)
    (hr₂ : ((needleTips P).map singleCapacity).prod * v ^ 2 < 1 → Q)
    (hh₁ : u ^ J₁ ≤ cos (π * b.first.sum / 2))
    (hh₂ : v ^ J₂ ≤ cos (π * b.second.sum / 2)) :
    CutSystems (offCircleShare P) (P.natDegree * log (house P)) P.natDegree Q where
  capDiscNeedles := ((needleTips P).map singleCapacity).prod
  capImage₁ := u
  capImage₂ := v
  gapMeasure₁ := b.first.sum
  gapMeasure₂ := b.second.sum
  gapCount₁ := J₁
  gapCount₂ := J₂
  needleMeasure := GapEvent.slitMass b.events
  capImage₁_nonneg := hu
  capImage₂_nonneg := hv
  gapMeasure₁_nonneg := b.measures_nonneg.1
  gapMeasure₂_nonneg := b.measures_nonneg.2
  needleMeasure_nonneg := GapEvent.slitMass_nonneg _
  one_le_gapCount₁ := hj₁
  one_le_gapCount₂ := hj₂
  robinson₁ := hr₁
  robinson₂ := hr₂
  haliste₁ := hh₁
  haliste₂ := hh₂
  needleCapacity := needleCapacity_bound hP hr
  needleHarmonicMeasure := hm.trans (needleHarmonicMeasure_bound hP hr)
  measure_sum := b.measure_sum
  gap_count := by
    rw [← b.count hP hr]
    exact_mod_cast Nat.add_le_add hj₁' hj₂'

def toCutSystem (hP : Admissible P) (hr : Reciprocal P) (hs : offCircleShare P = 1)
    {J₁ : ℕ} {u : ℝ} (hj₁ : 1 ≤ J₁) (hj₁' : J₁ ≤ b.first.length) (hu : 0 ≤ u)
    (hm : GapEvent.slitMass b.events ≤ ((needleTips P).map singleMeasure).sum)
    (hr₁ : ((needleTips P).map singleCapacity).prod * u ^ 2 < 1 → Q)
    (hh₁ : u ^ J₁ ≤ cos (π * b.first.sum / 2)) :
    CutSystem (P.natDegree * log (house P)) P.natDegree Q where
  capDiscNeedles := ((needleTips P).map singleCapacity).prod
  capImage := u
  gapMeasure := b.first.sum
  gapCount := J₁
  needleMeasure := GapEvent.slitMass b.events
  capImage_nonneg := hu
  gapMeasure_nonneg := b.measures_nonneg.1
  needleMeasure_nonneg := GapEvent.slitMass_nonneg _
  one_le_gapCount := hj₁
  robinson := hr₁
  haliste := hh₁
  needleCapacity := by simpa only [hs, mul_one] using needleCapacity_bound hP hr
  needleHarmonicMeasure := by simpa only [hs, mul_one] using hm.trans (needleHarmonicMeasure_bound hP hr)
  measure_sum := by simpa [b.second_nil hP hr hs] using b.measure_sum
  gap_count := by
    rw [← b.single_count hP hr hs]
    exact_mod_cast hj₁'

end

end BoydClean.Reciprocal.BoundaryPartition

#print axioms BoydClean.Reciprocal.BoundaryPartition.toCutSystems
#print axioms BoydClean.Reciprocal.BoundaryPartition.toCutSystem