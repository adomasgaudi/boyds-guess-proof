import CrossCosts

open Polynomial Finset
open scoped Classical ComplexConjugate BigOperators

namespace BoydClean.Below

noncomputable section

theorem C_pos : 0 < C := by norm_num [C, BoydNine.C]

private theorem d_pos {P : ℤ[X]} (hP : NonReciprocalUnit P) : 0 < d P := by
  exact_mod_cast hP.admissible.natDegree_pos

theorem spectralWeight_pos {L : ℕ} {h t : ℝ} (hs : Spectral L h) (ht : 0 ≤ t) :
    0 < spectralWeight L h t := by
  rw [spectralWeight, max_comm]
  change 0 < weight h L t
  by_cases hx : 0 < t * max (1 - t / (L : ℝ)) 0
  · have hh := weight_nonneg hs.1 (le_refl (4 / (L : ℝ))) ht
    unfold weight at *
    have hlt := mul_lt_mul_of_pos_right hs.2.2.1 hx
    linarith
  · have hz := le_antisymm (le_of_not_gt hx) (mul_nonneg ht (le_max_right _ _))
    unfold weight
    calc
      0 < (1 : ℝ) := zero_lt_one
      _ = 1 - h * t * max (1 - t / (L : ℝ)) 0 := by rw [mul_assoc, hz, mul_zero, sub_zero]

theorem energyTerm_eq_energy {P : ℤ[X]} (hP : NonReciprocalUnit P) (n : ℕ) :
    energyTerm P n = energy P C n := by
  have hd := d_pos hP
  have hs : (normalizedTrace P C n).im = 0 := by
    have he : conj (((rts P).map (fun a => a ^ n)).sum) =
        ((rts P).map (fun a => a ^ n)).sum := by
      conv_rhs => rw [← rts_conj (P := P)]
      rw [map_multiset_sum, Multiset.map_map, Multiset.map_map]
      simp only [Function.comp_def, map_pow]
    have hi := congrArg Complex.im he
    rw [Complex.conj_im] at hi
    unfold normalizedTrace
    simp only [div_pow, ← sum_div, ← Complex.ofReal_pow, Complex.div_ofReal_im]
    rw [sum_roots P (fun a => a ^ n)]
    have hz : (((rts P).map (fun a => a ^ n)).sum).im = 0 := by linarith
    rw [hz, zero_div]
  have hn : (normalizedTrace P C n).re =
      Nine.trace P n / (radius C P.natDegree ^ 2) ^ n := by
    unfold normalizedTrace Nine.trace
    simp only [div_pow, ← sum_div, ← Complex.ofReal_pow, Complex.div_ofReal_re]
    rw [sum_roots P (fun a => a ^ n)]
  have hnorm : ‖normalizedTrace P C n‖ ^ 2 =
      (Nine.trace P n / (radius C P.natDegree ^ 2) ^ n) ^ 2 := by
    rw [Complex.sq_norm, Complex.normSq_apply, hs, hn]
    ring
  have hExp : ((radius C P.natDegree ^ 2) ^ n) ^ 2 =
      Real.exp (4 * C * ((n : ℝ) / d P)) := by
    unfold radius
    simp only [← Real.exp_nat_mul, Nat.cast_ofNat]
    congr 1
    change 2 * ((n : ℝ) * (2 * (C / d P))) = _
    ring
  change Real.exp (-4 * C * ((n : ℝ) / d P)) * (Nine.trace P n / d P) ^ 2 /
      ((n : ℝ) / d P) = ‖normalizedTrace P C n‖ ^ 2 / (d P * n)
  rw [hnorm, div_pow, div_pow, hExp, show -4 * C * ((n : ℝ) / d P) =
    -(4 * C * ((n : ℝ) / d P)) by ring, Real.exp_neg]
  by_cases hz : n = 0
  · subst n
    simp
  · have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast hz
    field_simp [hd.ne', hn']

private theorem pairSum_index (P : ℤ[X]) (f : ℂ → ℂ → ℝ) :
    pairSum (rts P) (rts P) f = ∑ i : RootIndex P, ∑ j : RootIndex P, f (root P i) (root P j) := by
  unfold pairSum
  rw [← sum_roots P (fun z => ((rts P).map (f z)).sum)]
  exact sum_congr rfl (fun i _ => (sum_roots P (f (root P i))).symm)

private theorem scale_pair (ρ : ℝ) (a b : ℂ) :
    (a / ((ρ ^ 2 : ℝ) : ℂ)) * conj (b / ((ρ ^ 2 : ℝ) : ℂ)) =
      a * conj b / (ρ : ℂ) ^ 4 := by
  simpa only [Complex.ofReal_pow] using scale_pair_pow ρ a b

theorem fejer_nonneg_interface {N : ℕ} {z : ℂ} (hN : 0 < N) (hz : ‖z‖ ≤ 1) :
    0 ≤ fejer N z := by
  rw [fejer_eq_range hN]
  exact fejer_nonneg hN hz

private theorem pair_fejer_expansion_range {P : ℤ[X]} {L : ℕ}
    (hP : NonReciprocalUnit P) (hL : 0 < L) :
    pairSum (rts P) (rts P) (fun a b =>
      fejer (L * P.natDegree) (a * conj b / (rho P : ℂ) ^ 4)) =
    d P ^ 2 + 2 * ∑ n ∈ range (L * P.natDegree),
      (1 - (n : ℝ) / (L * d P)) * (d P * n) * energy P C n := by
  have hN := Nat.mul_pos hL hP.admissible.natDegree_pos
  have he := fejer_expansion (L := L) hP.monic hN C
  simp only [scale_pair, ← fejer_eq_range hN] at he
  rw [pairSum_index]
  exact he

theorem fejer_expansion_interface {P : ℤ[X]} {L : ℕ} (hP : NonReciprocalUnit P)
    (_hR : SmallHouse P) (hL : 0 < L) :
    pairSum (rts P) (rts P)
        (fun a b => fejer (L * P.natDegree) (a * (starRingEnd ℂ) b / (rho P : ℂ) ^ 4)) /
      d P ^ 2 =
    1 + 2 * ∑ n ∈ Finset.Ico 1 (L * P.natDegree),
      ((n : ℝ) / d P) * (1 - (n : ℝ) / (L * P.natDegree)) * energyTerm P n := by
  have hd := d_pos hP
  have hN := Nat.mul_pos hL hP.admissible.natDegree_pos
  rw [pair_fejer_expansion_range hP hL, add_div, div_self (pow_ne_zero _ hd.ne'),
    mul_div_assoc]
  congr 1
  rw [sum_div]
  congr 1
  have he : (range (L * P.natDegree)).erase 0 = Finset.Ico 1 (L * P.natDegree) := by
    ext n
    simp only [mem_erase, Finset.mem_range, Finset.mem_Ico]
    omega
  rw [← he, ← sum_erase_add (s := range (L * P.natDegree)) (a := 0)
    (f := fun n => (1 - (n : ℝ) / (L * d P)) * (d P * n) * energy P C n / d P ^ 2)
    (mem_range.mpr hN)]
  simp only [Nat.cast_zero, mul_zero, zero_mul, zero_div, add_zero]
  congr 1
  funext n
  rw [energyTerm_eq_energy hP]
  field_simp
  <;> ring

theorem pair_nonneg {P : ℤ[X]} {L : ℕ} {h : ℝ} (hP : NonReciprocalUnit P)
    (hR : SmallHouse P) (hs : Spectral L h) (a : ℂ) (ha : a ∈ rts P)
    (b : ℂ) (hb : b ∈ rts P) : 0 ≤ pairCost P L h a b := by
  have hρ : 1 < rho P := Real.one_lt_exp_iff.mpr (div_pos C_pos (d_pos hP))
  have hρ0 := zero_lt_one.trans hρ
  have hz : ‖a * conj b‖ ≤ rho P ^ 2 := by
    rw [norm_mul, Complex.norm_conj, sq]
    exact mul_le_mul (hR a ha) (hR b hb) (norm_nonneg _) hρ0.le
  have hne : 1 - a * conj b ≠ 0 := by
    obtain ⟨i, rfl⟩ := root_index_of_mem ha
    obtain ⟨j, rfl⟩ := root_index_of_mem hb
    exact pair_ne_zero hP i j
  have hp : ‖a * conj b / (rho P : ℂ) ^ 4‖ ≤ 1 := by
    rw [norm_div, norm_pow, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hρ0]
    have hsq : 1 ≤ rho P ^ 2 := (one_lt_pow₀ hρ two_ne_zero).le
    have hmul := mul_le_mul_of_nonneg_right hsq (sq_nonneg (rho P))
    exact (div_le_one (by positivity)).mpr (hz.trans (by nlinarith))
  have hG := green_nonneg hρ hz hne
  have hF := fejer_nonneg (Nat.mul_pos hs.1 hP.admissible.natDegree_pos) hp
  rw [← fejer_eq_range (Nat.mul_pos hs.1 hP.admissible.natDegree_pos)] at hF
  have hEq : resultantKernel (rho P) (a * conj b) = green (rho P) (a * conj b) := by
    simp [resultantKernel, green]
  unfold pairCost
  change 0 ≤ resultantKernel (rho P) (a * conj b) + _
  rw [hEq]
  exact add_nonneg hG (mul_nonneg (div_nonneg hs.2.1 (by positivity)) hF)

theorem weighted_hasSum {P : ℤ[X]} {L : ℕ} {h : ℝ} (hP : NonReciprocalUnit P)
    (hR : SmallHouse P) (hs : Spectral L h) :
    HasSum (weightedTerm P L h) (2 * C + h / 2 - logResultant P / d P -
      pairSum (rts P) (rts P) (fun a b => resultantKernel (rho P) (a * conj b)) / d P -
      h / (2 * d P ^ 2) * pairSum (rts P) (rts P)
        (fun a b => fejer (L * P.natDegree) (a * conj b / (rho P : ℂ) ^ 4))) := by
  let N := L * P.natDegree
  let g := fun n : ℕ => h * ((n : ℝ) / d P) * (1 - (n : ℝ) / (L * d P)) * energy P C n
  have hd := d_pos hP
  have hL : 0 < (L : ℝ) := by exact_mod_cast hs.1
  have hN : 0 < N := Nat.mul_pos hs.1 hP.admissible.natDegree_pos
  have hcast : ((N : ℕ) : ℝ) = L * d P := by simp [N, d]
  let q := fun n : ℕ => if n < N then g n else 0
  have hq : HasSum q (∑ n ∈ range N, g n) := by
    have hq' : HasSum q (∑ n ∈ range N, q n) := hasSum_sum_of_ne_finset_zero (s := range N)
      (fun n hn => by
        have hi : ¬ n < N := fun hlt => hn (mem_range.mpr hlt)
        simp [q, hi])
    convert hq' using 1
    apply sum_congr rfl
    intro n hn
    simp [q, mem_range.mp hn]
  have hw (n : ℕ) : weightedTerm P L h n = energy P C n - q n := by
    unfold weightedTerm spectralWeight q g
    rw [energyTerm_eq_energy hP]
    have he : 1 - (n : ℝ) / d P / L = 1 - (n : ℝ) / (L * d P) := by rw [div_div, mul_comm (d P)]
    rw [he]
    by_cases hn : n < N
    · have hlt : (n : ℝ) < N := by exact_mod_cast hn
      rw [hcast] at hlt
      rw [if_pos hn, max_eq_right (sub_nonneg.mpr ((div_le_one (mul_pos hL hd)).mpr hlt.le))]
      ring
    · have hle : (N : ℝ) ≤ n := by exact_mod_cast (not_lt.mp hn)
      rw [hcast] at hle
      rw [if_neg hn, max_eq_left (sub_nonpos.mpr ((one_le_div (mul_pos hL hd)).mpr hle))]
      ring
  have hexp := pair_fejer_expansion_range hP hs.1
  rw [pairSum_index] at hexp
  have hqeq : (∑ n ∈ range N, g n) =
      h / (2 * d P ^ 2) *
        ((∑ i : RootIndex P, ∑ j : RootIndex P,
          fejer N (root P i * conj (root P j) / (rho P : ℂ) ^ 4)) - d P ^ 2) := by
    rw [hexp, add_sub_cancel_left]
    rw [← mul_assoc, mul_sum]
    apply sum_congr rfl
    intro n _
    dsimp [g]
    field_simp
    <;> ring
  have hbase := resultant_energy_identity hP hP.admissible.natDegree_pos C_pos hR
  have hh := hbase.sub hq
  simp_rw [← hw] at hh
  rw [hqeq] at hh
  have hKernel (z : ℂ) : resultantKernel (rho P) z = green (radius C P.natDegree) z := by
    simp only [resultantKernel, green, rho, radius, Complex.ofReal_pow]
  simp only [pairSum_index, hKernel]
  convert hh using 1
  change _ = _ - h / (2 * d P ^ 2) * (_ - d P ^ 2)
  field_simp
  <;> ring

private theorem weightedTerm_zero (P : ℤ[X]) (L : ℕ) (h : ℝ) :
    weightedTerm P L h 0 = 0 := by simp [weightedTerm, energyTerm]

theorem weighted_summable {P : ℤ[X]} {L : ℕ} {h : ℝ}
    (hP : NonReciprocalUnit P) (hR : SmallHouse P) (hs : Spectral L h) :
    Summable (fun n => weightedTerm P L h (n + 1)) := by
  exact ((hasSum_nat_add_iff' 1).2 (weighted_hasSum hP hR hs)).summable

theorem exact_resultant {P : ℤ[X]} {L : ℕ} {h : ℝ} (hP : NonReciprocalUnit P)
    (hR : SmallHouse P) (hs : Spectral L h) :
    Real.log |(P.resultant P.reverse : ℝ)| / d P =
      2 * C + h / 2 - weightedEnergy P L h -
      pairSum (rts P) (rts P) (fun a b => resultantKernel (rho P) (a * (starRingEnd ℂ) b)) / d P -
      h / (2 * d P ^ 2) * pairSum (rts P) (rts P)
        (fun a b => fejer (L * P.natDegree) (a * (starRingEnd ℂ) b / (rho P : ℂ) ^ 4)) := by
  have hh := (hasSum_nat_add_iff' 1).2 (weighted_hasSum hP hR hs)
  simp only [sum_range_one, weightedTerm_zero, sub_zero] at hh
  rw [weightedEnergy, hh.tsum_eq]
  unfold logResultant
  ring

theorem pairCost_comm (P : ℤ[X]) (L : ℕ) (h : ℝ) (a b : ℂ) :
    pairCost P L h a b = pairCost P L h b a := by
  have hconj : b * conj a = conj (a * conj b) := by simp [mul_comm]
  unfold pairCost
  change resultantKernel (rho P) (a * conj b) + _ =
    resultantKernel (rho P) (b * conj a) + _
  rw [hconj]
  have hg (z : ℂ) : resultantKernel (rho P) (conj z) = resultantKernel (rho P) z := by
    unfold resultantKernel
    rw [show (1 - conj z / (rho P : ℂ) ^ 4) = conj (1 - z / (rho P : ℂ) ^ 4) by simp,
      show 1 - conj z = conj (1 - z) by simp, Complex.norm_conj, Complex.norm_conj]
  have hf (z : ℂ) : fejer (L * P.natDegree) (conj z) = fejer (L * P.natDegree) z := by
    simp [fejer, ← map_pow]
  rw [hg, show conj (a * conj b) / (rho P : ℂ) ^ 4 =
    conj (a * conj b / (rho P : ℂ) ^ 4) by simp, hf]

private theorem pairSum_add_left (A B D : Multiset ℂ) (f : ℂ → ℂ → ℝ) :
    pairSum (A + B) D f = pairSum A D f + pairSum B D f := by simp [pairSum]

private theorem pairSum_add_right (A B D : Multiset ℂ) (f : ℂ → ℂ → ℝ) :
    pairSum A (B + D) f = pairSum A B f + pairSum A D f := by
  simp [pairSum, Multiset.sum_map_add]

private theorem pairSum_comm (A B : Multiset ℂ) {f : ℂ → ℂ → ℝ}
    (hf : ∀ a b, f a b = f b a) : pairSum A B f = pairSum B A f := by
  induction A using Multiset.induction_on with
  | empty => simp [pairSum]
  | cons a A ih =>
    conv_lhs => rw [show a ::ₘ A = {a} + A by simp]
    conv_rhs => rw [show a ::ₘ A = {a} + A by simp]
    rw [pairSum_add_left, pairSum_add_right, ih]
    simp only [pairSum, Multiset.map_singleton, Multiset.sum_singleton]
    congr 1
    exact congrArg Multiset.sum (Multiset.map_congr rfl (fun b _ => hf a b))

private theorem pairSum_diag (A : Multiset ℂ) (f : ℂ → ℂ → ℝ) :
    pairSum A A f =
      (A.map (fun a => f a a)).sum + (A.map (fun a => ((A.erase a).map (f a)).sum)).sum := by
  unfold pairSum
  rw [← Multiset.sum_map_add]
  apply congrArg Multiset.sum
  apply Multiset.map_congr rfl
  intro a ha
  conv_lhs => rw [← Multiset.cons_erase ha]
  simp

theorem pair_decomposition {P : ℤ[X]} {L : ℕ} {h : ℝ} (hP : NonReciprocalUnit P) :
    let f := pairCost P L h
    let I := insideRoots P
    let O := outsideRoots P
    pairSum (rts P) (rts P) f =
      ((rts P).map (fun a => f a a)).sum + 2 * pairSum I O f +
      (I.map (fun a => ((I.erase a).map (f a)).sum)).sum +
      (O.map (fun a => ((O.erase a).map (f a)).sum)).sum := by
  let f := pairCost P L h
  let I := insideRoots P
  let O := outsideRoots P
  change pairSum (rts P) (rts P) f =
    ((rts P).map (fun a => f a a)).sum + 2 * pairSum I O f +
    (I.map (fun a => ((I.erase a).map (f a)).sum)).sum +
    (O.map (fun a => ((O.erase a).map (f a)).sum)).sum
  have hr : rts P = I + O := rts_eq_inside_add_outside hP.toCircleFreeUnit.noCircle
  rw [hr, pairSum_add_left, pairSum_add_right, pairSum_add_right,
    pairSum_comm O I (pairCost_comm P L h), pairSum_diag I, pairSum_diag O]
  simp only [Multiset.map_add, Multiset.sum_add]
  ring

private theorem mem_roots_of_inside {P : ℤ[X]} {b : ℂ} (hb : b ∈ insideRoots P) :
    b ∈ rts P := (Multiset.mem_filter.mp hb).1

private theorem mem_roots_of_outside {P : ℤ[X]} {a : ℂ} (ha : a ∈ outsideRoots P) :
    a ∈ rts P := (Multiset.mem_filter.mp ha).1

private theorem diagonal_bound {P : ℤ[X]} {L : ℕ} {h : ℝ} (hP : NonReciprocalUnit P)
    (hR : SmallHouse P) (hs : Spectral L h) {a : ℂ} (ha : a ∈ rts P) :
    Real.log ((2 * C - height P a) / |height P a|) +
      h / 2 * J L (2 * C - height P a) ≤ pairCost P L h a a := by
  have hd := d_pos hP
  have happ : 0 < ‖a‖ := norm_pos_iff.mpr (root_ne_zero hP.admissible.coeff0 ha)
  have hc : ‖a‖ ≠ 1 := hP.toCircleFreeUnit.noCircle a ha
  have hlog : Real.log ‖a‖ ≤ C / d P := by
    simpa [rho] using Real.log_le_log happ (hR a ha)
  have hlogne : Real.log ‖a‖ ≠ 0 := by
    intro h
    exact hc (by simpa [h] using (Real.exp_log happ).symm)
  have hx : 0 < 2 * C - height P a := by
    have hh := (le_div_iff₀ hd).mp hlog
    unfold height
    nlinarith [C_pos]
  have hpair : a * conj a = (Real.exp (2 * Real.log ‖a‖) : ℝ) := by
    rw [Complex.mul_conj, ← Complex.sq_norm, show 2 * Real.log ‖a‖ =
      Real.log ‖a‖ + Real.log ‖a‖ by ring, Real.exp_add, Real.exp_log happ, sq]
  have hg := green_diagonal_scalar (div_pos C_pos hd) hlog hlogne
  rw [← hpair] at hg
  have hrate : (2 * (C / d P) - Real.log ‖a‖) / |Real.log ‖a‖| =
      (2 * C - height P a) / |height P a| := by
    rw [height, abs_mul, abs_of_pos hd]
    field_simp
    <;> ring
  rw [hrate] at hg
  have hf := fejer_diagonal_scalar hs.1 hP.admissible.natDegree_pos hx
  have harg : a * conj a / (rho P : ℂ) ^ 4 =
      (Real.exp (-2 * (2 * C - height P a) / d P) : ℝ) := by
    rw [hpair, ← Complex.ofReal_pow, ← Complex.ofReal_div, rho, ← Real.exp_nat_mul, ← Real.exp_sub]
    congr 2
    dsimp [height]
    push_cast
    field_simp
    <;> ring
  have hh := mul_le_mul_of_nonneg_left hf (show 0 ≤ h / 2 by linarith [hs.2.1])
  unfold pairCost
  change _ ≤ resultantKernel (rho P) (a * conj a) + _
  rw [harg]
  have hg' : resultantKernel (rho P) (a * conj a) =
      green (Real.exp (C / d P)) (a * conj a) := by simp [resultantKernel, green, rho]
  rw [hg']
  convert add_le_add hg hh using 1
  field_simp
  <;> ring

theorem diagonal_in {P : ℤ[X]} {L : ℕ} {h : ℝ} (hP : NonReciprocalUnit P)
    (hR : SmallHouse P) (hs : Spectral L h) (b : ℂ) (hb : b ∈ insideRoots P) :
    diagonalIn L h (depth P b) ≤ pairCost P L h b b := by
  have hlog : Real.log ‖b‖ < 0 := Real.log_neg (norm_pos_iff.mpr
    (root_ne_zero hP.admissible.coeff0 (mem_roots_of_inside hb))) (Multiset.mem_filter.mp hb).2
  have hh : height P b < 0 := mul_neg_of_pos_of_neg (d_pos hP) hlog
  have hdepth : depth P b = -height P b := rfl
  unfold diagonalIn
  rw [hdepth, show 1 + 2 * C / -height P b = (2 * C - height P b) / |height P b| by
    rw [abs_of_neg hh]
    field_simp [hh.ne]
    ring, ← sub_eq_add_neg]
  exact diagonal_bound hP hR hs (mem_roots_of_inside hb)

theorem diagonal_out {P : ℤ[X]} {L : ℕ} {h : ℝ} (hP : NonReciprocalUnit P)
    (hR : SmallHouse P) (hs : Spectral L h) (a : ℂ) (ha : a ∈ outsideRoots P) :
    fOut L h (height P a) ≤ pairCost P L h a a := by
  have hlog := Real.log_pos (Multiset.mem_filter.mp ha).2
  have hh : 0 < height P a := mul_pos (d_pos hP) hlog
  simpa only [abs_of_pos hh, fOut] using diagonal_bound hP hR hs (mem_roots_of_outside ha)

theorem weighted_bound_of_cross {P : ℤ[X]} {L : ℕ} {h : ℝ} (prox : Proximity)
    (hP : NonReciprocalUnit P) (hR : SmallHouse P) (hs : Spectral L h)
    (hg : ∀ b ∈ insideRoots P, 0 ≤ Gamma L h (depth P b))
    (hcross : ∀ a ∈ outsideRoots P, ∀ b ∈ insideRoots P,
      Gamma L h (depth P b) * reflectedGreen a b ≤ pairCost P L h b a) :
    weightedEnergy P L h ≤ energyBudget P L h := by
  let I := insideRoots P
  let O := outsideRoots P
  let f := pairCost P L h
  let x := fun b => diagonalIn L h (depth P b)
  let y := fun a => fOut L h (height P a)
  let z := fun b => Gamma L h (depth P b) * Real.log (Real.cosh (u P * depth P b))
  have hd := d_pos hP
  have hI : (I.map x).sum ≤ (I.map (fun b => f b b)).sum :=
    Multiset.sum_map_le_sum_map _ _ (diagonal_in hP hR hs)
  have hO : (O.map y).sum ≤ (O.map (fun a => f a a)).sum :=
    Multiset.sum_map_le_sum_map _ _ (diagonal_out hP hR hs)
  have hz : (I.map z).sum ≤ pairSum I O f := by
    unfold pairSum
    apply Multiset.sum_map_le_sum_map
    intro b hb
    have hp := mul_le_mul_of_nonneg_left (prox.root_potential hP b hb) (hg b hb)
    refine hp.trans ?_
    rw [← Multiset.sum_map_mul_left]
    exact Multiset.sum_map_le_sum_map _ _ (fun a ha => hcross a ha b hb)
  have hr : rts P = I + O := rts_eq_inside_add_outside hP.toCircleFreeUnit.noCircle
  have hof (A : Multiset ℂ) (hA : ∀ a ∈ A, a ∈ rts P) :
      0 ≤ (A.map (fun a => ((A.erase a).map (f a)).sum)).sum := by
    apply Multiset.sum_nonneg
    intro k hk
    obtain ⟨a, ha, rfl⟩ := Multiset.mem_map.mp hk
    apply Multiset.sum_nonneg
    intro l hl
    obtain ⟨b, hb, rfl⟩ := Multiset.mem_map.mp hl
    exact pair_nonneg hP hR hs a (hA a ha) b (hA b (Multiset.mem_of_mem_erase hb))
  have hcost : (I.map x).sum + (O.map y).sum + 2 * (I.map z).sum ≤
      pairSum (rts P) (rts P) f := by
    rw [pair_decomposition hP]
    change _ ≤ ((rts P).map (fun a => f a a)).sum + 2 * pairSum I O f + _ + _
    rw [hr, Multiset.map_add, Multiset.sum_add]
    linarith [hof I (fun _ => mem_roots_of_inside), hof O (fun _ => mem_roots_of_outside)]
  have hcost_eq :
      pairSum (rts P) (rts P) f / d P =
        pairSum (rts P) (rts P) (fun a b => resultantKernel (rho P) (a * conj b)) / d P +
        h / (2 * d P ^ 2) * pairSum (rts P) (rts P)
          (fun a b => fejer (L * P.natDegree) (a * conj b / (rho P : ℂ) ^ 4)) := by
    simp only [pairSum, f, pairCost, Multiset.sum_map_add, Multiset.sum_map_mul_left]
    field_simp
    <;> ring
  have hnon := logResultant_nonneg hP
  have hex := exact_resultant hP hR hs
  change logResultant P / d P = _ at hex
  have hbudget : energyBudget P L h =
      2 * C + h / 2 - ((I.map x).sum + (O.map y).sum + 2 * (I.map z).sum) / d P := by
    unfold energyBudget rootAvg fIn
    change _ = 2 * C + h / 2 - ((I.map x).sum + (O.map y).sum + 2 * (I.map z).sum) / d P
    simp only [mul_assoc, Multiset.sum_map_add, Multiset.sum_map_mul_left, I, O, x, y, z]
    ring
  rw [hbudget]
  linarith [div_le_div_of_nonneg_right hcost hd.le, div_nonneg hnon hd.le]

theorem weighted_bound (prox : Proximity) {P : ℤ[X]} {L : ℕ} {h : ℝ}
    (hP : NonReciprocalUnit P) (hR : SmallHouse P) (hs : Spectral L h) :
    weightedEnergy P L h ≤ energyBudget P L h := by
  apply weighted_bound_of_cross prox hP hR hs _ (cross hP hR hs)
  intro b hb
  have hr := norm_pos_iff.mpr (root_ne_zero hP.admissible.coeff0 (mem_roots_of_inside hb))
  have hw : 0 < depth P b := neg_pos.mpr
    (mul_neg_of_pos_of_neg (d_pos hP) (Real.log_neg hr (Multiset.mem_filter.mp hb).2))
  exact zero_le_one.trans (gamma_one_le hs hw)

theorem energy_proof : Energy :=
  ⟨weighted_summable, spectralWeight_pos, fejer_nonneg_interface, fejer_expansion_interface,
    exact_resultant, pair_decomposition, pair_nonneg, diagonal_in, diagonal_out, gamma_mono,
    gamma_one_le, cross, weighted_bound⟩

theorem weighted_prefix_bound (prox : Proximity) {P : ℤ[X]} {L : ℕ} {h : ℝ}
    (hP : NonReciprocalUnit P) (hR : SmallHouse P) (hs : Spectral L h) (M : ℕ) :
    ∑ n ∈ range M, weightedTerm P L h (n + 1) ≤ energyBudget P L h := by
  refine ((weighted_summable hP hR hs).sum_le_tsum (range M) (fun n _ => ?_)).trans
    (weighted_bound prox hP hR hs)
  unfold weightedTerm
  rw [energyTerm_eq_energy hP]
  exact mul_nonneg (spectralWeight_pos hs (by positivity)).le (by unfold energy; positivity)

end
end BoydClean.Below

#print axioms BoydClean.Below.resultant_energy_identity
#print axioms BoydClean.Below.finite_resultant_identity
#print axioms BoydClean.Below.fejer_expansion
#print axioms BoydClean.Below.reflectedGreen_le_resultantKernel
#print axioms BoydClean.Below.energy_proof
#print axioms BoydClean.Below.weighted_prefix_bound
