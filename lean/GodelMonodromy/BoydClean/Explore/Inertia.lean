import GodelMonodromy.BoydClean.Schur.SchurCohnConverse

namespace BoydClean.Explore

open Polynomial Finset

noncomputable section

def InertiaStatement : Prop :=
  ∀ u : ℝ[X], u ≠ 0 → NoRootOnCircle u → (∀ j < u.natDegree, chainParam u j ^ 2 ≠ 1) →
    insideCount u = chainInside u u.natDegree ∧ outsideCount u = chainOutside u u.natDegree

def NaiveOutsideCount : Prop :=
  ∀ u : ℝ[X], u ≠ 0 → NoRootOnCircle u → (∀ j < u.natDegree, chainParam u j ^ 2 ≠ 1) →
    outsideCount u = ((range u.natDegree).filter fun j => 1 < chainParam u j ^ 2).card

def twoThree : ℝ[X] := (X - C 2) * (X - C 3)

theorem twoThree_ne_zero : twoThree ≠ 0 := mul_ne_zero (X_sub_C_ne_zero _) (X_sub_C_ne_zero _)

theorem natDegree_twoThree : twoThree.natDegree = 2 := by
  rw [twoThree, natDegree_mul (X_sub_C_ne_zero _) (X_sub_C_ne_zero _), natDegree_X_sub_C,
    natDegree_X_sub_C]

theorem complexRoots_twoThree : complexRoots twoThree = (2 : ℂ) ::ₘ {(3 : ℂ)} := by
  have hne : ((X - C (2 : ℂ)) * (X - C 3)) ≠ 0 :=
    mul_ne_zero (X_sub_C_ne_zero _) (X_sub_C_ne_zero _)
  have e : twoThree.map (algebraMap ℝ ℂ) = (X - C (2 : ℂ)) * (X - C 3) := by
    simp [twoThree, Polynomial.map_mul, Polynomial.map_sub]
  rw [complexRoots, e, roots_mul hne, roots_X_sub_C, roots_X_sub_C]
  rfl

theorem noRootOnCircle_twoThree : NoRootOnCircle twoThree := by
  intro z hz
  rw [← (mem_complexRoots_iff twoThree_ne_zero), complexRoots_twoThree] at hz
  rcases Multiset.mem_cons.mp hz with h | h
  · rw [h]
    norm_num
  · rw [Multiset.mem_singleton.mp h]
    norm_num

theorem outsideCount_twoThree : outsideCount twoThree = 2 := by
  rw [outsideCount, complexRoots_twoThree]
  norm_num [Multiset.filter_singleton]

theorem schurCohnParam_twoThree : schurCohnParam twoThree = 6 := by
  have hm : twoThree.Monic := (monic_X_sub_C _).mul (monic_X_sub_C _)
  rw [schurCohnParam, hm.leadingCoeff, twoThree, mul_coeff_zero]
  simp
  norm_num

theorem schurCohnStep_twoThree : schurCohnStep twoThree = C (-35) * X + C 25 := by
  apply mul_left_cancel₀ (X_ne_zero (R := ℝ))
  rw [X_mul_schurCohnStep _ twoThree_ne_zero, schurCohnParam_twoThree, twoThree,
    reverse_mul_of_domain, reverse_X_sub_C, reverse_X_sub_C]
  simp only [map_neg, C_ofNat]
  ring

theorem chainParam_twoThree_one : chainParam twoThree 1 = -5 / 7 := by
  show schurCohnParam (schurCohnStep twoThree) = -5 / 7
  rw [schurCohnParam, schurCohnStep_twoThree, leadingCoeff_linear (by norm_num)]
  simp
  norm_num

theorem not_naiveOutsideCount : ¬ NaiveOutsideCount := by
  intro h
  have h0 : chainParam twoThree 0 = 6 := schurCohnParam_twoThree
  have hγ : ∀ j < twoThree.natDegree, chainParam twoThree j ^ 2 ≠ 1 := by
    rw [natDegree_twoThree]
    intro j hj
    interval_cases j
    · rw [h0]
      norm_num
    · rw [chainParam_twoThree_one]
      norm_num
  have key := h twoThree twoThree_ne_zero noRootOnCircle_twoThree hγ
  rw [outsideCount_twoThree, natDegree_twoThree] at key
  have hf : ((range 2).filter fun j => 1 < chainParam twoThree j ^ 2) = {0} := by
    ext j
    simp only [mem_filter, mem_range, mem_singleton]
    constructor
    · rintro ⟨hj, h1⟩
      interval_cases j
      · rfl
      · rw [chainParam_twoThree_one] at h1
        norm_num at h1
    · rintro rfl
      refine ⟨by norm_num, ?_⟩
      rw [h0]
      norm_num
  rw [hf, card_singleton] at key
  omega

theorem insideCount_eq_of_factor {u p q : ℝ[X]} (h : u = p * q) (hp : RootsInDisc p)
    (hq0 : q.coeff 0 ≠ 0) (hq : RootsInDisc q.reverse) : insideCount u = p.natDegree := by
  have hqne : q ≠ 0 := fun h' => hq0 (by rw [h', coeff_zero])
  rw [h, insideCount_mul hp.ne_zero hqne, insideCount_of_rootsInDisc hp,
    ← outsideCount_reverse hq0, outsideCount_of_rootsInDisc hq, add_zero]

end

end BoydClean.Explore
