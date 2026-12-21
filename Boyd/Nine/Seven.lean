import AnalyticTools.SchurFunctions.CarlsonPenalty
import AnalyticTools.MahlerMeasure.ScaledEnergy
import AnalyticTools.MahlerMeasure.NonUnit
import Boyd.Wedge.ScaledJet
import Boyd.Nine.Quartic
import Boyd.Nine.Scalar

open AnalyticTools

namespace BoydClean.Nine

open Finset
open PowerSeries (coeff coeff_zero_eq_constantCoeff_apply)
open scoped Polynomial Topology
open BoydNine (C)

noncomputable section

private theorem C_pos : 0 < C := by norm_num [C]

private theorem two_sinh (v : ℝ) : Real.exp v - (Real.exp v)⁻¹ = 2 * Real.sinh v := by
  rw [Real.sinh_eq, Real.exp_neg]; ring

theorem scaled_prefix_energy {P : ℤ[X]} (hP : NonReciprocalUnit P) {C : ℝ} (hC : 0 < C) {m : ℕ}
    (hm : 0 < m) (hroot : ∀ a ∈ rts P, ‖a‖ < Real.exp (C / P.natDegree)) :
    ∑ i ∈ Icc 1 m, h P (Real.exp (C / P.natDegree)) m i ^ 2 / AnalyticTools.Weighted.x m i ^ 3 ≤
      energySq C ((m : ℝ) / P.natDegree) := by
  set d : ℝ := (P.natDegree : ℝ)
  have hd : 0 < d := Nat.cast_pos.mpr hP.admissible.natDegree_pos
  set a := C / d
  have ha : 0 < a := div_pos hC hd
  have hA := scaled_energy hP (Real.one_lt_exp_iff.mpr ha) hroot m
  rw [Real.log_exp] at hA
  let M (v : ℝ) := 4 * (m : ℝ) * a ^ 2 * Real.exp (4 * v) * sinhc v ^ 2
  have hM0 : 0 ≤ M (m * a) := by positivity
  calc _ ≤ ∑ i ∈ Icc 1 m, M (m * a) * ((trace P i / (Real.exp a ^ i) ^ 2) ^ 2 / i) :=
        sum_le_sum fun i hi => by
          obtain ⟨h1, h2⟩ := mem_Icc.mp hi
          have hi : (0 : ℝ) < i := by exact_mod_cast h1
          have hia : 0 < (i : ℝ) * a := mul_pos hi ha
          have e : h P (Real.exp a) m i ^ 2 / AnalyticTools.Weighted.x m i ^ 3 =
              M (i * a) * ((trace P i / (Real.exp a ^ i) ^ 2) ^ 2 / i) := by
            simp only [h, AnalyticTools.Weighted.x, M, sinhc, ite_eq_right hia.ne', ← Real.exp_nat_mul, two_sinh,
              show Real.exp (4 * (i * a)) = Real.exp (i * a) ^ 4 by rw [← Real.exp_nat_mul]; ring_nf]
            field_simp
            rw [← Real.exp_nat_mul]
            ring_nf
          rw [e]
          have hle : (i : ℝ) * a ≤ m * a := mul_le_mul_of_nonneg_right (Nat.cast_le.mpr h2) ha.le
          have hs := sinhc_mono_of_pos hia hle
          have hs0 := sinhc_nonneg hia.le
          refine mul_le_mul_of_nonneg_right ?_ (by positivity)
          simp only [M]
          gcongr
    _ ≤ M (m * a) * (2 * d ^ 2 * a) := by rw [← mul_sum]; exact mul_le_mul_of_nonneg_left hA hM0
    _ = _ := by simp only [M, energySq, a]; field_simp; ring

theorem scaled_prefix_energy_closed {P : ℤ[X]} (hP : NonReciprocalUnit P) {C : ℝ} (hC : 0 < C) {m : ℕ}
    (hm : 0 < m) (hroot : ∀ a ∈ rts P, ‖a‖ ≤ Real.exp (C / P.natDegree)) :
    ∑ i ∈ Icc 1 m, h P (Real.exp (C / P.natDegree)) m i ^ 2 / AnalyticTools.Weighted.x m i ^ 3 ≤
      energySq C ((m : ℝ) / P.natDegree) := by
  set d : ℝ := (P.natDegree : ℝ)
  have hd : 0 < d := Nat.cast_pos.mpr hP.admissible.natDegree_pos
  set u := (m : ℝ) / d
  have hu : 0 < u := by positivity
  let G (c : ℝ) := 8 * c ^ 2 * (c * u) * Real.exp (4 * (c * u)) * (Real.sinh (c * u) / (c * u)) ^ 2
  have hG (c : ℝ) (hc : 0 < c) : G c = energySq c u := by
    simp [G, energySq, sinhc, (mul_pos hc hu).ne']
  rw [← hG C hC]
  have hF : Continuous fun c : ℝ =>
      ∑ i ∈ Icc 1 m, h P (Real.exp (c / d)) m i ^ 2 / AnalyticTools.Weighted.x m i ^ 3 := by
    unfold h; fun_prop (disch := exact fun c => (pow_pos (Real.exp_pos _) _).ne')
  have hGc : ContinuousAt G C := by unfold G; fun_prop (disch := positivity)
  refine le_of_tendsto_of_tendsto (hF.continuousAt.continuousWithinAt (s := Set.Ioi C))
    hGc.continuousWithinAt ?_
  filter_upwards [self_mem_nhdsWithin] with c (hc : C < c)
  rw [hG c (hC.trans hc)]
  exact scaled_prefix_energy hP (hC.trans hc) hm fun z hz =>
    (hroot z hz).trans_lt (Real.exp_lt_exp.mpr ((div_lt_div_iff_of_pos_right hd).mpr hc))

theorem abs_error_eq {P : ℤ[X]} (hd : 0 < P.natDegree) {m : ℕ} (hm : 0 < m) :
    |h P (Real.exp (C / P.natDegree)) m m| =
      2 * C * sinhc (C * (m / P.natDegree)) * (|trace P m| / P.natDegree) := by
  have hdR : (0 : ℝ) < P.natDegree := by exact_mod_cast hd
  have hv : 0 < C * (m / P.natDegree) := mul_pos C_pos (by positivity)
  have hpow : Real.exp (C / P.natDegree) ^ m = Real.exp (C * (m / P.natDegree)) := by
    rw [← Real.exp_nat_mul]; ring_nf
  rw [h, hpow, two_sinh, sinhc, ite_eq_right hv.ne', abs_div, abs_mul, abs_of_nonneg (mul_nonneg
    zero_le_two (Real.sinh_nonneg_iff.mpr hv.le)), abs_of_pos (by exact_mod_cast hm : (0 : ℝ) < m)]
  have := C_pos.ne'
  field_simp

private theorem Ico_eq_range (m : ℕ) (f : ℕ → ℝ) :
    ∑ i ∈ Ico 1 m, f i = ∑ i ∈ range (m - 1), f (i + 1) := by
  rw [sum_Ico_eq_sum_range]; simp only [Nat.add_comm 1]

theorem scaled_mismatch_bound {P : ℤ[X]} (hP : NonReciprocalUnit P)
    (hroot : ∀ a ∈ rts P, ‖a‖ ≤ Real.exp (C / P.natDegree)) :
    Real.exp (C * ((firstIndex P : ℝ) / P.natDegree)) ≤ 2 * Real.sinh C +
      |h P (Real.exp (C / P.natDegree)) (firstIndex P) (firstIndex P)| + 3 / 25 * Real.exp C *
      (energySq C ((firstIndex P : ℝ) / P.natDegree) -
        |h P (Real.exp (C / P.natDegree)) (firstIndex P) (firstIndex P)| ^ 2) := by
  set m := firstIndex P
  set d : ℝ := (P.natDegree : ℝ)
  set r := Real.exp (C / d)
  set H := h P r m
  set c := Real.exp (-C)
  have hd : 0 < d := Nat.cast_pos.mpr hP.admissible.natDegree_pos
  have hm : 0 < m := hP.one_le_firstIndex
  have hm' : (0 : ℝ) < m := by exact_mod_cast hm

  obtain ⟨g, hg, hc, hlog⟩ := scaled_closed hP (Real.one_lt_exp_iff.mpr (div_pos C_pos hd)) hroot
  rw [← Real.exp_nat_mul, show d * (C / d) = C by field_simp, ← Real.exp_neg] at hc
  have hcn : coeff 0 g ≠ 0 := by rw [hc]; positivity
  have hHi (i : ℕ) : (m : ℝ) * H i = (r ^ i - (r ^ i)⁻¹) * trace P i := by
    simp only [H, h]; field_simp
  have hlog' (i : ℕ) (hi : 1 ≤ i) : logDerivCoeff g i = r ^ i * skewTrace P i - m * H i := by
    rw [hlog i hi, hHi]; rfl

  have hprefix := AnalyticTools.Weighted.prefix_contraction_of_logDeriv (h := H) hg
    (by rwa [← coeff_zero_eq_constantCoeff_apply]) fun j hj => by
      rw [hlog' j (mem_Ico.mp hj).1, skewTrace_of_lt hP.one_le_firstIndex (mem_Ico.mp hj).2]; ring
  have hw := NineQuartic.weighted_error_cap (b := fun j => coeff j g) hprefix
  have he := scaled_prefix_energy_closed hP C_pos hm hroot
  rw [← insert_right_Ico hm, sum_insert (by simp), AnalyticTools.Weighted.x, div_self hm'.ne', one_pow,
    div_one] at he

  have hZ : (m : ℝ) ≤ |skewTrace P m| := firstIndex_le_abs_skewTrace hP.monic hP.unit hP.notReciprocal
  have hrec := mismatch_recurrence hcn hm H (Real.exp (C * (m / d)) * (skewTrace P m / m)) fun i hi => by
    rw [hlog' _ (by omega)]
    split_ifs with he
    · rw [he, ← Real.exp_nat_mul]; field_simp
    · rw [skewTrace_of_lt hP.one_le_firstIndex (by have := mem_range.mp hi; omega)]; ring
  have hhead := head_penalty hg hm
  rw [hc] at hrec hhead
  simp only [Nat.sub_sub, Nat.add_comm 1] at hrec
  simp only [Ico_eq_range] at hw he
  have habs : c * Real.exp (C * (m / d)) ≤ |coeff m g| + c * |H m| +
      ∑ i ∈ range (m - 1), |H (i + 1) * coeff (m - (i + 1)) g| := by
    calc _ ≤ |c * (Real.exp (C * (m / d)) * (skewTrace P m / m))| := by
          rw [abs_mul, abs_mul, abs_div, abs_of_pos (Real.exp_pos _), abs_of_pos (Real.exp_pos _),
            abs_of_pos hm']
          exact mul_le_mul_of_nonneg_left (le_mul_of_one_le_right (Real.exp_pos _).le
            ((one_le_div hm').mpr hZ)) (Real.exp_pos _).le
      _ ≤ _ := by
          rw [hrec]
          refine (abs_add_le _ _).trans (add_le_add ((abs_add_le _ _).trans ?_) (abs_sum_le_sum_abs _ _))
          rw [abs_mul, abs_of_pos (Real.exp_pos _)]

  have hcC : c * Real.exp C = 1 := by rw [← Real.exp_add, neg_add_cancel, Real.exp_zero]
  have e : c * (2 * Real.sinh C + |H m| + 3 / 25 * Real.exp C *
      (energySq C (m / d) - |H m| ^ 2)) =
      1 - c ^ 2 + c * |H m| + 3 / 25 * (energySq C (m / d) - |H m| ^ 2) := by
    rw [Real.sinh_eq]
    linear_combination (1 + 3 / 25 * (energySq C (m / d) - |H m| ^ 2)) * hcC
  have key : c * Real.exp (C * (m / d)) ≤ c * (2 * Real.sinh C + |H m| +
      3 / 25 * Real.exp C * (energySq C (m / d) - |H m| ^ 2)) := by
    rw [e]; linarith [habs, hhead, hw, he, sq_abs (H m)]
  exact le_of_mul_le_mul_left key (Real.exp_pos _)

end

end BoydClean.Nine
