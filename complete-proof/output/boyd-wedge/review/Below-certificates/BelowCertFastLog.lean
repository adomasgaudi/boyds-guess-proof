import BelowCertCircle

namespace BoydClean.BelowCert

open BoydClean.Nine Nine.CircleGrid

set_option maxHeartbeats 0

/-- Seven odd terms of the atanh series over the denominator `45045 * b^15`. -/
def logSeriesNum (a b : ℤ) : ℤ :=
  45045 * a * b^14 + 15015 * a^3 * b^12 + 9009 * a^5 * b^10 +
    6435 * a^7 * b^8 + 5005 * a^9 * b^6 + 4095 * a^11 * b^4 + 3465 * a^13 * b^2

/-- Numerator and denominator of the log bound, before the final fixed-point rounding. -/
def logFraction (w : ℤ) : ℤ × ℤ :=
  let k := w.toNat.log2
  let e := (k : ℤ) - 48
  let p := (2 : ℤ)^k
  let a := w - p
  let b := w + p
  let gap := b^2 - a^2
  let c := if 0 ≤ e then 6931471808 else 6931471803
  let den := 45045 * b^15 * gap
  let num := 2 * (logSeriesNum a b * gap + 45045 * a^15 * b^2)
  (10000000000 * num + e * c * den, 10000000000 * den)

def upLogInt (w : ℤ) : ℤ :=
  let nd := logFraction w
  ceilDiv (nd.1 * scale) nd.2

theorem mantissa_eq_fraction (w p : ℚ) (hw : 0 < w) (hp : 0 < p) :
    mantissaLog (w / p) =
      2 * ((45045 * (w-p) * (w+p)^14 + 15015 * (w-p)^3 * (w+p)^12 +
        9009 * (w-p)^5 * (w+p)^10 + 6435 * (w-p)^7 * (w+p)^8 +
        5005 * (w-p)^9 * (w+p)^6 + 4095 * (w-p)^11 * (w+p)^4 +
        3465 * (w-p)^13 * (w+p)^2) * ((w+p)^2 - (w-p)^2) +
        45045 * (w-p)^15 * (w+p)^2) /
        (45045 * (w+p)^15 * ((w+p)^2 - (w-p)^2)) := by
  have hb : w + p ≠ 0 := (add_pos hw hp).ne'
  have hd : (w+p)^2 - (w-p)^2 ≠ 0 := by
    rw [show (w+p)^2 - (w-p)^2 = 4*w*p by ring]
    positivity
  have h : (w / p - 1) / (w / p + 1) = (w-p) / (w+p) := by
    have hsum : w / p + 1 ≠ 0 := by positivity
    field_simp [hp.ne', hb, hsum]
  unfold mantissaLog
  dsimp only
  rw [h]
  have hg : 1 - ((w-p) / (w+p))^2 = ((w+p)^2 - (w-p)^2) / (w+p)^2 := by
    field_simp [hb]
  rw [hg]
  field_simp [hb, hd]
  <;> ring

theorem logFraction_eq {w : ℤ} (hw : 0 < w) :
    ratLog w = ((logFraction w).1 : ℚ) / ((logFraction w).2 : ℚ) := by
  let k := w.toNat.log2
  let e : ℤ := (k : ℤ) - 48
  let p : ℤ := 2^k
  have hp : (0 : ℚ) < p := by dsimp [p]; positivity
  have hwq : (0 : ℚ) < w := by exact_mod_cast hw
  have hsub : (scale : ℚ) * (2 : ℚ)^e = p := by
    have hs : (scale : ℚ) = (2 : ℚ)^(48 : ℤ) := by norm_num [scale]
    rw [hs, ← zpow_add₀ (by norm_num : (2 : ℚ) ≠ 0)]
    have he : (48 : ℤ) + e = (k : ℤ) := by dsimp [e]; ring
    rw [he, zpow_natCast]
    change (2 : ℚ)^k = (Int.cast ((2 : ℤ)^k) : ℚ)
    push_cast
    norm_num
  have hm : (w : ℚ) / (scale : ℚ) / (2 : ℚ)^e = (w : ℚ) / p := by
    rw [div_div, hsub]
  have hwp : p ≤ w := by
    have hn : w.toNat ≠ 0 := by omega
    have h := (Nat.le_log2 hn).mp (show k ≤ w.toNat.log2 from le_rfl)
    have hcast : ((2 : ℤ)^k) ≤ (w.toNat : ℤ) := by exact_mod_cast h
    simpa [p, Int.toNat_of_nonneg hw.le] using hcast
  have hm' : (1 : ℚ) ≤ (w : ℚ) / p := by
    exact (one_le_div hp).2 (by exact_mod_cast hwp)
  have hgap : (0 : ℚ) < ((w : ℚ) + p)^2 - ((w : ℚ) - p)^2 := by
    rw [show ((w : ℚ) + p)^2 - ((w : ℚ) - p)^2 = 4*(w : ℚ)*p by ring]
    positivity
  have hb : (0 : ℚ) < (w : ℚ) + p := add_pos hwq hp
  unfold ratLog
  change (if 1 ≤ (w : ℚ) / (scale : ℚ) / (2 : ℚ)^e then
    mantissaLog ((w : ℚ) / (scale : ℚ) / (2 : ℚ)^e) +
      e * (if 0 ≤ e then 6931471808/10000000000 else 6931471803/10000000000)
    else (w : ℚ) / (scale : ℚ) - 1) = _
  rw [hm, ite_eq_left hm', mantissa_eq_fraction w p hwq hp]
  let den : ℤ := 45045 * (w+p)^15 * ((w+p)^2 - (w-p)^2)
  let num : ℤ := 2 * (logSeriesNum (w-p) (w+p) * ((w+p)^2 - (w-p)^2) +
    45045 * (w-p)^15 * (w+p)^2)
  let c : ℤ := if 0 ≤ e then 6931471808 else 6931471803
  let nd : ℤ × ℤ := (10000000000*num + e*c*den, 10000000000*den)
  change _ = (nd.1 : ℚ) / (nd.2 : ℚ)
  dsimp only [nd, num, den, c]
  unfold logSeriesNum
  split_ifs <;> push_cast <;> field_simp [hb.ne', hgap.ne'] <;> ring

theorem upLog_le_upLogInt {w : ℤ} (hw : 0 < w) : upLog w ≤ upLogInt w := by
  have hden : 0 < (logFraction w).2 := by
    unfold logFraction
    dsimp only
    let p : ℤ := 2^w.toNat.log2
    change 0 < 10000000000 * (45045 * (w + p)^15 * ((w+p)^2 - (w-p)^2))
    rw [show (w+p)^2 - (w-p)^2 = 4*w*p by ring]
    have hp : 0 < p := by dsimp [p]; positivity
    positivity
  unfold upLog upLogInt
  apply Int.ceil_le.mpr
  rw [logFraction_eq hw, div_mul_eq_mul_div]
  exact_mod_cast le_ceilDiv ((logFraction w).1 * scale) (logFraction w).2 hden

def logAffInt (centered : Bool) (q : Jet) : Aff :=
  let a := max 1 (if centered then q.base.hi else q.current.hi)
  ⟨upLogInt a, if centered then q.slope.mul (invPoint a) else Box.at 0⟩

theorem logAffInt_sound {q : Jet} {d : ℝ} {v : ℝ × ℝ} (h : q.Holds d v)
    (hv : 0 < v.2) (centered : Bool) : (logAffInt centered q).Holds d (Real.log v.2) := by
  let a := max 1 (if centered then q.base.hi else q.current.hi)
  have ha : 0 < a := lt_of_lt_of_le Int.zero_lt_one (le_max_left ..)
  obtain ⟨s, hs, hb⟩ := log_aff_bound h hv centered
  exact ⟨s, hs, hb.trans (add_le_add (point_mono (upLog_le_upLogInt ha)) le_rfl)⟩

def logEstInt (pw : Array CJet) (centered : Bool) (ws : Weights) : Aff :=
  ws.foldr (fun (p,w) a =>
    if w = 0 then a
    else ((logAffInt centered (jsqNorm (linear pw 0 p))).weight w).add a) Aff.zero

private theorem logEstInt_bound (pw : Array CJet) (centered : Bool) (ws : Weights) :
    (logEst pw centered ws).top ≤ (logEstInt pw centered ws).top ∧
    (logEst pw centered ws).slope = (logEstInt pw centered ws).slope := by
  induction ws with
  | nil => exact ⟨le_rfl, rfl⟩
  | cons p ps ih =>
    rcases p with ⟨p,w⟩
    by_cases hw : w = 0
    · simpa only [logEst, logEstInt, List.foldr_cons, hw, ite_true] using ih
    · let q := jsqNorm (linear pw 0 p)
      let a := max 1 (if centered then q.base.hi else q.current.hi)
      have ha : 0 < a := lt_of_lt_of_le Int.zero_lt_one (le_max_left ..)
      have ht := mul_le_mul_of_nonneg_left (upLog_le_upLogInt ha) (Int.natCast_nonneg w)
      simp only [logEst, logEstInt, List.foldr_cons, hw, ite_false]
      change (w : ℤ) * upLog a + (logEst pw centered ps).top ≤
          (w : ℤ) * upLogInt a + (logEstInt pw centered ps).top ∧ _
      refine ⟨add_le_add ht ih.1, ?_⟩
      change Box.add _ (logEst pw centered ps).slope = Box.add _ (logEstInt pw centered ps).slope
      rw [ih.2]
      rfl

def cellBoundInt (sign : ℤ) (R X : Box) (gs : List ℤ) (ws : Weights) (centered : Bool) : ℤ :=
  let pw := powers (jchart sign R X)
  ((harmonicEst pw gs).add (logEstInt pw centered ws)).finish (X.sub (Box.at (midpoint X)))

theorem cell_certificate_int {sign : ℤ} {R X : Box} {gs : List ℤ} {ws : Weights}
    {b : ℤ} (hg : gs.length ≤ 64) (hw : ∀ p ∈ ws, p.1.length ≤ 64)
    (hx : 0 ≤ X.lo) (centered : Bool) (h : cellBoundInt sign R X gs ws centered ≤ b) :
    Cell sign R X gs ws b := by
  apply cell_certificate hg hw hx centered
  refine le_trans ?_ h
  unfold cellBound cellBoundInt Aff.finish Aff.add
  dsimp only
  have ho := logEstInt_bound (powers (jchart sign R X)) centered ws
  rw [ho.2]
  exact add_le_add (add_le_add le_rfl ho.1) le_rfl

end BoydClean.BelowCert

#print axioms BoydClean.BelowCert.logAffInt_sound
#print axioms BoydClean.BelowCert.cell_certificate_int
