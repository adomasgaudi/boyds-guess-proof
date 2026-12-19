import NineTrace
import NineTraceExclusion
import GodelMonodromy.BoydClean.Arith.Splitting
import GodelMonodromy.BoydClean.Basic.UnitCircle
import GodelMonodromy.BoydClean.Schur.RootCount
import Mathlib.RingTheory.Trace.Basic
import Mathlib.RingTheory.Polynomial.GaussLemma

namespace BoydClean.BelowRadial

open Polynomial IntermediateField Module
open scoped BigOperators

noncomputable section

private theorem sum_roots_eq_sum_embeddings {F A E : Type*} [Field F] [CharZero F]
    [Field A] [Algebra F A] [Field E] [Algebra F E]
    {a : A} (ha : IsIntegral F a) {M : Type*} [AddCommMonoid M] (g : E → M) :
    (((minpoly F a).aroots E).map g).sum =
      (@Finset.univ _ (fintypeOfAlgHomAdjoinIntegral (K := E) F ha)).sum
        (fun σ : F⟮a⟯ →ₐ[F] E => g (σ (AdjoinSimple.gen F a))) := by
  classical
  let e := algHomAdjoinIntegralEquiv (K := E) F ha
  letI : Fintype (F⟮a⟯ →ₐ[F] E) := fintypeOfAlgHomAdjoinIntegral F ha
  let S := (minpoly F a).aroots E
  have hS : S.Nodup := nodup_roots ((separable_map _).mpr (minpoly.irreducible ha).separable)
  change (S.map g).sum = ∑ σ : F⟮a⟯ →ₐ[F] E, g (σ (AdjoinSimple.gen F a))
  rw [← Multiset.dedup_eq_self.mpr hS, ← Multiset.toFinset_val, ← Finset.sum_eq_multiset_sum]
  letI : Fintype {x // x ∈ S} :=
    Fintype.ofFinset (p := {x : E | x ∈ S}) S.toFinset (fun _ => Multiset.mem_toFinset)
  -- Reindex the distinct complex roots by embeddings of the simple extension.
  rw [Finset.sum_subtype S.toFinset (fun _ => Multiset.mem_toFinset)]
  exact Fintype.sum_equiv e.symm _ _ fun x => by
    rw [algHomAdjoinIntegralEquiv_symm_apply_gen]

private theorem sum_embeddings_tower {F A E : Type*} [Field F] [CharZero F]
    [Field A] [Algebra F A] [Field E] [Algebra F E] [IsAlgClosed E]
    [FiniteDimensional F A] (a : A) {M : Type*} [AddCommMonoid M] (g : E → M) :
    (∑ σ : A →ₐ[F] E, g (σ a)) =
      finrank F⟮a⟯ A •
        (@Finset.univ _ (fintypeOfAlgHomAdjoinIntegral (K := E) F (.of_finite F a))).sum
          (fun σ : F⟮a⟯ →ₐ[F] E => g (σ (AdjoinSimple.gen F a))) := by
  classical
  have : FiniteDimensional F⟮a⟯ A := FiniteDimensional.right F _ _
  letI : Fintype (F⟮a⟯ →ₐ[F] E) := fintypeOfAlgHomAdjoinIntegral F (.of_finite F a)
  rw [Fintype.sum_equiv algHomEquivSigma (fun σ : A →ₐ[F] E => g (σ a))
    (fun σ => g (σ.1 (AdjoinSimple.gen F a))), ← Finset.univ_sigma_univ,
    Finset.sum_sigma, ← Finset.sum_nsmul]
  · refine Finset.sum_congr rfl fun σ _ => ?_
    letI : Algebra F⟮a⟯ E := σ.toRingHom.toAlgebra
    simp_rw [Finset.sum_const, Finset.card_univ, ← AlgHom.card F⟮a⟯ A E]
  · intro σ
    rfl

/-- Every test sum of the signed powers counts each conjugate of the minimal
factor with the same multiplicity. Indicator functions recover the fiber counts. -/
theorem signed_power_sum_eq_nsmul {P : ℤ[X]} (hp : P.Monic)
    (hpi : Irreducible (P.map (algebraMap ℤ ℚ))) {f : ℚ[X]} (hf : f.Monic)
    (hfi : Irreducible f) (η : ℤ) (m : ℕ) {a : ℂ} (ha : a ∈ rts P)
    (hfa : aeval ((η : ℂ) * a ^ m) f = 0) :
    ∃ n : ℕ, 0 < n ∧ ∀ {M : Type} [AddCommMonoid M] (g : ℂ → M),
      ((rts P).map (fun b => g ((η : ℂ) * b ^ m))).sum =
        n • ((f.aroots ℂ).map g).sum := by
  classical
  have haP : aeval a (P.map (algebraMap ℤ ℚ)) = 0 := by
    rw [aeval_map_algebraMap]
    exact (mem_aroots.mp ha).2
  have hai : IsIntegral ℚ a := ⟨_, hp.map _, haP⟩
  have hPmin := minpoly.eq_of_irreducible_of_monic hpi haP (hp.map (algebraMap ℤ ℚ))
  let A := ℚ⟮a⟯
  let aA : A := AdjoinSimple.gen ℚ a
  let bA : A := (η : A) * aA ^ m
  haveI : FiniteDimensional ℚ A := (adjoin.powerBasis hai).finite
  have hb : aeval bA f = 0 := by
    have he : A.val bA = (η : ℂ) * a ^ m := by simp [bA, aA, A, AdjoinSimple.gen]
    apply A.val.injective
    calc
      A.val (aeval bA f) = aeval (A.val bA) f := (aeval_algHom_apply A.val bA f).symm
      _ = A.val 0 := by rw [he, hfa, map_zero]
  have hfmin := minpoly.eq_of_irreducible_of_monic hfi hb hf
  letI : Fintype (A →ₐ[ℚ] ℂ) := fintypeOfAlgHomAdjoinIntegral ℚ hai
  haveI : FiniteDimensional ℚ⟮bA⟯ A := FiniteDimensional.right ℚ _ _
  refine ⟨finrank ℚ⟮bA⟯ A, Module.finrank_pos, ?_⟩
  intro M _ g
  have hroots : (minpoly ℚ a).aroots ℂ = rts P := by
    rw [← hPmin, rts, aroots_def, aroots_def, Polynomial.map_map]
    congr 2
  have hsource := sum_roots_eq_sum_embeddings hai (fun b => g ((η : ℂ) * b ^ m))
  have htarget := sum_roots_eq_sum_embeddings (IsIntegral.of_finite ℚ bA) g
  rw [hroots] at hsource
  rw [← hfmin] at htarget
  rw [hsource, htarget, ← sum_embeddings_tower (F := ℚ) bA g]
  exact Finset.sum_congr (by ext; simp) fun σ _ => by simp [bA, aA]

/-- The entire powered root multiset consists of a positive number of copies
of the root multiset of the monic irreducible factor. -/
theorem signed_powers_eq_nsmul {P : ℤ[X]} (hp : P.Monic)
    (hpi : Irreducible (P.map (algebraMap ℤ ℚ))) {f : ℚ[X]} (hf : f.Monic)
    (hfi : Irreducible f) (η : ℤ) (m : ℕ) {a : ℂ} (ha : a ∈ rts P)
    (hfa : aeval ((η : ℂ) * a ^ m) f = 0) :
    ∃ n : ℕ, 0 < n ∧ (rts P).map (fun b => (η : ℂ) * b ^ m) = n • f.aroots ℂ := by
  classical
  obtain ⟨n, hn, hsum⟩ := signed_power_sum_eq_nsmul hp hpi hf hfi η m ha hfa
  refine ⟨n, hn, Multiset.ext.mpr fun z => ?_⟩
  have hcount (s : Multiset ℂ) :
      (s.map (fun b => if b = z then (1 : ℕ) else 0)).sum = s.count z := by
    induction s using Multiset.induction_on with
    | empty => simp
    | cons b s ih =>
      by_cases h : b = z <;> simp [h, Ne.symm, ih, add_comm]
  rw [← hcount, Multiset.count_nsmul, ← hcount, Multiset.map_map]
  simpa [Function.comp_def, nsmul_eq_mul] using
    hsum (fun b => if b = z then (1 : ℕ) else 0)

/-- Equal direct and reciprocal traces of a signed-power factor force
the normalized mismatch trace to vanish. -/
theorem mismatch_eq_zero_of_equal_traces {P : ℤ[X]} (hp : P.Monic)
    (hpi : Irreducible (P.map (algebraMap ℤ ℚ))) (hunit : IsUnit (P.coeff 0))
    {f : ℚ[X]} (hf : f.Monic) (hfi : Irreducible f) {η : ℤ}
    (hη : η = 1 ∨ η = -1) {m : ℕ} (hm : 0 < m) {a : ℂ} (ha : a ∈ rts P)
    (hfa : aeval ((η : ℂ) * a ^ m) f = 0)
    (htrace : (f.aroots ℂ).sum = ((f.aroots ℂ).map Inv.inv).sum) :
    skewTrace P m / (m : ℝ) = 0 := by
  obtain ⟨n, _, hn⟩ := signed_power_sum_eq_nsmul hp hpi hf hfi η m ha hfa
  have hdirect := hn id
  rw [Multiset.map_id] at hdirect
  have h := hdirect.trans ((congrArg (n • ·) htrace).trans (hn Inv.inv).symm)
  have hsign (b : ℂ) : ((η : ℂ) * b ^ m) - ((η : ℂ) * b ^ m)⁻¹ =
      (η : ℂ) * (b ^ m - b⁻¹ ^ m) := by
    rcases hη with rfl | rfl <;> simp [inv_pow] <;> ring
  have hskew : (η : ℂ) * skewPowerSum (rts P) m = 0 := by
    rw [skewPowerSum, ← Multiset.sum_map_mul_left]
    simp only [← hsign, Multiset.sum_map_sub]
    exact sub_eq_zero.mpr h
  have hη0 : (η : ℂ) ≠ 0 := by rcases hη with rfl | rfl <;> norm_num
  have hz : (skewTrace P m : ℂ) = 0 := by
    rw [skewTrace_eq_skewPowerSum hp hunit hm]
    exact (mul_eq_zero.mp hskew).resolve_left hη0
  exact div_eq_zero_iff.mpr (Or.inl (by exact_mod_cast hz))

/-- Every monic irreducible factor of a signed power of an algebraic unit
has constant term ±1. The repeated conjugates preserve the unit norm. -/
theorem signed_factor_coeff_zero {P : ℤ[X]} (hp : P.Monic)
    (hpi : Irreducible (P.map (algebraMap ℤ ℚ))) (hunit : IsUnit (P.coeff 0))
    {f : ℚ[X]} (hf : f.Monic) (hfi : Irreducible f) {η : ℤ}
    (hη : η = 1 ∨ η = -1) (m : ℕ) {a : ℂ} (ha : a ∈ rts P)
    (hfa : aeval ((η : ℂ) * a ^ m) f = 0) : f.coeff 0 = 1 ∨ f.coeff 0 = -1 := by
  have haP : aeval a (P.map (algebraMap ℤ ℚ)) = 0 := by
    rw [aeval_map_algebraMap]
    exact (mem_aroots.mp ha).2
  have hfa' : aeval ((algebraMap ℚ ℂ (η : ℚ)) * a ^ m) f = 0 := by
    simpa [map_intCast] using hfa
  have hnonzero (b : ℂ) (hb : b ∈ f.aroots ℂ) : ‖b‖ ≠ 0 := by
    obtain ⟨a', ha'P, ha'b⟩ := NineTrace.signed_conjugate_lifts
      (hp.map (algebraMap ℤ ℚ)) hf hfi (η : ℚ) m haP hfa' (mem_aroots.mp hb).2
    rw [aeval_map_algebraMap] at ha'P
    have ha' := root_ne_zero hunit.ne_zero (mem_aroots.mpr ⟨hp.ne_zero, ha'P⟩)
    rw [← ha'b, map_intCast, norm_ne_zero_iff]
    rcases hη with rfl | rfl <;> simpa using pow_ne_zero m ha'
  obtain ⟨n, hn, hsum⟩ := signed_power_sum_eq_nsmul hp hpi hf hfi η m ha hfa
  have hp1 : ((rts P).map (fun b => ‖b‖)).prod = 1 :=
    (abs_coeff_zero_eq_prod hp).symm.trans (abs_coeff_zero_eq_one hunit)
  have hlogP : ((rts P).map (fun b => Real.log ‖b‖)).sum = 0 := by
    rw [show (fun b : ℂ => Real.log ‖b‖) = Real.log ∘ (fun b : ℂ => ‖b‖) from rfl,
      ← Multiset.map_map]
    rw [sum_log_eq_log_prod, hp1, Real.log_one]
    intro b hb
    obtain ⟨z, hz, rfl⟩ := Multiset.mem_map.mp hb
    exact norm_pos_iff.mpr (root_ne_zero hunit.ne_zero hz)
  have h := hsum (fun b => Real.log ‖b‖)
  have hnorm (b : ℂ) : ‖(η : ℂ) * b ^ m‖ = ‖b‖ ^ m := by
    rcases hη with rfl | rfl <;> simp [norm_pow]
  simp only [hnorm, Real.log_pow, Multiset.sum_map_mul_left, Function.comp_def] at h
  rw [hlogP, mul_zero] at h
  have hnR : (0 : ℝ) < n := by exact_mod_cast hn
  have hlogF : ((f.aroots ℂ).map (fun b => Real.log ‖b‖)).sum = 0 :=
    (mul_eq_zero.mp (by simpa only [nsmul_eq_mul] using h.symm)).resolve_left hnR.ne'
  have hfpos : ∀ x ∈ (f.aroots ℂ).map (fun b => ‖b‖), 0 < x := by
    intro x hx
    obtain ⟨b, hb, rfl⟩ := Multiset.mem_map.mp hx
    exact lt_of_le_of_ne (norm_nonneg _) (hnonzero b hb).symm
  have hprod : ((f.aroots ℂ).map (fun b => ‖b‖)).prod = 1 := by
    have hlog := sum_log_eq_log_prod _ hfpos
    rw [Multiset.map_map] at hlog
    change ((f.aroots ℂ).map (fun b => Real.log ‖b‖)).sum = _ at hlog
    calc
      _ = Real.exp (Real.log (((f.aroots ℂ).map (fun b => ‖b‖)).prod)) :=
        (Real.exp_log (Multiset.prod_pos hfpos)).symm
      _ = 1 := by rw [← hlog, hlogF, Real.exp_zero]
  have hsplit : (f.map (algebraMap ℚ ℂ)).Splits := IsAlgClosed.splits _
  have hcoeff := congrArg (fun z : ℂ => ‖z‖)
    (hsplit.coeff_zero_eq_prod_roots_of_monic (hf.map (algebraMap ℚ ℂ)))
  simp only [coeff_map, map_ratCast, norm_mul, norm_pow, norm_neg, norm_one, one_pow, one_mul,
    Multiset.norm_prod, ← aroots_def, hprod] at hcoeff
  have habs : |(f.coeff 0 : ℝ)| = 1 := by
    change ‖(f.coeff 0 : ℂ)‖ = 1 at hcoeff
    simpa only [Complex.norm_ratCast] using hcoeff
  rcases eq_or_eq_neg_of_abs_eq habs with h | h
  · exact Or.inl (by exact_mod_cast h)
  · exact Or.inr (by exact_mod_cast h)

/-- A factor certificate covers every possible auxiliary zero. The open
upper endpoint allows equality in the degree test at the row boundary. -/
def ExcludedFactor (f : ℚ[X]) (C U : ℝ) (openUpper : Bool) : Prop :=
  (f.natDegree : ℝ) * U < 1 ∨
    (openUpper = true ∧ (f.natDegree : ℝ) * U ≤ 1) ∨
    (f.aroots ℂ).sum = ((f.aroots ℂ).map Inv.inv).sum ∨
    (∃ b : ℂ, aeval b f = 0 ∧ Real.exp (C * U) < ‖b‖) ∨
    (∃ b : ℂ, aeval b f = 0 ∧ ‖b‖ = 1) ∨
    (f.coeff 0 ≠ 1 ∧ f.coeff 0 ≠ -1)

structure RowExclusionCertificate (Q : ℤ[X]) (C U : ℝ) (openUpper : Bool) : Prop where
  factor : ∀ β : ℂ, aeval β Q = 0 →
    ∃ f : ℚ[X], f.Monic ∧ Irreducible f ∧ aeval β f = 0 ∧ ExcludedFactor f C U openUpper

theorem signed_factor_ne_zero {P : ℤ[X]} (hP : NonReciprocalUnit P)
    {C U : ℝ} {openUpper : Bool} (hC : 0 < C)
    (hu : (firstIndex P : ℝ) / P.natDegree ≤ U)
    (huOpen : openUpper = true → (firstIndex P : ℝ) / P.natDegree < U)
    (hr : ∀ a ∈ rts P, ‖a‖ ≤ Real.exp (C / P.natDegree))
    {η : ℤ} (hη : η = 1 ∨ η = -1) {f : ℚ[X]} (hf : f.Monic) (hfi : Irreducible f)
    (hcase : ExcludedFactor f C U openUpper) :
    ∀ a ∈ rts P, aeval ((η : ℂ) * a ^ firstIndex P) f ≠ 0 := by
  let m := firstIndex P
  have hm : 0 < m := hP.one_le_firstIndex
  have hd : (0 : ℝ) < P.natDegree := by exact_mod_cast hP.admissible.natDegree_pos
  have hp := hP.admissible.monic
  have hpi := (hp.irreducible_iff_irreducible_map_fraction_map (K := ℚ)).mp
    hP.admissible.irred
  have hr' (a) (ha : a ∈ rts P) : ‖a‖ ^ m ≤ Real.exp (C * U) := calc
    _ ≤ Real.exp (C / P.natDegree) ^ m := pow_le_pow_left₀ (norm_nonneg _) (hr a ha) _
    _ = Real.exp (C * ((m : ℝ) / P.natDegree)) := by rw [← Real.exp_nat_mul]; congr 1; ring
    _ ≤ _ := Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left hu hC.le)
  have hdeg (e : ℕ) (he : (e : ℝ) * ((m : ℝ) / P.natDegree) < 1) :
      e * m < P.natDegree := by
    have h := (div_lt_iff₀ hd).mp (by rwa [← mul_div_assoc] at he)
    exact_mod_cast (by simpa only [one_mul] using h : (e : ℝ) * m < P.natDegree)
  intro a ha hfa
  have finish (h : f.natDegree * m < P.natDegree ∨
      ∃ b : ℂ, aeval b f = 0 ∧ (Real.exp (C * U) < ‖b‖ ∨ ‖b‖ = 1)) : False := by
    have haP : aeval a (P.map (algebraMap ℤ ℚ)) = 0 := by
      rw [aeval_map_algebraMap]
      exact (mem_aroots.mp ha).2
    have hfa' : aeval ((algebraMap ℚ ℂ (η : ℚ)) * a ^ m) f = 0 := by
      simpa [map_intCast] using hfa
    rcases h with hsmall | ⟨b, hb, hbad⟩
    · have hηQ : (η : ℚ) ≠ 0 := by rcases hη with rfl | rfl <;> norm_num
      have hdvd := NineTrace.degree_le_mul_of_signed_root hpi hf.ne_zero hηQ hm haP hfa'
      rw [hp.natDegree_map] at hdvd
      exact hsmall.not_ge hdvd
    · obtain ⟨a', ha'P, ha'b⟩ := NineTrace.signed_conjugate_lifts
        (hp.map (algebraMap ℤ ℚ)) hf hfi (η : ℚ) m haP hfa' hb
      rw [aeval_map_algebraMap] at ha'P
      have ha' : a' ∈ rts P := mem_aroots.mpr ⟨hp.ne_zero, ha'P⟩
      have hbn : ‖b‖ = ‖a'‖ ^ m := by
        rw [← ha'b, map_intCast]
        rcases hη with rfl | rfl <;> simp [norm_pow]
      rcases hbad with hlarge | hone
      · exact hlarge.not_ge (hbn.le.trans (hr' a' ha'))
      · exact hP.toCircleFreeUnit.noCircle a' ha'
          ((pow_eq_one_iff_of_nonneg (norm_nonneg _) hm.ne').mp (hbn.symm.trans hone))
  unfold ExcludedFactor at hcase
  rcases hcase with h | ⟨hopen, h⟩ | heq | ⟨b, hb, h⟩ | ⟨b, hb, h⟩ | h
  · exact finish (Or.inl (hdeg _ ((mul_le_mul_of_nonneg_left hu (Nat.cast_nonneg _)).trans_lt h)))
  · by_cases he : f.natDegree = 0
    · exact finish (Or.inl (by simpa [he] using hP.admissible.natDegree_pos))
    · exact finish (Or.inl (hdeg _
        ((mul_lt_mul_of_pos_left (huOpen hopen) (by exact_mod_cast Nat.pos_of_ne_zero he)).trans_le h)))
  · have hz := mismatch_eq_zero_of_equal_traces hp hpi hP.unit hf hfi hη hm ha hfa heq
    have hmR : (0 : ℝ) < m := by exact_mod_cast hm
    have hnonzero := firstIndex_le_abs_skewTrace hp hP.unit hP.notReciprocal
    have hzero := (div_eq_zero_iff.mp hz).resolve_right hmR.ne'
    change skewTrace P (firstIndex P) = 0 at hzero
    simp only [hzero, abs_zero] at hnonzero
    exact hmR.not_ge hnonzero
  · exact finish (Or.inr ⟨b, hb, Or.inl h⟩)
  · exact finish (Or.inr ⟨b, hb, Or.inr h⟩)
  · exact (signed_factor_coeff_zero hp hpi hP.unit hf hfi hη m ha hfa).elim h.1 h.2

theorem signed_eval_ne_zero_of_row {P Q : ℤ[X]} (hP : NonReciprocalUnit P)
    {C U : ℝ} {openUpper : Bool} (hC : 0 < C)
    (hu : (firstIndex P : ℝ) / P.natDegree ≤ U)
    (huOpen : openUpper = true → (firstIndex P : ℝ) / P.natDegree < U)
    (hr : ∀ a ∈ rts P, ‖a‖ ≤ Real.exp (C / P.natDegree))
    (cert : RowExclusionCertificate Q C U openUpper)
    {η : ℤ} (hη : η = 1 ∨ η = -1) :
    ∀ a ∈ rts P, NineTrace.evalAux Q ((η : ℂ) * a ^ firstIndex P) ≠ 0 := by
  intro a ha hQ
  have hQ' : aeval ((η : ℂ) * a ^ firstIndex P) Q = 0 := by
    simpa [NineTrace.evalAux, aeval_def, eval_map] using hQ
  obtain ⟨f, hf, hfi, hfa, hcase⟩ := cert.factor _ hQ'
  exact signed_factor_ne_zero hP hC hu huOpen hr hη hf hfi hcase a ha hfa

/-- A positive-leading primitive integral polynomial that is irreducible
over ℚ and vanishes at an algebraic integer is monic. -/
theorem monic_of_primitive_integral_root {f : ℤ[X]} (hprim : f.IsPrimitive)
    (hlead : 0 < f.leadingCoeff) (hfirr : Irreducible (f.map (algebraMap ℤ ℚ)))
    {z : ℂ} (hz : IsIntegral ℤ z) (hfz : aeval z f = 0) : f.Monic := by
  have hr : aeval z (f.map (algebraMap ℤ ℚ)) = 0 := by rwa [aeval_map_algebraMap]
  have hm : aeval z ((minpoly ℤ z).map (algebraMap ℤ ℚ)) = 0 := by
    rw [aeval_map_algebraMap, minpoly.aeval]
  obtain ⟨g, hg⟩ := hprim.dvd_of_fraction_map_dvd_fraction_map
    ((hfirr.dvd_iff_aeval_eq_zero hr).mp hm)
  have h := (minpoly.monic hz).leadingCoeff
  rw [hg, leadingCoeff_mul] at h
  have hu : IsUnit (f.leadingCoeff * g.leadingCoeff) := h ▸ isUnit_one
  rcases Int.isUnit_iff.mp (isUnit_of_mul_isUnit_left hu) with he | he
  · exact he
  · rw [he] at hlead
    omega

theorem equal_traces_of_coefficients {f : ℤ[X]} (hf : f.Monic) (hd : 0 < f.natDegree)
    (hc : f.coeff 0 ≠ 0) (he : f.coeff (f.natDegree - 1) * f.coeff 0 = f.coeff 1) :
    ((f.map (algebraMap ℤ ℚ)).aroots ℂ).sum =
      (((f.map (algebraMap ℤ ℚ)).aroots ℂ).map Inv.inv).sum := by
  let F := f.map (algebraMap ℤ ℂ)
  let G := f.map (algebraMap ℤ ℝ)
  have hF : F.Monic := hf.map _
  have hF0 : F.coeff 0 ≠ 0 := by simpa [F] using hc
  have hG0 : G.coeff 0 ≠ 0 := by simpa [G] using hc
  have hFd : F.natDegree = f.natDegree := hf.natDegree_map _
  have hrev : F.reverse.roots = F.roots.map Inv.inv := by
    have hG : G.map (algebraMap ℝ ℂ) = F := by
      dsimp [G, F]
      rw [Polynomial.map_map]
      congr 1
    have h := complexRoots_reverse hG0
    change (G.reverse.map (algebraMap ℝ ℂ)).roots = (G.map (algebraMap ℝ ℂ)).roots.map Inv.inv at h
    rwa [← reverse_map_of_injective _ (algebraMap ℝ ℂ).injective, hG] at h
  have h₁ := (IsAlgClosed.splits F).nextCoeff_eq_neg_sum_roots_of_monic hF
  have h₂ := (IsAlgClosed.splits F.reverse).nextCoeff_eq_neg_sum_roots_mul_leadingCoeff
  have hrd := natDegree_reverse_of_coeff_zero_ne_zero hF0
  rw [nextCoeff_of_natDegree_pos (by rwa [hFd])] at h₁
  rw [nextCoeff_of_natDegree_pos (by rwa [hrd, hFd]), hrd, coeff_reverse,
    revAt_le (Nat.sub_le _ _), show F.natDegree - (F.natDegree - 1) = 1 by omega,
    reverse_leadingCoeff, trailingCoeff, natTrailingDegree_eq_zero.mpr (Or.inr hF0)] at h₂
  have he' : (F.coeff (F.natDegree - 1)) * F.coeff 0 = F.coeff 1 := by
    rw [hFd]
    simpa [F] using congrArg (algebraMap ℤ ℂ) he
  rw [h₁, h₂] at he'
  have hsum : F.roots.sum = F.reverse.roots.sum := by
    apply mul_right_cancel₀ hF0
    linear_combination -he'
  have hmap : (f.map (algebraMap ℤ ℚ)).aroots ℂ = F.roots := by
    rw [aroots_def, Polynomial.map_map]
    dsimp [F]
    congr 2
  rw [hmap, ← hrev, hsum]

end
end BoydClean.BelowRadial

#print axioms BoydClean.BelowRadial.signed_power_sum_eq_nsmul
#print axioms BoydClean.BelowRadial.signed_powers_eq_nsmul
#print axioms BoydClean.BelowRadial.mismatch_eq_zero_of_equal_traces
#print axioms BoydClean.BelowRadial.signed_factor_coeff_zero
#print axioms BoydClean.BelowRadial.signed_eval_ne_zero_of_row
#print axioms BoydClean.BelowRadial.monic_of_primitive_integral_root
#print axioms BoydClean.BelowRadial.equal_traces_of_coefficients
