import GodelMonodromy.BoydClean.Basic.Roots
import GodelMonodromy.BoydClean.Arith.ResultantLog
import Mathlib.Analysis.Complex.Hadamard
import Mathlib.Analysis.Calculus.Deriv.Polynomial
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp

open scoped BigOperators
open Set Polynomial

namespace BoydClean.NineTrace

private theorem norm_le_on_disk {f : ℂ → ℂ} (hd : Differentiable ℂ f)
    {R M : ℝ} (hR : 0 < R) (hM : ∀ z, ‖z‖ = R → ‖f z‖ ≤ M)
    {z : ℂ} (hz : ‖z‖ ≤ R) : ‖f z‖ ≤ M := by
  refine Complex.norm_le_of_forall_mem_frontier_norm_le
    (Metric.isBounded_ball (x := (0 : ℂ)) (r := R)) hd.diffContOnCl ?_ ?_
  · intro w hw
    rw [frontier_ball 0 hR.ne'] at hw
    exact hM w (by simpa [Metric.mem_sphere, dist_zero_right] using hw)
  · rw [closure_ball 0 hR.ne']
    simpa [Metric.mem_closedBall, dist_zero_right] using hz

open Complex.HadamardThreeLines in
/-- Logarithmic interpolation between the unit circle and the circle of radius exp T.
The norm form makes the boundary condition meaningful at zeros. -/
theorem norm_le_of_circle_caps {f : ℂ → ℂ} (hd : Differentiable ℂ f)
    {T F B : ℝ} (hT : 0 < T)
    (hF : ∀ z, ‖z‖ = 1 → ‖f z‖ ≤ Real.exp F)
    (hB : ∀ z, ‖z‖ = Real.exp T → ‖f z‖ ≤ Real.exp B)
    {z : ℂ} (hz : ‖z‖ ≤ Real.exp T) :
    ‖f z‖ ≤ Real.exp (F + (B - F) / T * max 0 (Real.log ‖z‖)) := by
  by_cases h : ‖z‖ ≤ 1
  · rw [max_eq_left (Real.log_nonpos (norm_nonneg _) h), mul_zero, add_zero]
    exact norm_le_on_disk hd zero_lt_one hF h
  · have hpos : 0 < ‖z‖ := zero_lt_one.trans (lt_of_not_ge h)
    have hne : z ≠ 0 := norm_pos_iff.mp hpos
    have hl : 0 ≤ Real.log ‖z‖ := Real.log_nonneg (le_of_lt (lt_of_not_ge h))
    have hu : Real.log ‖z‖ ≤ T := by
      exact (Real.log_le_iff_le_exp hpos).mpr hz
    let g : ℂ → ℂ := f ∘ Complex.exp
    have hgd : Differentiable ℂ g := hd.comp Complex.differentiable_exp
    have hgB : BddAbove ((norm ∘ g) '' verticalClosedStrip 0 T) := by
      refine ⟨Real.exp B, ?_⟩
      rintro _ ⟨w, hw, rfl⟩
      exact norm_le_on_disk hd (Real.exp_pos T) hB
        (by rw [Complex.norm_exp]; exact Real.exp_le_exp.mpr hw.2)
    have hleft : ∀ w ∈ Complex.re ⁻¹' ({0} : Set ℝ), ‖g w‖ ≤ Real.exp F := by
      intro w hw
      have hw0 : w.re = 0 := hw
      exact hF _ (by rw [Complex.norm_exp, hw0, Real.exp_zero])
    have hright : ∀ w ∈ Complex.re ⁻¹' ({T} : Set ℝ), ‖g w‖ ≤ Real.exp B := by
      intro w hw
      have hwT : w.re = T := hw
      exact hB _ (by rw [Complex.norm_exp, hwT])
    have hstrip : z.log ∈ verticalClosedStrip 0 T := by
      change z.log.re ∈ Set.Icc 0 T
      rw [Complex.log_re]
      exact ⟨hl, hu⟩
    have hinterp := norm_le_interp_of_mem_verticalClosedStrip' hT hstrip
      hgd.diffContOnCl hgB hleft hright
    change ‖f (Complex.exp z.log)‖ ≤ _ at hinterp
    rw [Complex.exp_log hne, Complex.log_re, sub_zero, sub_zero, ← Real.exp_mul,
      ← Real.exp_mul, ← Real.exp_add] at hinterp
    rw [max_eq_right hl]
    convert hinterp using 2
    ring

/-- Auxiliary evaluation in the complex field. -/
noncomputable def evalAux (Q : ℤ[X]) (z : ℂ) : ℂ := (Q.map (algebraMap ℤ ℂ)).eval z

noncomputable section

/-- The holomorphic product obtained by clearing the common weight denominator. -/
def auxProduct {ι : Type*} (s : Finset ι) (Q : ι → ℤ[X]) (n : ι → ℕ)
    (N : ℕ) (z : ℂ) : ℂ :=
  Complex.exp ((N : ℂ) * z) * ∏ j ∈ s, evalAux (Q j) z ^ n j

/-- Caps at the two circles, expressed without a logarithm at zeros. -/
structure CircleCaps {ι : Type*} (s : Finset ι) (Q : ι → ℤ[X]) (n : ι → ℕ)
    (N : ℕ) (T F B : ℝ) : Prop where
  inner : ∀ z, ‖z‖ = 1 → ‖auxProduct s Q n N z‖ ≤ Real.exp ((N : ℝ) * F)
  outer : ∀ z, ‖z‖ = Real.exp T → ‖auxProduct s Q n N z‖ ≤ Real.exp ((N : ℝ) * B)

private theorem differentiable_auxProduct {ι : Type*} (s : Finset ι)
    (Q : ι → ℤ[X]) (n : ι → ℕ) (N : ℕ) :
    Differentiable ℂ (auxProduct s Q n N) := by
  unfold auxProduct
  apply Differentiable.mul
  · exact Complex.differentiable_exp.comp (differentiable_id.const_mul (N : ℂ))
  · exact Differentiable.fun_finsetProd fun j _ =>
      ((Q j).map (algebraMap ℤ ℂ)).differentiable.pow (n j)

private theorem log_norm_auxProduct {ι : Type*} (s : Finset ι)
    (Q : ι → ℤ[X]) (n : ι → ℕ) (N : ℕ) (z : ℂ)
    (hne : ∀ j ∈ s, evalAux (Q j) z ≠ 0) :
    Real.log ‖auxProduct s Q n N z‖ =
      (N : ℝ) * z.re + ∑ j ∈ s, (n j : ℝ) * Real.log ‖evalAux (Q j) z‖ := by
  have hp : ∀ j ∈ s, evalAux (Q j) z ^ n j ≠ 0 := fun j hj => pow_ne_zero _ (hne j hj)
  rw [auxProduct, norm_mul, Complex.norm_exp, Real.log_mul (Real.exp_ne_zero _)
    (norm_ne_zero_iff.mpr (Finset.prod_ne_zero_iff.mpr hp)), Real.log_exp,
    ← Complex.ofReal_natCast, norm_prod,
    Real.log_prod (fun j hj => norm_ne_zero_iff.mpr (hp j hj))]
  simp [Complex.mul_re, Real.log_pow]

/-- Translate a log cap checked away from auxiliary zeros into a norm cap.
At a zero, its positive exponent makes the entire product vanish. -/
theorem norm_cap_of_log_cap {ι : Type*} {s : Finset ι} {Q : ι → ℤ[X]} {n : ι → ℕ}
    {N : ℕ} (hn : ∀ j ∈ s, 0 < n j) {z : ℂ} {M : ℝ}
    (hlog : (∀ j ∈ s, evalAux (Q j) z ≠ 0) →
      (N : ℝ) * z.re + ∑ j ∈ s, (n j : ℝ) * Real.log ‖evalAux (Q j) z‖ ≤
        (N : ℝ) * M) :
    ‖auxProduct s Q n N z‖ ≤ Real.exp ((N : ℝ) * M) := by
  by_cases h : ∀ j ∈ s, evalAux (Q j) z ≠ 0
  · have hpos : 0 < ‖auxProduct s Q n N z‖ := by
      refine norm_pos_iff.mpr (mul_ne_zero (Complex.exp_ne_zero _) ?_)
      exact Finset.prod_ne_zero_iff.mpr fun j hj => pow_ne_zero _ (h j hj)
    rw [← Real.log_le_iff_le_exp hpos, log_norm_auxProduct s Q n N z h]
    exact hlog h
  · push Not at h
    obtain ⟨j, hj, hj0⟩ := h
    have hp : (∏ k ∈ s, evalAux (Q k) z ^ n k) = 0 :=
      Finset.prod_eq_zero hj (by rw [hj0, zero_pow (hn j hj).ne'])
    rw [auxProduct, hp, mul_zero, norm_zero]
    exact (Real.exp_pos _).le

/-- At every point where the logarithmic terms are finite, the circle caps give
the required majorant. The interpolation argument also permits auxiliary
polynomial zeros on either boundary circle. -/
theorem pointwise_of_circle_caps {ι : Type*} {s : Finset ι} {Q : ι → ℤ[X]}
    {n : ι → ℕ} {N : ℕ} {T F B : ℝ} (hT : 0 < T) (caps : CircleCaps s Q n N T F B)
    {z : ℂ} (hz : ‖z‖ ≤ Real.exp T) (hne : ∀ j ∈ s, evalAux (Q j) z ≠ 0) :
    (N : ℝ) * z.re + ∑ j ∈ s, (n j : ℝ) * Real.log ‖evalAux (Q j) z‖ ≤
      (N : ℝ) * (F + (B - F) / T * max 0 (Real.log ‖z‖)) := by
  have h := norm_le_of_circle_caps (differentiable_auxProduct s Q n N) hT
    caps.inner caps.outer hz
  have hpos : 0 < ‖auxProduct s Q n N z‖ := by
    refine norm_pos_iff.mpr (mul_ne_zero (Complex.exp_ne_zero _) ?_)
    exact Finset.prod_ne_zero_iff.mpr fun j hj => pow_ne_zero _ (hne j hj)
  have hl := Real.log_le_log hpos h
  rw [log_norm_auxProduct s Q n N z hne, Real.log_exp] at hl
  convert hl using 1
  ring

private theorem evalAux_comp_signed (Q : ℤ[X]) (η : ℤ) (m : ℕ) (a : ℂ) :
    evalAux (Q.comp (Polynomial.C η * X ^ m)) a = evalAux Q ((η : ℂ) * a ^ m) := by
  simp [evalAux, map_comp, eval_comp]

/-- Each auxiliary log sum is nonnegative by the nonzero integer resultant. -/
theorem sum_log_signed_eval_nonneg {P Q : ℤ[X]} (hm : P.Monic) (η : ℤ) (m : ℕ)
    (hne : ∀ a ∈ rts P, evalAux Q ((η : ℂ) * a ^ m) ≠ 0) :
    0 ≤ ((rts P).map (fun a => Real.log ‖evalAux Q ((η : ℂ) * a ^ m)‖)).sum := by
  have hne' : ∀ a ∈ rts P, evalAux (Q.comp (Polynomial.C η * X ^ m)) a ≠ 0 := by
    intro a ha
    rw [evalAux_comp_signed]
    exact hne a ha
  have h := sum_log_norm_eval_nonneg hm hne'
  change 0 ≤ ((rts P).map (fun a =>
    Real.log ‖evalAux (Q.comp (Polynomial.C η * X ^ m)) a‖)).sum at h
  simp only [evalAux_comp_signed] at h
  exact h

private theorem sum_log_pos_signed {P : ℤ[X]} (hc : NoCircleRoot P) (m : ℕ)
    {η : ℤ} (hη : η = 1 ∨ η = -1) :
    ((rts P).map (fun a => max 0 (Real.log ‖(η : ℂ) * a ^ m‖))).sum =
      (m : ℝ) * logMahler P := by
  have hn : ∀ a : ℂ, ‖(η : ℂ) * a ^ m‖ = ‖a‖ ^ m := by
    rcases hη with rfl | rfl <;> simp [norm_pow]
  simp only [hn, Real.log_pow]
  rw [rts_eq_inside_add_outside hc, Multiset.map_add, Multiset.sum_add, logMahler,
    ← Multiset.sum_map_mul_left]
  have hi : (insideRoots P).map (fun a => max 0 ((m : ℝ) * Real.log ‖a‖)) =
      (insideRoots P).map (fun _ => (0 : ℝ)) := by
    apply Multiset.map_congr rfl
    intro a ha
    exact max_eq_left (mul_nonpos_of_nonneg_of_nonpos (Nat.cast_nonneg _)
      (Real.log_nonpos (norm_nonneg _) (Multiset.mem_filter.mp ha).2.le))
  have ho : (outsideRoots P).map (fun a => max 0 ((m : ℝ) * Real.log ‖a‖)) =
      (outsideRoots P).map (fun a => (m : ℝ) * Real.log ‖a‖) := by
    apply Multiset.map_congr rfl
    intro a ha
    exact max_eq_right (mul_nonneg (Nat.cast_nonneg _)
      (Real.log_nonneg (Multiset.mem_filter.mp ha).2.le))
  simp [hi, ho]

/-- Sum a row's two circle caps over all signed powers of roots, retaining
multiplicities. This separates the analytic bound from the degree-based
exclusion of shared roots with the auxiliary polynomials. -/
theorem signed_sum_bound {ι : Type*} {s : Finset ι} {Q : ι → ℤ[X]}
    {n : ι → ℕ} {N : ℕ} {T F B : ℝ} (hN : 0 < N) (hT : 0 < T)
    (caps : CircleCaps s Q n N T F B) {P : ℤ[X]} (hm : P.Monic) (hc : NoCircleRoot P)
    (m : ℕ) {η : ℤ} (hη : η = 1 ∨ η = -1)
    (hr : ∀ a ∈ rts P, ‖a‖ ^ m ≤ Real.exp T)
    (hne : ∀ j ∈ s, ∀ a ∈ rts P, evalAux (Q j) ((η : ℂ) * a ^ m) ≠ 0) :
    (η : ℝ) * ((rts P).map (fun a => a ^ m)).sum.re ≤
      (P.natDegree : ℝ) * F + (B - F) / T * ((m : ℝ) * logMahler P) := by
  let L := (rts P).toList
  let a : Fin L.length → ℂ := fun i => L[i.1]
  let z := fun i => (η : ℂ) * a i ^ m
  have ha (i : Fin L.length) : a i ∈ rts P :=
    Multiset.mem_toList.mp (List.getElem_mem i.isLt)
  have hsum {K : Type} [AddCommMonoid K] (f : ℂ → K) :
      ∑ i, f (a i) = ((rts P).map f).sum := by
    unfold a
    rw [Fin.sum_univ_fun_getElem L f]
    simp [L]
  have hz (i : Fin L.length) : ‖z i‖ ≤ Real.exp T := by
    rcases hη with rfl | rfl <;> simpa [z, norm_pow] using hr _ (ha i)
  have hpoint (i : Fin L.length) :=
    pointwise_of_circle_caps hT caps (hz i) (fun j hj => hne j hj _ (ha i))
  have htotal := Finset.sum_le_sum (s := Finset.univ) (fun i _ => hpoint i)
  have haux : 0 ≤ ∑ j ∈ s, ∑ i, (n j : ℝ) * Real.log ‖evalAux (Q j) (z i)‖ := by
    refine Finset.sum_nonneg fun j hj => ?_
    rw [← Finset.mul_sum, show (∑ i, Real.log ‖evalAux (Q j) (z i)‖) = _ from
      hsum (fun w => Real.log ‖evalAux (Q j) ((η : ℂ) * w ^ m)‖)]
    exact mul_nonneg (Nat.cast_nonneg _) (sum_log_signed_eval_nonneg hm η m (hne j hj))
  have hbase : ∑ i, (z i).re = (η : ℝ) * ((rts P).map (fun a => a ^ m)).sum.re := by
    simp only [z, Complex.mul_re, Complex.intCast_re, Complex.intCast_im, zero_mul,
      sub_zero, ← Finset.mul_sum, ← Complex.re_sum]
    rw [hsum (fun a => a ^ m)]
  have hlogs : ∑ i, max 0 (Real.log ‖z i‖) = (m : ℝ) * logMahler P :=
    (hsum (fun w => max 0 (Real.log ‖(η : ℂ) * w ^ m‖))).trans
      (sum_log_pos_signed hc m hη)
  simp only [Finset.sum_add_distrib, ← Finset.mul_sum] at htotal
  rw [Finset.sum_comm (s := Finset.univ) (t := s), hbase, hlogs] at htotal
  have hlen : L.length = P.natDegree := by simp [L, card_rts hm]
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, hlen] at htotal
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  apply le_of_mul_le_mul_left _ hN'
  linarith

/-- The normalized trace bound in (8), before multiplication by the hyperbolic factor. -/
theorem normalized_trace_bound {ι : Type*} {s : Finset ι} {Q : ι → ℤ[X]}
    {n : ι → ℕ} {N : ℕ} {C U F B : ℝ} (hN : 0 < N) (hC : 0 < C) (hU : 0 < U)
    (hFB : F ≤ B) (caps : CircleCaps s Q n N (C * U) F B)
    {P : ℤ[X]} (hm : P.Monic) (hc : NoCircleRoot P) {m : ℕ} (hm0 : 0 < m)
    (hmk : m ≤ kIn P) (hu : (m : ℝ) / P.natDegree ≤ U)
    (hr : ∀ a ∈ rts P, ‖a‖ ≤ Real.exp (C / P.natDegree))
    (hne : ∀ η : ℤ, (η = 1 ∨ η = -1) →
      ∀ j ∈ s, ∀ a ∈ rts P, evalAux (Q j) ((η : ℂ) * a ^ m) ≠ 0) :
    |((rts P).map (fun a => a ^ m)).sum.re| / P.natDegree ≤
      F + (B - F) * (1 - (m : ℝ) / P.natDegree) * ((m : ℝ) / P.natDegree) / U := by
  have hmdeg := hmk.trans (kIn_le hm)
  have hd : (0 : ℝ) < P.natDegree := by exact_mod_cast hm0.trans_le hmdeg
  have hmR : (0 : ℝ) ≤ m := Nat.cast_nonneg _
  have hr' (a) (ha : a ∈ rts P) : ‖a‖ ^ m ≤ Real.exp (C * U) := by
    calc
      ‖a‖ ^ m ≤ (Real.exp (C / P.natDegree)) ^ m := pow_le_pow_left₀ (norm_nonneg _) (hr a ha) _
      _ = Real.exp (C * ((m : ℝ) / P.natDegree)) := by
        rw [← Real.exp_nat_mul]
        congr 1
        ring
      _ ≤ Real.exp (C * U) := Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left hu hC.le)
  have hM : logMahler P ≤ ((P.natDegree : ℝ) - kIn P) * (C / P.natDegree) := by
    have hsum : logMahler P ≤ (outsideRoots P).card • (C / P.natDegree) := by
      rw [logMahler, ← Multiset.card_map (f := fun a => Real.log ‖a‖) (s := outsideRoots P)]
      refine Multiset.sum_le_card_nsmul _ _ ?_
      intro y hy
      obtain ⟨a, ha, rfl⟩ := Multiset.mem_map.mp hy
      rw [Real.log_le_iff_le_exp (one_pos.trans (Multiset.mem_filter.mp ha).2)]
      exact hr _ (Multiset.mem_of_mem_filter ha)
    rw [nsmul_eq_mul, card_outsideRoots hm hc, Nat.cast_sub (kIn_le hm)] at hsum
    exact hsum
  have hM' : logMahler P ≤ ((P.natDegree : ℝ) - m) * (C / P.natDegree) :=
    hM.trans (mul_le_mul_of_nonneg_right
      (sub_le_sub_left (by exact_mod_cast hmk) _) (div_nonneg hC.le hd.le))
  have hs (η : ℤ) (hη : η = 1 ∨ η = -1) :=
    signed_sum_bound hN (mul_pos hC hU) caps hm hc m hη hr' (hne η hη)
  have hp := hs 1 (Or.inl rfl)
  have hn := hs (-1) (Or.inr rfl)
  push_cast at hp hn
  simp only [one_mul, neg_one_mul] at hp hn
  apply (div_le_iff₀ hd).mpr
  calc
    _ ≤ (P.natDegree : ℝ) * F + (B - F) / (C * U) * ((m : ℝ) * logMahler P) :=
      abs_le'.mpr ⟨hp, hn⟩
    _ ≤ (P.natDegree : ℝ) * F + (B - F) / (C * U) *
        ((m : ℝ) * (((P.natDegree : ℝ) - m) * (C / P.natDegree))) :=
      add_le_add (le_refl _) (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hM' hmR)
        (div_nonneg (sub_nonneg.mpr hFB) (mul_pos hC hU).le))
    _ = _ := by
      field_simp [hd.ne', hC.ne', hU.ne']

/-- Equation (8) in the form valid for positive mismatch index: the value
of sinhc at Cu is sinh(Cu)/(Cu). -/
theorem bound_from_circle_caps {ι : Type*} {s : Finset ι} {Q : ι → ℤ[X]}
    {n : ι → ℕ} {N : ℕ} {C U F B : ℝ} (hN : 0 < N) (hC : 0 < C) (hU : 0 < U)
    (hFB : F ≤ B) (caps : CircleCaps s Q n N (C * U) F B)
    {P : ℤ[X]} (hm : P.Monic) (hc : NoCircleRoot P) {m : ℕ} (hm0 : 0 < m)
    (hmk : m ≤ kIn P) (hu : (m : ℝ) / P.natDegree ≤ U)
    (hr : ∀ a ∈ rts P, ‖a‖ ≤ Real.exp (C / P.natDegree))
    (hne : ∀ η : ℤ, (η = 1 ∨ η = -1) →
      ∀ j ∈ s, ∀ a ∈ rts P, evalAux (Q j) ((η : ℂ) * a ^ m) ≠ 0) :
    let u : ℝ := (m : ℝ) / P.natDegree
    |(2 * Real.sinh (C * u) / (m : ℝ)) * ((rts P).map (fun a => a ^ m)).sum.re| ≤
      2 * C * (Real.sinh (C * u) / (C * u)) * (F + (B - F) * (1 - u) * u / U) := by
  dsimp only
  have hmR : (0 : ℝ) < m := by exact_mod_cast hm0
  have hd : (0 : ℝ) < P.natDegree := by exact_mod_cast hm0.trans_le (hmk.trans (kIn_le hm))
  have hsinh : 0 ≤ Real.sinh (C * ((m : ℝ) / P.natDegree)) :=
    Real.sinh_nonneg_iff.mpr (mul_nonneg hC.le (div_nonneg hmR.le hd.le))
  have hfac : 0 ≤ 2 * C * (Real.sinh (C * ((m : ℝ) / P.natDegree)) /
      (C * ((m : ℝ) / P.natDegree))) := by positivity
  rw [abs_mul, abs_of_nonneg (div_nonneg (mul_nonneg (by norm_num) hsinh) hmR.le)]
  refine le_trans (le_of_eq ?_) (mul_le_mul_of_nonneg_left
    (normalized_trace_bound hN hC hU hFB caps hm hc hm0 hmk hu hr hne) hfac)
  field_simp [hd.ne', hC.ne', hmR.ne']

end
end BoydClean.NineTrace

#print axioms BoydClean.NineTrace.bound_from_circle_caps
