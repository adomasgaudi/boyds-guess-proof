import GodelMonodromy.BoydClean.Schur.Inertia
import GodelMonodromy.BoydClean.Schur.SchurCohnElementary

namespace BoydClean

open Polynomial Finset

noncomputable section

theorem rootsInDisc_of_abs_schurCohnParam_lt {u : ℝ[X]} (hu : u ≠ 0)
    (h : ∀ j < u.natDegree, |schurCohnParam (schurCohnSeq u j)| < 1) : RootsInDisc u := by
  have hc := noRootOnCircle_of_abs_schurCohnParam_lt _ u hu rfl h
  have hsq : ∀ j < u.natDegree, chainParam u j ^ 2 < 1 := fun j hj =>
    (sq_lt_one_iff_abs_lt_one _).mpr (h j hj)
  apply rootsInDisc_of_insideCount_eq hu
  rw [(inertia hu hc fun j hj => (hsq j hj).ne).1, chainInside_eq_of_sq_lt_one hsq]

theorem chainProduct_pos_of_rootsInDisc {u : ℝ[X]} (h : RootsInDisc u) {j : ℕ}
    (hj : j < u.natDegree) :
    0 < chainProduct u j := by
  apply prod_pos
  intro i hi
  have hi' : i < u.natDegree := by
    rw [mem_range] at hi
    omega
  have h1 := abs_schurCohnParam_seq_lt h hi'
  have h2 : chainParam u i ^ 2 < 1 := by
    rw [chainParam, sq_lt_one_iff_abs_lt_one]
    exact h1
  linarith

theorem inertia_of_rootsInDisc {u : ℝ[X]} (h : RootsInDisc u) :
    insideCount u = chainInside u u.natDegree ∧ outsideCount u = chainOutside u u.natDegree := by
  refine ⟨?_, ?_⟩
  · rw [insideCount_of_rootsInDisc h, chainInside, filter_true_of_mem, card_range]
    intro j hj
    exact chainProduct_pos_of_rootsInDisc h (mem_range.mp hj)
  · rw [outsideCount_of_rootsInDisc h, chainOutside, filter_false_of_mem, card_empty]
    intro j hj h1
    have := chainProduct_pos_of_rootsInDisc h (mem_range.mp hj)
    linarith

theorem rootsInDisc_of_chainInside_eq {u : ℝ[X]} (hu : u ≠ 0)
    (h : chainInside u u.natDegree = u.natDegree) : RootsInDisc u := by
  apply rootsInDisc_of_abs_schurCohnParam_lt hu
  have hall : ∀ j ∈ range u.natDegree, 0 < chainProduct u j :=
    Finset.filter_card_eq (by rw [card_range]; exact h)
  intro j hj
  have hpj := hall j (mem_range.mpr hj)
  have hprev : 0 < ∏ i ∈ range j, (1 - chainParam u i ^ 2) := by
    rcases j with _ | j
    · simp
    · exact hall j (mem_range.mpr (by omega))
  rw [chainProduct, prod_range_succ] at hpj
  have hf : 0 < 1 - chainParam u j ^ 2 := by
    by_contra h'
    have := not_lt.mp h'
    nlinarith
  have h2 : chainParam u j ^ 2 < 1 := by linarith
  rw [chainParam, sq_lt_one_iff_abs_lt_one] at h2
  exact h2

theorem chainInside_eq_natDegree_of_rootsInDisc {u : ℝ[X]} (h : RootsInDisc u) :
    chainInside u u.natDegree = u.natDegree := by
  rw [← (inertia_of_rootsInDisc h).1, insideCount_of_rootsInDisc h]

theorem rootsInDisc_iff_chainInside_eq {u : ℝ[X]} (hu : u ≠ 0) :
    RootsInDisc u ↔ chainInside u u.natDegree = u.natDegree :=
  ⟨chainInside_eq_natDegree_of_rootsInDisc, rootsInDisc_of_chainInside_eq hu⟩

end

end BoydClean
