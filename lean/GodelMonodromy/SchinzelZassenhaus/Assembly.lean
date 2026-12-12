import Mathlib
import GodelMonodromy.SchinzelZassenhaus.He
import Vendor.MlgrahamDimitrov.MainChain
import Vendor.MlgrahamDimitrov.P2Irreducible
import Vendor.MlgrahamDimitrov.DescentBranch
import Vendor.MlgrahamDimitrov.Descent
import Vendor.MlgrahamDimitrov.AlphaPolys

/-!
# Assembly of the doubled Schinzel–Zassenhaus bound (conditional form)

The frozen `house_ge_doubled` (`Challenge/DoubledSZ.lean`) splits into two legs:

* **non-reciprocal** minimal polynomial (`P* ≠ ±P`): He's Corollary 4.3, proved in `He.lean`;
* **reciprocal** minimal polynomial: Dimitrov's argument (the public Lean proof by mlgraham,
  vendored in `Vendor/MlgrahamDimitrov/`), with Dubinin's equal-arm bound replaced by the
  reciprocal multi-length input `RecipDubininFor` below (our Theorem R, `explore/SN-ATTEMPT.md`
  §3.5, not yet proved in Lean).

This file proves the frozen conclusion **from** `RecipDubininFor`, by strong induction on the
degree, mirroring `LeanEval.DescentInduction.rpow_le_house` (which inducts on the number of
distinct arguments instead). The new ingredient is `two_mul_natDegree_sq_le`: in the descent
branch the degree of `α²` is at most half the degree of `α`.

So the whole remaining gap to `house_ge_doubled` is the single proposition `RecipDubininFor`.
-/

open Polynomial NumberField Set Metric

namespace GodelMonodromy.Assembly

open LeanEval.InvertedComplement LeanEval.MainChain

variable {K : Type*} [Field K] [NumberField K]

/-- **The reciprocal conformal input** (degree form). For a nonzero algebraic integer `α` that is
not a root of unity, whose minimal polynomial `P` over ℤ is reciprocal up to sign, whose squared
conjugates are distinct, and whose house is below `2^(1/(2n))` (`n` the degree): the inverted
complement of the hedgehog of the squares and fourth powers of the conjugates carries a Riemann
map of conformal radius below `1`. Same conclusion as `LeanEval.DescentInduction.DubininFor`;
the hypothesis is the doubled threshold, in the degree, restricted to reciprocal `P`. -/
def RecipDubininFor (α : K) : Prop :=
  α ≠ 0 → IsIntegral ℤ α → ¬ IsOfFinOrder α →
  ¬ ((minpoly ℤ α).reverse ≠ minpoly ℤ α ∧ (minpoly ℤ α).reverse ≠ -minpoly ℤ α) →
  house α < (2 : ℝ) ^ ((1 : ℝ) / (2 * ((minpoly ℤ α).natDegree : ℝ))) →
  ∀ {d : ℕ} (x : Fin d → ℂ),
    (minpoly ℤ α).map (Int.castRingHom ℂ) = ∏ i, (Polynomial.X - Polynomial.C (x i)) →
    Function.Injective (fun i => x i ^ 2) →
    ∃ Mb : ℝ, 0 < Mb ∧ (∀ j, ‖spikes x j‖ ≤ Mb) ∧
      ∃ (U : Set ℂ) (f : ℂ → ℂ), U ⊆ invCompl (spikes x) ∧ IsOpen U ∧ IsPreconnected U ∧
        (0 : ℂ) ∈ U ∧ DifferentiableOn ℂ f U ∧ Set.BijOn f U (ball (0 : ℂ) 1) ∧
        f 0 = 0 ∧ deriv f 0 ≠ 0 ∧ ‖deriv f 0‖ < 1

/-- The degree of an algebraic integer equals the number of its distinct complex conjugates
`σ α`, `σ : K →+* ℂ`. -/
theorem natDegree_eq_card {α : K} (hα : IsIntegral ℤ α) :
    (minpoly ℤ α).natDegree = (Finset.univ.image fun σ : K →+* ℂ => σ α).card := by
  classical
  have hint : IsIntegral ℚ α := hα.tower_top
  have hdeg : (minpoly ℤ α).natDegree = (minpoly ℚ α).natDegree := by
    rw [minpoly.isIntegrallyClosed_eq_field_fractions' ℚ hα]
    exact (Polynomial.natDegree_map_eq_of_injective (algebraMap ℤ ℚ).injective_int _).symm
  have hsep : (minpoly ℚ α).Separable := (minpoly.irreducible hint).separable
  have hspl : Splits ((minpoly ℚ α).map (algebraMap ℚ ℂ)) :=
    IsAlgClosed.splits _
  have hcard := Polynomial.card_rootSet_eq_natDegree hsep hspl
  rw [hdeg, ← hcard]
  congr 1
  ext z
  simp only [Set.mem_toFinset, Finset.mem_image, Finset.mem_univ, true_and]
  rw [← NumberField.Embeddings.range_eval_eq_rootSet_minpoly K ℂ α]
  rfl

/-- **Degree halving in the descent branch.** If two conjugates of `α ≠ 0` share a square, the
degree of `α²` is at most half the degree of `α`: squaring is two-to-one on the conjugates,
since the conjugate set is closed under negation (`DescentBranch.exists_neg_embedding`). -/
theorem two_mul_natDegree_sq_le {α : K} (hα : IsIntegral ℤ α) (hα0 : α ≠ 0) {d : ℕ}
    {x : Fin d → ℂ}
    (hmp : (minpoly ℤ α).map (Int.castRingHom ℂ) = ∏ i, (Polynomial.X - Polynomial.C (x i)))
    (hninj : ¬ Function.Injective fun i => x i ^ 2) :
    2 * (minpoly ℤ (α ^ 2)).natDegree ≤ (minpoly ℤ α).natDegree := by
  classical
  have hneg := LeanEval.DescentBranch.exists_neg_embedding hα hmp hninj
  rw [natDegree_eq_card hα, natDegree_eq_card (hα.pow 2)]
  set E := Finset.univ.image fun σ : K →+* ℂ => σ α with hE
  have himg : (Finset.univ.image fun σ : K →+* ℂ => σ (α ^ 2)) = E.image (fun z => z ^ 2) := by
    rw [hE, Finset.image_image]
    rfl
  rw [himg, Finset.card_eq_sum_card_image (fun z : ℂ => z ^ 2) E]
  rw [mul_comm, ← smul_eq_mul]
  refine Finset.card_nsmul_le_sum _ _ _ ?_
  intro y hy
  obtain ⟨z, hz, rfl⟩ := Finset.mem_image.mp hy
  obtain ⟨σ, -, rfl⟩ := Finset.mem_image.mp hz
  obtain ⟨τ, hτ⟩ := hneg σ
  have hσ0 : σ α ≠ 0 := by simpa using hα0
  have hpair : ({σ α, τ α} : Finset ℂ) ⊆ E.filter (fun w => w ^ 2 = (σ α) ^ 2) := by
    intro w hw
    rcases Finset.mem_insert.mp hw with rfl | hw
    · exact Finset.mem_filter.mpr ⟨Finset.mem_image.mpr ⟨σ, Finset.mem_univ _, rfl⟩, rfl⟩
    · rw [Finset.mem_singleton.mp hw]
      refine Finset.mem_filter.mpr ⟨Finset.mem_image.mpr ⟨τ, Finset.mem_univ _, rfl⟩, ?_⟩
      rw [hτ]; ring
  have hne : σ α ≠ τ α := by
    rw [hτ]; intro h
    exact hσ0 (by linear_combination h / 2)
  calc 2 = ({σ α, τ α} : Finset ℂ).card := (Finset.card_pair hne).symm
    _ ≤ _ := Finset.card_le_card hpair

/-- **The doubled bound, from the reciprocal conformal input.** Same conclusion as the frozen
`house_ge_doubled`, assuming `RecipDubininFor` for every element of `K`. The non-reciprocal case
is He's leg; the reciprocal case runs Dimitrov's main chain (vendored) with the reciprocal input;
the descent branch halves the degree. -/
theorem house_ge_doubled_of_recip (hrec : ∀ β : K, RecipDubininFor β) :
    ∀ (n : ℕ) (α : K), (minpoly ℤ α).natDegree = n →
      α ≠ 0 → IsIntegral ℤ α → ¬ IsOfFinOrder α →
      (2 : ℝ) ^ ((1 : ℝ) / (2 * ((minpoly ℤ α).natDegree : ℝ))) ≤ house α := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro α hn hne0 hint hnru
    by_contra hcon
    push_neg at hcon
    -- non-reciprocal: He's leg
    by_cases hnr : (minpoly ℤ α).reverse ≠ minpoly ℤ α ∧ (minpoly ℤ α).reverse ≠ -minpoly ℤ α
    · exact hcon.not_ge
        (GodelMonodromy.SchinzelZassenhaus.house_ge_of_not_reciprocal α hint hne0 hnr.1 hnr.2)
    have hnpos : 0 < n := hn ▸ minpoly.natDegree_pos hint
    obtain ⟨d, x, P₂, P₄, gs, hmp, hP₂, hP₄, hg0, hg2⟩ :=
      LeanEval.AlphaPolys.exists_alpha_data hint
    have hinjZC : Function.Injective (Int.castRingHom ℂ) := fun a b hab => by simpa using hab
    have hdd : d = (minpoly ℤ α).natDegree := by
      have h := congrArg Polynomial.natDegree hmp
      rw [Polynomial.natDegree_map_eq_of_injective hinjZC,
        Polynomial.natDegree_prod _ _ fun i _ => Polynomial.X_sub_C_ne_zero _] at h
      simp only [Polynomial.natDegree_X_sub_C, Finset.sum_const, Finset.card_univ,
        Fintype.card_fin, smul_eq_mul, mul_one] at h
      exact h.symm
    have hd : 0 < d := by rw [hdd]; exact minpoly.natDegree_pos hint
    have hmon2 : P₂.Monic := by
      refine (Function.Injective.monic_map_iff hinjZC).mpr ?_
      rw [hP₂]
      exact monic_prod_X_sub_C (fun i => x i ^ 2) Finset.univ
    have hmon4 : P₄.Monic := by
      refine (Function.Injective.monic_map_iff hinjZC).mpr ?_
      rw [hP₄]
      exact monic_prod_X_sub_C (fun i => x i ^ 4) Finset.univ
    have hdegeq : P₄.natDegree = P₂.natDegree := by
      have h2 : P₂.natDegree = d := by
        rw [← Polynomial.natDegree_map_eq_of_injective hinjZC, hP₂,
          Polynomial.natDegree_prod _ _ fun i _ => Polynomial.X_sub_C_ne_zero _]
        simp only [Polynomial.natDegree_X_sub_C, Finset.sum_const, Finset.card_univ,
          Fintype.card_fin, smul_eq_mul, mul_one]
      have h4 : P₄.natDegree = d := by
        rw [← Polynomial.natDegree_map_eq_of_injective hinjZC, hP₄,
          Polynomial.natDegree_prod _ _ fun i _ => Polynomial.X_sub_C_ne_zero _]
        simp only [Polynomial.natDegree_X_sub_C, Finset.sum_const, Finset.card_univ,
          Fintype.card_fin, smul_eq_mul, mul_one]
      rw [h2, h4]
    by_cases hinj : Function.Injective fun i => x i ^ 2
    · -- main branch: Dimitrov's chain with the reciprocal input
      have hirr := LeanEval.P2Irreducible.irreducible_of_injective hint hd hmp hP₂ hinj
      obtain ⟨Mb, hMb, hbb, U, f, hUsub, hUo, hUcon, hU0, hfd, hbij, hf0, hd0, hc1⟩ :=
        hrec α hne0 hint hnru hnr hcon x hmp hinj
      exact hnru (isOfFinOrder_of_conformal hint hne0 hd hmp hP₂ hP₄ hmon2 hmon4 hdegeq hg0 hg2
        hirr hMb hbb hUsub hUo hUcon hU0 hfd hbij hf0 hd0 hc1)
    · -- descent branch: the degree halves
      set n' : ℕ := (minpoly ℤ (α ^ 2)).natDegree with hn'
      have hhalf : 2 * n' ≤ n := hn ▸ two_mul_natDegree_sq_le hint hne0 hmp hinj
      have hn'pos : 0 < n' := minpoly.natDegree_pos (hint.pow 2)
      have hlt : n' < n := by omega
      have hsq := ih n' hlt (α ^ 2) rfl (pow_ne_zero 2 hne0) (hint.pow 2)
        (fun h => hnru (by
          obtain ⟨k, hk, hpow⟩ := isOfFinOrder_iff_pow_eq_one.mp h
          exact isOfFinOrder_iff_pow_eq_one.mpr ⟨2 * k, by omega, by rw [pow_mul]; exact hpow⟩))
      rw [← hn'] at hsq
      have hnR : (0 : ℝ) < (n : ℝ) / 2 := by
        have : (0 : ℝ) < (n : ℝ) := by exact_mod_cast hnpos
        linarith
      have hexp : (1 : ℝ) / (2 * ((n : ℝ) / 2)) ≤ (1 : ℝ) / (2 * (n' : ℝ)) := by
        have h1 : (2 : ℝ) * (n' : ℝ) ≤ 2 * ((n : ℝ) / 2) := by
          have : (2 : ℝ) * (n' : ℝ) ≤ (n : ℝ) := by exact_mod_cast hhalf
          linarith
        have hpos : (0 : ℝ) < 2 * (n' : ℝ) := by
          have : (0 : ℝ) < (n' : ℝ) := by exact_mod_cast hn'pos
          linarith
        exact one_div_le_one_div_of_le hpos h1
      have hstep : (2 : ℝ) ^ ((1 : ℝ) / (2 * ((n : ℝ) / 2))) ≤ house (α ^ 2) :=
        le_trans (Real.rpow_le_rpow_of_exponent_le (by norm_num) hexp) hsq
      have hfin := LeanEval.Descent.rpow_le_house_of_sq hnR hstep
      have he : (1 : ℝ) / (4 * ((n : ℝ) / 2)) = (1 : ℝ) / (2 * ((minpoly ℤ α).natDegree : ℝ)) := by
        rw [hn]; ring
      rw [he] at hfin
      exact hcon.not_ge hfin

end GodelMonodromy.Assembly
