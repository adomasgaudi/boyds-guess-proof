import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! Exact scalar margin for (7) and (8) of the Boyd nine-to-one wedge. -/

namespace BoydNine

noncomputable section

def C : ℝ := 421807 / 1000000

def sinhc (x : ℝ) : ℝ := if x = 0 then 1 else Real.sinh x / x

def energy (u : ℝ) : ℝ := 8 * C^2 * (C*u) * Real.exp (4*(C*u)) * sinhc (C*u)^2

private def traceValue (u U F B : ℝ) : ℝ := F + (B-F) / U * ((1-u)*u)

def traceCap (u U F B : ℝ) : ℝ := 2*C * sinhc (C*u) * traceValue u U F B

/-- The trace cap in the form used in (8). -/
theorem traceCap_eq (u U F B : ℝ) :
    traceCap u U F B = 2*C * sinhc (C*u) * (F + (B-F)*(1-u)*u/U) := by
  simp only [traceCap, traceValue, div_eq_mul_inv]
  ring

def penalty : ℝ := (3/25) * Real.exp C

inductive ScalarRow
  | one | two | three | four

namespace ScalarRow

def left : ScalarRow → ℝ
  | .one => 0
  | .two => 0.06
  | .three => 0.08
  | .four => 0.10

def right : ScalarRow → ℝ
  | .one => 0.06
  | .two => 0.08
  | .three => 0.10
  | .four => 1/9

def radius : ScalarRow → ℝ
  | .one => 0.06
  | .two => 0.08
  | .three => 0.10
  | .four => 0.11112

def discBound : ScalarRow → ℝ
  | .one => 0.14305
  | .two => 0.15604
  | .three => 0.16259
  | .four => 0.16864

def circleBound : ScalarRow → ℝ
  | .one => 0.15594
  | .two => 0.17330
  | .three => 0.19250
  | .four => 0.20368

end ScalarRow

private theorem C_nonneg : 0 ≤ C := by norm_num [C]

private theorem sinh_and_penalty_bounds :
    2 * Real.sinh C ≤ 0.86885361817 ∧
    0.18296570717 ≤ penalty ∧ penalty ≤ 0.18296570718 := by
  have hc : |C| ≤ 1 := by norm_num [C]
  have hn : |-C| ≤ 1 := by rwa [abs_neg]
  obtain ⟨hl, hh⟩ := abs_le.mp (Real.exp_bound hc (n := 12) (by decide))
  have hneg := (abs_le.mp (Real.exp_bound hn (n := 12) (by decide))).1
  norm_num [C, Finset.sum_range_succ, Nat.factorial] at hl hh hneg
  rw [Real.sinh_eq]
  unfold penalty
  unfold C
  constructor
  · linarith only [hh, hneg]
  constructor <;> linarith only [hl, hh]

private def sLow (x : ℝ) : ℝ := 1 + x^2/6

private def sHigh (x : ℝ) : ℝ := 1 + x^2/6 + x^4/119

private theorem sinhc_bounds {x : ℝ} (hx : 0 ≤ x) (hb : x ≤ 1/20) :
    sLow x ≤ sinhc x ∧ sinhc x ≤ sHigh x := by
  obtain rfl | hp := hx.eq_or_lt
  · norm_num [sLow, sHigh, sinhc]
  have ha : |x| ≤ 1 := by rw [abs_of_pos hp]; linarith
  have hn : |-x| ≤ 1 := by rwa [abs_neg]
  obtain ⟨el, eh⟩ := abs_le.mp (Real.exp_bound ha (n := 8) (by decide))
  obtain ⟨nl, nh⟩ := abs_le.mp (Real.exp_bound hn (n := 8) (by decide))
  norm_num [abs_neg, abs_of_pos hp, Finset.sum_range_succ, Nat.factorial] at el eh nl nh
  have h8 : x^8 ≤ (1/20)^3 * x^5 := by
    have h := mul_le_mul_of_nonneg_right
      (pow_le_pow_left₀ hx hb 3) (pow_nonneg hx 5)
    convert h using 1; ring
  have h5 : 0 ≤ x^5 := pow_nonneg hx _
  have h7 : 0 ≤ x^7 := pow_nonneg hx _
  rw [sinhc, ite_eq_right hp.ne', sLow, sHigh]
  constructor
  · rw [le_div_iff₀ hp, Real.sinh_eq]
    nlinarith only [el, nh, h8, h5, h7]
  · rw [div_le_iff₀ hp, Real.sinh_eq]
    have h7' : x^7 ≤ (1/20)^2 * x^5 := by
      have h := mul_le_mul_of_nonneg_right
        (pow_le_pow_left₀ hx hb 2) (pow_nonneg hx 5)
      convert h using 1; ring
    nlinarith only [eh, nl, h8, h7', h5]

private def expLow (x : ℝ) : ℝ := 1 + x + x^2/2 + x^3/6 + x^4/24 + x^5/120

private def expHigh (x : ℝ) : ℝ := expLow x + (7/4320)*x^6

private theorem expLow_le {x : ℝ} (hx : 0 ≤ x) : expLow x ≤ Real.exp x := by
  simpa [expLow, Finset.sum_range_succ, Nat.factorial, add_assoc, add_comm, add_left_comm]
    using Real.sum_le_exp_of_nonneg hx 6

private theorem exp_le_high {x : ℝ} (hx : 0 ≤ x) (h1 : x ≤ 1) : Real.exp x ≤ expHigh x := by
  have h := Real.exp_bound' hx h1 (n := 6) (by decide)
  norm_num [Finset.sum_range_succ, Nat.factorial] at h
  unfold expHigh expLow
  linarith only [h]

/-- Difference of two products, with each factor's upper increment bounded. -/
private theorem mul_increment {x a y b A B dx dy δ : ℝ}
    (ha : 0 ≤ a) (haA : a ≤ A) (hy : 0 ≤ y) (hyB : y ≤ B)
    (hx : x - a ≤ dx*δ) (hb : y - b ≤ dy*δ)
    (hdx : 0 ≤ dx*δ) (hdy : 0 ≤ dy*δ) :
    x*y-a*b ≤ (B*dx + A*dy)*δ := calc
  x*y-a*b = (x-a)*y + a*(y-b) := by ring
  _ ≤ (dx*δ)*y + a*(dy*δ) := add_le_add
    (mul_le_mul_of_nonneg_right hx hy) (mul_le_mul_of_nonneg_left hb ha)
  _ ≤ (dx*δ)*B + A*(dy*δ) := add_le_add
    (mul_le_mul_of_nonneg_left hyB hdx) (mul_le_mul_of_nonneg_right haA hdy)
  _ = _ := by ring

private theorem pow_increment {x a B : ℝ} (ha : 0 ≤ a) (hax : a ≤ x) (hxB : x ≤ B)
    (n : ℕ) : x^(n+1) - a^(n+1) ≤ ((n : ℝ)+1)*B^n*(x-a) := by
  have h0 := ha.trans hax
  have hB := h0.trans hxB
  have hd := sub_nonneg.mpr hax
  induction n with
  | zero => simp
  | succ n ih =>
    have h := mul_increment (a := a^(n+1)) (A := B^(n+1)) (y := x) (b := a)
      (B := B) (dx := ((n : ℝ)+1)*B^n) (dy := 1) (δ := x-a)
      (pow_nonneg ha _) (pow_le_pow_left₀ ha (hax.trans hxB) _) h0 hxB ih
      (by simp) (by positivity) (by positivity)
    push_cast
    simpa only [pow_succ _ (n + 1), Nat.succ_eq_add_one] using
      h.trans_eq (by ring : (B * (((n : ℝ) + 1)*B^n) + B^(n+1)*1)*(x-a) =
        (((n : ℝ)+1)+1)*B^(n+1)*(x-a))

private theorem sHigh_bound {x : ℝ} (hx : 0 ≤ x) (hb : x ≤ 1/20) :
    sHigh x ≤ 1.001 := by
  have h2 := pow_le_pow_left₀ hx hb 2
  have h4 := pow_le_pow_left₀ hx hb 4
  unfold sHigh
  linarith only [h2, h4]

private theorem sHigh_increment {a x : ℝ} (ha : 0 ≤ a) (hax : a ≤ x) (hx : x ≤ 1/20) :
    sHigh x - sHigh a ≤ 0.017*(x-a) := by
  have h2 := pow_increment ha hax hx 1
  have h4 := pow_increment ha hax hx 3
  unfold sHigh
  norm_num at h2 h4
  linarith only [h2, h4, hax]

private theorem expHigh_bound {x : ℝ} (hx : 0 ≤ x) (hb : x ≤ 1/5) :
    expHigh x ≤ 1.23 := by
  have h2 := pow_le_pow_left₀ hx hb 2
  have h3 := pow_le_pow_left₀ hx hb 3
  have h4 := pow_le_pow_left₀ hx hb 4
  have h5 := pow_le_pow_left₀ hx hb 5
  have h6 := pow_le_pow_left₀ hx hb 6
  unfold expHigh expLow
  linarith only [hb, h2, h3, h4, h5, h6]

private theorem expHigh_increment {a x : ℝ} (ha : 0 ≤ a) (hax : a ≤ x) (hx : x ≤ 1/5) :
    expHigh x - expHigh a ≤ 1.25*(x-a) := by
  have h2 := pow_increment ha hax hx 1
  have h3 := pow_increment ha hax hx 2
  have h4 := pow_increment ha hax hx 3
  have h5 := pow_increment ha hax hx 4
  have h6 := pow_increment ha hax hx 5
  unfold expHigh expLow
  norm_num at h2 h3 h4 h5 h6
  linarith only [hax, h2, h3, h4, h5, h6]

private def sForRow (r : ScalarRow) : ℝ := (r.circleBound - r.discBound) / r.radius

private def tForRow (r : ScalarRow) (u : ℝ) : ℝ :=
  traceValue u r.radius r.discBound r.circleBound

private theorem row_slope_bounds (r : ScalarRow) :
    0 ≤ sForRow r ∧ sForRow r * (1-2*r.left) ≤ 0.26 := by
  cases r <;> norm_num [sForRow, ScalarRow.left, ScalarRow.radius,
    ScalarRow.discBound, ScalarRow.circleBound]

private theorem trace_bounds (r : ScalarRow) {u : ℝ} (hu : 0 ≤ u) (hub : u ≤ r.right) :
    0 ≤ tForRow r u ∧ tForRow r u ≤ 0.21 := by
  have hr : r.right ≤ r.radius ∧ r.radius ≤ 1 ∧ 0 < r.radius ∧
      0 ≤ r.discBound ∧ r.circleBound ≤ 0.21 := by
    cases r <;> norm_num [ScalarRow.right, ScalarRow.radius,
      ScalarRow.discBound, ScalarRow.circleBound]
  obtain ⟨hr, hr1, hr0, hf, hb⟩ := hr
  have hs := (row_slope_bounds r).1
  have hu1 : u ≤ 1 := (hub.trans hr).trans hr1
  have hp := mul_nonneg (sub_nonneg.mpr hu1) hu
  have hpu := mul_le_mul_of_nonneg_right (show 1-u ≤ 1 by linarith) hu
  have hprod := mul_le_mul_of_nonneg_left (show (1-u)*u ≤ r.radius by linarith) hs
  have heq : sForRow r * r.radius = r.circleBound - r.discBound :=
    div_mul_cancel₀ _ hr0.ne'
  change 0 ≤ r.discBound + sForRow r * ((1-u)*u) ∧
    r.discBound + sForRow r * ((1-u)*u) ≤ 0.21
  exact ⟨add_nonneg hf (mul_nonneg hs hp), by linarith only [hprod, heq, hb]⟩

private theorem trace_increment (r : ScalarRow) {u : ℝ} (hl : r.left ≤ u)
    (hu : u ≤ r.right) :
    0 ≤ tForRow r u - tForRow r r.left ∧
      tForRow r u - tForRow r r.left ≤ 0.26*(u-r.left) := by
  have hu1 : r.right ≤ 1/9 := by cases r <;> norm_num [ScalarRow.right]
  have hs := row_slope_bounds r
  have heq : tForRow r u - tForRow r r.left =
      (sForRow r * (1-u-r.left))*(u-r.left) := by
    change (r.discBound + sForRow r * ((1-u)*u)) -
      (r.discBound + sForRow r * ((1-r.left)*r.left)) = _
    ring
  rw [heq]
  refine ⟨mul_nonneg (mul_nonneg hs.1 (by linarith)) (sub_nonneg.mpr hl), ?_⟩
  apply mul_le_mul_of_nonneg_right _ (sub_nonneg.mpr hl)
  exact (mul_le_mul_of_nonneg_left (by linarith : 1-u-r.left ≤ 1-2*r.left) hs.1).trans hs.2

private def upperEnergy (u : ℝ) : ℝ :=
  8*C^2 * (C*u * expHigh (4*(C*u)) * sHigh (C*u)^2)

private def upperTrace (r : ScalarRow) (u : ℝ) : ℝ :=
  2*C * (sHigh (C*u) * tForRow r u)

private def lowerTrace (r : ScalarRow) (u : ℝ) : ℝ :=
  2*C * (sLow (C*u) * tForRow r u)

private theorem z_bounds {u : ℝ} (hu0 : 0 ≤ u) (hu : u ≤ 1/9) :
    0 ≤ C*u ∧ C*u ≤ 1/20 := by
  unfold C
  constructor <;> linarith only [hu0, hu]

private theorem upperEnergy_increment {a u : ℝ} (ha : 0 ≤ a) (hau : a ≤ u) (hu : u ≤ 1/9) :
    upperEnergy u - upperEnergy a ≤ 0.91*(u-a) := by
  let z := C*u
  let w := C*a
  have hw : 0 ≤ w := mul_nonneg C_nonneg ha
  have hwz : w ≤ z := mul_le_mul_of_nonneg_left hau C_nonneg
  have hz : z ≤ 1/20 := (z_bounds (ha.trans hau) hu).2
  have hz0 := hw.trans hwz
  have hsw := sHigh_bound hw (hwz.trans hz)
  have hsz := sHigh_bound hz0 hz
  have hsw0 : 0 ≤ sHigh w := by unfold sHigh; positivity
  have hsz0 : 0 ≤ sHigh z := by unfold sHigh; positivity
  have hs := sHigh_increment hw hwz hz
  have hd := sub_nonneg.mpr hwz
  have hs2 := mul_increment hsw0 hsw hsz0 hsz hs hs
    (by positivity : 0 ≤ 0.017*(z-w)) (by positivity : 0 ≤ 0.017*(z-w))
  have hs2' : sHigh z^2 - sHigh w^2 ≤ 0.035*(z-w) := by
    rw [sq, sq]
    linarith only [hd, hs2]
  have hexp := expHigh_increment (a := 4*w) (x := 4*z)
    (by linarith) (by linarith) (by linarith)
  have hB := expHigh_bound (x := 4*z) (by linarith) (by linarith)
  have hB0 : 0 ≤ expHigh (4*z) := by unfold expHigh expLow; positivity
  have hzexp := mul_increment (x := z) (b := expHigh (4*w)) hw (hwz.trans hz) hB0 hB (dx := 1) (dy := 5) (δ := z-w)
    (by linarith) (by linarith only [hexp]) (by positivity) (by positivity)
  have hwexp0 : 0 ≤ w * expHigh (4*w) := by unfold expHigh expLow; positivity
  have hwexp : w * expHigh (4*w) ≤ (1/20)*1.23 :=
    mul_le_mul (hwz.trans hz) (expHigh_bound (by linarith) (by linarith))
      (by unfold expHigh expLow; positivity) (by norm_num)
  have h := mul_increment hwexp0 hwexp (sq_nonneg _) (pow_le_pow_left₀ hsz0 hsz 2)
    hzexp hs2' (by positivity) (by positivity)
  change 8*C^2*(z * expHigh (4*z)*sHigh z^2) -
    8*C^2*(w * expHigh (4*w)*sHigh w^2) ≤ 0.91*(u-a)
  have hd' : z-w = C*(u-a) := by dsimp [z, w]; ring
  rw [hd'] at h
  norm_num [C] at h ⊢
  linarith only [h, hau]

-- Compare the envelopes with their left endpoint using one-sided increments.
-- The lower trace is nondecreasing, so its left value also bounds the positive square term.
private theorem row_margin (r : ScalarRow) {u : ℝ} (hl : r.left ≤ u) (hu : u ≤ r.right) :
    0.00001690 < Real.exp (C*u) - 2*Real.sinh C -
      traceCap u r.radius r.discBound r.circleBound -
      penalty * (energy u - traceCap u r.radius r.discBound r.circleBound ^ 2) ∧
    traceCap u r.radius r.discBound r.circleBound ≤ 1 := by
  let a := r.left
  have ha0 : 0 ≤ a := by cases r <;> norm_num [a, ScalarRow.left]
  have hu0 := ha0.trans hl
  have hu9 : u ≤ 1/9 := hu.trans (by cases r <;> norm_num [ScalarRow.right])
  have har := hl.trans hu
  have hz := z_bounds hu0 hu9
  have hw := z_bounds ha0 (hl.trans hu9)
  have hwz : C*a ≤ C*u := mul_le_mul_of_nonneg_left hl C_nonneg
  have hC := C_nonneg
  have du : 0 ≤ u-a := sub_nonneg.mpr hl
  have hs := sinhc_bounds hz.1 hz.2
  have hs0 : 0 ≤ sinhc (C*u) := le_trans (by unfold sLow; positivity) hs.1
  have htu := trace_bounds r hu0 hu
  have hta := trace_bounds r ha0 har
  have htd := trace_increment r hl hu
  obtain ⟨hSinh, hkL, hkU⟩ := sinh_and_penalty_bounds
  have hk0 : 0 ≤ penalty := le_trans (by norm_num) hkL
  have hyU : traceCap u r.radius r.discBound r.circleBound ≤ upperTrace r u := by
    change 2*C*sinhc (C*u)*tForRow r u ≤ 2*C*(sHigh (C*u)*tForRow r u)
    rw [mul_assoc]
    exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right hs.2 htu.1) (by positivity)
  have hyL : lowerTrace r a ≤ traceCap u r.radius r.discBound r.circleBound := by
    have hsl : sLow (C*a) ≤ sLow (C*u) := by
      have h := pow_le_pow_left₀ hw.1 hwz 2
      unfold sLow
      linarith only [h]
    have h := mul_le_mul (hsl.trans hs.1) (sub_nonneg.mp htd.1) hta.1 hs0
    change 2*C*(sLow (C*a)*tForRow r a) ≤ 2*C*sinhc (C*u)*tForRow r u
    calc
      2*C*(sLow (C*a)*tForRow r a) ≤ 2*C*(sinhc (C*u)*tForRow r u) :=
        mul_le_mul_of_nonneg_left h (by positivity)
      _ = _ := by ring
  have hyL0 : 0 ≤ lowerTrace r a :=
    mul_nonneg (by positivity) (mul_nonneg (by unfold sLow; positivity) hta.1)
  have hE0 : 0 ≤ upperEnergy u := by unfold upperEnergy expHigh expLow; positivity
  have hE : energy u ≤ upperEnergy u := by
    have h4 : 0 ≤ 4*(C*u) := by linarith only [hz.1]
    have hprod := mul_le_mul
      (mul_le_mul_of_nonneg_left (exp_le_high h4 (by linarith only [hz.2])) hz.1)
      (pow_le_pow_left₀ hs0 hs.2 2) (sq_nonneg _)
      (by unfold expHigh expLow; positivity)
    calc
      energy u = (8*C^2) * ((C*u)*Real.exp (4*(C*u))*sinhc (C*u)^2) := by
        unfold energy
        ring
      _ ≤ upperEnergy u := mul_le_mul_of_nonneg_left hprod (by positivity)
  have hUE := upperEnergy_increment ha0 hl hu9
  have hsinc := sHigh_increment hw.1 hwz hz.2
  have hsinc' : sHigh (C*u)-sHigh (C*a) ≤ (0.017*C)*(u-a) := by
    convert hsinc using 1; ring
  have hyinc := mul_increment (by unfold sHigh; positivity : 0 ≤ sHigh (C*a))
    (sHigh_bound hw.1 hw.2) htu.1 htu.2 hsinc' htd.2
    (by positivity) (by positivity)
  have hUT : upperTrace r u - upperTrace r a ≤ 0.222*(u-a) := by
    unfold upperTrace
    norm_num [C] at hyinc ⊢
    linarith only [hyinc, hl]
  have heinc : expLow (C*a) + C*(u-a) ≤ expLow (C*u) := by
    have h2 := pow_le_pow_left₀ hw.1 hwz 2
    have h3 := pow_le_pow_left₀ hw.1 hwz 3
    have h4 := pow_le_pow_left₀ hw.1 hwz 4
    have h5 := pow_le_pow_left₀ hw.1 hwz 5
    unfold expLow
    nlinarith only [h2, h3, h4, h5]
  have hpenE := (mul_le_mul_of_nonneg_left hE hk0).trans
    (mul_le_mul_of_nonneg_right hkU hE0)
  have hpenY := (mul_le_mul_of_nonneg_right hkL (sq_nonneg (lowerTrace r a))).trans
    (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hyL0 hyL 2) hk0)
  have hleft : 0.00001690 < expLow (C*a) - 0.86885361817 - upperTrace r a -
      0.18296570718 * upperEnergy a + 0.18296570717 * lowerTrace r a ^ 2 := by
    cases r <;> norm_num [a, C, expLow, expHigh, upperTrace, upperEnergy, lowerTrace,
      sLow, sHigh, tForRow, traceValue, ScalarRow.left, ScalarRow.radius,
      ScalarRow.discBound, ScalarRow.circleBound]
  constructor
  · have hrate : 0 ≤ (C - 0.222 - 0.18296570718*0.91)*(u-a) :=
      mul_nonneg (by norm_num [C]) (sub_nonneg.mpr hl)
    have hex := expLow_le hz.1
    rw [mul_sub]
    linarith only [hex, heinc, hyU, hpenE, hpenY, hleft, hUE, hUT, hrate, hSinh]
  · have hcap : upperTrace r u ≤ 2*C*(1.001*0.21) := by
      unfold upperTrace
      exact mul_le_mul_of_nonneg_left
        (mul_le_mul (sHigh_bound hz.1 hz.2) htu.2 htu.1 (by norm_num)) (by positivity)
    exact hyU.trans (hcap.trans (by norm_num [C]))

/-- Strict scalar margin in each of the four rows, including the endpoint 1/9. -/
theorem scalarMargin (r : ScalarRow) {u : ℝ} (hl : r.left ≤ u) (hu : u ≤ r.right) :
    0.00001690 < Real.exp (C*u) - 2*Real.sinh C -
      traceCap u r.radius r.discBound r.circleBound -
      penalty * (energy u - traceCap u r.radius r.discBound r.circleBound ^ 2) :=
  (row_margin r hl hu).1

/-- Equations (7) and (8) cannot both hold in any one row. -/
theorem scalarContradictionAt (r : ScalarRow) {u L : ℝ}
    (hl : r.left ≤ u) (hu : u ≤ r.right) (hL0 : 0 ≤ L)
    (h7 : Real.exp (C*u) ≤ 2*Real.sinh C + L + penalty*(energy u-L^2))
    (h8 : L ≤ traceCap u r.radius r.discBound r.circleBound) : False := by
  let Y := traceCap u r.radius r.discBound r.circleBound
  obtain ⟨hm, hY⟩ := row_margin r hl hu
  change _ ≤ Y at h8
  change Y ≤ 1 at hY
  obtain ⟨_, hkL, hkU⟩ := sinh_and_penalty_bounds
  have hk0 : 0 ≤ penalty := le_trans (by norm_num) hkL
  have hfactor : 0 ≤ 1-penalty*(Y+L) := by
    have hsum : Y+L ≤ 2 := by linarith only [hY, h8]
    have hp := mul_le_mul hkU hsum (add_nonneg (hL0.trans h8) hL0)
      (by norm_num : (0 : ℝ) ≤ 0.18296570718)
    linarith only [hp]
  have hf := mul_nonneg (sub_nonneg.mpr h8) hfactor
  change 0.00001690 < Real.exp (C*u) - 2*Real.sinh C - Y - penalty*(energy u-Y^2) at hm
  nlinarith only [hf, hm, h7]

/-- Row-wise trace caps contradict (7) throughout [0, 1/9]. -/
theorem scalarContradiction {u L : ℝ} (hu0 : 0 ≤ u) (hu9 : u ≤ 1/9)
    (hL0 : 0 ≤ L)
    (h7 : Real.exp (C*u) ≤ 2*Real.sinh C + L + penalty*(energy u-L^2))
    (h8 : ∀ r : ScalarRow, r.left ≤ u → u ≤ r.right →
      L ≤ traceCap u r.radius r.discBound r.circleBound) : False := by
  suffices ∃ r : ScalarRow, r.left ≤ u ∧ u ≤ r.right by
    obtain ⟨r, hl, hu⟩ := this
    exact scalarContradictionAt r hl hu hL0 h7 (h8 r hl hu)
  by_cases h1 : u ≤ 0.06
  · exact ⟨.one, hu0, h1⟩
  by_cases h2 : u ≤ 0.08
  · exact ⟨.two, le_of_lt (lt_of_not_ge h1), h2⟩
  by_cases h3 : u ≤ 0.10
  · exact ⟨.three, le_of_lt (lt_of_not_ge h2), h3⟩
  · exact ⟨.four, le_of_lt (lt_of_not_ge h3), hu9⟩

end
end BoydNine

#print axioms BoydNine.scalarMargin
#print axioms BoydNine.scalarContradiction
