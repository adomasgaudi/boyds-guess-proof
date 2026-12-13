import Mathlib.Analysis.Complex.Polynomial.Basic

namespace BoydClean

open Polynomial

noncomputable section

def rootPoly (s : Multiset ℂ) : ℂ[X] := (s.map fun ρ => X - C ρ).prod

def realPart (q : ℂ[X]) : ℝ[X] := ∑ n ∈ Finset.range (q.natDegree + 1), monomial n (q.coeff n).re

def realRootPoly (s : Multiset ℂ) : ℝ[X] := realPart (rootPoly s)

theorem coeff_realPart (q : ℂ[X]) (n : ℕ) : (realPart q).coeff n = (q.coeff n).re := by
  rw [realPart, finsetSum_coeff, Finset.sum_eq_single n]
  · simp
  · intro b _ hb
    simp [coeff_monomial, hb]
  · intro hn
    rw [Finset.mem_range, not_lt] at hn
    simp [coeff_eq_zero_of_natDegree_lt (show q.natDegree < n by omega)]

theorem map_realPart {q : ℂ[X]} (h : q.map (starRingEnd ℂ) = q) :
    (realPart q).map (algebraMap ℝ ℂ) = q := by
  ext n
  rw [coeff_map, coeff_realPart, Complex.coe_algebraMap]
  have hn := congrArg (fun p => p.coeff n) h
  simp only [coeff_map] at hn
  exact Complex.conj_eq_iff_re.mp hn

theorem map_conj_rootPoly (s : Multiset ℂ) :
    (rootPoly s).map (starRingEnd ℂ) = rootPoly (s.map (starRingEnd ℂ)) := by
  simp [rootPoly, Polynomial.map_multiset_prod, Multiset.map_map]

theorem rootPoly_monic (s : Multiset ℂ) : (rootPoly s).Monic :=
  monic_multiset_prod_of_monic _ _ (fun ρ _ => monic_X_sub_C ρ)

theorem natDegree_rootPoly (s : Multiset ℂ) : (rootPoly s).natDegree = Multiset.card s :=
  natDegree_multiset_prod_X_sub_C_eq_card s

theorem coeff_zero_rootPoly (s : Multiset ℂ) : (rootPoly s).coeff 0 = (s.map fun ρ => -ρ).prod := by
  rw [coeff_zero_eq_eval_zero, rootPoly, eval_multiset_prod, Multiset.map_map]
  congr 1
  apply Multiset.map_congr rfl
  intro ρ _
  simp

theorem map_realRootPoly {s : Multiset ℂ} (hs : s.map (starRingEnd ℂ) = s) :
    (realRootPoly s).map (algebraMap ℝ ℂ) = rootPoly s :=
  map_realPart (by rw [map_conj_rootPoly, hs])

theorem natDegree_realRootPoly {s : Multiset ℂ} (hs : s.map (starRingEnd ℂ) = s) :
    (realRootPoly s).natDegree = Multiset.card s := by
  rw [← natDegree_map_eq_of_injective (algebraMap ℝ ℂ).injective, map_realRootPoly hs,
    natDegree_rootPoly]

theorem realRootPoly_monic {s : Multiset ℂ} (hs : s.map (starRingEnd ℂ) = s) :
    (realRootPoly s).Monic := by
  have h := rootPoly_monic s
  rw [← map_realRootPoly hs, Monic, leadingCoeff_map_of_injective (algebraMap ℝ ℂ).injective] at h
  exact (algebraMap ℝ ℂ).injective (h.trans (map_one _).symm)

theorem abs_coeff_zero_realRootPoly {s : Multiset ℂ} (hs : s.map (starRingEnd ℂ) = s) :
    |(realRootPoly s).coeff 0| = (s.map fun ρ => ‖ρ‖).prod := by
  have h := congrArg (fun p => p.coeff 0) (map_realRootPoly hs)
  simp only [coeff_map, coeff_zero_rootPoly] at h
  have h2 := congrArg (fun z : ℂ => ‖z‖) h
  simp only [Complex.coe_algebraMap, Complex.norm_real, Real.norm_eq_abs] at h2
  rw [h2, Multiset.norm_prod, Multiset.map_map]
  congr 1
  apply Multiset.map_congr rfl
  intro ρ _
  simp

theorem aeval_realRootPoly_eq_zero {s : Multiset ℂ} (hs : s.map (starRingEnd ℂ) = s) {z : ℂ}
    (hz : aeval z (realRootPoly s) = 0) : z ∈ s := by
  rw [aeval_def, ← eval_map, map_realRootPoly hs, rootPoly, eval_multiset_prod] at hz
  obtain ⟨w, hw, hw0⟩ := Multiset.mem_map.mp (Multiset.prod_eq_zero_iff.mp hz)
  obtain ⟨ρ, hρ, rfl⟩ := Multiset.mem_map.mp hw
  simp only [eval_sub, eval_X, eval_C] at hw0
  rwa [sub_eq_zero.mp hw0]

end

end BoydClean
