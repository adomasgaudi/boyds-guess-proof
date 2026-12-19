import BelowCertTaylor

namespace BoydClean.BelowCert.Taylor

open BoydClean.Nine Nine.CircleGrid

set_option maxHeartbeats 0

private theorem mantissa_sound {m : ℚ} (hm : 1 ≤ m) :
    Real.log (m : ℝ) ≤ (mantissaLog m : ℝ) := by
  have hm' : (1 : ℝ) ≤ m := by exact_mod_cast hm
  let t : ℝ := ((m : ℝ) - 1) / ((m : ℝ) + 1)
  have ht0 : 0 ≤ t := div_nonneg (by linarith) (by linarith)
  have ht1 : t < 1 := (div_lt_one (by linarith)).2 (by linarith)
  have he : (1 + t)/(1 - t) = (m : ℝ) := by
    dsimp [t]
    field_simp <;> ring
  have hh := Real.log_div_le_sum_range_add ht0 ht1 7
  rw [he] at hh
  norm_num [Finset.sum_range_succ] at hh
  unfold mantissaLog
  push_cast
  change Real.log (m : ℝ) ≤ 2*(t+t^3/3+t^5/5+t^7/7+t^9/9+t^11/11+t^13/13+t^15/(1-t^2))
  linarith only [hh]

theorem logUpper_sound {w : ℤ} (hw : 0 < w) :
    Real.log ((w : ℝ)/unit) ≤ (logUpper w : ℝ)/unit := by
  let k := w.toNat.log2
  let p : ℤ := 2^k
  let e : ℤ := (k : ℤ)-112
  let c : ℤ := if 0 ≤ e then 6931471808 else 6931471803
  let gap : ℤ := (w+p)^2-(w-p)^2
  let den : ℤ := 45045*(w+p)^15*gap
  let num : ℤ := 2*(logSeriesNum (w-p) (w+p)*gap+45045*(w-p)^15*(w+p)^2)
  let nd : ℤ × ℤ := (10000000000*num+e*c*den,10000000000*den)
  have hp : 0 < p := by dsimp [p]; positivity
  have hwp : p ≤ w := by
    have hn : w.toNat ≠ 0 := by omega
    have h := (Nat.le_log2 hn).mp (show k ≤ w.toNat.log2 from le_rfl)
    have hcast : ((2 : ℤ)^k) ≤ (w.toNat : ℤ) := by exact_mod_cast h
    simpa [p, Int.toNat_of_nonneg hw.le] using hcast
  have hden : 0 < den := by
    have hg : gap = 4*w*p := by dsimp [gap]; ring
    dsimp [den]
    rw [hg]
    positivity
  have hden' : (0 : ℚ) < den := by exact_mod_cast hden
  have hpq : (0 : ℚ) < p := by exact_mod_cast hp
  have hwq : (0 : ℚ) < w := by exact_mod_cast hw
  have hm : (1 : ℚ) ≤ (w : ℚ)/p := (one_le_div hpq).2 (by exact_mod_cast hwp)
  have heq : mantissaLog ((w : ℚ)/p) = (num : ℚ)/den := by
    rw [mantissa_eq_fraction _ _ hwq hpq]
    dsimp only [num,den,gap,logSeriesNum]
    push_cast <;> rfl
  have H := mantissa_sound hm
  rw [heq] at H
  push_cast at H
  have hpR : (0 : ℝ) < p := by exact_mod_cast hp
  have hwR : (0 : ℝ) < w := by exact_mod_cast hw
  have hunit : (unit : ℝ)*(2 : ℝ)^e = p := by
    have hu : (unit : ℝ) = (2 : ℝ)^(112 : ℤ) := by norm_num [unit]
    rw [hu, ← zpow_add₀ (by norm_num : (2 : ℝ) ≠ 0)]
    rw [show (112 : ℤ)+e = (k : ℤ) by dsimp [e]; ring, zpow_natCast]
    change (2 : ℝ)^k = (Int.cast ((2 : ℤ)^k) : ℝ)
    push_cast
    norm_num
  have hlog : Real.log ((w : ℝ)/unit) = Real.log ((w : ℝ)/p) + (e : ℝ)*Real.log 2 := by
    rw [← Real.log_zpow, ← Real.log_mul (div_pos hwR hpR).ne' (by positivity)]
    congr 1
    rw [← hunit]
    field_simp [unit_pos.ne', show (2 : ℝ)^e ≠ 0 by positivity]
  have hc : (e : ℝ)*Real.log 2 ≤ (e : ℝ)*((c : ℝ)/10000000000) := by
    by_cases hz : 0 ≤ e
    · have h : (0 : ℝ) ≤ e := by exact_mod_cast hz
      simp only [c, ite_eq_left hz, Int.cast_ofNat]
      rw [show (6931471808/10000000000 : ℝ) = 0.6931471808 by norm_num]
      exact mul_le_mul_of_nonneg_left Real.log_two_lt_d9.le h
    · have h : (e : ℝ) ≤ 0 := by exact_mod_cast (le_of_not_ge hz)
      simp only [c, ite_eq_right hz, Int.cast_ofNat]
      rw [show (6931471803/10000000000 : ℝ) = 0.6931471803 by norm_num]
      exact mul_le_mul_of_nonpos_left Real.log_two_gt_d9.le h
  have hn : 0 < nd.2 := by dsimp [nd]; positivity
  have hNd : (num : ℝ)/den + (e : ℝ)*((c : ℝ)/10000000000) = (nd.1 : ℝ)/nd.2 := by
    have hd : (0 : ℝ) < den := by exact_mod_cast hden
    dsimp only [nd]
    push_cast
    field_simp [hd.ne']
  have hRound := le_ceilDiv (nd.1*unit) nd.2 hn
  change Real.log ((w : ℝ)/unit) ≤ (ceilDiv (nd.1*unit) nd.2 : ℝ)/unit
  rw [hlog]
  refine (add_le_add H hc).trans ?_
  rw [hNd]
  apply (le_div_iff₀ unit_pos).2
  change ((nd.1 : ℝ) / nd.2) * unit ≤ (CircleGrid.ceilDiv (nd.1*unit) nd.2 : ℝ)
  simpa only [Int.cast_mul, div_mul_eq_mul_div] using hRound

noncomputable def Model.Above (m : Model) (x y : ℝ) : Prop :=
  y ≤ m.coeff.eval x/unit + (m.err : ℝ)/unit

theorem Model.above_of_holds {a : Model} {x y : ℝ} (h : a.Holds x y) : a.Above x y := by
  have h' := (le_abs_self (y-a.coeff.eval x/unit)).trans h
  unfold Above
  linarith only [h']

theorem Model.point_above (z : ℤ) {x y : ℝ} (hy : y ≤ (z : ℝ)/unit) :
    (Model.point z).Above x y := by
  simpa [Model.Above, Model.point, Coeffs.eval_const] using hy

theorem Model.above_add {a b : Model} {x y z : ℝ} (ha : a.Above x y) (hb : b.Above x z) :
    (a.add b).Above x (y+z) := by
  unfold Above at *
  simp only [add, Coeffs.eval_add, Int.cast_add, add_div]
  linarith only [ha,hb]

theorem Model.above_scale {a : Model} {x y : ℝ} (ha : a.Above x y) (k : ℕ) :
    (a.scale k).Above x (k*y) := by
  have hk : (0 : ℝ) ≤ k := Nat.cast_nonneg _
  unfold Above at *
  simp only [scale, Coeffs.eval_scale, Int.cast_mul, Int.cast_natCast, absInt_cast, abs_of_nonneg hk]
  calc
    _ ≤ (k : ℝ)*(a.coeff.eval x/unit+(a.err : ℝ)/unit) := mul_le_mul_of_nonneg_left ha hk
    _ = _ := by ring

theorem Model.above_upper {a : Model} {x y : ℝ} (ha : a.Above x y) (hx : |x| ≤ 1) :
    y ≤ (a.upper : ℝ)/unit := by
  have h := div_le_div_of_nonneg_right (Coeffs.eval_upper a.coeff hx) unit_pos.le
  unfold Model.upper
  rw [Int.cast_add, add_div]
  exact ha.trans (add_le_add h le_rfl)

noncomputable def exactLogPoly (y : ℝ) : ℝ := y-y^2/2+y^3/3-y^4/4+y^5/5

theorem logPoly_holds {a : Model} {x y : ℝ} (h : a.Holds x y) (hx : |x| ≤ 1) :
    (logPoly a).Holds x (exactLogPoly y) := by
  have h2 := Model.mul_holds h h hx
  have h3 := Model.mul_holds h2 h hx
  have h4 := Model.mul_holds h3 h hx
  have h5 := Model.mul_holds h4 h hx
  have h₂ := Model.scale_holds (Model.div_holds h2 hx (show (0 : ℤ) < 2 by decide)) (-1)
  have h₃ := Model.div_holds h3 hx (show (0 : ℤ) < 3 by decide)
  have h₄ := Model.scale_holds (Model.div_holds h4 hx (show (0 : ℤ) < 4 by decide)) (-1)
  have h₅ := Model.div_holds h5 hx (show (0 : ℤ) < 5 by decide)
  have hsum := Model.add_holds (Model.add_holds (Model.add_holds (Model.add_holds h h₂) h₃) h₄) h₅
  convert hsum using 1
  · rfl
  · norm_num [exactLogPoly] <;> ring

theorem logModel_above {m : Model} {x y : ℝ} (hm : m.Holds x y) (hx : |x| ≤ 1) (hy : 0 < y) :
    (logModel m).Above x (Real.log y) := by
  let a := m.coeff.c0
  have hdirect : (Model.point (logUpper (max 1 m.upper))).Above x (Real.log y) := by
    have hpos : (0 : ℤ) < max 1 m.upper := (by decide : (0 : ℤ) < 1).trans_le (le_max_left ..)
    have hle : (m.upper : ℝ) ≤ ((max 1 m.upper : ℤ) : ℝ) := by exact_mod_cast le_max_right (1 : ℤ) m.upper
    have hup := (Model.upper_sound hm hx).trans
      (div_le_div_of_nonneg_right hle unit_pos.le)
    exact Model.point_above _ ((Real.log_le_log hy hup).trans (logUpper_sound hpos))
  unfold logModel
  dsimp only
  split_ifs with ha hr
  · exact hdirect
  · let eta := ((m.scale unit).div a).add (Model.point (-unit))
    let rho := eta.mag
    have ha' : 0 < a := lt_of_not_ge ha
    have hu : (0 : ℝ) < (a : ℝ)/unit := div_pos (by exact_mod_cast ha') unit_pos
    let t := y/((a : ℝ)/unit)-1
    have ht : eta.Holds x t := by
      have hh := Model.add_holds (Model.div_holds (Model.scale_holds hm unit) hx ha')
        (Model.point_holds (-unit) x)
      convert hh using 1
      push_cast
      dsimp [t]
      field_simp [unit_pos.ne'] <;> ring
    have hr' : rho*4 ≤ unit := hr
    have hr₁ : (rho : ℝ)/unit ≤ 1/4 := by
      apply (div_le_iff₀ unit_pos).2
      have h : (rho : ℝ)*4 ≤ unit := by exact_mod_cast hr'
      linarith only [h]
    have ht' := Model.abs_bound ht hx
    have hlt : |-t| < 1 := by rw [abs_neg]; linarith only [ht',hr₁]
    have hTaylor := Real.abs_log_sub_add_sum_range_le hlt 5
    norm_num [Finset.sum_range_succ, abs_neg] at hTaylor
    have hLog : Real.log (1+t) ≤ exactLogPoly t + |t|^6/(1-|t|) := by
      have h := (le_abs_self _).trans hTaylor
      unfold exactLogPoly
      linarith only [h]
    have hden : (0 : ℝ) < 1-|t| := by linarith only [ht',hr₁]
    have hTail : |t|^6/(1-|t|) ≤ 2*((rho : ℝ)/unit)^6 := by
      apply (div_le_iff₀ hden).2
      have h1 : |t|^6 ≤ ((rho : ℝ)/unit)^6 := pow_le_pow_left₀ (abs_nonneg _) ht' 6
      have h2 : (1 : ℝ) ≤ 2*(1-|t|) := by linarith only [ht',hr₁]
      calc
        _ ≤ ((rho : ℝ)/unit)^6 := h1
        _ ≤ ((rho : ℝ)/unit)^6*(2*(1-|t|)) := le_mul_of_one_le_right (by positivity) h2
        _ = _ := by ring
    have hp : Real.log (1+t) ≤ exactLogPoly t + (ceilDiv (2*rho^6) (unit^5) : ℝ)/unit := by
      refine hLog.trans (add_le_add le_rfl (hTail.trans ?_))
      have hU : 0 < unit^5 := pow_pos (by exact_mod_cast unit_pos) _
      have hh := le_ceilDiv (2*rho^6) (unit^5) hU
      push_cast at hh
      have hh' := div_le_div_of_nonneg_right hh unit_pos.le
      change _ ≤ (CircleGrid.ceilDiv (2*rho^6) (unit^5) : ℝ)/unit
      convert hh' using 1 <;> field_simp [unit_pos.ne']
    have he : Real.log y = Real.log ((a : ℝ)/unit) + Real.log (1+t) := by
      have ht1 : 0 < 1+t := by dsimp [t]; linarith only [div_pos hy hu]
      rw [← Real.log_mul hu.ne' ht1.ne']
      congr 1
      dsimp [t]
      field_simp [hu.ne', unit_pos.ne'] <;> ring
    have hp' := Model.above_add (Model.point_above (logUpper a) (x := x) (logUpper_sound ha'))
      (Model.above_of_holds (logPoly_holds ht hx))
    let p := (Model.point (logUpper a)).add (logPoly eta)
    change (⟨p.coeff,p.err+ceilDiv (2*rho^6) (unit^5)⟩ : Model).Above x (Real.log y)
    unfold Model.Above at hp' ⊢
    change _ ≤ p.coeff.eval x/unit + (p.err : ℝ)/unit at hp'
    rw [he, Int.cast_add, add_div, ← add_assoc]
    linarith only [hp', hp]
  · exact hdirect

end BoydClean.BelowCert.Taylor

#print axioms BoydClean.BelowCert.Taylor.logModel_above
