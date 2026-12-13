import GodelMonodromy.BoydClean.Schur.CountedConfinement
import GodelMonodromy.BoydClean.Certificate.AnnulusCert

namespace BoydClean.Explore

open Polynomial Complex

noncomputable section

def CountingRadius (u : ℝ[X]) (ρ : ℝ) : Prop :=
  0 < ρ ∧ NoRootOnCircleOfRadius u ρ ∧ ∀ j < u.natDegree, chainParam (dilate ρ u) j ^ 2 ≠ 1

theorem complexRoots_insidePoly (P : ℤ[X]) : complexRoots (insidePoly P) = insideRoots P := by
  rw [complexRoots, insidePoly, map_realRootPoly (insideRoots_conj P), rootPoly,
    roots_multiset_prod_X_sub_C]

theorem norm_mem_of_countInAnnulus_add_eq {u : ℝ[X]} {ρ₀ ρ₁ ρ₂ ρ₃ : ℝ} (h₁₂ : ρ₁ ≤ ρ₂)
    (hcount : countInAnnulus u ρ₀ ρ₁ + countInAnnulus u ρ₂ ρ₃ = Multiset.card (complexRoots u))
    {z : ℂ} (hz : z ∈ complexRoots u) : ‖z‖ ∈ Set.Ioo ρ₀ ρ₁ ∪ Set.Ioo ρ₂ ρ₃ := by
  have hadd := Multiset.filter_add_filter (fun z : ℂ => ρ₀ < ‖z‖ ∧ ‖z‖ < ρ₁)
    (fun z : ℂ => ρ₂ < ‖z‖ ∧ ‖z‖ < ρ₃) (complexRoots u)
  have hempty : (complexRoots u).filter
      (fun z : ℂ => (ρ₀ < ‖z‖ ∧ ‖z‖ < ρ₁) ∧ (ρ₂ < ‖z‖ ∧ ‖z‖ < ρ₃)) = 0 :=
    Multiset.filter_eq_nil.mpr fun z _ h => by linarith [h.1.2, h.2.1]
  rw [hempty, add_zero] at hadd
  have hcard : Multiset.card ((complexRoots u).filter fun z : ℂ =>
      (ρ₀ < ‖z‖ ∧ ‖z‖ < ρ₁) ∨ (ρ₂ < ‖z‖ ∧ ‖z‖ < ρ₃)) = Multiset.card (complexRoots u) := by
    rw [← hadd, Multiset.card_add]
    exact hcount
  have hall := Multiset.eq_of_le_of_card_le (Multiset.filter_le _ _) hcard.ge
  have h := Multiset.filter_eq_self.mp hall z hz
  rcases h with h | h
  · exact Or.inl h
  · exact Or.inr h

theorem insideRoots_split_of_chains {P : ℤ[X]} {ρ₀ ρ₁ ρ₂ ρ₃ : ℝ} (h₀₁ : ρ₀ ≤ ρ₁)
    (h₁₂ : ρ₁ ≤ ρ₂) (h₂₃ : ρ₂ ≤ ρ₃)
    (c₀ : CountingRadius (insidePoly P) ρ₀) (c₁ : CountingRadius (insidePoly P) ρ₁)
    (c₂ : CountingRadius (insidePoly P) ρ₂) (c₃ : CountingRadius (insidePoly P) ρ₃) {r s : ℕ}
    (hr : chainInside (dilate ρ₁ (insidePoly P)) (kIn P) =
      chainInside (dilate ρ₀ (insidePoly P)) (kIn P) + r)
    (hs : chainInside (dilate ρ₃ (insidePoly P)) (kIn P) =
      chainInside (dilate ρ₂ (insidePoly P)) (kIn P) + s)
    (hrs : r + s = kIn P) :
    countInAnnulus (insidePoly P) ρ₀ ρ₁ = r ∧ countInAnnulus (insidePoly P) ρ₂ ρ₃ = s ∧
      ∀ β ∈ insideRoots P, ‖β‖ ∈ Set.Ioo ρ₀ ρ₁ ∪ Set.Ioo ρ₂ ρ₃ := by
  have a1 := countInAnnulus_add_chainInside c₀.1 h₀₁ c₀.2.1 c₁.2.1 c₀.2.2 c₁.2.2
  have a2 := countInAnnulus_add_chainInside c₂.1 h₂₃ c₂.2.1 c₃.2.1 c₂.2.2 c₃.2.2
  rw [natDegree_insidePoly] at a1 a2
  have hcard : Multiset.card (complexRoots (insidePoly P)) = kIn P := by
    rw [complexRoots_insidePoly]
    rfl
  refine ⟨by omega, by omega, fun β hβ => ?_⟩
  rw [← complexRoots_insidePoly] at hβ
  exact norm_mem_of_countInAnnulus_add_eq h₁₂ (by omega) hβ

abbrev withInnerLevel (C : CertData) (ℓ : ℝ) : CertData := { C with innerLevel := ℓ }

theorem outerValid_of_withInnerLevel {L0 ℓ : ℝ} {C : CertData}
    (h : OuterValid L0 (withInnerLevel C ℓ)) : OuterValid L0 C :=
  ⟨⟨h.denom_pos, h.n_pos, h.F_ne_zero, h.roots_on_circle, h.minDegree_pos⟩,
    ⟨h.outerRadius_ge, h.sinhRatio_ge⟩, h.onUnitCircle_outer, h.onOuterCircle⟩

theorem potential_le_level {L0 ρo ρi ℓ : ℝ} {C : CertData}
    (h : AnnulusValid L0 (withInnerLevel C ℓ) ρo ρi) {β : ℂ} (hβi : ρi ≤ ‖β‖) (hβo : ‖β‖ ≤ ρo)
    (hβ1 : ‖β‖ < 1) : C.potential β ≤ ℓ + C.innerSlope * (-Real.log ‖β‖) :=
  h.potential_le_inner_budget hβi hβo hβ1

theorem cert_lemma_split {P : ℤ[X]} (hP : Admissible P) (hu : IsUnit (P.coeff 0))
    (hc : NoCircleRoot P) {L0 : ℝ} (hL0 : 0 < L0) {C : CertData}
    {ρ₀ ρ₁ ρ₂ ρ₃ : ℝ} (hlow : AnnulusValid L0 C ρ₁ ρ₀) (hhigh : AnnulusValid L0 C ρ₃ ρ₂)
    (hL : (P.natDegree : ℝ) * Real.log (house P) < L0) (hd0 : C.minDegree ≤ P.natDegree)
    (hsplit : ∀ β ∈ insideRoots P, ‖β‖ ∈ Set.Icc ρ₀ ρ₁ ∪ Set.Icc ρ₂ ρ₃) :
    C.sign * outsideTrace P C.n ≤
      certBound C.toBudgetCoeffs L0 (kIn P) (1 / P.natDegree) (logMahler P) :=
  cert_lemma_core hP hu hc hL0 hlow.toOuterValid hL hd0 fun β hβ => by
    have hβ1 := (Multiset.mem_filter.mp hβ).2
    rcases hsplit β hβ with h | h
    · exact hlow.potential_le_inner_budget h.1 h.2 hβ1
    · exact hhigh.potential_le_inner_budget h.1 h.2 hβ1

def splitCoeffs (C : CertData) (ℓ₁ ℓ₂ : ℝ) (r s : ℕ) : BudgetCoeffs :=
  ⟨C.outerLevel, C.outerSlope, (r * ℓ₁ + s * ℓ₂) / (r + s), C.innerSlope⟩

def splitBudget (C : CertData) (τ ρ ℓ₁ ℓ₂ : ℝ) (β : ℂ) : ℝ :=
  if 1 < ‖β‖ then C.outerLevel + C.outerSlope / τ * Real.log ‖β‖
  else (if ‖β‖ < ρ then ℓ₁ else ℓ₂) + C.innerSlope * (-Real.log ‖β‖)

theorem sum_map_ite_const (s : Multiset ℂ) (p : ℂ → Prop) [DecidablePred p] (a b : ℝ) :
    (s.map fun β => if p β then a else b).sum =
      Multiset.card (s.filter p) * a + Multiset.card (s.filter fun β => ¬ p β) * b := by
  induction s using Multiset.induction_on with
  | empty => simp
  | cons x s ih =>
    by_cases h : p x
    · rw [Multiset.map_cons, Multiset.sum_cons, ih, Multiset.filter_cons_of_pos _ h,
        Multiset.filter_cons_of_neg (p := fun β => ¬ p β) _ (not_not.mpr h),
        ite_eq_left h, Multiset.card_cons]
      push_cast
      ring
    · rw [Multiset.map_cons, Multiset.sum_cons, ih, Multiset.filter_cons_of_neg _ h,
        Multiset.filter_cons_of_pos (p := fun β => ¬ p β) _ h, ite_eq_right h, Multiset.card_cons]
      push_cast
      ring

theorem sum_splitBudget {P : ℤ[X]} (hm : P.Monic) (hu : IsUnit (P.coeff 0))
    (hc : NoCircleRoot P) (C : CertData) (τ ρ ℓ₁ ℓ₂ : ℝ) :
    ((rts P).map (splitBudget C τ ρ ℓ₁ ℓ₂)).sum =
      ((P.natDegree : ℝ) - kIn P) * C.outerLevel + C.outerSlope / τ * logMahler P +
        (Multiset.card ((insideRoots P).filter fun β => ‖β‖ < ρ) * ℓ₁ +
          Multiset.card ((insideRoots P).filter fun β => ¬ ‖β‖ < ρ) * ℓ₂ +
            C.innerSlope * logMahler P) := by
  rw [sum_split_by_circle hc _ (fun β => C.outerLevel + C.outerSlope / τ * Real.log ‖β‖)
    (fun β => (if ‖β‖ < ρ then ℓ₁ else ℓ₂) + C.innerSlope * (-Real.log ‖β‖))
    (fun β => by rw [splitBudget])]
  rw [Multiset.sum_map_add, Multiset.sum_map_add, Multiset.map_const', Multiset.sum_replicate,
    Multiset.sum_map_mul_left, Multiset.sum_map_mul_left, sum_neg_log_norm_insideRoots hm hu hc,
    nsmul_eq_mul, card_outsideRoots hm hc, Nat.cast_sub (kIn_le hm), sum_map_ite_const, logMahler]

theorem cert_lemma_split_levels {P : ℤ[X]} (hP : Admissible P) (hu : IsUnit (P.coeff 0))
    (hc : NoCircleRoot P) {L0 : ℝ} (hL0 : 0 < L0) {C : CertData}
    {ρ₀ ρ₁ ρ₂ ρ₃ ℓ₁ ℓ₂ : ℝ} (h₁₂ : ρ₁ < ρ₂) (hlow : AnnulusValid L0 (withInnerLevel C ℓ₁) ρ₁ ρ₀)
    (hhigh : AnnulusValid L0 (withInnerLevel C ℓ₂) ρ₃ ρ₂)
    (hL : (P.natDegree : ℝ) * Real.log (house P) < L0) (hd0 : C.minDegree ≤ P.natDegree)
    (hsplit : ∀ β ∈ insideRoots P, ‖β‖ ∈ Set.Icc ρ₀ ρ₁ ∪ Set.Icc ρ₂ ρ₃) :
    C.sign * outsideTrace P C.n ≤
      certBound (splitCoeffs C ℓ₁ ℓ₂ (Multiset.card ((insideRoots P).filter fun β => ‖β‖ < ρ₂))
        (Multiset.card ((insideRoots P).filter fun β => ¬ ‖β‖ < ρ₂)))
        L0 (kIn P) (1 / P.natDegree) (logMahler P) := by
  have hv : OuterValid L0 C := outerValid_of_withInnerLevel hlow.toOuterValid
  have hτ : 0 < Real.log (house P) := Real.log_pos (one_lt_house hP hc)
  have hτL := log_house_lt_div hP hL
  have hd : (0 : ℝ) < P.natDegree := by exact_mod_cast hP.natDegree_pos
  have hτd := le_trans hτL.le (div_le_div_of_nonneg_left hL0.le hv.minDegree_pos hd0)
  set τ := Real.log (house P)
  have hbudget : ∀ β ∈ rts P, C.potential β ≤
      splitBudget C τ ρ₂ ℓ₁ ℓ₂ β - (1 / τ) * certStatistic C β := by
    intro β hβ
    rcases lt_or_gt_of_ne (hc β hβ) with hin | hout
    · have hβin : β ∈ insideRoots P := Multiset.mem_filter.mpr ⟨hβ, hin⟩
      rw [splitBudget, certStatistic, ite_eq_right (not_lt.mpr hin.le),
        ite_eq_right (not_lt.mpr hin.le),
        mul_zero, sub_zero]
      rcases hsplit β hβin with h | h
      · rw [ite_eq_left (lt_of_le_of_lt h.2 h₁₂)]
        exact potential_le_level hlow h.1 h.2 hin
      · rw [ite_eq_right (not_lt.mpr h.1)]
        exact potential_le_level hhigh h.1 h.2 hin
    · have h := hv.potential_le_budget_of_outside hL0 hτ hτd hout
        (by rw [Real.exp_log (house_pos hP)]; exact norm_le_house hβ)
      rw [certBudget, ite_eq_left hout] at h
      rw [splitBudget, ite_eq_left hout]
      exact h
  have henergy : 0 ≤ ((rts P).map C.potential).sum := by
    have h := sum_log_norm_eval_nonneg hP.monic (F := C.F)
      (fun β hβ => hv.toCertShape.eval_ne_zero (hc β hβ))
    rw [show ((rts P).map C.potential).sum =
      ((rts P).map (fun β => Real.log ‖C.Fc.eval β‖)).sum / C.denom by
        rw [div_eq_mul_inv, ← Multiset.sum_map_mul_right]; rfl]
    exact div_nonneg h (Nat.cast_nonneg _)
  have hdual := weak_duality (rts P) C.potential (splitBudget C τ ρ₂ ℓ₁ ℓ₂) (certStatistic C)
    (one_div_pos.mpr hτ) hbudget henergy
  rw [sum_certStatistic hc, sum_splitBudget hP.monic hu hc] at hdual
  apply le_certBound_of_dual _ hL0 hd hτ hτL
  set r := Multiset.card ((insideRoots P).filter fun β => ‖β‖ < ρ₂)
  set s := Multiset.card ((insideRoots P).filter fun β => ¬ ‖β‖ < ρ₂)
  have hk : kIn P = r + s := by
    rw [kIn, ← Multiset.card_add, Multiset.filter_add_not]
  have hlev : (kIn P : ℝ) * ((r * ℓ₁ + s * ℓ₂) / (r + s)) = r * ℓ₁ + s * ℓ₂ := by
    rw [hk]
    push_cast
    rcases Nat.eq_zero_or_pos (r + s) with h0 | h0
    · have hr : r = 0 := by omega
      have hs : s = 0 := by omega
      simp [hr, hs]
    · have : (r : ℝ) + s ≠ 0 := by exact_mod_cast h0.ne'
      field_simp
  simp only [splitCoeffs]
  rw [hlev]
  linarith

theorem cert_lemma_split_counted {P : ℤ[X]} (hP : Admissible P) (hu : IsUnit (P.coeff 0))
    (hc : NoCircleRoot P) {L0 : ℝ} (hL0 : 0 < L0) {C : CertData}
    {ρ₀ ρ₁ ρ₂ ρ₃ ℓ₁ ℓ₂ : ℝ} (h₁₂ : ρ₁ < ρ₂) (hlow : AnnulusValid L0 (withInnerLevel C ℓ₁) ρ₁ ρ₀)
    (hhigh : AnnulusValid L0 (withInnerLevel C ℓ₂) ρ₃ ρ₂)
    (c₀ : CountingRadius (insidePoly P) ρ₀) (c₁ : CountingRadius (insidePoly P) ρ₁)
    (c₂ : CountingRadius (insidePoly P) ρ₂) (c₃ : CountingRadius (insidePoly P) ρ₃) {r s : ℕ}
    (hr : chainInside (dilate ρ₁ (insidePoly P)) (kIn P) =
      chainInside (dilate ρ₀ (insidePoly P)) (kIn P) + r)
    (hs : chainInside (dilate ρ₃ (insidePoly P)) (kIn P) =
      chainInside (dilate ρ₂ (insidePoly P)) (kIn P) + s)
    (hrs : r + s = kIn P)
    (hL : (P.natDegree : ℝ) * Real.log (house P) < L0) (hd0 : C.minDegree ≤ P.natDegree) :
    C.sign * outsideTrace P C.n ≤
      certBound (splitCoeffs C ℓ₁ ℓ₂ r s) L0 (kIn P) (1 / P.natDegree) (logMahler P) := by
  obtain ⟨hcr, hcs, hloc⟩ := insideRoots_split_of_chains hlow.inner_lt_outer.le h₁₂.le
    hhigh.inner_lt_outer.le c₀ c₁ c₂ c₃ hr hs hrs
  have hsplit : ∀ β ∈ insideRoots P, ‖β‖ ∈ Set.Icc ρ₀ ρ₁ ∪ Set.Icc ρ₂ ρ₃ := fun β hβ =>
    Set.union_subset_union Set.Ioo_subset_Icc_self Set.Ioo_subset_Icc_self (hloc β hβ)
  have hfilter : ∀ β ∈ insideRoots P, ‖β‖ < ρ₂ ↔ ρ₀ < ‖β‖ ∧ ‖β‖ < ρ₁ := fun β hβ =>
    ⟨fun h' => (hloc β hβ).elim id (fun h => absurd h' (not_lt.mpr h.1.le)),
      fun h' => lt_trans h'.2 h₁₂⟩
  have er : Multiset.card ((insideRoots P).filter fun β => ‖β‖ < ρ₂) = r := by
    rw [← hcr, countInAnnulus, complexRoots_insidePoly, Multiset.filter_congr hfilter]
  have es : Multiset.card ((insideRoots P).filter fun β => ¬ ‖β‖ < ρ₂) = s := by
    have hsum := Multiset.card_add ((insideRoots P).filter fun β => ‖β‖ < ρ₂)
      ((insideRoots P).filter fun β => ¬ ‖β‖ < ρ₂)
    rw [Multiset.filter_add_not, er] at hsum
    have : Multiset.card (insideRoots P) = kIn P := rfl
    omega
  have h := cert_lemma_split_levels hP hu hc hL0 h₁₂ hlow hhigh hL hd0 hsplit
  rwa [er, es] at h

end

end BoydClean.Explore
