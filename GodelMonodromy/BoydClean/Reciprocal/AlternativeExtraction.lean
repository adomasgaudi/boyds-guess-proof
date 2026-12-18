import GodelMonodromy.BoydClean.Reciprocal.AlternativeContour
import GodelMonodromy.BoydClean.Reciprocal.AlternativeLinear
import Vendor.MlgrahamDimitrov.AnalyticFormal

namespace BoydClean.Reciprocal

open Complex Set Metric LeanEval.TaylorRemainder
open scoped Real Topology

noncomputable section

def circleCoeff (H : ℂ → ℂ) (r : ℝ) (k : ℤ) : ℂ :=
  (∮ z in C(0, r), H z * z ^ k / z) / (2 * π * I)

set_option maxHeartbeats 650000 in
private theorem circleCoeff_neg {H : ℂ → ℂ} {r : ℝ} (hr : 0 < r)
    (hH : DifferentiableOn ℂ H (closedBall 0 r)) (k : ℕ) :
    circleCoeff H r (-(k : ℤ)) = coeff H k := by
  induction k generalizing H with
  | zero =>
    have h := hH.circleIntegral_sub_inv_smul (mem_ball_self hr)
    have hne : (2 * π * I : ℂ) ≠ 0 := by simp [Real.pi_ne_zero]
    simp only [sub_zero, smul_eq_mul, ← div_eq_inv_mul] at h
    simp only [circleCoeff, Nat.cast_zero, neg_zero, zpow_zero, mul_one, h]
    rw [mul_div_cancel_left₀ _ hne]
    rfl
  | succ k ih =>
    have hD := (Complex.differentiableOn_dslope (closedBall_mem_nhds (0 : ℂ) hr)).mpr hH
    rw [coeff_succ, ← ih hD, circleCoeff, circleCoeff]
    refine congrArg (fun x : ℂ => x / (2 * π * I)) ?_
    have hc : ∀ z ∈ sphere (0 : ℂ) r, z ≠ 0 := by
      rintro _ hz rfl
      simp [hr.ne] at hz
    have hi : CircleIntegrable (fun z => dslope H 0 z * z ^ (-(k : ℤ)) / z) 0 r :=
      ContinuousOn.circleIntegrable hr.le
        (((hD.continuousOn.mono sphere_subset_closedBall).mul
          (continuousOn_id.zpow₀ _ (fun z hz => Or.inl (hc z hz)))).div continuousOn_id hc)
    have hj : CircleIntegrable (fun z : ℂ => H 0 * (z - 0) ^ (-(k : ℤ) - 2)) 0 r := by
      simp only [sub_zero]
      exact ContinuousOn.circleIntegrable hr.le (continuousOn_const.mul
        (continuousOn_id.zpow₀ _ (fun z hz => Or.inl (hc z hz))))
    have hzero : (∮ z in C(0, r), H 0 * (z - 0) ^ (-(k : ℤ) - 2)) = 0 := by
      rw [circleIntegral.integral_const_mul, circleIntegral.integral_sub_zpow_of_ne
        (show -(k : ℤ) - 2 ≠ -1 by omega), mul_zero]
    conv_rhs => rw [← add_zero (∮ z in C(0, r), dslope H 0 z * z ^ (-(k : ℤ)) / z)]
    refine Eq.trans ?_ (congrArg (fun t : ℂ =>
      (∮ z in C(0, r), dslope H 0 z * z ^ (-(k : ℤ)) / z) + t) hzero)
    rw [← circleIntegral.integral_add hi hj]
    apply circleIntegral.integral_congr hr.le
    intro z hz
    dsimp only
    have hn := hc z hz
    have he := sub_smul_dslope H 0 z
    rw [sub_zero, smul_eq_mul] at he
    rw [sub_zero, Nat.cast_succ, neg_add, zpow_add₀ hn, zpow_sub₀ hn, zpow_neg_one,
      zpow_ofNat, show H z = z * dslope H 0 z + H 0 from (eq_sub_iff_add_eq.mp he).symm]
    field_simp

private theorem circleCoeff_pos {H : ℂ → ℂ} {r : ℝ} (hr : 0 < r)
    (hH : DifferentiableOn ℂ H (closedBall 0 r)) {k : ℤ} (hk : 0 < k) :
    circleCoeff H r k = 0 := by
  obtain ⟨n, hn⟩ : ∃ n : ℕ, k = (n : ℤ) + 1 := ⟨(k-1).toNat, by omega⟩
  have hd : DifferentiableOn ℂ (fun z => H z * z ^ n) (closedBall 0 r) :=
    hH.mul (differentiableOn_id.pow n)
  have he := (hd.mono closure_ball_subset_closedBall).diffContOnCl.circleIntegral_eq_zero hr.le
  unfold circleCoeff
  suffices (∮ z in C(0, r), H z * z ^ k / z) = ∮ z in C(0, r), H z * z ^ n by
    rw [this, he, zero_div]
  apply circleIntegral.integral_congr hr.le
  intro z hz
  have hz0 : z ≠ 0 := by rintro rfl; simp [hr.ne] at hz
  dsimp only
  rw [hn, zpow_add₀ hz0, zpow_natCast, zpow_one, ← mul_assoc, mul_div_cancel_right₀ _ hz0]

private theorem circleCoeff_inv {H : ℂ → ℂ} {r : ℝ} (hr : 0 < r) (k : ℤ) :
    circleCoeff H r⁻¹ k = circleCoeff (fun z => H z⁻¹) r (-k) := by
  have aux (G : ℂ → ℂ) (t : ℝ) (ht : 0 < t) (j : ℤ) :
      circleCoeff G t j =
        (∫ y in (0 : ℝ)..(2 * π), I * (G (circleMap 0 t y) * circleMap 0 t y ^ j)) /
          (2 * π * I) := by
    unfold circleCoeff circleIntegral
    congr 2
    funext y
    have hn := circleMap_ne_center (c := (0 : ℂ)) (θ := y) ht.ne'
    rw [deriv_circleMap, smul_eq_mul]
    field_simp
  rw [aux H _ (inv_pos.mpr hr), aux _ _ hr]
  congr 1
  have he := intervalIntegral.integral_comp_sub_left
    (a := 0) (b := 2 * π)
    (fun y => I * (H (circleMap 0 r⁻¹ y) * circleMap 0 r⁻¹ y ^ k)) (2 * π)
  rw [sub_self, sub_zero] at he
  rw [← he]
  congr 1
  funext y
  rw [sub_eq_neg_add, periodic_circleMap _ _ _, ← circleMap_zero_inv, inv_zpow, zpow_neg]

open Polynomial

private theorem inversion_sign {D : ℤ[X]} {d : ℕ} {E : Set ℂ} {F : ℂ → ℂ} {r : ℝ}
    (hrev : D.reverse = D) (hdeg : D.natDegree = 2*d)
    (hF : DifferentiableOn ℂ F Eᶜ) (hsq : ∀ z ∈ Eᶜ, F z ^ 2 = aeval z D)
    (hr : 0 < r) (hA : ∀ z ∈ E, r < ‖z‖ ∧ ‖z‖ < r⁻¹)
    (hN : ∀ z ∈ sphere (0 : ℂ) r, F z ≠ 0) :
    ∃ e : ℤ, (e = 1 ∨ e = -1) ∧ ∀ z ∈ sphere (0 : ℂ) r, F z⁻¹ * z ^ d = e * F z := by
  let S := sphere (0 : ℂ) r
  let q := fun z : ℂ => F z⁻¹ * z ^ d / F z
  have hn : ∀ z ∈ S, z ≠ 0 := by
    rintro _ hz rfl
    simp [S, hr.ne] at hz
  have hi : MapsTo (fun z : ℂ => z⁻¹) S Eᶜ := by
    intro z hz h
    exact (hA z⁻¹ h).2.ne (by rw [norm_inv, show ‖z‖ = r by simpa [S] using hz])
  have hs : S ⊆ Eᶜ := by
    intro z hz h
    exact (hA z h).1.ne' (by simpa [S] using hz)
  have hc : ContinuousOn q S :=
    ((hF.continuousOn.comp (continuousOn_id.inv₀ hn) hi).mul (continuousOn_id.pow d)).div
      (hF.continuousOn.mono hs) hN
  let T : Set ℂ := {1, -1}
  have ht : MapsTo q S T := by
    intro z hz
    let : Invertible z := invertibleOfNonzero (hn z hz)
    have he : aeval (⅟z) D.reverse * z ^ D.natDegree = aeval z D :=
      eval₂_reverse_mul_pow (algebraMap ℤ ℂ) z D
    rw [invOf_eq_inv, hrev, hdeg, Nat.mul_comm, pow_mul] at he
    have hq : q z ^ 2 = 1 := by
      unfold q
      rw [div_pow, mul_pow, hsq _ (hi hz), he, ← hsq _ (hs hz), div_self (pow_ne_zero _ (hN z hz))]
    exact sq_eq_one_iff.mp hq
  have hp := isPreconnected_sphere (by simp) (0 : ℂ) r
  obtain ⟨y, hy, he⟩ := hp.eqOn_const_of_mapsTo
    (show T.Finite by simp [T]).isDiscrete hc ht ⟨1, by simp [T]⟩
  have hy' : ∃ e : ℤ, (e = 1 ∨ e = -1) ∧ y = (e : ℂ) := by
    rcases (show y = 1 ∨ y = -1 from hy) with rfl | rfl
    · exact ⟨1, Or.inl rfl, by simp⟩
    · exact ⟨-1, Or.inr rfl, by simp⟩
  obtain ⟨e, he', rfl⟩ := hy'
  exact ⟨e, he', fun z hz => (div_eq_iff (hN z hz)).mp (he hz)⟩

private theorem contour_radius {E : Set ℂ} {F : ℂ → ℂ}
    (hE : IsCompact E) (h0 : 0 ∉ E) (hF : DifferentiableOn ℂ F Eᶜ) (hF0 : F 0 ≠ 0) :
    ∃ r : ℝ, 0 < r ∧ r ≤ r⁻¹ ∧ (∀ z ∈ E, r < ‖z‖ ∧ ‖z‖ < r⁻¹) ∧
      ∀ z ∈ sphere (0 : ℂ) r, F z ≠ 0 := by
  let T := (fun z : ℂ => z⁻¹) '' E
  have hn : ∀ z ∈ E, z ≠ 0 := by rintro _ hz rfl; exact h0 hz
  have ht : IsCompact T := hE.image_of_continuousOn (continuousOn_id.inv₀ hn)
  have ht0 : (0 : ℂ) ∉ T := by
    rintro ⟨z, hz, he⟩
    exact inv_ne_zero (hn z hz) he
  have hu : Eᶜ ∈ 𝓝 (0 : ℂ) := hE.isClosed.isOpen_compl.mem_nhds h0
  have hf : {z | F z ≠ 0} ∈ 𝓝 (0 : ℂ) :=
    (hF.continuousOn.continuousAt hu).eventually_ne hF0
  obtain ⟨r, hr, h⟩ := Metric.nhds_basis_closedBall.mem_iff.mp
    (Filter.inter_mem hu (Filter.inter_mem (ht.isClosed.isOpen_compl.mem_nhds ht0)
      (Filter.inter_mem hf (ball_mem_nhds (0 : ℂ) one_pos))))
  have hr1 : r < 1 := by
    have hr' : (r : ℂ) ∈ closedBall (0 : ℂ) r := by simp [abs_of_pos hr]
    simpa [abs_of_pos hr] using (h hr').2.2.2
  refine ⟨r, hr, hr1.le.trans (one_le_inv₀ hr |>.mpr hr1.le), ?_,
    fun _ hz => (h (sphere_subset_closedBall hz)).2.2.1⟩
  intro z hz
  constructor
  · exact lt_of_not_ge fun hle => (h (show z ∈ closedBall (0 : ℂ) r by simpa using hle)).1 hz
  · apply (lt_inv_comm₀ (norm_pos_iff.mpr (hn _ hz)) hr).mpr
    exact lt_of_not_ge fun hle => (h (show z⁻¹ ∈ closedBall (0 : ℂ) r by
      simpa [norm_inv] using hle)).2.1 (mem_image_of_mem _ hz)

private theorem integral_of_inner {D : ℤ[X]} {g : PowerSeries ℤ} {E : Set ℂ} {F : ℂ → ℂ}
    {r : ℝ} (hr : 0 < r) (hs : closedBall (0 : ℂ) r ⊆ Eᶜ)
    (hg : g ^ 2 = ↑D) (hg0 : PowerSeries.constantCoeff g = 1)
    (hE : IsClosed E) (h0 : 0 ∉ E) (hF : DifferentiableOn ℂ F Eᶜ)
    (hsq : ∀ z ∈ Eᶜ, F z ^ 2 = aeval z D)
    {b : ℤ} (hb : b = 1 ∨ b = -1) (he : F 0 = (b : ℂ)) (k : ℕ) :
    circleCoeff F r (-(k : ℤ)) = (b : ℂ) * ((PowerSeries.coeff k g : ℤ) : ℂ) := by
  let S := fun z => (b : ℂ) * F z
  have hb' : (b : ℂ) ^ 2 = 1 := by rcases hb with rfl | rfl <;> norm_num
  have hS0 : S 0 = 1 := by rw [show S 0 = (b : ℂ) * F 0 from rfl, he, ← sq, hb']
  have hSd : DifferentiableOn ℂ S Eᶜ := differentiableOn_const _ |>.mul hF
  have hSsq : ∀ z ∈ Eᶜ, S z ^ 2 = (D.map (Int.castRingHom ℂ)).eval z := by
    intro z hz
    unfold S
    rw [mul_pow, hb', one_mul, hsq z hz, eval_map]
    rfl
  let t := PowerSeries.map (Int.castRingHom ℂ) g
  have ht0 : PowerSeries.constantCoeff t = 1 := by
    unfold t
    rw [← PowerSeries.coeff_zero_eq_constantCoeff, PowerSeries.coeff_map,
      PowerSeries.coeff_zero_eq_constantCoeff, hg0, map_one]
  have ht : t ^ 2 = ((D.map (Int.castRingHom ℂ)) : PowerSeries ℂ) := by
    unfold t
    rw [← map_pow, hg, Polynomial.polynomial_map_coe]
  have hc := LeanEval.AnalyticFormal.coeff_eq_of_sq hE.isOpen_compl h0 hSd hS0 hSsq ht0 ht k
  rw [← circleCoeff_neg hr (hSd.mono hs), show t = PowerSeries.map (Int.castRingHom ℂ) g from rfl, PowerSeries.coeff_map] at hc
  change circleCoeff S r (-(k : ℤ)) = ((PowerSeries.coeff k g : ℤ) : ℂ) at hc
  rw [← hc]
  have hs' : ∀ z : ℂ, S z * z ^ (-(k : ℤ)) / z =
      (b : ℂ) * (F z * z ^ (-(k : ℤ)) / z) := by
    intro z
    unfold S
    ring
  simp only [circleCoeff, hs', circleIntegral.integral_const_mul]
  rw [← mul_div_assoc, ← mul_assoc, ← sq, hb', one_mul]

private theorem integral_of_outer {F : ℂ → ℂ} {d : ℕ} {e : ℤ} {r : ℝ} (hr : 0 < r)
    (he : ∀ z ∈ sphere (0 : ℂ) r, F z⁻¹ * z ^ d = e * F z) (k : ℤ) :
    circleCoeff F r⁻¹ k = (e : ℂ) * circleCoeff F r (-(k + d)) := by
  rw [circleCoeff_inv hr, circleCoeff, circleCoeff, ← mul_div_assoc,
    ← circleIntegral.integral_const_mul]
  apply congrArg (fun x : ℂ => x / (2 * π * I))
  apply circleIntegral.integral_congr hr.le
  intro z hz
  have hn : z ≠ 0 := by rintro rfl; simp [hr.ne] at hz
  dsimp only
  rw [neg_add, zpow_add₀ hn, zpow_neg z (d : ℤ), zpow_natCast,
    ← mul_div_assoc, ← mul_assoc, ← he z hz]
  field_simp

theorem exists_integral_moments {D : ℤ[X]} {d : ℕ} {g : PowerSeries ℤ} {E : Set ℂ}
    {F : ℂ → ℂ} (hrev : D.reverse = D) (hdeg : D.natDegree = 2*d)
    (hg : g ^ 2 = ↑D) (hg0 : PowerSeries.constantCoeff g = 1)
    (hE : IsCompact E) (h0 : 0 ∉ E) (hF : DifferentiableOn ℂ F Eᶜ)
    (hsq : ∀ z ∈ Eᶜ, F z ^ 2 = aeval z D) :
    ∃ (r : ℝ) (a : ℤ → ℤ) (e : ℤ), 0 < r ∧ r ≤ r⁻¹ ∧
      (∀ z ∈ E, r < ‖z‖ ∧ ‖z‖ < r⁻¹) ∧
      (∀ k : ℤ, contourMoment F r r⁻¹ (fun z => z ^ k) = (a k : ℂ)) ∧
      (e = 1 ∨ e = -1) ∧ (∀ k : ℕ, 0 < k → a k = e * PowerSeries.coeff (k+d) g) := by
  have hD : D.coeff 0 = 1 := by
    have hc := congrArg (PowerSeries.constantCoeff (R := ℤ)) hg
    rw [map_pow, hg0, one_pow, ← PowerSeries.coeff_zero_eq_constantCoeff,
      Polynomial.coeff_coe] at hc
    exact hc.symm
  have hf0 : F 0 ^ 2 = 1 := by
    rw [hsq 0 h0, aeval_def, eval₂_at_zero, hD, map_one]
  obtain ⟨b, hb, he⟩ : ∃ b : ℤ, (b = 1 ∨ b = -1) ∧ F 0 = (b : ℂ) := by
    rcases sq_eq_one_iff.mp hf0 with h | h
    · exact ⟨1, Or.inl rfl, by simpa using h⟩
    · exact ⟨-1, Or.inr rfl, by simpa using h⟩
  have hn : F 0 ≠ 0 := by intro h; simp [h] at hf0
  obtain ⟨r, hr, hr', hA, hN⟩ := contour_radius hE h0 hF hn
  obtain ⟨e, he', hsign⟩ := inversion_sign hrev hdeg hF hsq hr hA hN
  have hs : closedBall (0 : ℂ) r ⊆ Eᶜ := by
    intro z hz h
    exact (hA z h).1.not_ge (by simpa using hz)
  let c : ℤ → ℤ := fun k => if 0 < k then 0 else b * PowerSeries.coeff (-k).toNat g
  have hc : ∀ k : ℤ, circleCoeff F r k = (c k : ℂ) := by
    intro k
    unfold c
    split_ifs with hk
    · rw [circleCoeff_pos hr (hF.mono hs) hk, Int.cast_zero]
    · have h := integral_of_inner hr hs hg hg0 hE.isClosed h0 hF hsq hb he (-k).toNat
      rw [show -(((-k).toNat : ℕ) : ℤ) = k by omega] at h
      rw [h, Int.cast_mul]
  refine ⟨r, fun k => e * c (-(k+d)) - c k, e*b, hr, hr', hA, ?_, ?_, ?_⟩
  · intro k
    rw [contourMoment, sub_div]
    change circleCoeff F r⁻¹ k - circleCoeff F r k = _
    rw [integral_of_outer hr hsign, hc, hc, Int.cast_sub, Int.cast_mul]
  · rcases hb with rfl | rfl <;> rcases he' with rfl | rfl <;> norm_num
  · intro k hk
    simp only [c, if_neg (show ¬ 0 < -((k : ℤ) + d) by omega),
      if_pos (show 0 < (k : ℤ) by omega), neg_neg,
      show ((k : ℤ) + d).toNat = k + d by omega, sub_zero, mul_assoc]

open Filter



private theorem contract_on_open {E : Set ℂ} {p : ℂ[X]}
    (hE : IsCompact E) (h0 : 0 ∉ E) (hn : 0 < p.natDegree)
    (hp : ∀ z ∈ E, ‖p.eval (z + z⁻¹)‖ < 1) :
    ∃ (ρ : ℝ) (U : Set ℂ), 0 < ρ ∧ ρ < 1 ∧ IsOpen U ∧ E ⊆ U ∧
      ∀ z ∈ U, ‖p.eval (z + z⁻¹)‖ ≤ ρ ^ p.natDegree := by
  let f := fun z : ℂ => ‖p.eval (z + z⁻¹)‖
  have hc : ∀ z : ℂ, z ≠ 0 → ContinuousAt f z := by
    intro z hz
    exact (p.continuous.continuousAt.comp (continuousAt_id.add
      (continuousAt_id.inv₀ hz))).norm
  have he : ∀ z ∈ E, z ≠ 0 := by rintro _ hz rfl; exact h0 hz
  obtain ⟨t, ht, ht', hbound⟩ : ∃ t : ℝ, 0 < t ∧ t < 1 ∧ ∀ z ∈ E, f z < t := by
    rcases E.eq_empty_or_nonempty with h | h
    · exact ⟨1/2, by norm_num, by norm_num, by simp [h]⟩
    obtain ⟨x, hx, hx'⟩ := hE.exists_isMaxOn h
      (show ContinuousOn f E from fun z hz => (hc z (he z hz)).continuousWithinAt)
    obtain ⟨t, hlt, ht⟩ := exists_between (hp x hx)
    exact ⟨t, (norm_nonneg _).trans_lt hlt, ht, fun _ hz => (hx' hz).trans_lt hlt⟩
  obtain ⟨ρ, hρ, hpow⟩ := intermediate_value_Icc zero_le_one
    (show ContinuousOn (fun x : ℝ => x ^ p.natDegree) _ from
      (continuous_id.pow _).continuousOn)
    (show t ∈ Icc ((fun x : ℝ => x ^ p.natDegree) 0) ((fun x : ℝ => x ^ p.natDegree) 1)
      by simp [zero_pow hn.ne', ht.le, ht'.le])
  change ρ ^ p.natDegree = t at hpow
  refine ⟨ρ, {z | z ≠ 0 ∧ f z < t}, ?_, ?_, ?_,
    fun z hz => ⟨he z hz, hbound z hz⟩, fun z hz => hz.2.le.trans_eq hpow.symm⟩
  · exact lt_of_le_of_ne hρ.1 (fun h => ht.ne (by rw [← hpow, ← h, zero_pow hn.ne']))
  · exact lt_of_le_of_ne hρ.2 (fun h => ht'.ne (by rw [← hpow, h, one_pow]))
  · rw [isOpen_iff_mem_nhds]
    intro z hz
    exact Filter.inter_mem (show {w : ℂ | w ≠ 0} ∈ 𝓝 z from
      continuousAt_id.eventually_ne hz.1) ((hc z hz.1).eventually (Iio_mem_nhds hz.2))

theorem exists_contour_data {D : ℤ[X]} {d : ℕ} {g : PowerSeries ℤ} {E : Set ℂ}
    {F : ℂ → ℂ} {p : ℂ[X]} (hrev : D.reverse = D) (hdeg : D.natDegree = 2*d)
    (hg : g ^ 2 = ↑D) (hg0 : PowerSeries.constantCoeff g = 1)
    (hE : IsCompact E) (h0 : 0 ∉ E) (hF : DifferentiableOn ℂ F Eᶜ)
    (hsq : ∀ z ∈ Eᶜ, F z ^ 2 = aeval z D) (hn : 0 < p.natDegree)
    (hp : ∀ z ∈ E, ‖p.eval (z + z⁻¹)‖ < 1) :
    ∃ (L : (ℂ → ℂ) →ₗ[ℂ] ℂ) (a : ℤ → ℤ) (e : ℤ) (C ρ : ℝ) (K : Set ℂ),
      (∀ k : ℤ, L (fun z => z ^ k) = (a k : ℂ)) ∧ (e = 1 ∨ e = -1) ∧
      (∀ k : ℕ, 0 < k → a k = e * PowerSeries.coeff (k+d) g) ∧
      0 ≤ C ∧ 0 < ρ ∧ ρ < 1 ∧ IsCompact K ∧ (0 : ℂ) ∉ K ∧
      (∀ z ∈ K, ‖p.eval (z+z⁻¹)‖ ≤ ρ ^ p.natDegree) ∧
      ∀ f : ℂ → ℂ, DifferentiableOn ℂ f {(0:ℂ)}ᶜ → ∀ B : ℝ, 0 ≤ B →
        (∀ z ∈ K, ‖f z‖ ≤ B) → ‖L f‖ ≤ C * B := by
  obtain ⟨ρ, U, hρ, hρ', hU, hEU, hu⟩ := contract_on_open hE h0 hn hp
  obtain ⟨r, a, e, hr, hr', hA, ha, he, hk⟩ :=
    exists_integral_moments hrev hdeg hg hg0 hE h0 hF hsq
  obtain ⟨L, hL⟩ := exists_linear_contourMoment hr hr' hA hF
  obtain ⟨C, K, hK, hz, hKU, hc⟩ := contourMoment_bound hE.isClosed hU hEU hr hr' hA hF
  refine ⟨L, a, e, max C 0, ρ, K, ?_, he, hk, le_max_right _ _, hρ, hρ', hK, hz,
    fun z h => hu z (hKU h), ?_⟩
  · intro k
    exact (hL _ (fun z h => (differentiableAt_id.zpow (m := k)
      (Or.inl (show z ≠ 0 from h))).differentiableWithinAt)).trans (ha k)
  · intro f hf B hB hb
    rw [hL f hf]
    exact (hc f hf B hB hb).trans (mul_le_mul_of_nonneg_right (le_max_left _ _) hB)

end

end BoydClean.Reciprocal

#print axioms BoydClean.Reciprocal.exists_integral_moments
#print axioms BoydClean.Reciprocal.exists_contour_data