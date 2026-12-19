import NineEnergy

open Polynomial
open scoped ComplexConjugate BigOperators

namespace BoydClean.Below

noncomputable section

def radius (C : ℝ) (d : ℕ) : ℝ := Real.exp (C / d)

def green (ρ : ℝ) (z : ℂ) : ℝ :=
  Real.log (ρ ^ 2 * ‖1 - z / ((ρ ^ 4 : ℝ) : ℂ)‖ / ‖1 - z‖)

theorem scale_pair_pow (ρ : ℝ) (a b : ℂ) :
    (a / ((ρ ^ 2 : ℝ) : ℂ)) * conj (b / ((ρ ^ 2 : ℝ) : ℂ)) =
      a * conj b / ((ρ ^ 4 : ℝ) : ℂ) := by
  have he : conj (b / ((ρ ^ 2 : ℝ) : ℂ)) = conj b / conj ((ρ ^ 2 : ℝ) : ℂ) :=
    map_div₀ (starRingEnd ℂ) b ((ρ ^ 2 : ℝ) : ℂ)
  rw [he, Complex.conj_ofReal, div_mul_div_comm, ← Complex.ofReal_mul,
    show ρ ^ 2 * ρ ^ 2 = ρ ^ 4 by ring]

abbrev RootIndex (P : ℤ[X]) := Fin (rts P).toList.length

def root (P : ℤ[X]) (i : RootIndex P) : ℂ := (rts P).toList[i.1]

theorem root_mem (P : ℤ[X]) (i : RootIndex P) : root P i ∈ rts P :=
  Multiset.mem_toList.mp (List.getElem_mem i.isLt)

theorem root_index_of_mem {P : ℤ[X]} {a : ℂ} (ha : a ∈ rts P) :
    ∃ i : RootIndex P, root P i = a := by
  obtain ⟨i, hi⟩ := List.mem_iff_get.mp (Multiset.mem_toList.mpr ha)
  exact ⟨i, hi⟩

theorem sum_roots {A : Type*} [AddCommMonoid A] (P : ℤ[X]) (f : ℂ → A) :
    ∑ i : RootIndex P, f (root P i) = ((rts P).map f).sum := by
  unfold root
  rw [Fin.sum_univ_fun_getElem]
  simp

theorem card_rootIndex {P : ℤ[X]} (hm : P.Monic) :
    Fintype.card (RootIndex P) = P.natDegree := by
  simp [RootIndex, card_rts hm]

def normalizedTrace (P : ℤ[X]) (C : ℝ) (n : ℕ) : ℂ :=
  ∑ i : RootIndex P, (root P i / ((radius C P.natDegree ^ 2 : ℝ) : ℂ)) ^ n

def energy (P : ℤ[X]) (C : ℝ) (n : ℕ) : ℝ :=
  ‖normalizedTrace P C n‖ ^ 2 / ((P.natDegree : ℝ) * n)

def logResultant (P : ℤ[X]) : ℝ :=
  Real.log |((resultant P P.reverse P.natDegree P.reverse.natDegree : ℤ) : ℝ)|

private theorem reverse_eval {P : ℤ[X]} (hm : P.Monic) (a : ℂ) :
    (P.reverse.map (algebraMap ℤ ℂ)).eval a = ∏ i : RootIndex P, (1 - a * root P i) := by
  have he : (P.reverse.map (algebraMap ℤ ℂ)).eval a =
      ((rts P).map (fun b => 1 - a * b)).prod := by
    rw [← reverse_map_of_injective _ (algebraMap ℤ ℂ).injective_int,
      map_complex_eq_prod hm, reverse_prod_X_sub_C, eval_multiset_prod, Multiset.map_map]
    simp only [Function.comp_def, eval_sub, eval_one, eval_mul, eval_C, eval_X, mul_comm]
  rw [he]
  unfold root
  rw [Fin.prod_univ_fun_getElem (rts P).toList (fun x => 1 - a * x)]
  simp

theorem reverse_eval_ne_zero {P : ℤ[X]} (hP : NonReciprocalUnit P) {b : ℂ}
    (hb : b ∈ rts P) : (P.reverse.map (algebraMap ℤ ℂ)).eval b ≠ 0 := by
  intro he
  rw [eval_map, ← aeval_def] at he
  exact hP.notReciprocal (reciprocal_of_common_root hP.admissible (mem_aroots.mp hb).2 he)

theorem pair_ne_zero {P : ℤ[X]} (hP : NonReciprocalUnit P) (i j : RootIndex P) :
    1 - root P i * conj (root P j) ≠ 0 := by
  have hj : conj (root P j) ∈ rts P := by
    rw [← rts_conj (P := P)]
    exact Multiset.mem_map.mpr ⟨_, root_mem P j, rfl⟩
  have h := reverse_eval_ne_zero hP hj
  rw [reverse_eval hP.monic] at h
  simpa only [mul_comm] using Finset.prod_ne_zero_iff.mp h i (Finset.mem_univ _)

theorem logResultant_eq_sum {P : ℤ[X]} (hP : NonReciprocalUnit P) :
    logResultant P =
      ∑ i : RootIndex P, ∑ j : RootIndex P, Real.log ‖1 - root P i * conj (root P j)‖ := by
  rw [logResultant, ← sum_log_norm_eval_eq_log_abs_resultant hP.monic
      (fun _ hb => reverse_eval_ne_zero hP hb), ← sum_roots]
  apply Finset.sum_congr rfl
  intro i _
  rw [reverse_eval hP.monic, norm_prod, Real.log_prod]
  · rw [sum_roots P (fun b => Real.log ‖1 - root P i * b‖),
      sum_roots P (fun b => Real.log ‖1 - root P i * conj b‖)]
    conv => lhs; rw [← rts_conj (P := P)]
    rw [Multiset.map_map]
    rfl
  · intro j _
    have h := reverse_eval_ne_zero hP (root_mem P i)
    rw [reverse_eval hP.monic] at h
    exact norm_ne_zero_iff.mpr (Finset.prod_ne_zero_iff.mp h j (Finset.mem_univ _))

theorem logResultant_nonneg {P : ℤ[X]} (hP : NonReciprocalUnit P) :
    0 ≤ logResultant P := by
  rw [logResultant, ← sum_log_norm_eval_eq_log_abs_resultant hP.monic
      (fun _ hb => reverse_eval_ne_zero hP hb)]
  exact sum_log_norm_eval_nonneg hP.monic (fun _ hb => reverse_eval_ne_zero hP hb)

theorem green_nonneg {ρ : ℝ} (hρ : 1 < ρ) {z : ℂ} (hz : ‖z‖ ≤ ρ ^ 2)
    (hne : 1 - z ≠ 0) : 0 ≤ green ρ z := by
  have hS : 0 < ρ ^ 2 := by positivity
  have hSc : ((ρ ^ 2 : ℝ) : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hS.ne'
  have hS4 : ((ρ ^ 4 : ℝ) : ℂ) = ((ρ ^ 2 : ℝ) : ℂ) ^ 2 := by push_cast; ring
  have hn := norm_one_sub_conj_mul_le ((ρ ^ 2 : ℝ) : ℂ) (z / ((ρ ^ 2 : ℝ) : ℂ))
    (by simpa [abs_of_pos hS] using (one_lt_pow₀ hρ two_ne_zero).le)
    (by rw [norm_div, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hS]
        exact (div_le_one hS).mpr hz)
  rw [Complex.conj_ofReal, mul_div_cancel₀ _ hSc,
    show ((ρ ^ 2 : ℝ) : ℂ) - z / ((ρ ^ 2 : ℝ) : ℂ) =
      ((ρ ^ 2 : ℝ) : ℂ) * (1 - z / ((ρ ^ 4 : ℝ) : ℂ)) by
      rw [hS4]; field_simp,
    norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hS] at hn
  exact Real.log_nonneg ((one_le_div (norm_pos_iff.mpr hne)).mpr hn)

theorem norm_sq_sum_pow {ι : Type*} [Fintype ι] (z : ι → ℂ) (n : ℕ) :
    ‖∑ i, z i ^ n‖ ^ 2 = ∑ i, ∑ j, ((z i * conj (z j)) ^ n).re := by
  rw [Complex.sq_norm, ← Complex.ofReal_re (Complex.normSq (∑ i, z i ^ n)), ← Complex.mul_conj]
  simp only [map_sum, map_pow, Finset.sum_mul, Finset.mul_sum, Complex.re_sum, mul_pow]
  exact Finset.sum_comm

theorem kernel_hasSum {ι : Type*} [Fintype ι] (z : ι → ℂ)
    (hz : ∀ i, ‖z i‖ < 1) :
    HasSum (fun n : ℕ => ‖∑ i, z i ^ n‖ ^ 2 / (n : ℝ))
      (∑ i, ∑ j, -Real.log ‖1 - z i * conj (z j)‖) := by
  simp_rw [norm_sq_sum_pow, Finset.sum_div]
  apply hasSum_sum
  intro i _
  apply hasSum_sum
  intro j _
  have hp : ‖z i * conj (z j)‖ < 1 := by
    rw [norm_mul, Complex.norm_conj]
    exact (mul_le_of_le_one_right (norm_nonneg _) (hz j).le).trans_lt (hz i)
  simpa only [← Complex.ofReal_natCast, Complex.div_ofReal_re, Complex.neg_re, Complex.log_re]
    using Complex.hasSum_re (Complex.hasSum_taylorSeries_neg_log hp)

theorem resultant_energy_identity {P : ℤ[X]} (hP : NonReciprocalUnit P)
    (hd : 0 < P.natDegree) {C : ℝ} (hC : 0 < C)
    (hR : ∀ a ∈ rts P, ‖a‖ ≤ radius C P.natDegree) :
    HasSum (energy P C) (2 * C - logResultant P / P.natDegree -
      (∑ i : RootIndex P, ∑ j : RootIndex P,
        green (radius C P.natDegree) (root P i * conj (root P j))) / P.natDegree) := by
  let d : ℝ := P.natDegree
  let ρ := radius C P.natDegree
  let z := fun i : RootIndex P => root P i / ((ρ ^ 2 : ℝ) : ℂ)
  have hd' : 0 < d := by dsimp [d]; exact_mod_cast hd
  have hρ : 1 < ρ := Real.one_lt_exp_iff.mpr (div_pos hC hd')
  have hρ0 : 0 < ρ := zero_lt_one.trans hρ
  have hz (i : RootIndex P) : ‖z i‖ < 1 := by
    unfold z
    rw [norm_div, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (by positivity : 0 < ρ ^ 2)]
    exact (div_lt_one (by positivity)).mpr ((hR _ (root_mem P i)).trans_lt (by nlinarith))
  have h := (kernel_hasSum z hz).div_const d
  convert h using 1
  · ext n
    change ‖∑ i, z i ^ n‖ ^ 2 / (d * n) = ‖∑ i, z i ^ n‖ ^ 2 / n / d
    rw [div_div, mul_comm d]
  · change 2 * C - logResultant P / d -
        (∑ i, ∑ j, green ρ (root P i * conj (root P j))) / d =
        (∑ i, ∑ j, -Real.log ‖1 - z i * conj (z j)‖) / d
    rw [logResultant_eq_sum hP]
    have hp (i j : RootIndex P) : 1 - z i * conj (z j) ≠ 0 := by
      apply sub_ne_zero.mpr
      intro he
      have hlt : ‖z i * conj (z j)‖ < 1 := by
        rw [norm_mul, Complex.norm_conj]
        exact (mul_le_of_le_one_right (norm_nonneg _) (hz j).le).trans_lt (hz i)
      rw [← he, norm_one] at hlt
      exact (lt_irrefl _ hlt)
    have harg (i j : RootIndex P) :
        z i * conj (z j) = root P i * conj (root P j) / ((ρ ^ 4 : ℝ) : ℂ) := by
      exact scale_pair_pow ρ (root P i) (root P j)
    have hlocal (i j : RootIndex P) :
        green ρ (root P i * conj (root P j)) + Real.log ‖1 - root P i * conj (root P j)‖
          - Real.log ‖1 - z i * conj (z j)‖ = Real.log (ρ ^ 2) := by
      unfold green
      rw [← harg, Real.log_div (mul_ne_zero (pow_ne_zero _ hρ0.ne') (norm_ne_zero_iff.mpr (hp i j)))
        (norm_ne_zero_iff.mpr (pair_ne_zero hP i j)),
        Real.log_mul (pow_ne_zero _ hρ0.ne') (norm_ne_zero_iff.mpr (hp i j))]
      ring
    have hs := Finset.sum_congr (s₁ := (Finset.univ : Finset (RootIndex P))) rfl
      (fun i _ => Finset.sum_congr (s₁ := (Finset.univ : Finset (RootIndex P))) rfl
        (fun j _ => hlocal i j))
    simp only [Finset.sum_sub_distrib, Finset.sum_add_distrib, Finset.sum_const,
      Finset.card_univ, card_rootIndex hP.monic, nsmul_eq_mul, Real.log_pow,
      Nat.cast_ofNat, ρ, radius, Real.log_exp] at hs
    simp only [Finset.sum_neg_distrib]
    dsimp [d]
    field_simp [hd'.ne']
    dsimp [d] at hd'
    field_simp [hd'.ne'] at hs
    change (∑ i, ∑ j, green ρ (root P i * conj (root P j))) +
      (∑ i, ∑ j, Real.log ‖1 - root P i * conj (root P j)‖) -
      (∑ i, ∑ j, Real.log ‖1 - z i * conj (z j)‖) = C * P.natDegree * 2 at hs
    nlinarith

/-- The finite Taylor remainder of one scaled pair. -/
def logRemainder (M : ℕ) (z : ℂ) : ℝ :=
  -Real.log ‖1 - z‖ - ∑ n ∈ Finset.range M, (z ^ n).re / (n : ℝ)

theorem finite_resultant_identity {P : ℤ[X]} (hP : NonReciprocalUnit P)
    {C : ℝ} (hC : 0 < C) (hR : ∀ a ∈ rts P, ‖a‖ ≤ radius C P.natDegree) (M : ℕ) :
    let d := P.natDegree
    let ρ := radius C d
    let z := fun i : RootIndex P => root P i / ((ρ ^ 2 : ℝ) : ℂ)
    logResultant P / d =
      2 * C - (∑ n ∈ Finset.range M, energy P C n) -
        (∑ i, ∑ j, green ρ (root P i * conj (root P j))) / d -
        (∑ i, ∑ j, logRemainder M (z i * conj (z j))) / d := by
  let d : ℝ := P.natDegree
  let ρ := radius C P.natDegree
  let z := fun i : RootIndex P => root P i / ((ρ ^ 2 : ℝ) : ℂ)
  have hd : 0 < d := by dsimp [d]; exact_mod_cast hP.admissible.natDegree_pos
  have hρ : 1 < ρ := Real.one_lt_exp_iff.mpr (div_pos hC hd)
  have hz (i : RootIndex P) : ‖z i‖ < 1 := by
    unfold z
    rw [norm_div, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (by positivity : 0 < ρ ^ 2)]
    exact (div_lt_one (by positivity)).mpr ((hR _ (root_mem P i)).trans_lt (by nlinarith))
  have h := (kernel_hasSum z hz).div_const d
  have hh : HasSum (energy P C) ((∑ i, ∑ j, -Real.log ‖1 - z i * conj (z j)‖) / d) := by
    convert h using 1
    ext n
    change ‖∑ i, z i ^ n‖ ^ 2 / (d * n) = ‖∑ i, z i ^ n‖ ^ 2 / n / d
    rw [div_div, mul_comm d]
  have hi := hh.unique (resultant_energy_identity hP hP.admissible.natDegree_pos hC hR)
  have hfinite : ∑ i, ∑ j, ∑ n ∈ Finset.range M,
      ((z i * conj (z j)) ^ n).re / (n : ℝ) = d * ∑ n ∈ Finset.range M, energy P C n := by
    rw [Finset.mul_sum]
    simp_rw [Finset.sum_comm (s := (Finset.univ : Finset (RootIndex P)))
      (t := Finset.range M)]
    apply Finset.sum_congr rfl
    intro n _
    simp_rw [← Finset.sum_div]
    rw [← norm_sq_sum_pow]
    change _ = d * (‖∑ i, z i ^ n‖ ^ 2 / (d * n))
    by_cases hn : n = 0
    · simp [hn]
    · have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast hn
      field_simp
  change logResultant P / d = 2 * C - (∑ n ∈ Finset.range M, energy P C n) -
        (∑ i, ∑ j, green ρ (root P i * conj (root P j))) / d -
        (∑ i, ∑ j, logRemainder M (z i * conj (z j))) / d
  simp only [logRemainder, Finset.sum_sub_distrib]
  rw [hfinite]
  change (∑ i, ∑ j, -Real.log ‖1 - z i * conj (z j)‖) / d =
    2 * C - logResultant P / d - (∑ i, ∑ j, green ρ (root P i * conj (root P j))) / d at hi
  have hd' : d ≠ 0 := hd.ne'
  field_simp [hd'] at hi ⊢
  linarith

end
end BoydClean.Below
