import Mathlib

/-!
# T1: `εP − P*` has at least `|d − 2k|` distinct roots on the unit circle

AI-only (Lean team member T1, 12 Dec 2026), unrefereed.  New file; edits nothing; imports only Mathlib.

This is the analytic input of the index lemma (BOYD-F.md Lemma 2, `BoydF345A.S0Index.index_lemma`):

**Theorem** (`circle_roots`).  Let `P ∈ ℤ[X]` be monic of degree `d`, `P(0) ≠ 0`, with no complex root of modulus
`1`, and `k` roots (with multiplicity) of modulus `< 1`.  Let `ε ∈ ℤ`, `ε² = 1`, and `P* = X^d P(1/X)`.  Then there
is a set `T` of `|d − 2k|` distinct complex numbers of modulus `1` with `ε P(z) = P*(z)` for every `z ∈ T`.

Proof (no argument principle).  On `|z| = 1` write each linear factor as
`z − a = z (1 − a z̄)` (`|a| < 1`) or `z − a = (−a)(1 − z/a)` (`|a| > 1`); the second factors have positive real
part, so their arguments `Arg` are continuous along the circle.  Hence, for `z = e^{it}`,
`P(z) = z^k C r e^{iA(t)}` with `C = ∏_{|a|>1} (−a)`, `r ≥ 0` and `A` continuous and `2π`-periodic.  Since `P` has
real coefficients, `P*(z) = z^d conj P(z)`, and `εP(z) = P*(z)` holds as soon as
`ψ(t) = c₀ + (2k − d) t + 2 A(t) ∈ 2πℤ`, where `ε C² = |C|² e^{i c₀}`.  As `ψ(2π) − ψ(0) = 2π(2k − d)`, the
intermediate value theorem gives `|d − 2k|` distinct `t ∈ (0, 2π]` with `ψ(t) ∈ 2πℤ`.
-/

namespace BoydTeam.T1

open Polynomial Complex
open scoped Real

noncomputable section

/-! ## 1. Counting crossings of a lattice with the intermediate value theorem -/

theorem ivt_count_nat (ψ : ℝ → ℝ) (hψ : Continuous ψ) {L c : ℝ} (hL : 0 ≤ L) (hc : 0 < c) (N : ℕ)
    (hN : ψ L = ψ 0 + c * N) :
    ∃ T : Finset ℝ, T.card = N ∧ ∀ t ∈ T, t ∈ Set.Ioc 0 L ∧ ∃ n : ℤ, ψ t = c * n := by
  set j0 : ℤ := ⌊ψ 0 / c⌋
  have hj0 : (j0 : ℝ) ≤ ψ 0 / c := Int.floor_le _
  have hj1 : ψ 0 / c < j0 + 1 := Int.lt_floor_add_one _
  have hcj0 : c * j0 ≤ ψ 0 := by rw [le_div_iff₀ hc] at hj0; linarith
  have hcj1 : ψ 0 < c * (j0 + 1) := by rw [div_lt_iff₀ hc] at hj1; linarith
  have hex : ∀ i : ℕ, i < N → ∃ t, t ∈ Set.Ioc 0 L ∧ ψ t = c * ((j0 + 1 + i : ℤ) : ℝ) := by
    intro i hi
    have hi0 : (0 : ℝ) ≤ i := Nat.cast_nonneg i
    have hiN : (i : ℝ) + 1 ≤ N := by exact_mod_cast hi
    have hlo : ψ 0 < c * ((j0 + 1 + i : ℤ) : ℝ) := by
      push_cast; nlinarith
    have hhi : c * ((j0 + 1 + i : ℤ) : ℝ) ≤ ψ L := by
      push_cast; rw [hN]; nlinarith
    obtain ⟨t, ht, hψt⟩ := intermediate_value_Icc hL hψ.continuousOn ⟨hlo.le, hhi⟩
    refine ⟨t, ⟨?_, ht.2⟩, hψt⟩
    rcases eq_or_lt_of_le ht.1 with h | h
    · rw [← h] at hψt; linarith
    · exact h
  choose! f hf using hex
  refine ⟨(Finset.range N).image f, ?_, ?_⟩
  · rw [Finset.card_image_of_injOn, Finset.card_range]
    intro i hi i' hi' h
    have h1 := (hf i (by simpa using hi)).2
    have h2 := (hf i' (by simpa using hi')).2
    have h3 := h1.symm.trans ((congrArg ψ h).trans h2)
    have h4 : ((j0 + 1 + i : ℤ) : ℝ) = ((j0 + 1 + i' : ℤ) : ℝ) := mul_left_cancel₀ hc.ne' h3
    have h5 : (j0 + 1 + i : ℤ) = j0 + 1 + i' := Int.cast_injective h4
    omega
  · intro t ht
    obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp ht
    obtain ⟨h1, h2⟩ := hf i (by simpa using hi)
    exact ⟨h1, _, h2⟩

theorem ivt_count (ψ : ℝ → ℝ) (hψ : Continuous ψ) {L c : ℝ} (hL : 0 ≤ L) (hc : 0 < c) (N : ℤ)
    (hN : ψ L = ψ 0 + c * N) :
    ∃ T : Finset ℝ, T.card = N.natAbs ∧ ∀ t ∈ T, t ∈ Set.Ioc 0 L ∧ ∃ n : ℤ, ψ t = c * n := by
  rcases le_or_gt 0 N with h | h
  · have e : ((N.natAbs : ℕ) : ℤ) = N := by omega
    have e' : ((N.natAbs : ℕ) : ℝ) = (N : ℝ) := by rw [← Int.cast_natCast, e]
    exact ivt_count_nat ψ hψ hL hc N.natAbs (by rw [e', hN])
  · have e : ((N.natAbs : ℕ) : ℤ) = -N := by omega
    have e' : ((N.natAbs : ℕ) : ℝ) = -(N : ℝ) := by rw [← Int.cast_natCast, e, Int.cast_neg]
    obtain ⟨T, hT, hT'⟩ := ivt_count_nat (fun t => -ψ t) hψ.neg hL hc N.natAbs (by
      show -ψ L = -ψ 0 + c * ((N.natAbs : ℕ) : ℝ)
      rw [e', hN]; ring)
    refine ⟨T, hT, fun t ht => ⟨(hT' t ht).1, ?_⟩⟩
    obtain ⟨n, hn⟩ := (hT' t ht).2
    exact ⟨-n, by push_cast; linarith⟩

/-! ## 2. The circle map `t ↦ e^{it}` is injective on `(0, 2π]` -/

theorem exp_inj_Ioc {t s : ℝ} (ht : t ∈ Set.Ioc 0 (2 * π)) (hs : s ∈ Set.Ioc 0 (2 * π))
    (h : exp (t * I) = exp (s * I)) : t = s := by
  obtain ⟨n, hn⟩ := exp_eq_exp_iff_exists_int.mp h
  have him := congrArg Complex.im hn
  simp at him
  have hpi := Real.pi_pos
  obtain ⟨ht0, ht1⟩ := ht
  obtain ⟨hs0, hs1⟩ := hs
  rcases lt_trichotomy n 0 with hn0 | hn0 | hn0
  · have : (n : ℝ) ≤ -1 := by exact_mod_cast Int.le_sub_one_of_lt hn0
    nlinarith
  · subst hn0; simpa using him
  · have : (1 : ℝ) ≤ n := by exact_mod_cast hn0
    nlinarith

/-! ## 3. Products in polar form -/

theorem prod_polar (s : Multiset ℂ) :
    s.prod = (((s.map (fun w => ‖w‖)).prod : ℝ) : ℂ) * exp (((s.map arg).sum : ℝ) * I) := by
  induction s using Multiset.induction_on with
  | empty => simp
  | cons a s ih =>
    rw [Multiset.prod_cons, ih, Multiset.map_cons, Multiset.map_cons, Multiset.prod_cons,
      Multiset.sum_cons]
    conv_lhs => rw [← norm_mul_exp_arg_mul_I a]
    push_cast
    rw [add_mul, exp_add]
    ring

/-! ## 4. The main algebraic step on the circle -/

/-- If `p = z^k C r e^{iA}` with `z = e^{it}`, `ε C² = |C|² e^{ic₀}` and `c₀ + (2k − d)t + 2A ∈ 2πℤ`,
then `ε p = z^d conj p`. -/
theorem key_alg (t A r c0 : ℝ) (C ε : ℂ) (k d : ℕ) (hC : C ≠ 0)
    (hc0 : ε * C ^ 2 = ((‖C‖ ^ 2 : ℝ) : ℂ) * exp (c0 * I))
    (hψ : exp (((c0 + (2 * k - d) * t + 2 * A : ℝ) : ℂ) * I) = 1) :
    ε * (exp (t * I) ^ k * C * r * exp (A * I))
      = exp (t * I) ^ d * (starRingEnd ℂ) (exp (t * I) ^ k * C * r * exp (A * I)) := by
  apply mul_left_cancel₀ hC
  have hCC : C * (starRingEnd ℂ) C = ((‖C‖ ^ 2 : ℝ) : ℂ) := by
    rw [Complex.mul_conj, Complex.normSq_eq_norm_sq]
  have hconj : ∀ x : ℝ, (starRingEnd ℂ) (exp (x * I)) = exp (-x * I) := by
    intro x
    rw [← exp_conj]; congr 1; simp [conj_ofReal]
  simp only [map_mul, map_pow, conj_ofReal, hconj]
  have e1 : C * (ε * (exp (t * I) ^ k * C * r * exp (A * I)))
      = (ε * C ^ 2) * r * (exp (t * I) ^ k * exp (A * I)) := by ring
  have e2 : C * (exp (t * I) ^ d * (exp (-t * I) ^ k * (starRingEnd ℂ) C * r * exp (-A * I)))
      = (C * (starRingEnd ℂ) C) * r * (exp (t * I) ^ d * exp (-t * I) ^ k * exp (-A * I)) := by ring
  rw [e1, e2, hc0, hCC]
  have e3 : exp (c0 * I) * (exp (t * I) ^ k * exp (A * I))
      = exp (t * I) ^ d * exp (-t * I) ^ k * exp (-A * I)
        * exp (((c0 + (2 * k - d) * t + 2 * A : ℝ) : ℂ) * I) := by
    rw [← exp_nat_mul, ← exp_nat_mul, ← exp_nat_mul, ← exp_add, ← exp_add, ← exp_add, ← exp_add,
      ← exp_add]
    congr 1
    push_cast
    ring
  rw [hψ, mul_one] at e3
  linear_combination ((‖C‖ ^ 2 : ℝ) : ℂ) * (r : ℂ) * e3

/-! ## 5. The reversal on the circle -/

/-- `P*(z) = z^d conj(P(z))` for `|z| = 1` (`P` has real coefficients). -/
theorem aeval_reverse_circle (P : ℤ[X]) {z : ℂ} (hz : ‖z‖ = 1) :
    aeval z P.reverse = z ^ P.natDegree * (starRingEnd ℂ) (aeval z P) := by
  have hz0 : z ≠ 0 := by intro h; rw [h, norm_zero] at hz; exact zero_ne_one hz
  have hinv : (starRingEnd ℂ) z = z⁻¹ := by
    rw [Complex.inv_def, Complex.normSq_eq_norm_sq, hz]; simp
  have hc : (starRingEnd ℂ) (aeval z P) = aeval ((starRingEnd ℂ) z) P :=
    (aeval_algHom_apply ((starRingEnd ℂ).toIntAlgHom) z P).symm
  rw [hc, hinv]
  let _ : Invertible z⁻¹ := invertibleOfNonzero (inv_ne_zero hz0)
  have key := eval₂_reverse_mul_pow (algebraMap ℤ ℂ) z⁻¹ P
  rw [invOf_eq_inv, inv_inv] at key
  rw [aeval_def, aeval_def, ← key, mul_left_comm, ← mul_pow, mul_inv_cancel₀ hz0, one_pow, mul_one]

/-! ## 6. The main theorem -/

theorem norm_exp_I (t : ℝ) : ‖exp (t * I)‖ = 1 := Complex.norm_exp_ofReal_mul_I t

/-- **Roots of `εP − P*` on the unit circle.**  `P ∈ ℤ[X]` monic, `P(0) ≠ 0`, no root of modulus `1`, `k` roots
of modulus `< 1`, `ε = ±1`: there are `|d − 2k|` distinct `z` with `|z| = 1` and `ε P(z) = P*(z)`. -/
theorem circle_roots {P : ℤ[X]} (hm : P.Monic) (hc0 : P.coeff 0 ≠ 0)
    (hnu : ∀ β ∈ P.aroots ℂ, ‖β‖ ≠ 1) (ε : ℤ) (hε : ε = 1 ∨ ε = -1) :
    ∃ T : Finset ℂ, T.card = ((P.natDegree : ℤ) -
        2 * (Multiset.card ((P.aroots ℂ).filter (fun β => ‖β‖ < 1)) : ℤ)).natAbs ∧
      ∀ z ∈ T, ‖z‖ = 1 ∧ (ε : ℂ) * aeval z P = aeval z P.reverse := by
  classical
  set R := P.aroots ℂ with hR
  set d := P.natDegree with hd
  set Rin := R.filter (fun β => ‖β‖ < 1) with hRin
  set Rout := R.filter (fun β => ¬ ‖β‖ < 1) with hRout
  set k := Multiset.card Rin with hk
  have hsplit : (P.map (algebraMap ℤ ℂ)).Splits := IsAlgClosed.splits _
  have hmon : (P.map (algebraMap ℤ ℂ)).Monic := hm.map _
  -- roots are nonzero; outside roots have modulus > 1
  have hR0 : ∀ a ∈ R, a ≠ 0 := by
    intro a ha h
    have h1 := (mem_aroots.mp ha).2
    rw [h, aeval_def, eval₂_at_zero] at h1
    exact hc0 (by simpa using h1)
  have hout : ∀ a ∈ Rout, 1 < ‖a‖ := by
    intro a ha
    obtain ⟨haR, hlt⟩ := Multiset.mem_filter.mp ha
    exact lt_of_le_of_ne (not_lt.mp hlt) (Ne.symm (hnu a haR))
  have hin : ∀ a ∈ Rin, ‖a‖ < 1 := fun a ha => (Multiset.mem_filter.mp ha).2
  -- the constant `C`
  set C : ℂ := (Rout.map (fun a => -a)).prod with hCdef
  have hC : C ≠ 0 := by
    apply Multiset.prod_ne_zero
    intro h0
    obtain ⟨a, ha, h⟩ := Multiset.mem_map.mp h0
    exact hR0 a (Multiset.mem_of_mem_filter ha) (neg_eq_zero.mp h)
  -- the factors with positive real part, and the argument sum
  let A : ℂ → ℝ := fun z => (Rin.map (fun a => arg (1 - a * (starRingEnd ℂ) z))).sum +
    (Rout.map (fun a => arg (1 - z / a))).sum
  let W : ℂ → Multiset ℂ := fun z => Rin.map (fun a => 1 - a * (starRingEnd ℂ) z) +
    Rout.map (fun a => 1 - z / a)
  have hWarg : ∀ z, ((W z).map arg).sum = A z := by
    intro z
    simp only [W, A, Multiset.map_add, Multiset.sum_add, Multiset.map_map, Function.comp_def]
  -- factorisation on the circle
  have hfac : ∀ z : ℂ, ‖z‖ = 1 → aeval z P = z ^ k * C * (W z).prod := by
    intro z hz
    have hzz : z * (starRingEnd ℂ) z = 1 := by
      rw [Complex.mul_conj, Complex.normSq_eq_norm_sq, hz]; simp
    have h1 : aeval z P = (R.map (fun a => z - a)).prod := by
      rw [aeval_def, ← eval_map, hsplit.eval_eq_prod_roots_of_monic hmon z, hR, aroots_def]
    rw [h1, ← Multiset.filter_add_not (fun β => ‖β‖ < 1) R, Multiset.map_add, Multiset.prod_add]
    have h2 : (Rin.map (fun a => z - a)).prod = z ^ k * (Rin.map (fun a => 1 - a * (starRingEnd ℂ) z)).prod := by
      rw [Multiset.map_congr rfl (fun a _ => show z - a = z * (1 - a * (starRingEnd ℂ) z) by
        linear_combination a * hzz), Multiset.prod_map_mul, Multiset.map_const', Multiset.prod_replicate]
    have h3 : (Rout.map (fun a => z - a)).prod = C * (Rout.map (fun a => 1 - z / a)).prod := by
      rw [Multiset.map_congr rfl (fun a ha => show z - a = (-a) * (1 - z / a) by
        field_simp [hR0 a (Multiset.mem_of_mem_filter ha)]; ring), Multiset.prod_map_mul]
    rw [← hRin, ← hRout, h2, h3]
    simp only [W, Multiset.prod_add]
    ring
  -- polar form
  have hpolar : ∀ t : ℝ, aeval (exp (t * I)) P =
      exp (t * I) ^ k * C * (((W (exp (t * I))).map (fun w => ‖w‖)).prod : ℝ) *
        exp ((A (exp (t * I)) : ℝ) * I) := by
    intro t
    rw [hfac _ (norm_exp_I t), prod_polar, hWarg]; ring
  -- the constant `c₀`
  set c0 : ℝ := arg ((ε : ℂ) * C ^ 2) with hc0def
  have hεn : ‖(ε : ℂ)‖ = 1 := by rcases hε with h | h <;> simp [h]
  have hc0' : (ε : ℂ) * C ^ 2 = ((‖C‖ ^ 2 : ℝ) : ℂ) * exp (c0 * I) := by
    conv_lhs => rw [← norm_mul_exp_arg_mul_I ((ε : ℂ) * C ^ 2)]
    rw [norm_mul, hεn, one_mul, norm_pow]
  -- continuity of `A` along the circle
  have hcontA : Continuous (fun t : ℝ => A (exp (t * I))) := by
    have he : Continuous (fun t : ℝ => exp (t * I)) :=
      Complex.continuous_exp.comp (Complex.continuous_ofReal.mul continuous_const)
    apply Continuous.add
    · apply continuous_multiset_sum
      intro a ha
      have ha1 := hin a ha
      have hf : Continuous (fun t : ℝ => 1 - a * (starRingEnd ℂ) (exp (t * I))) :=
        continuous_const.sub (continuous_const.mul (Complex.continuous_conj.comp he))
      refine continuous_iff_continuousAt.2 fun t => (continuousAt_arg ?_).comp hf.continuousAt
      rw [sub_eq_add_neg]
      apply mem_slitPlane_of_norm_lt_one
      rw [norm_neg, norm_mul, Complex.norm_conj, norm_exp_I, mul_one]
      exact ha1
    · apply continuous_multiset_sum
      intro a ha
      have ha1 := hout a ha
      have hf : Continuous (fun t : ℝ => 1 - exp (t * I) / a) :=
        continuous_const.sub (he.div_const a)
      refine continuous_iff_continuousAt.2 fun t => (continuousAt_arg ?_).comp hf.continuousAt
      rw [sub_eq_add_neg]
      apply mem_slitPlane_of_norm_lt_one
      rw [norm_neg, norm_div, norm_exp_I, div_lt_one (by linarith)]
      exact ha1
  -- the phase function
  let ψ : ℝ → ℝ := fun t => c0 + (2 * (k : ℝ) - d) * t + 2 * A (exp (t * I))
  have hψc : Continuous ψ :=
    (continuous_const.add (continuous_const.mul continuous_id)).add (continuous_const.mul hcontA)
  have hper : exp (((2 * π : ℝ) : ℂ) * I) = exp (((0 : ℝ) : ℂ) * I) := by
    push_cast; rw [Complex.exp_two_pi_mul_I]; simp
  have hN : ψ (2 * π) = ψ 0 + 2 * π * (((2 * (k : ℤ) - d : ℤ)) : ℝ) := by
    simp only [ψ]; rw [hper]; push_cast; ring
  obtain ⟨T0, hT0, hT0'⟩ := ivt_count ψ hψc (by positivity) (by positivity) _ hN
  refine ⟨Finset.image (fun t : ℝ => Complex.exp ((t : ℂ) * I)) T0, ?_, ?_⟩
  · rw [Finset.card_image_of_injOn, hT0]
    · have : (2 * (k : ℤ) - d) = -((d : ℤ) - 2 * k) := by ring
      rw [this, Int.natAbs_neg]
    · intro t ht s hs h
      exact exp_inj_Ioc (hT0' t ht).1 (hT0' s hs).1 h
  · intro z hz
    obtain ⟨t, ht, rfl⟩ := Finset.mem_image.mp hz
    obtain ⟨n, hn⟩ := (hT0' t ht).2
    refine ⟨norm_exp_I t, ?_⟩
    have hψ1 : exp (((c0 + (2 * k - d) * t + 2 * A (exp (t * I)) : ℝ) : ℂ) * I) = 1 := by
      rw [exp_eq_one_iff]
      refine ⟨n, ?_⟩
      have : c0 + (2 * (k : ℝ) - d) * t + 2 * A (exp (t * I)) = 2 * π * n := hn
      rw [this]; push_cast; ring
    rw [aeval_reverse_circle P (norm_exp_I t), hpolar t]
    exact key_alg t _ _ c0 C ε k d hC hc0' hψ1

end

end BoydTeam.T1

#print axioms BoydTeam.T1.circle_roots
