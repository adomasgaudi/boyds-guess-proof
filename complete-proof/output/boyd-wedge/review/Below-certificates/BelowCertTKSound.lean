import BelowCertTKCompute
import BelowCertTaylorRadius

namespace BoydClean.BelowCert.TK

set_option maxHeartbeats 0

@[simp] theorem withNat_eq {α : Type} (n : Nat) (k : Nat → α) :
    withNat n k = k n := by cases n <;> rfl

namespace Signed

@[simp] theorem force_eq {α : Type} (x : Signed) (k : Signed → α) :
    x.force k = k x := by cases x <;> simp [force]

@[simp] theorem val_pos (n : Nat) : (pos n).val = (n : Int) := rfl
@[simp] theorem val_neg (n : Nat) : (neg n).val = -(n : Int) := rfl

@[simp] theorem positivePart_val (x : Signed) : (x.positivePart : Int) = Max.max 0 x.val := by
  cases x <;> simp [positivePart]

@[simp] theorem val_diff (a b : Nat) : (diff a b).val = (a : Int) - b := by
  by_cases h : b ≤ a
  · have hb : Nat.ble b a = true := Nat.ble_eq.mpr h
    simp [diff, hb, Int.natCast_sub h]
  · have hb : Nat.ble b a = false := Bool.eq_false_iff.mpr (mt Nat.ble_eq.mp h)
    simp [diff, hb, Int.natCast_sub (Nat.le_of_not_ge h)]

@[simp] theorem val_add (x y : Signed) : (x.add y).val = x.val + y.val := by
  cases x <;> cases y <;> simp [add] <;> ring

@[simp] theorem val_flip (x : Signed) : x.flip.val = -x.val := by
  cases x <;> simp [flip]

@[simp] theorem val_mul (x y : Signed) : (x.mul y).val = x.val * y.val := by
  cases x <;> cases y <;> simp [mul]

@[simp] theorem val_times (x : Signed) (n : Nat) : (x.times n).val = x.val * n := by
  cases x <;> simp [times]

@[simp] theorem le_eq_true (x y : Signed) : x.le y = true ↔ x.val ≤ y.val := by
  cases x <;> cases y <;> simp [le, Nat.ble_eq] <;> omega

theorem cast_ceilNat (n d : Nat) : (ceilNat n d : Int) = Taylor.ceilDiv (n : Int) (d : Int) := by
  by_cases hd : d = 0
  · subst d
    change ((n / 0 : Nat) : Int) = Taylor.ceilDiv (n : Int) 0
    simp [Taylor.ceilDiv]
  have hpos : (0 : Int) < (d : Int) := by omega
  have hc : ((d - 1 : Nat) : Int) = (d : Int) - 1 := Int.natCast_sub (by omega)
  change (( (n + (d - 1)) / d : Nat) : Int) = Taylor.ceilDiv (n : Int) (d : Int)
  simp only [Int.natCast_ediv, Int.natCast_add, hc, Taylor.ceilDiv]
  apply (Int.ediv_eq_iff_of_pos hpos).2
  have hl := Int.ediv_mul_le (-(n : Int)) hpos.ne'
  have hu := Int.lt_ediv_add_one_mul_self (-(n : Int)) hpos
  rw [Int.add_mul, one_mul] at hu
  simp only [Int.neg_mul]
  omega

@[simp] theorem val_floor (x : Signed) (d : Nat) :
    (x.floor d).val = x.val / (d : Int) := by
  cases x with
  | pos n => exact Int.natCast_ediv n d
  | neg n => simp [floor, cast_ceilNat, Taylor.ceilDiv]

@[simp] theorem val_ceil (x : Signed) (d : Nat) :
    (x.ceil d).val = Taylor.ceilDiv x.val (d : Int) := by
  cases x with
  | pos n => exact cast_ceilNat n d
  | neg n => exact congrArg Neg.neg (Int.natCast_ediv n d) |>.trans (by simp [Taylor.ceilDiv])

end Signed

@[simp] theorem unit_cast : (unit : Int) = Taylor.unit := rfl
@[simp] theorem zero_val : zero.val = 0 := rfl

@[simp] theorem absolute_cast (s : Signed) : (absolute s : Int) = Taylor.absInt s.val := by
  cases s <;> simp [absolute, Taylor.absInt]

private theorem ceilNat_cast (n d : Nat) :
    (Signed.ceilNat n d : Int) = Taylor.ceilDiv (n : Int) (d : Int) :=
  Signed.cast_ceilNat n d

def Coeffs.val (p : Coeffs) : Taylor.Coeffs :=
  ⟨p.c0.val,p.c1.val,p.c2.val,p.c3.val,p.c4.val,p.c5.val⟩

@[simp] theorem Coeffs.constant_val (x : Signed) : (constant x).val = Taylor.Coeffs.constant x.val := rfl

@[simp] theorem Coeffs.map_val (p : Coeffs) (f : Signed → Signed) (g : Int → Int)
    (h : ∀ s, (f s).val = g s.val) : (p.map f).val = p.val.map g := by
  simp [map, val, Taylor.Coeffs.map, h]

@[simp] theorem Coeffs.add_val (p q : Coeffs) : (p.add q).val = p.val.add q.val := by
  simp [add, val, Taylor.Coeffs.add]

@[simp] theorem Coeffs.low_val (p q : Coeffs) : (p.low q).val = p.val.low q.val := by
  simp [low, val, Taylor.Coeffs.low]

@[simp] theorem Coeffs.high_val (p q : Coeffs) : (p.high q).val = p.val.high q.val := by
  simp [high, val, Taylor.Coeffs.high]

@[simp] theorem Coeffs.size_val (p : Coeffs) : (p.size : Int) = p.val.size := by
  simp [size, val, Taylor.Coeffs.size]

def Model.val (m : Model) : Taylor.Model := ⟨m.coeff.val,m.err⟩

@[simp] theorem Model.force_eq {α : Type} (m : Model) (k : Model → α) :
    m.force k = k m := by
  rcases m with ⟨⟨a,b,c,d,e,f⟩,err⟩
  simp [force]

@[simp] theorem Model.point_val (x : Signed) : (point x).val = Taylor.Model.point x.val := rfl

@[simp] theorem Model.add_val (m n : Model) : (m.add n).val = m.val.add n.val := by
  simp [add, val, Taylor.Model.add]

@[simp] theorem Model.scale_val (m : Model) (x : Signed) :
    (m.scale x).val = m.val.scale x.val := by
  simp [scale, val, Taylor.Model.scale, Coeffs.map_val m.coeff (x.mul ·) (x.val * ·) (Signed.val_mul x)]

@[simp] theorem Model.div_val (m : Model) (d : Nat) :
    (m.div d).val = m.val.div (d : Int) := by
  simp [div, val, Taylor.Model.div, Coeffs.map_val m.coeff (·.floor d) (· / (d : Int)) (fun x => Signed.val_floor x d), ceilNat_cast]

@[simp] theorem Model.mul_val (m n : Model) : (m.mul n).val = m.val.mul n.val := by
  simp [mul, val, Taylor.Model.mul, Coeffs.map_val _ (·.floor unit) (· / (unit : Int)) (fun x => Signed.val_floor x unit),
    ceilNat_cast]

@[simp] theorem Model.mag_val (m : Model) : (m.mag : Int) = m.val.mag := by
  simp [mag, val, Taylor.Model.mag]

@[simp] theorem Model.upper_val (m : Model) : m.upper.val = m.val.upper := by
  simp [upper, val, Coeffs.val, Taylor.Model.upper, add_assoc]

@[simp] theorem Model.linear_val (m : Model) (c h : Signed) :
    (m.linear c h).val = m.val.linear c.val h.val := by
  simp [linear, val, Coeffs.val, Taylor.Model.linear, ceilNat_cast]

def FixedPoly.val (p : FixedPoly) : Taylor.FixedPoly :=
  p.map fun (a,e) => (a.val,e)

def weightsVal (ws : Weights) : List (Taylor.FixedPoly × Nat) :=
  ws.map fun (p,w) => (p.val,w)

def cellsVal (cs : List Cell) : List (Int × Int) :=
  cs.map fun (l,u) => (l.val,u.val)

@[simp] theorem translated_val (p : FixedPoly) (c h : Signed) :
    (translated p c h).val = Taylor.translated p.val c.val h.val := by
  let f := fun (m : Model) (ae : Signed × Nat) =>
    ((m.linear c h).add ⟨Coeffs.constant ae.1,ae.2⟩).force id
  let g := fun (m : Taylor.Model) (ae : Int × Int) =>
    (m.linear c.val h.val).add ⟨Taylor.Coeffs.constant ae.1,ae.2⟩
  have fold_val (ps : FixedPoly) (acc : Model) :
      (ps.foldl f acc).val = (FixedPoly.val ps).foldl g acc.val := by
    induction ps generalizing acc with
    | nil => rfl
    | cons ae ps ih =>
      change (ps.foldl f (f acc ae)).val =
        (FixedPoly.val ps).foldl g (g acc.val (ae.1.val, (ae.2 : Int)))
      rw [ih]
      congr 1
      simp only [f, g, Model.force_eq, id_eq, Model.add_val, Model.linear_val]
      rfl
  exact fold_val p (Model.point zero)

private theorem logNumerator_eq (a b : Nat) :
    logNumerator a b (b^2) =
      let gap := b^2-a^2
      let series := 45045*a*b^14 + 15015*a^3*b^12 + 9009*a^5*b^10 +
        6435*a^7*b^8 + 5005*a^9*b^6 + 4095*a^11*b^4 + 3465*a^13*b^2
      (2*(series*gap + 45045*a^15*b^2),45045*b^15*gap) := by
  simp only [logNumerator, withNat_eq, pow_two]
  congr 1 <;> ring

@[simp] theorem logUpper_val {w : Nat} (hw : 0 < w) :
    (logUpper w).val = Taylor.logUpper (w : Int) := by
  have hp : 2^w.log2 ≤ w := (Nat.le_log2 hw.ne').mp le_rfl
  have hab : (w-2^w.log2)^2 ≤ (w+2^w.log2)^2 :=
    Nat.pow_le_pow_left ((Nat.sub_le ..).trans (Nat.le_add_right ..)) _
  have hcond (k : Nat) :
      (↑(if Nat.ble 112 k then 6931471808 else 6931471803 : Nat) : Int) =
        if 0 ≤ (k : Int) - 112 then 6931471808 else 6931471803 := by
    by_cases hk : 112 ≤ k
    · simp [Nat.ble_eq.mpr hk, hk]
    · simp [Bool.eq_false_iff.mpr (mt Nat.ble_eq.mp hk), Nat.lt_of_not_ge hk]
  rw [← Taylor.fastLogUpper_eq]
  unfold logUpper logRound Taylor.fastLogUpper
  simp only [withNat_eq, Taylor.fastLog2_eq, Int.toNat_natCast]
  rw [← pow_two (w + 2^w.log2), logNumerator_eq]
  simp only [Signed.val_ceil, Signed.val_times, Signed.val_add, Signed.val_pos, Signed.val_diff,
    Int.natCast_add, Int.natCast_mul, Int.natCast_pow, Int.natCast_sub hp, Int.natCast_sub hab,
    hcond, unit_cast, Nat.cast_ofNat, mul_assoc]

@[simp] theorem logPoly_val (m : Model) : (logPoly m).val = Taylor.logPoly m.val := by
  simp [logPoly, Taylor.logPoly]

@[simp] theorem logModel_val (m : Model) : (logModel m).val = Taylor.logModel m.val := by
  have hconst : (m.coeff.c0.positivePart : Int) = max 0 m.val.coeff.c0 := Signed.positivePart_val _
  have hfallback : ((max 1 m.upper.positivePart : Nat) : Int) = max 1 m.val.upper := by
    rw [Nat.cast_max, Signed.positivePart_val, Model.upper_val, ← max_assoc]
    rfl
  have heval : (logUpper (max 1 m.upper.positivePart)).val = Taylor.logUpper (max 1 m.val.upper) := by
    rw [logUpper_val (by omega), hfallback]
  unfold logModel Taylor.logModel
  simp only [withNat_eq, Model.force_eq]
  by_cases h : m.val.coeff.c0 ≤ 0
  · have hz : m.coeff.c0.positivePart = 0 := by
      rw [max_eq_left h] at hconst
      omega
    simp [h, hz, heval]
  · have hip : 0 < m.val.coeff.c0 := lt_of_not_ge h
    rw [max_eq_right hip.le] at hconst
    have ha : 0 < m.coeff.c0.positivePart := by omega
    have hb : Nat.beq m.coeff.c0.positivePart 0 = false :=
      Bool.eq_false_iff.mpr (fun he => ha.ne' (Nat.eq_of_beq_eq_true he))
    simp only [h, hb, Bool.false_eq_true, ite_false]
    let eta := ((m.scale (.pos unit)).div m.coeff.c0.positivePart).add (Model.point (.neg unit))
    have heta : eta.val = ((m.val.scale Taylor.unit).div m.val.coeff.c0).add (Taylor.Model.point (-Taylor.unit)) := by
      simp [eta, hconst]
    let p := (Model.point (logUpper m.coeff.c0.positivePart)).add (logPoly eta)
    have hlog := logUpper_val ha
    rw [hconst] at hlog
    have hp : p.val = (Taylor.Model.point (Taylor.logUpper m.val.coeff.c0)).add (Taylor.logPoly eta.val) := by
      simp [p, hlog]
    rw [← heta, ← hp]
    change (if Nat.ble (eta.mag * 4) unit then
      (⟨p.coeff,p.err+Signed.ceilNat (2*eta.mag^6) (unit^5)⟩ : Model)
      else Model.point (logUpper (max 1 m.upper.positivePart))).val = _
    by_cases hle : eta.mag * 4 ≤ unit
    · have hble := Nat.ble_eq.mpr hle
      have hil : eta.val.mag * 4 ≤ Taylor.unit := by
        simpa [eta.mag_val] using (Int.ofNat_le.mpr hle)
      simp only [hble, ite_true, hil]
      change (⟨p.val.coeff, ((p.err + Signed.ceilNat (2*eta.mag^6) (unit^5) : Nat) : Int)⟩ :
        Taylor.Model) = ⟨p.val.coeff,p.val.err+Taylor.ceilDiv (2*eta.val.mag^6) (Taylor.unit^5)⟩
      simp only [Int.natCast_add, ceilNat_cast, Int.natCast_mul, Int.natCast_pow, Nat.cast_ofNat,
        eta.mag_val, unit_cast]
      rfl
    · have hble : Nat.ble (eta.mag * 4) unit = false := Bool.eq_false_iff.mpr (mt Nat.ble_eq.mp hle)
      have hil : ¬ eta.val.mag * 4 ≤ Taylor.unit := by
        intro hh
        apply hle
        exact Int.ofNat_le.mp (by simpa [eta.mag_val] using hh)
      simp [hble, hil, heval]

@[simp] theorem estimate_val (g : FixedPoly) (ws : Weights) (c h : Signed) :
    (estimate g ws c h).val = Taylor.estimate g.val (weightsVal ws) c.val h.val := by
  let f := fun (m : Model) (pw : FixedPoly × Nat) =>
    (m.add ((logModel (translated pw.1 c h)).scale (.pos pw.2))).force id
  let f' := fun (m : Taylor.Model) (pw : Taylor.FixedPoly × Nat) =>
    m.add ((Taylor.logModel (Taylor.translated pw.1 c.val h.val)).scale pw.2)
  have fold_val (ps : Weights) (acc : Model) :
      (ps.foldl f acc).val = (weightsVal ps).foldl f' acc.val := by
    induction ps generalizing acc with
    | nil => rfl
    | cons pw ps ih =>
      change (ps.foldl f (f acc pw)).val = (weightsVal ps).foldl f' (f' acc.val (pw.1.val,pw.2))
      rw [ih]
      simp only [f, f', Model.force_eq, id_eq, Model.add_val, Model.scale_val, logModel_val,
        translated_val, Signed.val_pos]
  unfold estimate Taylor.estimate
  rw [Model.upper_val]
  have hv := fold_val ws (translated g c h)
  rw [translated_val] at hv
  exact congrArg Taylor.Model.upper hv

theorem cellsOK_sound {g : FixedPoly} {ws : Weights} {b : Signed} {cs : List Cell}
    (h : cellsOK g ws b cs = true) :
    Taylor.cellsOK g.val (weightsVal ws) b.val (cellsVal cs) = true := by
  apply List.all_eq_true.mpr
  intro p hp
  obtain ⟨⟨l,u⟩,hmem,rfl⟩ := List.mem_map.mp hp
  have hc := List.all_eq_true.mp h (l,u) hmem
  change (decide (l.val ≤ u.val) && decide (Taylor.estimate g.val (weightsVal ws)
    ((l.val+u.val)/2) (u.val-(l.val+u.val)/2) ≤ b.val)) = true
  simp only [Bool.and_eq_true, decide_eq_true_eq]
  change (l.le u && ((l.add u).floor 2).force (fun c =>
    (u.add c.flip).force (fun h => (estimate g ws c h).le b))) = true at hc
  simpa only [Bool.and_eq_true, Signed.le_eq_true, Signed.val_add, Signed.val_flip,
    Signed.val_floor, Signed.force_eq, estimate_val, sub_eq_add_neg, Nat.cast_ofNat] using hc

open BoydClean.Below

/-- Connect the signed-natural batch to the original circle interface. -/
theorem cap_of_ball (r : Row) {gs : List Int} {ws : BelowCert.Weights} {R : Taylor.Ball}
    {radius bound : ℝ} {g : FixedPoly} {ws' : Weights} {b : Signed} {cs : List Cell}
    (ha : r.auxiliary = auxData ws)
    (hg : ∀ z : ℂ, polyValue gs z = (200000000 : ℂ) *
      (z + ∑ j ∈ Finset.Icc 2 r.N, (r.gamma j : ℂ) * z ^ j))
    (hr : Taylor.Ball.Holds R radius) (hpos : 0 < radius) (hb : (b.val : ℝ)/Taylor.unit ≤ 200000000 * bound)
    (hgd : Taylor.harmonicData R gs = g.val) (hwd : Taylor.weightData R ws = weightsVal ws')
    (hc : Taylor.covers (-Taylor.unit) (cellsVal cs) = true)
    (hd : cellsOK g ws' b cs = true) : LogCircleCap r radius bound := by
  apply Taylor.cap_of_ball r ha hg hr hpos hb hc
  rw [hgd, hwd]
  exact cellsOK_sound hd

end BoydClean.BelowCert.TK

#print axioms BoydClean.BelowCert.TK.cap_of_ball


