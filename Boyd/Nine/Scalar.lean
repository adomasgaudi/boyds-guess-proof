import Boyd.Wedge.Constant

open AnalyticTools

namespace BoydClean.Nine

noncomputable section

def energySq (C u : ℝ) : ℝ := 8 * C ^ 2 * (C * u) * Real.exp (4 * (C * u)) * sinhc (C * u) ^ 2

end

end BoydClean.Nine

namespace BoydNine

open BoydClean.Nine (energySq)

noncomputable section

def traceCap (u U F B : ℝ) : ℝ := 2 * C * sinhc (C * u) * (F + (B - F) * (1 - u) * u / U)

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

private def T (r : ScalarRow) (u : ℝ) : ℝ := r.discBound + (r.circleBound - r.discBound) / r.radius * ((1 - u) * u)

end ScalarRow

open ScalarRow

private theorem C_nonneg : 0 ≤ C := by norm_num [C]

private theorem exp_C_bounds : 2 * Real.sinh C ≤ 0.86885361817 ∧
    0.18296570717 ≤ 3 / 25 * Real.exp C ∧ 3 / 25 * Real.exp C ≤ 0.18296570718 := by
  have hc : |C| ≤ 1 := by norm_num [C]
  obtain ⟨hl, hh⟩ := abs_le.mp (Real.exp_bound hc (n := 12) (by decide))
  obtain ⟨nl, nh⟩ := abs_le.mp (Real.exp_bound (x := -C) (by rwa [abs_neg]) (n := 12) (by decide))
  norm_num [C, Finset.sum_range_succ, Nat.factorial] at hl hh nl nh
  rw [Real.sinh_eq]
  unfold C
  refine ⟨?_, ?_, ?_⟩ <;> linarith

private def sLow (x : ℝ) : ℝ := 1 + x ^ 2 / 6
private def sHigh (x : ℝ) : ℝ := 1 + x ^ 2 / 6 + x ^ 4 / 119
private def expLow (x : ℝ) : ℝ := 1 + x + x ^ 2 / 2 + x ^ 3 / 6 + x ^ 4 / 24 + x ^ 5 / 120
private def expHigh (x : ℝ) : ℝ := expLow x + 7 / 4320 * x ^ 6

private theorem sinhc_bounds {x : ℝ} (hx : 0 ≤ x) (hb : x ≤ 1 / 20) :
    sLow x ≤ sinhc x ∧ sinhc x ≤ sHigh x := by
  obtain rfl | hp := hx.eq_or_lt
  · norm_num [sLow, sHigh, sinhc]
  obtain ⟨el, eh⟩ := abs_le.mp (Real.exp_bound (x := x) (by rw [abs_of_pos hp]; linarith) (n := 8)
    (by decide))
  obtain ⟨nl, nh⟩ := abs_le.mp (Real.exp_bound (x := -x) (by rw [abs_neg, abs_of_pos hp]; linarith)
    (n := 8) (by decide))
  norm_num [abs_of_pos hp, Finset.sum_range_succ, Nat.factorial] at el eh nl nh
  have h7 : x ^ 7 ≤ (1 / 20) ^ 2 * x ^ 5 := by
    nlinarith [pow_le_pow_left₀ hx hb 2, pow_nonneg hx 5]
  have h8 : x ^ 8 ≤ (1 / 20) ^ 3 * x ^ 5 := by
    nlinarith [pow_le_pow_left₀ hx hb 3, pow_nonneg hx 5]
  rw [sinhc, ite_eq_right hp.ne', sLow, sHigh, le_div_iff₀ hp, div_le_iff₀ hp, Real.sinh_eq]
  constructor <;> nlinarith [pow_nonneg hx 5, pow_nonneg hx 7]

private theorem mul_increment {x a y b A B dx dy δ : ℝ} (ha : 0 ≤ a) (haA : a ≤ A) (hy : 0 ≤ y)
    (hyB : y ≤ B) (hx : x - a ≤ dx * δ) (hb : y - b ≤ dy * δ) (hdx : 0 ≤ dx * δ)
    (hdy : 0 ≤ dy * δ) : x * y - a * b ≤ (B * dx + A * dy) * δ := by
  nlinarith [mul_le_mul_of_nonneg_right hx hy, mul_le_mul_of_nonneg_left hb ha,
    mul_le_mul_of_nonneg_left hyB hdx, mul_le_mul_of_nonneg_right haA hdy]

private theorem pow_increment {x a B : ℝ} (ha : 0 ≤ a) (hax : a ≤ x) (hxB : x ≤ B) (n : ℕ) :
    x ^ (n + 1) - a ^ (n + 1) ≤ ((n : ℝ) + 1) * B ^ n * (x - a) := by
  have h := (le_abs_self _).trans (abs_pow_sub_pow_le x a (n + 1))
  have hm : max |x| |a| = x := by rw [abs_of_nonneg ha, abs_of_nonneg (ha.trans hax)]; exact max_eq_left hax
  rw [abs_of_nonneg (sub_nonneg.2 hax), hm] at h
  refine h.trans ?_
  push_cast
  nlinarith [mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (ha.trans hax) hxB n)
    (mul_nonneg (sub_nonneg.2 hax) (by positivity : (0 : ℝ) ≤ n + 1))]

private theorem poly_increments {a x : ℝ} (ha : 0 ≤ a) (hax : a ≤ x) (hx : x ≤ 1 / 5) :
    expHigh x - expHigh a ≤ 1.25 * (x - a) ∧ expHigh x ≤ 1.23 ∧
      (x ≤ 1 / 20 → sHigh x - sHigh a ≤ 0.017 * (x - a) ∧ sHigh x ≤ 1.001) := by
  have hi := fun n => pow_increment ha hax hx n
  have hb := fun n => pow_le_pow_left₀ (ha.trans hax) hx n
  refine ⟨?_, ?_, fun h => ⟨?_, ?_⟩⟩
  · have := hi 1; have := hi 2; have := hi 3; have := hi 4; have := hi 5
    norm_num [expHigh, expLow] at *; linarith
  · have := hb 2; have := hb 3; have := hb 4; have := hb 5; have := hb 6
    norm_num [expHigh, expLow] at *; linarith
  · have := pow_increment ha hax h 1; have := pow_increment ha hax h 3
    norm_num [sHigh] at *; linarith
  · have := pow_le_pow_left₀ (ha.trans hax) h 2; have := pow_le_pow_left₀ (ha.trans hax) h 4
    norm_num [sHigh] at *; linarith

private def upperEnergy (u : ℝ) : ℝ := 8 * C ^ 2 * (C * u * expHigh (4 * (C * u)) * sHigh (C * u) ^ 2)

private theorem row_data (r : ScalarRow) : 0 ≤ r.left ∧ r.left ≤ r.right ∧ r.right ≤ 1 / 9 ∧
    r.right ≤ r.radius ∧ 0 < r.radius ∧ 0 ≤ r.discBound ∧ r.discBound ≤ r.circleBound ∧
    r.circleBound ≤ 0.21 ∧ (r.circleBound - r.discBound) / r.radius * (1 - 2 * r.left) ≤ 0.26 := by
  cases r <;> norm_num [left, right, radius, discBound, circleBound]

private theorem upperEnergy_increment {a u : ℝ} (ha : 0 ≤ a) (hau : a ≤ u) (hu : u ≤ 1 / 9) :
    upperEnergy u - upperEnergy a ≤ 0.91 * (u - a) := by
  have hw : 0 ≤ C * a := mul_nonneg C_nonneg ha
  have hwz : C * a ≤ C * u := mul_le_mul_of_nonneg_left hau C_nonneg
  have hz : C * u ≤ 1 / 20 := by unfold C; linarith
  obtain ⟨-, -, hsa⟩ := poly_increments hw le_rfl (by linarith)
  obtain ⟨-, -, hs⟩ := poly_increments hw hwz (by linarith)
  obtain ⟨hsi, hsb⟩ := hs hz
  have hsab := (hsa (hwz.trans hz)).2
  obtain ⟨he, hB, -⟩ := poly_increments (a := 4 * (C * a)) (x := 4 * (C * u)) (by linarith)
    (by linarith) (by linarith)
  obtain ⟨-, hBa, -⟩ := poly_increments (a := 4 * (C * a)) (x := 4 * (C * a)) (by linarith) le_rfl
    (by linarith)
  have p0 : ∀ y, 0 ≤ y → 0 ≤ sHigh y ∧ 0 ≤ expHigh y := fun y hy => by
    unfold sHigh expHigh expLow; constructor <;> positivity
  have hd := sub_nonneg.mpr hwz
  have hs2 := mul_increment (p0 _ hw).1 hsab (p0 _ (hw.trans hwz)).1 hsb hsi hsi (by positivity)
    (by positivity)
  have hze := mul_increment (x := C * u) (b := expHigh (4 * (C * a))) hw (hwz.trans hz)
    (p0 _ (by linarith)).2 hB (dx := 1) (dy := 5) (δ := C * u - C * a) (by linarith) (by linarith)
    (by positivity) (by positivity)
  have hs2' : sHigh (C * u) ^ 2 - sHigh (C * a) ^ 2 ≤ 0.035 * (C * u - C * a) := by
    rw [sq, sq]; linarith
  have h := mul_increment (mul_nonneg hw (p0 _ (by linarith)).2)
    (mul_le_mul (hwz.trans hz) hBa (p0 _ (by linarith)).2 (by norm_num)) (sq_nonneg _)
    (pow_le_pow_left₀ (p0 _ (hw.trans hwz)).1 hsb 2) hze hs2' (by positivity) (by positivity)
  rw [show C * u - C * a = C * (u - a) by ring] at h
  unfold upperEnergy
  norm_num [C] at h ⊢
  nlinarith [h, hau]

private theorem left_margin (r : ScalarRow) : 0.00001690 < expLow (C * r.left) - 0.86885361817 -
    2 * C * (sHigh (C * r.left) * T r r.left) - 0.18296570718 * upperEnergy r.left +
    0.18296570717 * (2 * C * (sLow (C * r.left) * T r r.left)) ^ 2 := by
  cases r <;> norm_num [C, expLow, expHigh, upperEnergy, sLow, sHigh, T, left, radius, discBound,
    circleBound]

private theorem row_margin (r : ScalarRow) {u : ℝ} (hl : r.left ≤ u) (hu : u ≤ r.right) :
    0.00001690 < Real.exp (C * u) - 2 * Real.sinh C - traceCap u r.radius r.discBound r.circleBound -
      3 / 25 * Real.exp C * (energySq C u - traceCap u r.radius r.discBound r.circleBound ^ 2) ∧
    traceCap u r.radius r.discBound r.circleBound ≤ 1 := by

  obtain ⟨ha0, -, hr9, hrU, hU, hF, hFB, hB, hs⟩ := row_data r
  set a := r.left
  have hz : 0 ≤ C * a ∧ C * a ≤ C * u ∧ C * u ≤ 1 / 20 :=
    ⟨mul_nonneg C_nonneg ha0, mul_le_mul_of_nonneg_left hl C_nonneg, by unfold C; linarith⟩
  have hsl : 0 ≤ (r.circleBound - r.discBound) / r.radius := div_nonneg (by linarith) hU.le
  have hT : ∀ v, 0 ≤ v → v ≤ r.right → 0 ≤ T r v ∧ T r v ≤ 0.21 := fun v h0 h1 => by
    have : (r.circleBound - r.discBound) / r.radius * r.radius = r.circleBound - r.discBound :=
      div_mul_cancel₀ _ hU.ne'
    unfold T
    constructor
    · nlinarith [mul_nonneg hsl (mul_nonneg (by linarith : (0 : ℝ) ≤ 1 - v) h0)]
    · nlinarith [mul_le_mul_of_nonneg_left (show (1 - v) * v ≤ r.radius by nlinarith) hsl]
  have hTu := hT u (ha0.trans hl) hu
  have hTa := hT a ha0 (hl.trans hu)
  have hTi : 0 ≤ T r u - T r a ∧ T r u - T r a ≤ 0.26 * (u - a) := by
    have e : T r u - T r a = (r.circleBound - r.discBound) / r.radius * (1 - u - a) * (u - a) := by
      unfold T; ring
    rw [e]
    exact ⟨mul_nonneg (mul_nonneg hsl (by linarith)) (by linarith),
      mul_le_mul_of_nonneg_right ((mul_le_mul_of_nonneg_left (by linarith) hsl).trans hs) (by linarith)⟩
  have hYe : traceCap u r.radius r.discBound r.circleBound = 2 * C * (sinhc (C * u) * T r u) := by
    unfold traceCap T; ring

  have hsu := sinhc_bounds (hz.1.trans hz.2.1) hz.2.2
  obtain ⟨-, -, hsinc⟩ := poly_increments hz.1 hz.2.1 (by linarith)
  obtain ⟨hsi, hsb⟩ := hsinc hz.2.2
  obtain ⟨-, -, hsa'⟩ := poly_increments hz.1 le_rfl (by linarith)
  have hsab := (hsa' (hz.2.1.trans hz.2.2)).2
  have hs0 : 0 ≤ sinhc (C * u) := le_trans (by unfold sLow; positivity) hsu.1
  have hcu := hz.1.trans hz.2.1
  obtain ⟨hSinh, hp⟩ := exp_C_bounds
  have hE : energySq C u ≤ upperEnergy u := by
    have h4 : Real.exp (4 * (C * u)) ≤ expHigh (4 * (C * u)) := by
      have h := Real.exp_bound' (x := 4 * (C * u)) (by linarith) (by linarith) (n := 6) (by decide)
      norm_num [Finset.sum_range_succ, Nat.factorial] at h
      unfold expHigh expLow; linarith
    unfold energySq upperEnergy
    calc _ = 8 * C ^ 2 * (C * u * Real.exp (4 * (C * u)) * sinhc (C * u) ^ 2) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_left (mul_le_mul (mul_le_mul_of_nonneg_left h4 hcu)
        (pow_le_pow_left₀ hs0 hsu.2 2) (sq_nonneg _) (mul_nonneg hcu ((Real.exp_pos _).le.trans h4)))
        (by positivity)

  have hUE := upperEnergy_increment ha0 hl (hu.trans hr9)
  have hUT : 2 * C * (sHigh (C * u) * T r u) - 2 * C * (sHigh (C * a) * T r a) ≤ 0.222 * (u - a) := by
    have hsi' : sHigh (C * u) - sHigh (C * a) ≤ (0.017 * C) * (u - a) := by
      have : C * u - C * a = C * (u - a) := by ring
      linarith
    have h := mul_increment (by unfold sHigh; positivity) hsab hTu.1 hTu.2 hsi' hTi.2
      (by have := C_nonneg; nlinarith) (by linarith)
    norm_num [C] at h ⊢
    nlinarith [h, hl]
  have hexp2 : expLow (C * a) + C * (u - a) ≤ Real.exp (C * u) := by
    have h1 := Real.sum_le_exp_of_nonneg (hz.1.trans hz.2.1) 6
    norm_num [Finset.sum_range_succ, Nat.factorial] at h1
    have hb := fun n => pow_le_pow_left₀ hz.1 hz.2.1 n
    have := hb 2; have := hb 3; have := hb 4; have := hb 5
    unfold expLow; nlinarith
  have h2C : 0 ≤ 2 * C := by norm_num [C]
  have hYU : 2 * C * (sinhc (C * u) * T r u) ≤ 2 * C * (sHigh (C * u) * T r u) :=
    mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right hsu.2 hTu.1) h2C
  have hsLa : 0 ≤ sLow (C * a) := by unfold sLow; positivity
  have hYL : 2 * C * (sLow (C * a) * T r a) ≤ 2 * C * (sinhc (C * u) * T r u) := by
    have : sLow (C * a) ≤ sLow (C * u) := by
      have := pow_le_pow_left₀ hz.1 hz.2.1 2; unfold sLow; linarith
    exact mul_le_mul_of_nonneg_left (mul_le_mul (this.trans hsu.1) (by linarith [hTi.1]) hTa.1 hs0) h2C
  have hYL0 : 0 ≤ 2 * C * (sLow (C * a) * T r a) := mul_nonneg h2C (mul_nonneg hsLa hTa.1)
  have hE0 : 0 ≤ energySq C u := by
    unfold energySq
    exact mul_nonneg (mul_nonneg (mul_nonneg (by positivity) hcu) (Real.exp_pos _).le) (sq_nonneg _)

  have hleft := left_margin r
  rw [hYe]
  constructor
  · linarith [mul_le_mul hp.2 hE hE0 (by norm_num),
      mul_le_mul hp.1 (pow_le_pow_left₀ hYL0 hYL 2) (sq_nonneg _) (by linarith),
      mul_nonneg (by norm_num [C] : (0 : ℝ) ≤ C - 0.222 - 0.18296570718 * 0.91) (by linarith : 0 ≤ u - a)]
  · calc _ ≤ 2 * C * (sHigh (C * u) * T r u) := hYU
      _ ≤ 2 * C * (1.001 * 0.21) := mul_le_mul_of_nonneg_left (mul_le_mul hsb hTu.2 hTu.1 (by norm_num)) h2C
      _ ≤ 1 := by norm_num [C]

theorem scalarContradiction {u L : ℝ} (hu0 : 0 ≤ u) (hu9 : u ≤ 1 / 9) (hL0 : 0 ≤ L)
    (h7 : Real.exp (C * u) ≤ 2 * Real.sinh C + L + 3 / 25 * Real.exp C * (energySq C u - L ^ 2))
    (h8 : ∀ r : ScalarRow, r.left ≤ u → u ≤ r.right →
      L ≤ traceCap u r.radius r.discBound r.circleBound) : False := by
  obtain ⟨r, hl, hu⟩ : ∃ r : ScalarRow, r.left ≤ u ∧ u ≤ r.right := by
    by_cases h1 : u ≤ 0.06; · exact ⟨.one, hu0, h1⟩
    by_cases h2 : u ≤ 0.08; · exact ⟨.two, by norm_num [left]; linarith, h2⟩
    by_cases h3 : u ≤ 0.10; · exact ⟨.three, by norm_num [left]; linarith, h3⟩
    exact ⟨.four, by norm_num [left]; linarith, hu9⟩
  obtain ⟨hm, hY⟩ := row_margin r hl hu
  have h8 := h8 r hl hu
  have hp := exp_C_bounds.2
  nlinarith [mul_nonneg (sub_nonneg.mpr h8) (by nlinarith : 0 ≤ 1 - 3 / 25 * Real.exp C *
    (traceCap u r.radius r.discBound r.circleBound + L))]

end

end BoydNine
