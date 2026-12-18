import GodelMonodromy.BoydClean.Rows.Reciprocal.Row
import GodelMonodromy.BoydClean.Rows.Reciprocal.DimitrovIrrational
import GodelMonodromy.BoydClean.Basic.ComplexEval

namespace BoydClean.Reciprocal

open Polynomial Real
open scoped ComplexConjugate

noncomputable section

variable {P : ℤ[X]}

def circleRoots (P : ℤ[X]) := (rts P).filter (fun z => ‖z‖ = 1)

/-- Keep multiplicities, even when two slits lie on the same ray. -/
def tips (s : Multiset ℂ) := s.map (· ^ 2) + s.map (· ^ 4)

def needleTips (P : ℤ[X]) := tips (outsideRoots P)
def circleTips (P : ℤ[X]) := tips (circleRoots P)

theorem inv_mem_rts (hP : Admissible P) (hr : Reciprocal P) {z : ℂ} (hz : z ∈ rts P) :
    z⁻¹ ∈ rts P := by
  have hn := root_ne_zero hP.coeff0 hz
  have he := (mem_rts_iff hP.monic).mp hz
  have h : aeval z P.reverse = 0 := by
    rcases hr with h | h <;> simp [h, he]
  rw [aeval_reverse_eq_pow_mul_aeval_inv P hn] at h
  exact (mem_rts_iff hP.monic).mpr ((mul_eq_zero.mp h).resolve_left (pow_ne_zero _ hn))

theorem inv_rts (hP : Admissible P) (hr : Reciprocal P) :
    (rts P).map (·⁻¹) = rts P := by
  have hn : (rts P).Nodup := by
    rw [rts, aroots_def]
    apply nodup_roots
    have hq : (P.map (algebraMap ℤ ℚ)).Separable :=
      ((hP.monic.irreducible_iff_irreducible_map_fraction_map).mp hP.irred).separable
    have h := hq.map (f := algebraMap ℚ ℂ)
    rwa [map_map, show (algebraMap ℚ ℂ).comp (algebraMap ℤ ℚ) = algebraMap ℤ ℂ from
      RingHom.ext_int _ _] at h
  apply Multiset.eq_of_le_of_card_le _ (by simp)
  apply (Multiset.le_iff_subset (hn.map inv_injective)).mpr
  intro z hz
  obtain ⟨x, hx, rfl⟩ := Multiset.mem_map.mp hz
  exact inv_mem_rts hP hr hx

theorem inv_outside (hP : Admissible P) (hr : Reciprocal P) :
    (outsideRoots P).map (·⁻¹) = insideRoots P := by
  unfold insideRoots
  conv_rhs => rw [← inv_rts hP hr, Multiset.filter_map]
  apply congrArg
  apply Multiset.filter_congr
  intro z hz
  simp only [Function.comp_apply, norm_inv]
  exact (inv_lt_one₀ (norm_pos_iff.mpr (root_ne_zero hP.coeff0 hz))).symm

theorem off_eq (P : ℤ[X]) :
    (rts P).filter (fun z => ‖z‖ ≠ 1) = insideRoots P + outsideRoots P := by
  conv_lhs => rw [← Multiset.filter_add_not (fun z : ℂ => ‖z‖ < 1) ((rts P).filter (fun z => ‖z‖ ≠ 1))]
  rw [Multiset.filter_filter, Multiset.filter_filter]
  congr 1 <;> apply Multiset.filter_congr <;> intro z _ <;> grind

theorem card_off (hP : Admissible P) (hr : Reciprocal P) :
    ((rts P).filter (fun z => ‖z‖ ≠ 1)).card = 2 * (outsideRoots P).card := by
  rw [off_eq, ← inv_outside hP hr, Multiset.card_add, Multiset.card_map, two_mul]

theorem share_mul_degree (hP : Admissible P) (hr : Reciprocal P) :
    offCircleShare P * P.natDegree = 2 * ((outsideRoots P).card : ℝ) := by
  rw [offCircleShare, div_mul_cancel₀ _ (by exact_mod_cast hP.natDegree_pos.ne'), card_off hP hr]
  push_cast
  rfl

theorem card_tips (s : Multiset ℂ) : (tips s).card = 2 * s.card := by
  simp [tips, two_mul]

theorem card_circle_add (hP : Admissible P) (hr : Reciprocal P) :
    (circleRoots P).card + 2 * (outsideRoots P).card = P.natDegree := by
  rw [← card_off hP hr, circleRoots, ← Multiset.card_add, Multiset.filter_add_not,
    card_rts hP.monic]

theorem total_tip_count (hP : Admissible P) (hr : Reciprocal P) :
    (((circleTips P + needleTips P).card : ℕ) : ℝ) = (2 - offCircleShare P) * P.natDegree := by
  rw [Multiset.card_add, circleTips, needleTips, card_tips, card_tips, sub_mul, share_mul_degree hP hr]
  have hc := congrArg (Nat.cast : ℕ → ℝ) (card_circle_add hP hr)
  push_cast at *
  linarith

end

end BoydClean.Reciprocal
#print axioms BoydClean.Reciprocal.total_tip_count
