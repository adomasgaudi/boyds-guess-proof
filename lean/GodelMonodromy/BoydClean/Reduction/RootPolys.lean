import GodelMonodromy.BoydClean.Arith.Splitting
import GodelMonodromy.BoydClean.Basic.RealRootPoly

namespace BoydClean

open scoped Polynomial
open PowerSeries

noncomputable section

abbrev reflectedOutsideRoots (P : ℤ[X]) : Multiset ℂ := (outsideRoots P).map (·⁻¹)

def insidePoly (P : ℤ[X]) : ℝ[X] := realRootPoly (insideRoots P)

def reflectedOutsidePoly (P : ℤ[X]) : ℝ[X] := realRootPoly (reflectedOutsideRoots P)

theorem insideRoots_conj (P : ℤ[X]) : (insideRoots P).map (starRingEnd ℂ) = insideRoots P :=
  filter_norm_conj P (· < 1)

theorem reflectedOutsideRoots_conj (P : ℤ[X]) :
    (reflectedOutsideRoots P).map (starRingEnd ℂ) = reflectedOutsideRoots P := by
  have h : (outsideRoots P).map (starRingEnd ℂ) = outsideRoots P := filter_norm_conj P (1 < ·)
  show ((outsideRoots P).map (·⁻¹)).map (starRingEnd ℂ) = (outsideRoots P).map (·⁻¹)
  rw [Multiset.map_map]
  conv_rhs => rw [← h, Multiset.map_map]
  apply Multiset.map_congr rfl
  intro β _
  simp [map_inv₀]

theorem insidePoly_monic (P : ℤ[X]) : (insidePoly P).Monic := realRootPoly_monic
    (insideRoots_conj P)

theorem reflectedOutsidePoly_monic (P : ℤ[X]) : (reflectedOutsidePoly P).Monic :=
  realRootPoly_monic (reflectedOutsideRoots_conj P)

theorem natDegree_insidePoly (P : ℤ[X]) : (insidePoly P).natDegree = kIn P :=
  natDegree_realRootPoly (insideRoots_conj P)

theorem natDegree_reflectedOutsidePoly {P : ℤ[X]} (hm : P.Monic) (hc : NoCircleRoot P) :
    (reflectedOutsidePoly P).natDegree = P.natDegree - kIn P := by
  rw [reflectedOutsidePoly, natDegree_realRootPoly (reflectedOutsideRoots_conj P),
      Multiset.card_map,
    card_outsideRoots hm hc]

theorem rootsInDisc_insidePoly (P : ℤ[X]) : RootsInDisc (insidePoly P) := fun _ hz =>
  (Multiset.mem_filter.mp (aeval_realRootPoly_eq_zero (insideRoots_conj P) hz)).2

theorem rootsInDisc_reflectedOutsidePoly (P : ℤ[X]) : RootsInDisc (reflectedOutsidePoly P) := by
  intro z hz
  obtain ⟨β, hβ, rfl⟩ := Multiset.mem_map.mp (aeval_realRootPoly_eq_zero
      (reflectedOutsideRoots_conj P) hz)
  rw [norm_inv]
  exact inv_lt_one_of_one_lt₀ (Multiset.mem_filter.mp hβ).2

theorem abs_coeff_zero_insidePoly {P : ℤ[X]} (hP : CircleFreeUnit P) : |(insidePoly P).coeff 0|
    = Real.exp (-logMahler P) := by
  rw [insidePoly, abs_coeff_zero_realRootPoly (insideRoots_conj P),
      prod_norm_insideRoots hP.monic hP.unit hP.noCircle]

theorem abs_coeff_zero_reflectedOutsidePoly (P : ℤ[X]) :
    |(reflectedOutsidePoly P).coeff 0| = Real.exp (-logMahler P) := by
  rw [reflectedOutsidePoly, abs_coeff_zero_realRootPoly (reflectedOutsideRoots_conj P),
      exp_neg_logMahler,
    Multiset.map_map]
  apply congrArg
  apply Multiset.map_congr rfl
  intro β _
  simp [norm_inv]

theorem coeff_zero_insidePoly_ne_zero {P : ℤ[X]} (hP : CircleFreeUnit P) :
    (insidePoly P).coeff 0 ≠ 0 := by
  intro h
  have := abs_coeff_zero_insidePoly hP
  rw [h, abs_zero] at this
  exact (Real.exp_pos _).ne' this.symm

theorem coeff_zero_reflectedOutsidePoly_ne_zero (P : ℤ[X]) :
    (reflectedOutsidePoly P).coeff 0 ≠ 0 := by
  intro h
  have := abs_coeff_zero_reflectedOutsidePoly P
  rw [h, abs_zero] at this
  exact (Real.exp_pos _).ne' this.symm

theorem aeval_insidePoly_eq_zero {P : ℤ[X]} {β : ℂ} (hβ : β ∈ insideRoots P) :
    Polynomial.aeval β (insidePoly P) = 0 := by
  rw [Polynomial.aeval_def, ← Polynomial.eval_map, insidePoly,
    map_realRootPoly (insideRoots_conj P), rootPoly, Polynomial.eval_multiset_prod]
  rw [Multiset.map_map]
  exact Multiset.prod_eq_zero (Multiset.mem_map.mpr ⟨β, hβ, by simp⟩)

end

end BoydClean
