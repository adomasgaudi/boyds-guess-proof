import GodelMonodromy.BoydClean.Schur.ContractiveStep

namespace BoydClean

open Polynomial Finset

noncomputable section

def chainParam (u : ℝ[X]) (j : ℕ) : ℝ := schurCohnParam (schurCohnSeq u j)

def chainProduct (u : ℝ[X]) (j : ℕ) : ℝ := ∏ i ∈ range (j + 1), (1 - chainParam u i ^ 2)

def chainInside (u : ℝ[X]) (n : ℕ) : ℕ := ((range n).filter fun j => 0 < chainProduct u j).card

def chainOutside (u : ℝ[X]) (n : ℕ) : ℕ := ((range n).filter fun j => chainProduct u j < 0).card

theorem chainParam_schurCohnStep (u : ℝ[X]) (j : ℕ) :
    chainParam (schurCohnStep u) j = chainParam u (j + 1) := by
  rw [chainParam, chainParam, schurCohnSeq_schurCohnStep]

theorem chainParam_zero (u : ℝ[X]) : chainParam u 0 = schurCohnParam u := rfl

theorem chainProduct_zero (u : ℝ[X]) : chainProduct u 0 = 1 - schurCohnParam u ^ 2 := by
  rw [chainProduct, prod_range_one, chainParam_zero]

theorem chainProduct_succ (u : ℝ[X]) (j : ℕ) :
    chainProduct u (j + 1) = chainProduct (schurCohnStep u) j * (1 - schurCohnParam u ^ 2) := by
  rw [chainProduct, chainProduct, prod_range_succ', chainParam_zero]
  congr 1
  apply prod_congr rfl
  intro i _
  rw [chainParam_schurCohnStep]

private theorem card_filter_range_succ (p : ℕ → Prop) [DecidablePred p] (n : ℕ) :
    ((range (n + 1)).filter p).card =
      ((range n).filter fun j => p (j + 1)).card + if p 0 then 1 else 0 := by
  rw [card_filter, card_filter, sum_range_succ']

private theorem pos_mul_iff_of_pos {b c : ℝ} (hc : 0 < c) : 0 < b * c ↔ 0 < b :=
  ⟨fun h => by by_contra h'; have := not_lt.mp h'; nlinarith, fun h => mul_pos h hc⟩

private theorem mul_neg_iff_of_pos {b c : ℝ} (hc : 0 < c) : b * c < 0 ↔ b < 0 :=
  ⟨fun h => by by_contra h'; have := not_lt.mp h'; nlinarith, fun h => mul_neg_of_neg_of_pos h hc⟩

private theorem pos_mul_iff_of_neg {b c : ℝ} (hc : c < 0) : 0 < b * c ↔ b < 0 :=
  ⟨fun h => by by_contra h'; have := not_lt.mp h'; nlinarith, fun h => mul_pos_of_neg_of_neg h hc⟩

private theorem mul_neg_iff_of_neg {b c : ℝ} (hc : c < 0) : b * c < 0 ↔ 0 < b :=
  ⟨fun h => by by_contra h'; have := not_lt.mp h'; nlinarith, fun h => mul_neg_of_pos_of_neg h hc⟩

theorem schurCohnParam_reverse {u : ℝ[X]} (h0 : u.coeff 0 ≠ 0) :
    schurCohnParam u.reverse = (schurCohnParam u)⁻¹ := by
  rw [schurCohnParam, schurCohnParam, coeff_zero_reverse, reverse_leadingCoeff,
    trailingCoeff_eq_coeff_zero h0, inv_div]

theorem schurCohnStep_eq_C_mul_step_reverse {u : ℝ[X]} (h0 : u.coeff 0 ≠ 0) :
    schurCohnStep u = C (-schurCohnParam u) * schurCohnStep u.reverse := by
  have hu : u ≠ 0 := fun h => h0 (by rw [h, coeff_zero])
  have hγ : schurCohnParam u ≠ 0 := div_ne_zero h0 (leadingCoeff_ne_zero.mpr hu)
  have e2 : C (schurCohnParam u) * C (schurCohnParam u)⁻¹ = (1 : ℝ[X]) := by
    rw [← C_mul, mul_inv_cancel₀ hγ, C_1]
  rw [schurCohnStep, schurCohnStep, schurCohnParam_reverse h0,
    reverse_reverse_of_coeff_zero_ne_zero h0, ← divX_C_mul]
  congr 1
  rw [C_neg]
  linear_combination (-u) * e2

theorem counts_schurCohnStep_of_one_lt_sq {u : ℝ[X]} (hu : u ≠ 0) (hn : 1 ≤ u.natDegree)
    (hc : NoRootOnCircle u) (hgt : 1 < schurCohnParam u ^ 2) :
    schurCohnStep u ≠ 0 ∧ NoRootOnCircle (schurCohnStep u) ∧
      insideCount (schurCohnStep u) + 1 = outsideCount u ∧
        outsideCount (schurCohnStep u) = insideCount u := by
  have h0 : u.coeff 0 ≠ 0 := by
    intro h
    rw [schurCohnParam, h, zero_div] at hgt
    norm_num at hgt
  have hγ0 : schurCohnParam u ≠ 0 := by
    intro h
    rw [h] at hgt
    norm_num at hgt
  have hrev0 : u.reverse ≠ 0 := by
    intro h
    have := coeff_zero_reverse u
    rw [h, coeff_zero] at this
    exact leadingCoeff_ne_zero.mpr hu this.symm
  have hrevdeg : u.reverse.natDegree = u.natDegree := natDegree_reverse_of_coeff_zero_ne_zero h0
  have hrevγ : schurCohnParam u.reverse ^ 2 < 1 := by
    rw [schurCohnParam_reverse h0, inv_pow]
    exact inv_lt_one_of_one_lt₀ hgt
  obtain ⟨hv0, hvc, hin, hout⟩ := counts_schurCohnStep_of_sq_lt_one hrev0 (by omega)
    (noRootOnCircle_reverse hc) hrevγ
  have hs1 := insideCount_reverse h0
  have hs2 := outsideCount_reverse h0
  have hcne : -schurCohnParam u ≠ 0 := neg_ne_zero.mpr hγ0
  rw [schurCohnStep_eq_C_mul_step_reverse h0]
  refine ⟨mul_ne_zero (C_ne_zero.mpr hcne) hv0, noRootOnCircle_C_mul hcne hvc, ?_, ?_⟩
  · rw [insideCount_def, complexRoots_C_mul hcne, ← insideCount_def]
    omega
  · rw [outsideCount, complexRoots_C_mul hcne, ← outsideCount]
    omega

private theorem inertia_of_natDegree_eq :
    ∀ (n : ℕ) (u : ℝ[X]), u ≠ 0 → NoRootOnCircle u → u.natDegree = n →
      (∀ j < n, chainParam u j ^ 2 ≠ 1) →
        insideCount u = chainInside u n ∧ outsideCount u = chainOutside u n
  | 0, u, _, _, hn, _ => by
    obtain ⟨h1, h2⟩ := counts_of_natDegree_eq_zero hn
    simp [chainInside, chainOutside, h1, h2]
  | n + 1, u, hu, hc, hn, hγ => by
    have hγ0 : schurCohnParam u ^ 2 ≠ 1 := hγ 0 (by omega)
    have hsum := insideCount_add_outsideCount hc
    have hγv : ∀ j < n, chainParam (schurCohnStep u) j ^ 2 ≠ 1 := fun j hj => by
      rw [chainParam_schurCohnStep]
      exact hγ (j + 1) (by omega)
    rcases lt_or_gt_of_ne hγ0 with hlt | hgt
    · obtain ⟨hv0, hvc, hin, hout⟩ := counts_schurCohnStep_of_sq_lt_one hu (by omega) hc hlt
      have hdeg : (schurCohnStep u).natDegree = n := by
        have := insideCount_add_outsideCount hvc
        omega
      obtain ⟨ih1, ih2⟩ := inertia_of_natDegree_eq n _ hv0 hvc hdeg hγv
      have hpos : 0 < 1 - schurCohnParam u ^ 2 := by linarith
      rw [chainInside] at ih1
      rw [chainOutside] at ih2
      refine ⟨?_, ?_⟩
      · rw [chainInside, card_filter_range_succ]
        simp only [chainProduct_succ, chainProduct_zero]
        rw [filter_congr (fun j _ => pos_mul_iff_of_pos hpos)]
        simp only [hpos, ↓reduceIte]
        omega
      · rw [chainOutside, card_filter_range_succ]
        simp only [chainProduct_succ, chainProduct_zero]
        rw [filter_congr (fun j _ => mul_neg_iff_of_pos hpos)]
        simp only [lt_asymm hpos, ↓reduceIte]
        omega
    · obtain ⟨hv0, hvc, hin, hout⟩ := counts_schurCohnStep_of_one_lt_sq hu (by omega) hc hgt
      have hdeg : (schurCohnStep u).natDegree = n := by
        have := insideCount_add_outsideCount hvc
        omega
      obtain ⟨ih1, ih2⟩ := inertia_of_natDegree_eq n _ hv0 hvc hdeg hγv
      have hneg : 1 - schurCohnParam u ^ 2 < 0 := by linarith
      rw [chainInside] at ih1
      rw [chainOutside] at ih2
      refine ⟨?_, ?_⟩
      · rw [chainInside, card_filter_range_succ]
        simp only [chainProduct_succ, chainProduct_zero]
        rw [filter_congr (fun j _ => pos_mul_iff_of_neg hneg)]
        simp only [lt_asymm hneg, ↓reduceIte]
        omega
      · rw [chainOutside, card_filter_range_succ]
        simp only [chainProduct_succ, chainProduct_zero]
        rw [filter_congr (fun j _ => mul_neg_iff_of_neg hneg)]
        simp only [hneg, ↓reduceIte]
        omega

theorem inertia {u : ℝ[X]} (hu : u ≠ 0) (hc : NoRootOnCircle u)
    (hγ : ∀ j < u.natDegree, chainParam u j ^ 2 ≠ 1) :
    insideCount u = chainInside u u.natDegree ∧ outsideCount u = chainOutside u u.natDegree :=
  inertia_of_natDegree_eq u.natDegree u hu hc rfl hγ

theorem chainProduct_pos {u : ℝ[X]} {m : ℕ} (h : ∀ j < m, chainParam u j ^ 2 < 1) {j : ℕ}
    (hj : j < m) : 0 < chainProduct u j := by
  apply prod_pos
  intro i hi
  have := h i (by rw [mem_range] at hi; omega)
  linarith

theorem le_chainInside {u : ℝ[X]} {m n : ℕ} (hm : m ≤ n) (h : ∀ j < m, chainParam u j ^ 2 < 1) :
    m ≤ chainInside u n := by
  rw [chainInside]
  calc m = (range m).card := (card_range m).symm
    _ ≤ _ := card_le_card fun j hj => mem_filter.mpr
        ⟨mem_range.mpr (by have := mem_range.mp hj; omega), chainProduct_pos h (mem_range.mp hj)⟩

theorem chainInside_eq_of_sq_lt_one {u : ℝ[X]} {n : ℕ} (h : ∀ j < n, chainParam u j ^ 2 < 1) :
    chainInside u n = n :=
  le_antisymm ((card_filter_le _ _).trans (card_range n).le) (le_chainInside le_rfl h)

theorem le_insideCount_of_sq_lt_one {u : ℝ[X]} (hu : u ≠ 0) (hc : NoRootOnCircle u)
    (hγ : ∀ j < u.natDegree, chainParam u j ^ 2 ≠ 1) {m : ℕ} (hm : m ≤ u.natDegree)
    (hlt : ∀ j < m, chainParam u j ^ 2 < 1) : m ≤ insideCount u := by
  rw [(inertia hu hc hγ).1]
  exact le_chainInside hm hlt

end

end BoydClean
