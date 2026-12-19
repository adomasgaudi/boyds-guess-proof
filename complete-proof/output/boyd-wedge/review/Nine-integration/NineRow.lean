import GodelMonodromy.BoydClean.LargeDegree.Row
import NineEnergy
import NineQuartic
import NineWeighted
import NineData

namespace BoydClean.Nine

open Finset PowerSeries
open scoped Polynomial
open BoydNine (ScalarRow)

noncomputable section

private theorem C_pos : 0 < BoydNine.C := by norm_num [BoydNine.C]

/-- The strict plastic comparison can be checked with rational arithmetic and
seven Taylor terms past the constant term. -/
theorem plastic_threshold_lt : plastic ^ ((3 : ℝ) / 2) < Real.exp BoydNine.C := by
  have hplastic := plastic_le_of_cubic (M := 1.32472) (by norm_num) (by norm_num)
  have ht := Real.sum_le_exp_of_nonneg (x := 2 * BoydNine.C) (by positivity [C_pos]) 8
  simp [Finset.sum_range_succ, Nat.factorial] at ht
  norm_num [BoydNine.C] at ht
  have hs : (plastic ^ ((3 : ℝ) / 2)) ^ 2 < (Real.exp BoydNine.C) ^ 2 := by
    rw [rpow_three_halves_sq plastic_pos.le, plastic_cube, ← Real.exp_nat_mul]
    norm_num [BoydNine.C]
    linarith
  by_contra! h
  exact hs.not_ge (pow_le_pow_left₀ (Real.exp_pos _).le h 2)

private theorem below_mismatch_sum {f : ℕ → ℝ} (m : ℕ) :
    (∑ i ∈ Ico 1 m, f i) = ∑ i ∈ range (m - 1), f (i + 1) := by
  rw [sum_Ico_eq_sum_range]
  simp only [Nat.add_comm 1]

/-- Combine the arithmetic mismatch, the Schur head penalty and the weighted
coefficient budget into (7), including roots exactly at the comparison radius. -/
theorem scaled_mismatch_bound {P : ℤ[X]} (hP : NonReciprocalUnit P)
    (hroot : ∀ a ∈ rts P, ‖a‖ ≤ Real.exp (BoydNine.C / P.natDegree)) :
    let m := firstIndex P
    let u : ℝ := (m : ℝ) / P.natDegree
    let H := h P (Real.exp (BoydNine.C / P.natDegree)) m
    let L := |H m|
    Real.exp (BoydNine.C * u) ≤
      2 * Real.sinh BoydNine.C + L + BoydNine.penalty * (BoydNine.energy u - L ^ 2) := by
  let m := firstIndex P
  let u : ℝ := (m : ℝ) / P.natDegree
  let H := h P (Real.exp (BoydNine.C / P.natDegree)) m
  let Z := skewTrace P m / (m : ℝ)
  let L := |H m|
  let c := Real.exp (-BoydNine.C)
  have hm : 0 < m := hP.one_le_firstIndex
  have hc : 0 < c := Real.exp_pos _
  have hzjet := scaled_jet_closed hP C_pos hroot
  dsimp only at hzjet
  obtain ⟨hz, g, -, hrec, hhead, hprefix⟩ := hzjet
  change 1 ≤ |Z| at hz
  change c * (Real.exp (BoydNine.C * u) * Z) =
    coeff m g + c * H m + ∑ i ∈ range (m - 1), H (i + 1) * coeff (m - 1 - i) g at hrec
  change |coeff m g| ≤ 1 - c ^ 2 -
    (∑ i ∈ range (m - 1), (coeff (i + 1) g) ^ 2) / 2 at hhead
  have hprefix' (N : ℕ) (hN : N ≤ m) :
      (∑ j ∈ Ico 1 N, NineWeighted.x m j ^ 2 * (coeff j g) ^ 2) ≤ ∑ j ∈ Ico 1 N, H j ^ 2 := by
    rw [below_mismatch_sum, below_mismatch_sum]
    have hNm : N - 1 < m := by omega
    exact hprefix (N - 1) hNm
  have hweighted := NineWeighted.weighted_error_cap hprefix'
    (fun _ hx => NineQuartic.ratio_nonneg hx) NineQuartic.ratio_antitone
    (fun _ hx => NineQuartic.A_pos hx) (fun _ _ => NineQuartic.complementary_weight)
    (fun _ => NineQuartic.weight_bound)
  rw [below_mismatch_sum, below_mismatch_sum, below_mismatch_sum] at hweighted
  have hsum : (∑ i ∈ range (m - 1), |H (i + 1) * coeff (m - (i + 1)) g|) =
      ∑ i ∈ range (m - 1), |H (i + 1) * coeff (m - 1 - i) g| := by
    apply sum_congr rfl
    intro i _
    rw [show m - (i + 1) = m - 1 - i by omega]
  rw [hsum] at hweighted
  have hweighted' :
      (∑ i ∈ range (m - 1), |H (i + 1) * coeff (m - 1 - i) g|) -
        (∑ i ∈ range (m - 1), (coeff (i + 1) g) ^ 2) / 2 ≤
          (3 / 25) * ∑ i ∈ range (m - 1), H (i + 1) ^ 2 / x m (i + 1) ^ 3 := by
    simpa only [NineQuartic.q, show (6 / 25 : ℝ) / 2 = 3 / 25 by norm_num,
      NineWeighted.x, x] using hweighted
  have henergy := energy_tail hm H _ (scaled_prefix_energy_closed hP C_pos m hm hroot)
  change ∑ i ∈ range (m - 1), H (i + 1) ^ 2 / x m (i + 1) ^ 3 ≤
    BoydNine.energy u - L ^ 2 at henergy
  have ha :
      c * Real.exp (BoydNine.C * u) ≤ |coeff m g| + c * L +
        ∑ i ∈ range (m - 1), |H (i + 1) * coeff (m - 1 - i) g| := calc
    _ ≤ c * Real.exp (BoydNine.C * u) * |Z| := by
      simpa only [mul_one] using mul_le_mul_of_nonneg_left hz (by positivity)
    _ = |c * (Real.exp (BoydNine.C * u) * Z)| := by
      rw [abs_mul, abs_mul, abs_of_pos hc, abs_of_pos (Real.exp_pos _)]
      ring
    _ ≤ _ := by
      rw [hrec]
      exact (abs_add_le ..).trans (add_le_add
        ((abs_add_le ..).trans (by rw [abs_mul, abs_of_pos hc]))
        (abs_sum_le_sum_abs _ _))
  have hbudget : c * Real.exp (BoydNine.C * u) ≤
      1 - c ^ 2 + c * L + (3 / 25) * (BoydNine.energy u - L ^ 2) := by
    linarith only [ha, hhead, hweighted', henergy]
  have hcprod : c * Real.exp BoydNine.C = 1 := by
    rw [show c = Real.exp (-BoydNine.C) from rfl, ← Real.exp_add, neg_add_cancel, Real.exp_zero]
  have hsinh : 2 * Real.sinh BoydNine.C = Real.exp BoydNine.C - c := by
    rw [Real.sinh_eq]
    change 2 * ((Real.exp BoydNine.C - c) / 2) = Real.exp BoydNine.C - c
    ring
  have hcpenalty : c * BoydNine.penalty = 3 / 25 := by
    rw [BoydNine.penalty, ← mul_left_comm, hcprod, mul_one]
  change Real.exp (BoydNine.C * u) ≤
    2 * Real.sinh BoydNine.C + L + BoydNine.penalty * (BoydNine.energy u - L ^ 2)
  apply le_of_mul_le_mul_left _ hc
  rw [mul_add, mul_add, hsinh, mul_sub, hcprod, ← pow_two, ← mul_assoc, hcpenalty]
  exact hbudget

/-- Provided the exact circle and exception certificates hold, some root
exceeds the exponential cutoff whenever the mismatch index is at most d/9. -/
theorem row_nine_index_of_certificates {P : ℤ[X]} (hP : NonReciprocalUnit P)
    (hd : 9 * firstIndex P ≤ P.natDegree)
    (circles : CircleCertificates) (exceptions : ExceptionCertificates) :
    ∃ a ∈ rts P, Real.exp BoydNine.C < ‖a‖ ^ P.natDegree := by
  let m := firstIndex P
  let d := P.natDegree
  let u : ℝ := (m : ℝ) / d
  let H := h P (Real.exp (BoydNine.C / d)) m
  have hm : 0 < m := hP.one_le_firstIndex
  have hdp : 0 < d := hP.admissible.natDegree_pos
  have hdR : 0 < (d : ℝ) := by exact_mod_cast hdp
  have hu0 : 0 < u := by dsimp only [u]; positivity
  have hu9 : u ≤ 1 / 9 := by
    change (m : ℝ) / d ≤ 1 / 9
    have hd' : (9 : ℝ) * m ≤ d := by exact_mod_cast hd
    apply (div_le_iff₀ hdR).mpr
    linarith
  by_contra! hsmall
  have hr : ∀ a ∈ rts P, ‖a‖ ≤ Real.exp (BoydNine.C / d) := by
    intro a ha
    by_contra! hn
    have hpow := pow_lt_pow_left₀ hn (Real.exp_pos (BoydNine.C / d)).le hdp.ne'
    rw [← Real.exp_nat_mul, mul_div_cancel₀ _ hdR.ne'] at hpow
    exact (hsmall a ha).not_gt hpow
  apply BoydNine.scalarContradiction hu0.le hu9 (abs_nonneg (H m)) (scaled_mismatch_bound hP hr)
  intro r _ hru
  have hU : 0 < r.radius := by cases r <;> norm_num [ScalarRow.radius]
  have hFB : r.discBound ≤ r.circleBound := by
    cases r <;> norm_num [ScalarRow.discBound, ScalarRow.circleBound]
  have hrU : r.right ≤ r.radius := by cases r <;> norm_num [ScalarRow.right, ScalarRow.radius]
  have hnorm := NineTrace.normalized_trace_bound (by norm_num : 0 < (1000000 : ℕ))
    C_pos hU hFB (circles r) hP.admissible.monic hP.toCircleFreeUnit.noCircle hm
    (index_bound hP).1 (hru.trans hrU) hr (exceptions hP hd hr r)
  have he : |H m| = 2 * BoydNine.C * BoydNine.sinhc (BoydNine.C * u) *
      (|trace P m| / d) := abs_error_eq C_pos hdp hm
  have hmult : 0 ≤ 2 * BoydNine.C * BoydNine.sinhc (BoydNine.C * u) := by
    rw [BoydNine.sinhc, ite_eq_right (mul_pos C_pos hu0).ne']
    exact mul_nonneg (mul_nonneg (by norm_num) C_pos.le)
      (div_nonneg (Real.sinh_nonneg_iff.mpr (mul_pos C_pos hu0).le) (mul_pos C_pos hu0).le)
  rw [he, BoydNine.traceCap_eq]
  exact mul_le_mul_of_nonneg_left hnorm hmult

/-- The conditional nine-to-one row in the same form as the existing 31-to-one
row. The unit case exceeds the plastic threshold strictly. -/
theorem row_nine_degree_of_certificates {P : ℤ[X]} (hP : Admissible P)
    (hn : ¬ Reciprocal P) (hd : 9 * kIn P ≤ P.natDegree)
    (circles : CircleCertificates) (exceptions : ExceptionCertificates) : BoydIneq plastic P := by
  by_cases hu : IsUnit (P.coeff 0)
  · have hunit : NonReciprocalUnit P := ⟨hP, hu, hn⟩
    have hindex := (Nat.mul_le_mul_left 9 (index_bound hunit).1).trans hd
    obtain ⟨a, ha, hbound⟩ := row_nine_index_of_certificates hunit hindex circles exceptions
    exact ⟨a, ha, (plastic_threshold_lt.trans hbound).le⟩
  exact row_nonunit hP hu

end
end BoydClean.Nine

#print axioms BoydClean.Nine.plastic_threshold_lt
#print axioms BoydClean.Nine.scaled_mismatch_bound
#print axioms BoydClean.Nine.row_nine_index_of_certificates
#print axioms BoydClean.Nine.row_nine_degree_of_certificates
