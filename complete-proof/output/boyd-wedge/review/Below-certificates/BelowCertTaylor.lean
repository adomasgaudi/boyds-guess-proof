import BelowCertFastLog
import BelowCertTaylorCompute

namespace BoydClean.BelowCert.Taylor

open BoydClean.Nine Nine.CircleGrid

set_option maxHeartbeats 0

theorem unit_pos : 0 < (unit : ℝ) := by norm_num [unit]

@[simp] theorem absInt_cast (x : ℤ) : (absInt x : ℝ) = |(x : ℝ)| := by
  rw [← Int.cast_abs]
  congr
  exact Int.natCast_natAbs x

noncomputable def Coeffs.eval (p : Coeffs) (x : ℝ) : ℝ :=
  p.c0 + p.c1*x + p.c2*x^2 + p.c3*x^3 + p.c4*x^4 + p.c5*x^5

theorem Coeffs.eval_const (a : ℤ) (x : ℝ) : (Coeffs.constant a).eval x = a := by
  simp [Coeffs.constant, Coeffs.eval]

theorem Coeffs.eval_add (p q : Coeffs) (x : ℝ) : (p.add q).eval x = p.eval x + q.eval x := by
  simp only [Coeffs.eval, Coeffs.add, Int.cast_add]
  ring

theorem Coeffs.eval_scale (p : Coeffs) (a : ℤ) (x : ℝ) :
    (p.map (a * ·)).eval x = a * p.eval x := by
  simp only [Coeffs.eval, Coeffs.map, Int.cast_mul]
  ring

private theorem abs_add_bound {x y a b : ℝ} (hx : |x| ≤ a) (hy : |y| ≤ b) :
    |x + y| ≤ a + b := (abs_add_le ..).trans (add_le_add hx hy)

private theorem abs_pow_le_one {x : ℝ} (hx : |x| ≤ 1) (k : ℕ) : |x^k| ≤ 1 := by
  rw [abs_pow]
  exact pow_le_one₀ (abs_nonneg _) hx

private theorem abs_term {x a : ℝ} (hx : |x| ≤ 1) (k : ℕ) : |a*x^k| ≤ |a| := by
  rw [abs_mul]
  simpa using mul_le_mul_of_nonneg_left (abs_pow_le_one hx k) (abs_nonneg a)

theorem Coeffs.eval_abs (p : Coeffs) {x : ℝ} (hx : |x| ≤ 1) : |p.eval x| ≤ p.size := by
  simp only [Coeffs.size, Int.cast_add, absInt_cast, Coeffs.eval]
  have h1 : |(p.c1 : ℝ)*x| ≤ |(p.c1 : ℝ)| := by simpa using abs_term (a := p.c1) hx 1
  exact abs_add_bound (abs_add_bound (abs_add_bound (abs_add_bound (abs_add_bound le_rfl h1)
    (abs_term hx 2)) (abs_term hx 3)) (abs_term hx 4)) (abs_term hx 5)

theorem Coeffs.eval_upper (p : Coeffs) {x : ℝ} (hx : |x| ≤ 1) :
    p.eval x ≤ (p.c0 + absInt p.c1 + max 0 p.c2 + absInt p.c3 + max 0 p.c4 + absInt p.c5 : ℤ) := by
  simp only [Coeffs.eval, Int.cast_add, absInt_cast, Int.cast_max, Int.cast_zero]
  have h1 : (p.c1 : ℝ)*x ≤ |(p.c1 : ℝ)| := by
    calc
      _ ≤ |(p.c1 : ℝ)*x| := le_abs_self _
      _ ≤ _ := by simpa using abs_term (a := p.c1) hx 1
  have evenTerm (a : ℝ) (k : ℕ) : a*x^(2*k) ≤ max 0 a := by
    have h := abs_pow_le_one hx (2*k)
    have hn : 0 ≤ x^(2*k) := by rw [pow_mul]; positivity
    rw [abs_of_nonneg hn] at h
    by_cases ha : 0 ≤ a
    · rw [max_eq_right ha]
      simpa using mul_le_mul_of_nonneg_left h ha
    · rw [max_eq_left (le_of_not_ge ha)]
      exact mul_nonpos_of_nonpos_of_nonneg (le_of_not_ge ha) hn
  apply add_le_add (add_le_add (add_le_add (add_le_add (add_le_add le_rfl h1)
    (by simpa using evenTerm p.c2 1)) ((le_abs_self _).trans (abs_term hx 3)))
    (by simpa using evenTerm p.c4 2)) ((le_abs_self _).trans (abs_term hx 5))

theorem Coeffs.eval_mul (p q : Coeffs) (x : ℝ) :
    p.eval x*q.eval x = (p.low q).eval x + x^6*(p.high q).eval x := by
  simp only [Coeffs.eval, Coeffs.low, Coeffs.high, Int.cast_add, Int.cast_mul, Int.cast_zero]
  ring

theorem Coeffs.round_error (p : Coeffs) (d : ℤ) (hd : 0 < d) {x : ℝ} (hx : |x| ≤ 1) :
    |p.eval x - (d : ℝ) * (p.map (· / d)).eval x| ≤ 6*(d : ℝ) := by
  have hrem (a : ℤ) : |(a : ℝ) - (d : ℝ) * ((a / d : ℤ) : ℝ)| ≤ d := by
    have he := Int.emod_add_mul_ediv a d
    have hm := Int.emod_lt_of_pos a hd
    have hn := Int.emod_nonneg a hd.ne'
    have he' : ((a % d : ℤ) : ℝ) + (d : ℝ) * ((a/d : ℤ) : ℝ) = a := by exact_mod_cast he
    rw [show (a : ℝ) - d * ((a/d : ℤ) : ℝ) = ↑(a % d) by linarith only [he']]
    rw [abs_of_nonneg (by exact_mod_cast hn)]
    exact_mod_cast hm.le
  have he (a : ℤ) (n : ℕ) : |((a : ℝ) - d*((a/d : ℤ) : ℝ))*x^n| ≤ d :=
    (abs_term hx n).trans (hrem a)
  have hr : p.eval x - d*(p.map (· / d)).eval x = ((p.c0 : ℝ) - d*((p.c0/d : ℤ) : ℝ)) +
      ((p.c1 : ℝ) - d*((p.c1/d : ℤ) : ℝ))*x +
      ((p.c2 : ℝ) - d*((p.c2/d : ℤ) : ℝ))*x^2 +
      ((p.c3 : ℝ) - d*((p.c3/d : ℤ) : ℝ))*x^3 +
      ((p.c4 : ℝ) - d*((p.c4/d : ℤ) : ℝ))*x^4 +
      ((p.c5 : ℝ) - d*((p.c5/d : ℤ) : ℝ))*x^5 := by
    simp only [Coeffs.eval, Coeffs.map]
    ring
  rw [hr]
  have h1 : |((p.c1 : ℝ) - d*((p.c1/d : ℤ) : ℝ))*x| ≤ d := by
    simpa only [pow_one] using he p.c1 1
  have h := abs_add_bound (abs_add_bound (abs_add_bound (abs_add_bound
    (abs_add_bound (hrem p.c0) h1) (he p.c2 2)) (he p.c3 3))
    (he p.c4 4)) (he p.c5 5)
  linarith only [h]

noncomputable def Model.Holds (a : Model) (x y : ℝ) : Prop :=
  |y - a.coeff.eval x / unit| ≤ (a.err : ℝ) / unit

theorem Model.point_holds (a : ℤ) (x : ℝ) : (point a).Holds x ((a : ℝ)/unit) := by
  simp [point, Holds, Coeffs.eval_const]

theorem Model.add_holds {a b : Model} {x y z : ℝ} (ha : a.Holds x y) (hb : b.Holds x z) :
    (a.add b).Holds x (y+z) := by
  unfold Holds at *
  simp only [add, Coeffs.eval_add, Int.cast_add]
  rw [show y+z-(a.coeff.eval x+b.coeff.eval x)/unit =
      (y-a.coeff.eval x/unit)+(z-b.coeff.eval x/unit) by ring]
  simpa only [add_div] using abs_add_bound ha hb

theorem Model.scale_holds {a : Model} {x y : ℝ} (ha : a.Holds x y) (k : ℤ) :
    (a.scale k).Holds x (k*y) := by
  unfold Holds at *
  simp only [scale, Coeffs.eval_scale, Int.cast_mul, absInt_cast]
  rw [show (k : ℝ)*y-(k : ℝ)*a.coeff.eval x/unit = (k : ℝ)*(y-a.coeff.eval x/unit) by ring,
    abs_mul, mul_div_assoc]
  exact mul_le_mul_of_nonneg_left ha (abs_nonneg _)

theorem Model.div_holds {a : Model} {x y : ℝ} (ha : a.Holds x y) (hx : |x| ≤ 1)
    {d : ℤ} (hd : 0 < d) : (a.div d).Holds x (y/d) := by
  have hd' : (0 : ℝ) < d := by exact_mod_cast hd
  have h1 := Coeffs.round_error a.coeff d hd hx
  have h2 := le_ceilDiv a.err d hd
  unfold Holds at *
  simp only [div, Int.cast_add, Int.cast_ofNat]
  rw [show y/d - (a.coeff.map (· / d)).eval x/unit =
    (y - a.coeff.eval x/unit)/d +
      (a.coeff.eval x - d*(a.coeff.map (· / d)).eval x)/(d*unit) by
        field_simp [hd'.ne', unit_pos.ne']; ring]
  have h₁ : |(y - a.coeff.eval x/unit)/d| ≤ ((ceilDiv a.err d : ℤ) : ℝ)/unit := by
    rw [abs_div, abs_of_nonneg hd'.le]
    calc
      _ ≤ ((a.err : ℝ)/unit)/d := div_le_div_of_nonneg_right ha hd'.le
      _ = ((a.err : ℝ)/d)/unit := by ring
      _ ≤ _ := div_le_div_of_nonneg_right h2 unit_pos.le
  have h₂ : |(a.coeff.eval x - d*(a.coeff.map (· / d)).eval x)/(d*unit)| ≤ 6/unit := by
    rw [abs_div, abs_of_nonneg (mul_nonneg hd'.le unit_pos.le)]
    apply (div_le_iff₀ (mul_pos hd' unit_pos)).2
    convert h1 using 1
    field_simp [unit_pos.ne']
  simpa only [add_div] using abs_add_bound h₁ h₂

theorem Model.abs_bound {a : Model} {x y : ℝ} (ha : a.Holds x y) (hx : |x| ≤ 1) :
    |y| ≤ (a.mag : ℝ)/unit := by
  have h := Coeffs.eval_abs a.coeff hx
  have hp : |a.coeff.eval x/unit| ≤ (a.coeff.size : ℝ)/unit := by
    rw [abs_div, abs_of_nonneg unit_pos.le]
    exact div_le_div_of_nonneg_right h unit_pos.le
  have hadd := abs_add_bound hp ha
  simpa only [sub_add_cancel, add_sub_cancel, add_comm, add_div, mag, Int.cast_add] using hadd

theorem Model.upper_sound {a : Model} {x y : ℝ} (ha : a.Holds x y) (hx : |x| ≤ 1) :
    y ≤ (a.upper : ℝ)/unit := by
  have h1 := Coeffs.eval_upper a.coeff hx
  have h2 := (le_abs_self (y - a.coeff.eval x/unit)).trans ha
  unfold upper
  push_cast
  rw [add_div]
  have h3 := div_le_div_of_nonneg_right h1 unit_pos.le
  push_cast at h3
  linarith only [h2,h3]

theorem Model.mul_holds {a b : Model} {x y z : ℝ} (ha : a.Holds x y) (hb : b.Holds x z)
    (hx : |x| ≤ 1) : (a.mul b).Holds x (y*z) := by
  let pa := a.coeff.eval x
  let pb := b.coeff.eval x
  let low := a.coeff.low b.coeff
  let high := a.coeff.high b.coeff
  let ae := y - pa/unit
  let be := z - pb/unit
  let err := high.size + a.err*b.coeff.size + b.err*a.coeff.size + a.err*b.err
  have u : (0 : ℤ) < unit := by exact_mod_cast unit_pos
  have hs : (0 : ℝ) < (unit : ℝ)^2 := sq_pos_of_pos unit_pos
  have hpa : |pa| ≤ a.coeff.size := Coeffs.eval_abs a.coeff hx
  have hpb : |pb| ≤ b.coeff.size := Coeffs.eval_abs b.coeff hx
  have ha' : |ae| ≤ (a.err : ℝ)/unit := ha
  have hb' : |be| ≤ (b.err : ℝ)/unit := hb
  have hA := (abs_nonneg ae).trans ha'
  have hB := (abs_nonneg be).trans hb'
  have ht := Coeffs.eval_mul a.coeff b.coeff x
  change pa*pb = low.eval x + x^6*high.eval x at ht
  have hh : |x^6*high.eval x| ≤ (high.size : ℝ) := by
    rw [mul_comm]
    exact (abs_term hx 6).trans (Coeffs.eval_abs high hx)
  have hp' : |ae*pb*(unit : ℝ)| ≤ (a.err : ℝ)*b.coeff.size := by
    rw [abs_mul, abs_mul, abs_of_nonneg unit_pos.le]
    have h := mul_le_mul ha' hpb (abs_nonneg _) hA
    calc
      _ ≤ (((a.err : ℝ)/unit)*b.coeff.size)*unit := mul_le_mul_of_nonneg_right h unit_pos.le
      _ = _ := by field_simp [unit_pos.ne']
  have hq' : |be*pa*(unit : ℝ)| ≤ (b.err : ℝ)*a.coeff.size := by
    rw [abs_mul, abs_mul, abs_of_nonneg unit_pos.le]
    have h := mul_le_mul hb' hpa (abs_nonneg _) hB
    calc
      _ ≤ (((b.err : ℝ)/unit)*a.coeff.size)*unit := mul_le_mul_of_nonneg_right h unit_pos.le
      _ = _ := by field_simp [unit_pos.ne']
  have hr' : |ae*be*(unit : ℝ)^2| ≤ (a.err : ℝ)*b.err := by
    rw [abs_mul, abs_mul, abs_of_nonneg hs.le]
    have h := mul_le_mul ha' hb' (abs_nonneg _) hA
    calc
      _ ≤ (((a.err : ℝ)/unit)*((b.err : ℝ)/unit))*(unit : ℝ)^2 := mul_le_mul_of_nonneg_right h hs.le
      _ = _ := by field_simp [unit_pos.ne']
  have htotal : |y*z*(unit : ℝ)^2-low.eval x| ≤ (err : ℝ) := by
    have heval : y*z*(unit : ℝ)^2-low.eval x =
        x^6*high.eval x + ae*pb*unit + be*pa*unit + ae*be*(unit : ℝ)^2 := by
      have h := sub_eq_of_eq_add ht
      dsimp only [ae,be]
      field_simp [unit_pos.ne']
      linear_combination h
    rw [heval]
    simpa only [err, Int.cast_add, Int.cast_mul] using
      abs_add_bound (abs_add_bound (abs_add_bound hh hp') hq') hr'
  have hround := Coeffs.round_error low unit u hx
  have htotal' : |y*z*(unit : ℝ)^2 - (unit : ℝ)*(low.map (· / unit)).eval x| ≤
      (err : ℝ)+6*unit := by
    have h := abs_add_bound htotal hround
    convert h using 2 <;> ring
  unfold Holds
  change |y*z - (low.map (· / unit)).eval x/unit| ≤ ↑(ceilDiv err unit + 6)/unit
  rw [show y*z - (low.map (· / unit)).eval x/unit =
      (y*z*(unit : ℝ)^2 - (unit : ℝ)*(low.map (· / unit)).eval x)/(unit : ℝ)^2 by
       field_simp [unit_pos.ne'] <;> ring, abs_div, abs_of_nonneg hs.le]
  apply (div_le_iff₀ hs).2
  refine htotal'.trans ?_
  have he := le_ceilDiv err unit u
  have hm := (div_le_iff₀ unit_pos).1 he
  rw [Int.cast_add (ceilDiv err unit) 6]
  norm_num only [Int.cast_ofNat]
  have heq : (((ceilDiv err unit : ℤ) : ℝ) + 6) / unit * (unit : ℝ)^2 =
      ((ceilDiv err unit : ℤ) : ℝ)*unit+6*unit := by field_simp [unit_pos.ne'] <;> ring
  rw [heq]
  exact add_le_add hm le_rfl

theorem Model.linear_holds {a : Model} {x y : ℝ} (ha : a.Holds x y) (hx : |x| ≤ 1) (c h : ℤ) :
    (a.linear c h).Holds x (y*((c : ℝ)/unit + (h : ℝ)/unit*x)) := by
  let b : Model := ⟨⟨c,h,0,0,0,0⟩,0⟩
  have hb : b.Holds x ((c : ℝ)/unit + (h : ℝ)/unit*x) := by
    unfold Holds
    simp only [b, Coeffs.eval, Int.cast_zero, zero_mul, add_zero, zero_div]
    have he : (c : ℝ)/unit+(h : ℝ)/unit*x-((c : ℝ)+(h : ℝ)*x)/unit = 0 := by ring
    simp [he]
  have he : a.linear c h = a.mul b := by
    simp [linear, mul, Coeffs.low, Coeffs.high, Coeffs.map, Coeffs.size, absInt, b,
      mul_comm, add_comm]
  rw [he]
  exact mul_holds ha hb hx

noncomputable def FixedPoly.Rep (p : FixedPoly) (ps : List ℝ) : Prop :=
  List.Forall₂ (fun (a,e) y => |y-(a : ℝ)/unit| ≤ (e : ℝ)/unit) p ps

noncomputable def horner (ps : List ℝ) (x : ℝ) : ℝ := ps.foldl (fun y a => y*x+a) 0

theorem translated_holds {p : FixedPoly} {ps : List ℝ} (hp : FixedPoly.Rep p ps)
    {x : ℝ} (hx : |x| ≤ 1) (c h : ℤ) :
    (translated p c h).Holds x (horner ps ((c : ℝ)/unit+(h : ℝ)/unit*x)) := by
  let t := (c : ℝ)/unit+(h : ℝ)/unit*x
  have hfold {m : Model} {y : ℝ} (hm : m.Holds x y) :
      (p.foldl (fun m (a,e) => (m.linear c h).add ⟨Coeffs.constant a,e⟩) m).Holds x
        (ps.foldl (fun y a => y*t+a) y) := by
    induction hp generalizing m y with
    | nil => exact hm
    | @cons pair v _ _ hval _ ih =>
      rcases pair with ⟨cc,ee⟩
      simp only [List.foldl_cons]
      apply ih
      have hv : (⟨Coeffs.constant cc,ee⟩ : Model).Holds x v := by
        simpa only [Model.Holds, Coeffs.eval_const] using hval
      exact Model.add_holds (Model.linear_holds hm hx c h) hv
  exact hfold (by simpa using Model.point_holds 0 x)

end BoydClean.BelowCert.Taylor

#print axioms BoydClean.BelowCert.Taylor.Model.mul_holds
