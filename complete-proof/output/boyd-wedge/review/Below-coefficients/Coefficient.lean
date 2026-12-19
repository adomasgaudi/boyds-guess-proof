import Head

namespace BoydClean.Below

open Finset PowerSeries
open scoped Polynomial

noncomputable section

private theorem C_pos : 0 < C := by norm_num [BoydNine.C]

private theorem sinhc_pos {y : ℝ} (hy : 0 < y) : 0 < Nine.sinhc y := by
  simp only [Nine.sinhc, ite_eq_right hy.ne']
  exact div_pos (Real.sinh_pos_iff.mpr hy) hy

private theorem headTilt_nonneg {r : Row} (hr : HeadCertificate r)
    (hs : Spectral r.width r.tilt) : 0 ≤ r.headTilt := by
  have hL : 0 < (r.width : ℝ) := by exact_mod_cast hs.1
  have hgap : 0 ≤ 1 - 2 * (r.upper : ℝ) / r.width := by
    have := hr.upper_lt
    apply sub_nonneg.mpr
    rw [div_le_iff₀ hL]
    linarith
  unfold Row.headTilt
  have hsc : 0 < Nine.sinhc (C * r.upper) := by
    rcases lt_trichotomy (C * (r.upper : ℝ)) 0 with hy | hy | hy
    · rw [Nine.sinhc, ite_eq_right hy.ne]
      exact div_pos_of_neg_of_neg (Real.sinh_neg_iff.mpr hy) hy
    · simp [Nine.sinhc, hy]
    · exact sinhc_pos hy
  exact add_nonneg
    (mul_nonneg hr.left_pos.le (add_nonneg (by positivity [C_pos]) (mul_nonneg hs.2.1 hgap)))
    (div_nonneg (sq_nonneg _) (by positivity))

private theorem transport_nonneg (r : Row) {x : ℝ} (hx : 0 ≤ x) : 0 ≤ r.transport x := by
  unfold Row.transport
  split
  · exact mul_nonneg hx (le_max_left _ _)
  · exact le_rfl

private theorem transport_antitone {r : Row} (hr : HeadCertificate r) (ha : 0 ≤ r.headTilt) :
    AntitoneOn (fun x => r.transport x / x ^ 3) (Set.Ioc 0 1) := by
  intro x hx y hy hxy
  change 0 < x ∧ x ≤ 1 at hx
  change 0 < y ∧ y ≤ 1 at hy
  change r.transport y / y ^ 3 ≤ r.transport x / x ^ 3
  by_cases hyh : y < 1 / 2
  swap
  · simpa only [Row.transport, ite_eq_right hyh, zero_div] using
      div_nonneg (transport_nonneg r hx.1.le) (pow_nonneg hx.1.le 3)
  have hxh : x < 1 / 2 := hxy.trans_lt hyh
  have hq : 0 < (r.head : ℝ) := by linarith only [hr.head_gt]
  let F (z : ℝ) := (1 - z) ^ 3 * Real.exp (-r.headTilt * z) / r.head
  have hF : F y ≤ F x := by
    dsimp [F]
    apply div_le_div_of_nonneg_right _ hq.le
    exact mul_le_mul
      (pow_le_pow_left₀ (sub_nonneg.mpr hy.2) (sub_le_sub_left hxy 1) 3)
      (Real.exp_le_exp.mpr (mul_le_mul_of_nonpos_left hxy (neg_nonpos.mpr ha)))
      (Real.exp_pos _).le (pow_nonneg (sub_nonneg.mpr hx.2) _)
  have htop : max 0 (F y - 1 - r.carlson) ≤ max 0 (F x - 1 - r.carlson) :=
    max_le_max_left 0 (by linarith only [hF])
  have he (z : ℝ) (hz : 0 < z) (hz' : z < 1 / 2) :
      r.transport z / z ^ 3 = max 0 (F z - 1 - r.carlson) / z ^ 2 := by
    simp only [Row.transport, ite_eq_left hz', F]
    field_simp [hz.ne']
  rw [he x hx.1 hxh, he y hy.1 hyh]
  exact (div_le_div_of_nonneg_left (le_max_left _ _) (pow_pos hx.1 2)
    (pow_le_pow_left₀ hx.1.le hxy 2)).trans
      (div_le_div_of_nonneg_right htop (pow_nonneg hx.1.le 2))

theorem weighted_transport {P : ℤ[X]} {r : Row} (hP : NonReciprocalUnit P)
    (hsmall : SmallHouse P) (hs : Spectral r.width r.tilt) (hr : HeadCertificate r) :
    (∑ j ∈ Ico 1 (m P), r.transport (NineWeighted.x (m P) j) / NineWeighted.x (m P) j *
      (coeff j (scaledQuotient P)) ^ 2) ≤
    ∑ j ∈ Ico 1 (m P), r.transport (NineWeighted.x (m P) j) / (NineWeighted.x (m P) j) ^ 3 *
      (Nine.h P (rho P) (m P) j) ^ 2 := by
  have h := quotient_contracts hP hsmall
  apply NineWeighted.weighted_contraction
  · apply NineWeighted.prefix_contraction_of_logDeriv h.1
    · rw [← coeff_zero_eq_constantCoeff_apply, h.2]
      exact (Real.exp_pos _).ne'
    · intro j hj
      rw [mismatch_log hP hsmall (mem_Ico.mpr ⟨(mem_Ico.mp hj).1,
        (mem_Ico.mp hj).2.trans (Nat.lt_succ_self _)⟩),
        ite_eq_right (mem_Ico.mp hj).2.ne, zero_sub, neg_mul]
  · exact fun z hz => div_nonneg (transport_nonneg r hz.le) (pow_nonneg hz.le 3)
  · exact transport_antitone hr (headTilt_nonneg hr hs)

private theorem row_penalty_pos {r : Row} (hr : HeadCertificate r) (x : ℝ) :
    0 < r.penalty x := by
  rw [← row_penalty_eq]
  exact penalty_pos (by exact_mod_cast hr.carlson_nonneg) (by exact_mod_cast hr.carlson_lt)

private theorem headMultiplier_bound {r : Row} (hr : HeadCertificate r)
    (ha : 0 ≤ r.headTilt) {x : ℝ} (hx : 0 < x) (hx' : x < 1) :
    r.headMultiplier x ≤ (r.head : ℝ) * Real.exp (r.headTilt * (1 - x)) := by
  rcases lt_trichotomy x (1 / 2) with hxhalf | hxhalf | hxhalf
  · exact hr.first_half x hx hxhalf
  · subst x
    have hc : c ≤ 1 := Real.exp_le_one_iff.mpr (neg_nonpos.mpr C_pos.le)
    have hmid : 0 ≤ 2 / (1 + c) - 1 := by
      apply sub_nonneg.mpr
      exact (le_div_iff₀ (by unfold c; positivity)).mpr (by linarith)
    have hσ : 0 ≤ (r.carlson : ℝ) := by exact_mod_cast hr.carlson_nonneg
    have hp : 1 ≤ r.penalty (1 / 2) := by
      norm_num [Row.penalty]
      exact mul_nonneg hσ hmid
    have hA : 0 < r.penalty (1 / 2) := row_penalty_pos hr _
    have ht : r.transport (1 / 2) = 0 := by norm_num [Row.transport]
    have he : 1 ≤ Real.exp (r.headTilt * (1 / 2)) := Real.one_le_exp (by positivity)
    have hq : 0 < (r.head : ℝ) := by linarith only [hr.head_gt]
    unfold Row.headMultiplier
    rw [show (1 : ℝ) - 1 / 2 = 1 / 2 by norm_num, ht]
    simp only [zero_div, add_zero, zero_add]
    calc
      _ ≤ (1 : ℝ) / 8 := (div_le_iff₀ hA).mpr (by nlinarith only [hp])
      _ ≤ _ := le_trans hr.head_gt.le (by
        simpa using mul_le_mul_of_nonneg_left he hq.le)
  · let y : ℝ := 1 - x
    have hy : 0 < y := sub_pos.mpr hx'
    have hyhalf : y < 1 / 2 := by dsimp [y]; linarith
    have hq : 0 < (r.head : ℝ) := by linarith only [hr.head_gt]
    have hA : 0 < r.penalty y + r.transport y / y :=
      add_pos_of_pos_of_nonneg (row_penalty_pos hr _) (div_nonneg (transport_nonneg r hy.le) hy.le)
    have hA' : x ^ 3 * Real.exp (-r.headTilt * y) / r.head ≤
        r.penalty y + r.transport y / y := by
      rw [Row.penalty, ite_eq_left hyhalf, Row.transport, ite_eq_left hyhalf,
        mul_div_cancel_left₀ _ hy.ne', show 1 - y = x by simp [y]]
      linarith only [le_max_right 0 (x ^ 3 * Real.exp (-r.headTilt * y) / r.head - 1 - r.carlson)]
    unfold Row.headMultiplier
    change r.transport x + x ^ 3 / (r.penalty y + r.transport y / y) ≤
      (r.head : ℝ) * Real.exp (r.headTilt * y)
    rw [Row.transport, ite_eq_right hxhalf.not_gt, zero_add, div_le_iff₀ hA]
    have h := mul_le_mul_of_nonneg_left ((div_le_iff₀ hq).mp hA')
      (Real.exp_pos (r.headTilt * y)).le
    rw [show -r.headTilt * y = -(r.headTilt * y) by ring, Real.exp_neg] at h
    convert h using 1 <;> field_simp [(Real.exp_pos (r.headTilt * y)).ne']

private theorem reflect_mem {m i : ℕ} (hi : i ∈ Ico 1 m) : m - i ∈ Ico 1 m := by
  have := mem_Ico.mp hi
  exact mem_Ico.mpr ⟨by omega, by omega⟩

private theorem sum_reflect (m : ℕ) (f : ℕ → ℝ) :
    (∑ i ∈ Ico 1 m, f (m - i)) = ∑ i ∈ Ico 1 m, f i := by
  refine sum_bij (fun i _ => m - i) (fun _ hi => reflect_mem hi) ?_ ?_ (fun _ _ => rfl)
  · intro i hi j hj hij
    have := mem_Ico.mp hi
    have := mem_Ico.mp hj
    omega
  · intro j hj
    have := mem_Ico.mp hj
    exact ⟨m - j, reflect_mem hj, by omega⟩

/-- Young's inequality cancels the transported square penalty. -/
private theorem weighted_young {r : Row} (hr : HeadCertificate r) (ha : 0 ≤ r.headTilt)
    {m : ℕ} {b H : ℕ → ℝ}
    (ht : (∑ j ∈ Ico 1 m, r.transport (NineWeighted.x m j) / NineWeighted.x m j * b j ^ 2) ≤
      ∑ j ∈ Ico 1 m, r.transport (NineWeighted.x m j) / (NineWeighted.x m j) ^ 3 * H j ^ 2) :
    (∑ i ∈ Ico 1 m, |H i * b (m - i)|) -
      (∑ j ∈ Ico 1 m, r.penalty (NineWeighted.x m j) * b j ^ 2) / 2 ≤
      (r.head : ℝ) / 2 * ∑ i ∈ Ico 1 m,
        Real.exp (r.headTilt * (1 - NineWeighted.x m i)) * (H i ^ 2 / (NineWeighted.x m i) ^ 3) := by
  let x := NineWeighted.x m
  let A (j : ℕ) := r.penalty (x j) + r.transport (x j) / x j
  have hx (j : ℕ) (hj : j ∈ Ico 1 m) : 0 < x j ∧ x j < 1 := by
    have h := mem_Ico.mp hj
    have hm : 0 < (m : ℝ) := by exact_mod_cast (show 0 < m by omega)
    exact ⟨div_pos (by exact_mod_cast (show 0 < j by omega)) hm,
      (div_lt_one hm).mpr (by exact_mod_cast h.2)⟩
  have hA (j : ℕ) (hj : j ∈ Ico 1 m) : 0 < A j :=
    add_pos_of_pos_of_nonneg (row_penalty_pos hr _) (div_nonneg
      (transport_nonneg r (hx j hj).1.le) (hx j hj).1.le)
  have hcomp (i : ℕ) (hi : i ∈ Ico 1 m) : x (m - i) = 1 - x i := by
    have hm : (m : ℝ) ≠ 0 := by exact_mod_cast (show m ≠ 0 by have := mem_Ico.mp hi; omega)
    dsimp [x, NineWeighted.x]
    rw [Nat.cast_sub (mem_Ico.mp hi).2.le, sub_div, div_self hm]
  have hY := sum_le_sum (s := Ico 1 m) fun i hi =>
    show 2 * |H i * b (m - i)| ≤ A (m - i) * b (m - i) ^ 2 + H i ^ 2 / A (m - i) by
      have hA' := hA _ (reflect_mem hi)
      have h : 2 * |H i * b (m - i)| - A (m - i) * b (m - i) ^ 2 ≤ H i ^ 2 / A (m - i) := by
        apply (le_div_iff₀ hA').mpr
        rw [abs_mul]
        have hsq := sq_nonneg (A (m - i) * |b (m - i)| - |H i|)
        rw [sub_sq, mul_pow, sq_abs, sq_abs] at hsq
        linarith only [hsq]
      linarith only [h]
  rw [← mul_sum, sum_add_distrib, sum_reflect m (fun j => A j * b j ^ 2)] at hY
  simp only [A, add_mul, sum_add_distrib] at hY
  have hW := sum_le_sum (s := Ico 1 m) fun i hi =>
    show r.transport (x i) / x i ^ 3 * H i ^ 2 + H i ^ 2 / A (m - i) ≤
        (r.head : ℝ) * (Real.exp (r.headTilt * (1 - x i)) * (H i ^ 2 / x i ^ 3)) by
      have hx' := hx i hi
      have h := mul_le_mul_of_nonneg_right (headMultiplier_bound hr ha hx'.1 hx'.2)
        (div_nonneg (sq_nonneg (H i)) (pow_nonneg hx'.1.le 3))
      rw [Row.headMultiplier, ← hcomp i hi] at h
      change (r.transport (x i) + x i ^ 3 / A (m - i)) * (H i ^ 2 / x i ^ 3) ≤ _ at h
      rw [show Real.exp (r.headTilt * x (m - i)) =
        Real.exp (r.headTilt * (1 - x i)) by rw [hcomp i hi]] at h
      convert h using 1 <;> field_simp [(hA _ (reflect_mem hi)).ne', hx'.1.ne']
  simp only [sum_add_distrib, ← mul_sum] at hW
  exact by linarith only [hY, ht, hW]

private theorem sinhc_gap {y z : ℝ} (hy : 0 < y) (hyz : y ≤ z) :
    (z ^ 2 - y ^ 2) / 6 ≤ Nine.sinhc z - Nine.sinhc y := by
  have haux : MonotoneOn (fun x : ℝ => x * Real.cosh x - Real.sinh x - x ^ 3 / 3)
      (Set.Ici 0) := by
    have hd (x : ℝ) : HasDerivAt (fun x : ℝ => x * Real.cosh x - Real.sinh x - x ^ 3 / 3)
        (x * (Real.sinh x - x)) x := by
      convert (((hasDerivAt_id x).mul (Real.hasDerivAt_cosh x)).sub
        (Real.hasDerivAt_sinh x)).sub (((hasDerivAt_id x).pow 3).div_const 3) using 1
      · rfl
      · dsimp [id]
        ring
    refine monotoneOn_of_deriv_nonneg (convex_Ici 0)
      (fun x _ => (hd x).continuousAt.continuousWithinAt)
      (fun x _ => (hd x).differentiableAt.differentiableWithinAt) ?_
    intro x hx
    have hx' : 0 ≤ x := Set.mem_Ici.mp (interior_subset hx)
    rw [(hd x).deriv]
    exact mul_nonneg hx' (sub_nonneg.mpr (Real.self_le_sinh_iff.mpr hx'))
  have hb (x : ℝ) (hx : 0 ≤ x) : x ^ 3 / 3 ≤ x * Real.cosh x - Real.sinh x := by
    have h := haux (Set.mem_Ici.mpr (le_refl (0 : ℝ))) (Set.mem_Ici.mpr hx) hx
    simp only [zero_mul, Real.sinh_zero, sub_zero, zero_pow (by decide : 3 ≠ 0), zero_div] at h
    linarith only [h]
  have hmono : MonotoneOn (fun x : ℝ => Real.sinh x / x - x ^ 2 / 6) (Set.Ioi 0) := by
    have hd (x : ℝ) (hx : 0 < x) :
        HasDerivAt (fun x : ℝ => Real.sinh x / x - x ^ 2 / 6)
          ((x * Real.cosh x - Real.sinh x) / x ^ 2 - x / 3) x := by
      convert ((Real.hasDerivAt_sinh x).div (hasDerivAt_id x) hx.ne').sub
        (((hasDerivAt_id x).pow 2).div_const 6) using 1
      · rfl
      · dsimp [id]
        ring
    refine monotoneOn_of_deriv_nonneg (convex_Ioi 0)
      (fun x hx => (hd x hx).continuousAt.continuousWithinAt)
      (fun x hx => (hd x (interior_subset hx)).differentiableAt.differentiableWithinAt) ?_
    intro x hx
    have hx' : 0 < x := Set.mem_Ioi.mp (interior_subset hx)
    rw [(hd x hx').deriv]
    apply sub_nonneg.mpr
    apply (le_div_iff₀ (pow_pos hx' 2)).mpr
    nlinarith only [hb x hx'.le]
  have h := hmono (show y ∈ Set.Ioi 0 from hy) (show z ∈ Set.Ioi 0 from hy.trans_le hyz) hyz
  rw [Nine.sinhc, Nine.sinhc, ite_eq_right hy.ne', ite_eq_right (hy.trans_le hyz).ne']
  linarith only [h]

private theorem spectralWeight_pos {L : ℕ} {h t : ℝ} (hs : Spectral L h) :
    0 < spectralWeight L h t := by
  have hL : 0 < (L : ℝ) := by exact_mod_cast hs.1
  have hlim := (lt_div_iff₀ hL).mp hs.2.2.1
  unfold spectralWeight
  by_cases ht : 0 ≤ 1 - t / L
  · rw [max_eq_right ht]
    have hquad : t * (1 - t / L) ≤ L / 4 := by
      apply (le_of_mul_le_mul_right _ hL)
      calc
        t * (1 - t / L) * (L : ℝ) = t * L - t ^ 2 := by field_simp [hL.ne']
        _ ≤ L / 4 * (L : ℝ) := by nlinarith only [sq_nonneg (t - (L : ℝ) / 2)]
    have h := mul_le_mul_of_nonneg_left hquad hs.2.1
    linarith only [h, hlim]
  · simp [max_eq_left (le_of_not_ge ht)]

private theorem K_eq_sinhc {w : ℝ} (hw : 0 < w) :
    K w = 2 * C * Nine.sinhc (C * w) := by
  rw [K, v, Nine.sinhc, ite_eq_right (mul_pos C_pos hw).ne']
  field_simp [C_pos.ne', hw.ne']

private theorem tilt_conversion {r : Row} (hr : HeadCertificate r)
    (hs : Spectral r.width r.tilt) {w x : ℝ} (hw : r.InClosed w)
    (hx : 0 < x) (hx' : x ≤ 1) :
    Real.exp (r.headTilt * (1 - x)) *
        (w * Real.exp (4 * C * (w * x)) * (2 * C * Nine.sinhc (C * (w * x))) ^ 2 / r.W (w * x)) ≤
      w * Real.exp (4 * v w) * K w ^ 2 / r.W w := by
  let l : ℝ := r.left
  let U : ℝ := r.upper
  let L : ℝ := r.width
  let h : ℝ := r.tilt
  let t := w * x
  let y := C * t
  let z := C * w
  let B := l * h * (1 - 2 * U / L)
  let G := (C * l) ^ 2 / (3 * Nine.sinhc (C * U))
  have hl : 0 < l := hr.left_pos
  have hw0 : 0 < w := hl.trans_le hw.1
  have hU : 0 < U := hw0.trans_le hw.2
  have hL : 0 < L := by change 0 < (r.width : ℝ); exact_mod_cast hs.1
  have hh : 0 ≤ h := hs.2.1
  have ht : 0 < t := mul_pos hw0 hx
  have htw : t ≤ w := by dsimp [t]; nlinarith only [mul_nonneg hw0.le (sub_nonneg.mpr hx')]
  have hδ : 0 ≤ 1 - x := sub_nonneg.mpr hx'
  have hWt : 0 < r.W t := spectralWeight_pos hs
  have hWw : 0 < r.W w := spectralWeight_pos hs
  have hU2 : U < L / 2 := hr.upper_lt
  have hW (a : ℝ) (ha : a ≤ U) : r.W a = 1 - h * a * (1 - a / L) := by
    unfold Row.W spectralWeight
    rw [max_eq_right (sub_nonneg.mpr ((div_le_iff₀ hL).mpr (by linarith [ha, hU2])))]
  have hB0 : 0 ≤ B := mul_nonneg (mul_nonneg hl.le hh)
    (sub_nonneg.mpr ((div_le_iff₀ hL).mpr (by linarith only [hU2])))
  have hWt1 : r.W t ≤ 1 := by
    rw [hW t (htw.trans hw.2)]
    exact sub_le_self _ (mul_nonneg (mul_nonneg hh ht.le)
      (sub_nonneg.mpr ((div_le_iff₀ hL).mpr (by linarith [htw, hw.2, hU2]))))
  have hWgap : B * (1 - x) ≤ r.W t - r.W w := by
    rw [hW t (htw.trans hw.2), hW w hw.2]
    have hgap : 1 - 2 * U / L ≤ 1 - (w + t) / L :=
      sub_le_sub_left (div_le_div_of_nonneg_right (by linarith [hw.2, htw]) hL.le) _
    have hgap0 : 0 ≤ 1 - 2 * U / L :=
      sub_nonneg.mpr ((div_le_iff₀ hL).mpr (by linarith only [hU2]))
    calc
      B * (1 - x) ≤ w * h * (1 - (w + t) / L) * (1 - x) := by
        unfold B
        exact mul_le_mul_of_nonneg_right
          (mul_le_mul (mul_le_mul_of_nonneg_right hw.1 hh) hgap hgap0 (mul_nonneg hw0.le hh)) hδ
      _ = _ := by dsimp [t]; ring
  have hWratio : r.W w / r.W t ≤ Real.exp (-B * (1 - x)) := by
    apply le_trans _ (Real.add_one_le_exp _)
    apply (div_le_iff₀ hWt).mpr
    have h := mul_le_mul_of_nonneg_left hWt1 (mul_nonneg hB0 hδ)
    nlinarith only [h, hWgap]
  have hy : 0 < y := mul_pos C_pos ht
  have hyz : y ≤ z := mul_le_mul_of_nonneg_left htw C_pos.le
  have hz : 0 < z := hy.trans_le hyz
  have hscz := sinhc_pos hz
  have hscU := sinhc_pos (mul_pos C_pos hU)
  have hsc_le := Nine.sinhc_mono_of_pos hz (mul_le_mul_of_nonneg_left hw.2 C_pos.le)
  have hG0 : 0 ≤ G := by dsimp [G]; positivity
  have hsgap : (C * l) ^ 2 * (1 - x) / 6 ≤ Nine.sinhc z - Nine.sinhc y := by
    have hsq := pow_le_pow_left₀ (mul_nonneg C_pos.le hl.le)
      (mul_le_mul_of_nonneg_left hw.1 C_pos.le) 2
    have hsq' := mul_le_mul_of_nonneg_right hsq hδ
    have hg := sinhc_gap hy hyz
    have hpos : 0 ≤ z ^ 2 * (x * (1 - x)) :=
      mul_nonneg (sq_nonneg _) (mul_nonneg hx.le hδ)
    change (C * l) ^ 2 * (1 - x) / 6 ≤ Nine.sinhc z - Nine.sinhc y
    rw [show y = z * x by dsimp [y, z, t]; ring] at hg ⊢
    change (C * l) ^ 2 * (1 - x) ≤ z ^ 2 * (1 - x) at hsq'
    nlinarith only [hg, hpos, hsq']
  have hSratio : Nine.sinhc y / Nine.sinhc z ≤ Real.exp (-G * (1 - x) / 2) := by
    apply le_trans _ (Real.add_one_le_exp _)
    apply (div_le_iff₀ hscz).mpr
    have h := mul_le_mul_of_nonneg_left hsc_le (mul_nonneg hG0 hδ)
    have he : G * (1 - x) * Nine.sinhc (C * U) / 2 = (C * l) ^ 2 * (1 - x) / 6 := by
      dsimp [G]
      field_simp [hscU.ne']
      ring
    nlinarith only [h, he, hsgap]
  have he : Real.exp (4 * C * t) / Real.exp (4 * z) ≤
      Real.exp (-(l * (4 * C)) * (1 - x)) := by
    rw [← Real.exp_sub, Real.exp_le_exp]
    have h := mul_le_mul_of_nonneg_right hw.1 (mul_nonneg (by positivity [C_pos] : 0 ≤ 4 * C) hδ)
    dsimp [t, z]
    nlinarith only [h]
  have hscy := sinhc_pos hy
  have hall := mul_le_mul
    (mul_le_mul he (pow_le_pow_left₀ (div_nonneg hscy.le hscz.le) hSratio 2)
      (by positivity) (by positivity))
    hWratio (by positivity) (by positivity)
  have htilt : -(l * (4 * C)) * (1 - x) + 2 * (-G * (1 - x) / 2) + -B * (1 - x) =
      -(r.headTilt * (1 - x)) := by
    dsimp [Row.headTilt, B, G, l, U, L, h]
    ring
  rw [← Real.exp_nat_mul, Nat.cast_ofNat, ← Real.exp_add, ← Real.exp_add, htilt] at hall
  rw [K_eq_sinhc hw0, v]
  have h1 := mul_le_mul_of_nonneg_left hall (Real.exp_pos (r.headTilt * (1 - x))).le
  rw [← Real.exp_add, add_neg_cancel, Real.exp_zero] at h1
  have hbase : 0 < w * Real.exp (4 * z) * (2 * C * Nine.sinhc z) ^ 2 / r.W w :=
    div_pos (mul_pos (mul_pos hw0 (Real.exp_pos _))
      (pow_pos (mul_pos (by positivity [C_pos]) hscz) _)) hWw
  have h2 := mul_le_mul_of_nonneg_right h1 hbase.le
  change Real.exp (r.headTilt * (1 - x)) *
    (w * Real.exp (4 * C * t) * (2 * C * Nine.sinhc y) ^ 2 / r.W t) ≤
      w * Real.exp (4 * z) * (2 * C * Nine.sinhc z) ^ 2 / r.W w
  convert h2 using 1 <;>
    field_simp [hWw.ne', hWt.ne', hscz.ne', (Real.exp_pos (4 * z)).ne']

theorem conversion_le {r : Row} {w x : ℝ} (hs : Spectral r.width r.tilt)
    (hr : HeadCertificate r) (hw : r.InClosed w) (hx : 0 < x) (hx' : x ≤ 1) :
    r.headConversion w (w * x) ≤
      Real.exp (-r.headTilt * (1 - x)) * r.headConversion w w := by
  have h := tilt_conversion hr hs hw hx hx'
  rw [K_eq_sinhc (hr.left_pos.trans_le hw.1), v] at h
  have he (t : ℝ) : r.headConversion w t =
      w * Real.exp (4 * C * t) * (2 * C * Nine.sinhc (C * t)) ^ 2 / r.W t := by
    unfold Row.headConversion
    ring
  simp only [he]
  apply le_of_mul_le_mul_left _ (Real.exp_pos (r.headTilt * (1 - x)))
  rw [← mul_assoc (Real.exp (r.headTilt * (1 - x))) (Real.exp (-r.headTilt * (1 - x))),
    ← Real.exp_add, show r.headTilt * (1 - x) + -r.headTilt * (1 - x) = 0 by ring,
    Real.exp_zero, one_mul]
  simpa only [mul_assoc] using h

private theorem signed_moment (P : ℤ[X]) (j : ℕ) :
    moment P j = (sign P : ℝ) ^ j * (Nine.trace P (j * m P) / d P) := by
  have h (s : Multiset ℂ) :
      (s.map (fun a => (((sign P : ℂ) * a ^ m P) ^ j).re)).sum =
        (sign P : ℝ) ^ j * (s.map fun a => a ^ (j * m P)).sum.re := by
    induction s using Multiset.induction_on with
    | empty => simp
    | cons a s ih =>
      simp only [Multiset.map_cons, Multiset.sum_cons, Complex.add_re, ih]
      simp only [mul_pow, ← pow_mul,
        ← Complex.ofReal_intCast, ← Complex.ofReal_pow, Complex.re_ofReal_mul]
      rw [Nat.mul_comm (m P) j]
      ring
  unfold moment rootAvg beta Nine.trace
  rw [h, mul_div_assoc]

private theorem sign_sq (P : ℤ[X]) : (sign P : ℝ) ^ 2 = 1 := by
  unfold sign
  split <;> norm_num

private theorem energy_reserve (en : Energy) {P : ℤ[X]} {r : Row}
    (hP : NonReciprocalUnit P) (hsmall : SmallHouse P) (hs : Spectral r.width r.tilt) :
    (∑ i ∈ Ico 1 (m P), weightedTerm P r.width r.tilt i) +
      (∑ j ∈ Icc 1 r.N, weightedTerm P r.width r.tilt (j * m P)) ≤
      weightedEnergy P r.width r.tilt := by
  let F := weightedTerm P r.width r.tilt
  have hm := hP.one_le_firstIndex
  have hsum : Summable F := (summable_nat_add_iff 1).mp (en.summable hP hsmall hs)
  have h0 : F 0 = 0 := by simp [F, weightedTerm, energyTerm]
  have ht : ∑' n, F n = weightedEnergy P r.width r.tilt := by
    rw [hsum.tsum_eq_zero_add, h0, zero_add]
    rfl
  have hnon (n : ℕ) : 0 ≤ F n := by
    unfold F weightedTerm energyTerm
    exact mul_nonneg (en.weight_pos hs (by positivity)).le (by positivity)
  have hij : Disjoint (Ico 1 (m P)) ((Icc 1 r.N).image (fun j => j * m P)) := by
    apply disjoint_left.mpr
    intro i hi hj
    obtain ⟨j, hj', rfl⟩ := mem_image.mp hj
    exact (mem_Ico.mp hi).2.not_ge
      (by simpa only [one_mul] using Nat.mul_le_mul_right (m P) (mem_Icc.mp hj').1)
  have h := hsum.sum_le_tsum ((Ico 1 (m P)).disjUnion _ hij) (fun n _ => hnon n)
  rw [sum_disjUnion, ht, sum_image] at h
  · exact h
  · intro j _ k _ hjk
    change j * m P = k * m P at hjk
    exact Nat.eq_of_mul_eq_mul_right hm hjk

private theorem energy_mode (en : Energy) {P : ℤ[X]} {r : Row}
    (hP : NonReciprocalUnit P) (hs : Spectral r.width r.tilt) {j : ℕ} (hj : 0 < j) :
    r.D (u P) * weightedTerm P r.width r.tilt (j * m P) =
      r.p * K (u P) ^ 2 * (r.modeWeight (u P) j * moment P j ^ 2) := by
  have hd : 0 < d P := by exact_mod_cast hP.admissible.natDegree_pos
  have hu : 0 < u P := div_pos (by exact_mod_cast hP.one_le_firstIndex) hd
  have hjR : 0 < (j : ℝ) := by exact_mod_cast hj
  have hwu : 0 < r.W (u P) := en.weight_pos hs hu.le
  have ht : ((j * m P : ℕ) : ℝ) / d P = j * u P := by
    rw [Nat.cast_mul, u, mul_div_assoc]
  have hsigned : moment P j ^ 2 = (Nine.trace P (j * m P) / d P) ^ 2 := by
    rw [signed_moment, mul_pow, pow_right_comm _ j 2, sign_sq, one_pow, one_mul]
  have he : Real.exp (4 * v (u P)) * Real.exp (-4 * C * (j * u P)) =
      Real.exp (-4 * v (u P) * ((j : ℝ) - 1)) := by
    rw [← Real.exp_add, v]
    congr 1
    ring
  unfold Row.D Row.modeWeight weightedTerm energyTerm
  rw [ht, hsigned]
  change r.p * u P * Real.exp (4 * v (u P)) * K (u P) ^ 2 / r.W (u P) *
      (r.W (j * u P) * (Real.exp (-4 * C * (j * u P)) * _ / (j * u P))) = _
  rw [← he]
  field_simp [hu.ne', hwu.ne', hjR.ne']

private theorem energy_head (en : Energy) {P : ℤ[X]} {r : Row}
    (hP : NonReciprocalUnit P) (hs : Spectral r.width r.tilt) (hr : HeadCertificate r)
    (hw : r.InClosed (u P)) {i : ℕ} (hi : i ∈ Ico 1 (m P)) :
    Real.exp (r.headTilt * (1 - NineWeighted.x (m P) i)) *
        (Nine.h P (rho P) (m P) i ^ 2 / NineWeighted.x (m P) i ^ 3) ≤
      (u P * Real.exp (4 * v (u P)) * K (u P) ^ 2 / r.W (u P)) *
        weightedTerm P r.width r.tilt i := by
  let x := NineWeighted.x (m P) i
  let t := (i : ℝ) / d P
  have hd : 0 < d P := by exact_mod_cast hP.admissible.natDegree_pos
  have hm : 0 < (m P : ℝ) := by exact_mod_cast hP.one_le_firstIndex
  have hiR : 0 < (i : ℝ) := by exact_mod_cast (show 0 < i by have := (mem_Ico.mp hi).1; omega)
  have hx : 0 < x := div_pos hiR hm
  have hx' : x ≤ 1 := (div_le_one hm).mpr (by exact_mod_cast (mem_Ico.mp hi).2.le)
  have htx : t = u P * x := by dsimp [t, u, x, NineWeighted.x]; field_simp
  have ht : 0 < t := div_pos hiR hd
  have hWt : 0 < r.W t := en.weight_pos hs ht.le
  have hconv := tilt_conversion hr hs hw hx hx'
  rw [← htx] at hconv
  have hweighted : 0 ≤ weightedTerm P r.width r.tilt i :=
    mul_nonneg hWt.le (div_nonneg (by positivity) ht.le)
  have hρ : rho P ^ i = Real.exp (C * t) := by
    rw [rho, ← Real.exp_nat_mul]
    congr 1
    dsimp [t]
    ring
  have hh : Nine.h P (rho P) (m P) i =
      2 * C * Nine.sinhc (C * t) * x * (Nine.trace P i / d P) := by
    rw [Nine.h, hρ, ← Real.exp_neg, Nine.sinhc, ite_eq_right (mul_pos C_pos ht).ne']
    rw [show Real.exp (C * t) - Real.exp (-(C * t)) = 2 * Real.sinh (C * t) by
      rw [Real.sinh_eq]; ring]
    dsimp [x, NineWeighted.x, t]
    field_simp [hiR.ne', hd.ne', hm.ne', C_pos.ne']
  have hval : Nine.h P (rho P) (m P) i ^ 2 / x ^ 3 =
      (u P * Real.exp (4 * C * t) * (2 * C * Nine.sinhc (C * t)) ^ 2 / r.W t) *
        weightedTerm P r.width r.tilt i := by
    rw [hh]
    change _ = _ * (r.W t * (Real.exp (-4 * C * t) * (Nine.trace P i / d P) ^ 2 / t))
    have hu : 0 < u P := hr.left_pos.trans_le hw.1
    have hWtx : 0 < r.W (u P * x) := htx ▸ hWt
    rw [show -4 * C * t = -(4 * C * t) by ring, Real.exp_neg, htx]
    field_simp [hx.ne', hu.ne', hWtx.ne', (Real.exp_pos (4 * C * (u P * x))).ne']
  rw [hval, ← mul_assoc]
  exact mul_le_mul_of_nonneg_right hconv hweighted

private theorem mismatch_trace (P : ℤ[X]) (hP : NonReciprocalUnit P) :
    (sign P : ℝ) * Nine.h P (rho P) (m P) (m P) = K (u P) * moment P 1 := by
  have hm : 0 < (m P : ℝ) := by exact_mod_cast hP.one_le_firstIndex
  have hd : 0 < d P := by exact_mod_cast hP.admissible.natDegree_pos
  have hρ : rho P ^ m P = Real.exp (v (u P)) := by
    rw [rho, ← Real.exp_nat_mul, v, u]
    congr 1
    ring
  rw [signed_moment, pow_one, one_mul, Nine.h, hρ, ← Real.exp_neg, K,
    show Real.exp (v (u P)) - Real.exp (-v (u P)) = 2 * Real.sinh (v (u P)) by
      rw [Real.sinh_eq]; ring]
  unfold u
  field_simp [hm.ne', hd.ne']

/-- Equation (4) from the L2 energy bound and the row's first-half head check. -/
theorem inequality_four (en : Energy) {P : ℤ[X]} {r : Row} (hP : NonReciprocalUnit P)
    (hsmall : SmallHouse P) (hw : r.InClosed (u P)) (hs : Spectral r.width r.tilt)
    (hr : HeadCertificate r) (hb : weightedEnergy P r.width r.tilt ≤ energyBudget P r.width r.tilt) :
    Real.exp (v (u P)) ≤ 2 * Real.sinh C + r.D (u P) * energyBudget P r.width r.tilt +
      K (u P) * (moment P 1 - r.p * K (u P) *
        ∑ j ∈ Icc 1 r.N, r.modeWeight (u P) j * moment P j ^ 2) := by
  let g := scaledQuotient P
  let H := Nine.h P (rho P) (m P)
  let E := ∑ i ∈ Ico 1 (m P), weightedTerm P r.width r.tilt i
  have hm := hP.one_le_firstIndex
  have hc : 0 < c := Real.exp_pos _
  obtain ⟨hg, hg0⟩ := quotient_contracts hP hsmall
  have hZ := abs_mismatch_ge_one hP
  have hI := mismatch_identity (hg0.trans_ne hc.ne') hm H
    (Real.exp (v (u P)) * mismatch P) (fun _ hj => mismatch_log hP hsmall hj)
  rw [hg0] at hI
  have hP' := head_penalty hr hg hg0 hm
  have hY := weighted_young hr (headTilt_nonneg hr hs) (weighted_transport hP hsmall hs hr)
  have hE := sum_le_sum (s := Ico 1 (m P)) (fun _ hi => energy_head en hP hs hr hw hi)
  rw [← mul_sum] at hE
  have hq : 0 ≤ (r.head : ℝ) / 2 := by linarith only [hr.head_gt]
  have hYE := hY.trans (mul_le_mul_of_nonneg_left hE hq)
  have hsignZ : (sign P : ℝ) * mismatch P = |mismatch P| := by
    unfold sign
    split
    · rename_i h
      simp [abs_of_neg h]
    · rename_i h
      simp [abs_of_nonneg (le_of_not_gt h)]
  have sign_le (z : ℝ) : (sign P : ℝ) * z ≤ |z| := by
    unfold sign
    split <;> simp [le_abs_self, neg_le_abs]
  have htri :
      c * Real.exp (v (u P)) ≤ |coeff (m P) g| + c * (K (u P) * moment P 1) +
        ∑ i ∈ Ico 1 (m P), |H i * coeff (m P - i) g| := calc
    _ ≤ c * Real.exp (v (u P)) * |mismatch P| := by
      simpa only [mul_one] using mul_le_mul_of_nonneg_left hZ (by positivity)
    _ = (sign P : ℝ) * (coeff (m P) g + c * H (m P) +
        ∑ i ∈ Ico 1 (m P), H i * coeff (m P - i) g) := by
      rw [← hsignZ, ← hI]
      ring
    _ ≤ _ := by
      rw [mul_add, mul_add, mul_left_comm (sign P : ℝ) c, mismatch_trace P hP, mul_sum]
      exact add_le_add (add_le_add (sign_le _) le_rfl) (sum_le_sum (fun _ _ => sign_le _))
  have hcp : c * r.p = (r.head : ℝ) / 2 := calc
    _ = (c * Real.exp C) * (r.head : ℝ) / 2 := by unfold Row.p; ring
    _ = _ := by rw [c, ← Real.exp_add, neg_add_cancel, Real.exp_zero, one_mul]
  have hcD : c * r.D (u P) =
      (r.head : ℝ) / 2 * (u P * Real.exp (4 * v (u P)) * K (u P) ^ 2 / r.W (u P)) := by
    unfold Row.D
    linear_combination (u P * Real.exp (4 * v (u P)) * K (u P) ^ 2 / r.W (u P)) * hcp
  have hsinh : c * (2 * Real.sinh C) = 1 - c ^ 2 := by
    have h := show c * Real.exp C = 1 by rw [c, ← Real.exp_add, neg_add_cancel, Real.exp_zero]
    rw [Real.sinh_eq, ← show c = Real.exp (-C) from rfl]
    linear_combination h
  have ht : c * Real.exp (v (u P)) ≤
      c * (2 * Real.sinh C + K (u P) * moment P 1 + r.D (u P) * E) := by
    rw [mul_add, mul_add, hsinh, ← mul_assoc c (r.D (u P)) E, hcD]
    linarith only [htri, hP', hYE]
  have hD : 0 ≤ r.D (u P) := by
    have hu : 0 < u P := hr.left_pos.trans_le hw.1
    have hW : 0 < r.W (u P) := en.weight_pos hs hu.le
    have hq' : 0 ≤ (r.head : ℝ) := by linarith only [hr.head_gt]
    unfold Row.D Row.p
    positivity
  have hres := mul_le_mul_of_nonneg_left ((energy_reserve en hP hsmall hs).trans hb) hD
  rw [mul_add] at hres
  have hmodes :
      r.D (u P) * (∑ j ∈ Icc 1 r.N, weightedTerm P r.width r.tilt (j * m P)) =
        r.p * K (u P) ^ 2 * ∑ j ∈ Icc 1 r.N, r.modeWeight (u P) j * moment P j ^ 2 := by
    rw [mul_sum, mul_sum]
    apply sum_congr rfl
    intro j hj
    exact energy_mode en hP hs (mem_Icc.mp hj).1
  rw [hmodes] at hres
  have hbound := le_of_mul_le_mul_left ht hc
  nlinarith only [hbound, hres]

theorem coefficients : Coefficients where
  quotient_contracts := quotient_contracts
  exact_head := exact_head
  mismatch_recursion := fun hP hsmall => ⟨abs_mismatch_ge_one hP, exact_mismatch hP hsmall⟩
  carlson_even := carlson_even
  carlson_odd := carlson_odd
  head_penalty := head_penalty
  weighted_transport := weighted_transport
  conversion_le := conversion_le
  inequality_four := inequality_four

#print axioms weighted_transport
#print axioms tilt_conversion
#print axioms conversion_le
#print axioms inequality_four
#print axioms coefficients

end

end BoydClean.Below
