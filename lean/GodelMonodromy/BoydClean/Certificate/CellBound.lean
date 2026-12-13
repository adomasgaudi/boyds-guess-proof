import GodelMonodromy.BoydClean.Certificate.CertLemma
import GodelMonodromy.BoydClean.Certificate.Corner

namespace BoydClean

open Polynomial Complex

noncomputable section

theorem abs_re_pow_sub_inv_pow_le {β : ℂ} (hβ : 1 ≤ ‖β‖) (n : ℕ) :
    |(β ^ n - β⁻¹ ^ n).re| ≤ 2 * Real.sinh (n * Real.log ‖β‖) := by
  have hβ0 : β ≠ 0 := by intro h; rw [h, norm_zero] at hβ; linarith
  have hw : exp (Complex.log β) = β := Complex.exp_log hβ0
  have e : β ^ n - β⁻¹ ^ n = exp (n * Complex.log β) - exp (-(n * Complex.log β)) := by
    rw [Complex.exp_neg, Complex.exp_nat_mul, hw, inv_pow]
  rw [e, re_sinh_term, Complex.log_re]
  have hs : 0 ≤ Real.sinh (n * Real.log ‖β‖) :=
    Real.sinh_nonneg_iff.mpr (mul_nonneg (Nat.cast_nonneg _) (Real.log_nonneg hβ))
  rw [abs_mul, abs_mul, abs_of_nonneg (by norm_num : (0:ℝ) ≤ 2), abs_of_nonneg hs]
  have := Real.abs_cos_le_one (n * (Complex.log β).im)
  nlinarith

theorem abs_outsideTrace_le {P : ℤ[X]} {n : ℕ} (hn : 1 ≤ n) {y : ℝ} (hy0 : 0 < y)
    (hy : n * Real.log (house P) ≤ y) :
    |outsideTrace P n| ≤ 2 * n * logMahler P * (Real.sinh y / y) := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  rw [outsideTrace_eq_sum_re]
  have hterm : ∀ β ∈ outsideRoots P,
      |(β ^ n - β⁻¹ ^ n).re| ≤ 2 * n * (Real.sinh y / y) * Real.log ‖β‖ := by
    intro β hβ
    have hb := Multiset.mem_filter.mp hβ
    have ht : 0 < Real.log ‖β‖ := Real.log_pos hb.2
    have hnt : 0 < n * Real.log ‖β‖ := mul_pos hn' ht
    have hle : n * Real.log ‖β‖ ≤ y := le_trans
      (mul_le_mul_of_nonneg_left (Real.log_le_log (by linarith) (norm_le_house hb.1)) hn'.le) hy
    have hmono := sinh_div_self_le_sinh_div_self hnt hle
    rw [div_le_div_iff₀ hnt hy0] at hmono
    have h1 := abs_re_pow_sub_inv_pow_le hb.2.le n
    have : Real.sinh (n * Real.log ‖β‖) ≤ n * Real.log ‖β‖ * (Real.sinh y / y) := by
      rw [mul_div_assoc', le_div_iff₀ hy0]; linarith
    nlinarith
  calc |((outsideRoots P).map (fun β => (β ^ n - β⁻¹ ^ n).re)).sum|
      ≤ ((outsideRoots P).map (fun β => |(β ^ n - β⁻¹ ^ n).re|)).sum := by
        have := Multiset.abs_sum_le_sum_abs
          (s := (outsideRoots P).map (fun β => (β ^ n - β⁻¹ ^ n).re))
        rwa [Multiset.map_map] at this
    _ ≤ ((outsideRoots P).map (fun β => 2 * n * (Real.sinh y / y) * Real.log ‖β‖)).sum :=
        Multiset.sum_map_le_sum_map _ _ hterm
    _ = 2 * n * logMahler P * (Real.sinh y / y) := by
        rw [Multiset.sum_map_mul_left, logMahler]; ring

inductive CellEvidence (L0 k : ℝ) (n : ℕ) (sig s1 s2 x1 x2 sinhRatioBound cellValue : ℝ) : Prop
  | trivial (h : 2 * n * x2 * sinhRatioBound ≤ cellValue)
  | certificate (C : CertData) (hv : CertValid L0 C) (hn : C.n = n) (hsig : C.sign = sig)
      (hdeg : s2 * C.minDegree ≤ 1)
      (hcorner : cornerMax (certBound C.toBudgetCoeffs L0 k) s1 s2 x1 x2 ≤ cellValue)

theorem outsideTrace_le_cell_bound {P : ℤ[X]} (hP : Admissible P) (hu : IsUnit (P.coeff 0))
    (hc : NoCircleRoot P) {L0 : ℝ} (hL0 : 0 < L0)
    (hL : (P.natDegree : ℝ) * Real.log (house P) < L0)
    {s1 s2 x1 x2 sig cellValue sinhRatioBound : ℝ} {n : ℕ} (hn : 1 ≤ n) (hsig : sig = 1 ∨ sig = -1)
    (hs1 : s1 ≤ 1 / (P.natDegree : ℝ)) (hs2 : 1 / (P.natDegree : ℝ) ≤ s2)
    (hx1 : x1 ≤ logMahler P) (hx2 : logMahler P ≤ x2)
    (hratio : Real.sinh (n * L0 * s2) / (n * L0 * s2) ≤ sinhRatioBound)
    (hev : CellEvidence L0 (kIn P) n sig s1 s2 x1 x2 sinhRatioBound cellValue) :
    sig * outsideTrace P n ≤ cellValue := by
  have hd : (0 : ℝ) < P.natDegree := by exact_mod_cast hP.natDegree_pos
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have hx0 : 0 ≤ logMahler P := by
    rw [logMahler]
    apply Multiset.sum_nonneg
    intro y hy
    obtain ⟨β, hβ, rfl⟩ := Multiset.mem_map.mp hy
    exact Real.log_nonneg (Multiset.mem_filter.mp hβ).2.le
  rcases hev with h | ⟨C, hv, hCn, hCs, hd0, hle⟩
  · have hs2pos : 0 < s2 := lt_of_lt_of_le (by positivity) hs2
    have hy0 : 0 < n * L0 * s2 := by positivity
    have hy : n * Real.log (house P) ≤ n * L0 * s2 := by
      rw [mul_assoc]
      apply mul_le_mul_of_nonneg_left _ hn'.le
      have := log_house_lt_div hP hL
      have : L0 / P.natDegree ≤ L0 * s2 := by
        rw [div_eq_mul_one_div]; exact mul_le_mul_of_nonneg_left hs2 hL0.le
      linarith
    have htb := abs_outsideTrace_le hn hy0 hy
    have h2 : sig * outsideTrace P n ≤ |outsideTrace P n| := by
      rcases hsig with h | h <;> rw [h]
      · rw [one_mul]; exact le_abs_self _
      · rw [neg_one_mul]; exact neg_le_abs _
    have hsd : 0 ≤ Real.sinh (n * L0 * s2) / (n * L0 * s2) :=
      div_nonneg (Real.sinh_nonneg_iff.mpr hy0.le) hy0.le
    have h3 : 2 * n * logMahler P * (Real.sinh (n * L0 * s2) / (n * L0 * s2)) ≤
        2 * n * x2 * sinhRatioBound :=
      mul_le_mul (mul_le_mul_of_nonneg_left hx2 (by positivity)) hratio hsd
        (mul_nonneg (by positivity) (by linarith))
    linarith
  · have hdd : C.minDegree ≤ P.natDegree := by
      have h1 : (1 / (P.natDegree : ℝ)) * C.minDegree ≤ 1 :=
        le_trans (mul_le_mul_of_nonneg_right hs2 hv.minDegree_pos.le) hd0
      rw [one_div, inv_mul_le_iff₀ hd] at h1; linarith
    have hb := cert_lemma hP hu hc hL0 hv hL hdd
    rw [hCn, hCs] at hb
    exact le_trans hb
      (le_trans (certBound_le_cornerMax C.toBudgetCoeffs hL0.le hs1 hs2 hx1 hx2) hle)

end

end BoydClean
