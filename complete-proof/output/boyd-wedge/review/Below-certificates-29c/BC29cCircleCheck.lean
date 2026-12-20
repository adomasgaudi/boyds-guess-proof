import BelowCertTaylorCell
import BelowCertTaylorFastCompute

/-! Row-level circle check. The checker recomputes the radius enclosures, the cap
targets, the Taylor data and a dyadic partition, so a row stores only its cap list. -/

namespace BoydClean.BelowCert29c

open BoydClean.Below BoydClean.Nine Nine.CircleGrid BoydClean.BelowCert

set_option maxHeartbeats 0

/-- The first twelve terms of the exponential series. -/
def expPoly (y : ℚ) : ℚ :=
  1 + y + y^2/2 + y^3/6 + y^4/24 + y^5/120 + y^6/720 + y^7/5040 + y^8/40320 +
    y^9/362880 + y^10/3628800 + y^11/39916800

def expErr (y : ℚ) : ℚ := 13 / (479001600 * 12) * |y| ^ 12

def expSmall (y : ℚ) : Box :=
  ⟨⌊(expPoly y - expErr y) * scale⌋, ⌈(expPoly y + expErr y) * scale⌉⟩

def boxPow (b : Box) : ℕ → Box
  | 0 => ⟨scale, scale⟩
  | n+1 => (boxPow b n).mul b

def expN (x : ℚ) : ℕ := x.num.natAbs / x.den + 1

/-- An enclosure of `exp x` at scale 2^48. -/
def expBox (x : ℚ) : Box := boxPow (expSmall (x / expN x)) (expN x)

/-- The cap bound at scale 2^48, scaled by the harmonic normalization 2·10^8. -/
def target (c : ℚ) : ℤ := ⌊200000000 * c * scale⌋

/-- Bisect until every cell passes the Taylor estimate or the depth runs out. -/
def split (H : Taylor.FixedPoly) (W : List (Taylor.FixedPoly × ℕ)) (B : ℤ) :
    ℕ → ℤ → ℤ → List (ℤ × ℤ)
  | 0, l, u => [(l, u)]
  | d+1, l, u =>
    let c := (l + u) / 2
    if Taylor.fastEstimate H W c (u - c) ≤ B then [(l, u)] else split H W B d l c ++ split H W B d c u

def capOK (gs : List ℤ) (ws : Weights) (depth : ℕ) (x c : ℚ) : Bool :=
  let R := expBox x
  let B := target c * 2^64
  let H := Taylor.harmonicData (Taylor.radiusBall R) gs
  let W := Taylor.weightData (Taylor.radiusBall R) ws
  let cs := split H W B depth (-Taylor.unit) Taylor.unit
  decide (|x / expN x| ≤ 1) && decide (0 < R.lo) && Taylor.covers (-Taylor.unit) cs &&
    Taylor.fastCellsOK H W B cs

/-- The outer cap `(C·upper, B)` followed by the inward grid. -/
def rowOK (gs : List ℤ) (ws : Weights) (depth : ℕ) (upper bound : ℚ) (grid : List (ℚ × ℚ)) : Bool :=
  capOK gs ws depth (421807 / 1000000 * upper) bound && grid.all fun p => capOK gs ws depth (-p.1) p.2

theorem floor_point (q : ℚ) : point ⌊q * scale⌋ ≤ q := by
  unfold point
  rw [div_le_iff₀ scale_pos]
  have h : ((⌊q * (scale : ℚ)⌋ : ℚ) : ℝ) ≤ ((q * scale : ℚ) : ℝ) := Rat.cast_le.mpr (Int.floor_le _)
  push_cast at h
  exact h

theorem ceil_point (q : ℚ) : (q : ℝ) ≤ point ⌈q * scale⌉ := by
  unfold point
  rw [le_div_iff₀ scale_pos]
  have h : ((q * scale : ℚ) : ℝ) ≤ ((⌈q * (scale : ℚ)⌉ : ℚ) : ℝ) := Rat.cast_le.mpr (Int.le_ceil _)
  push_cast at h
  exact h

theorem expSmall_holds (y : ℚ) (hy : |y| ≤ 1) : (expSmall y).Holds (Real.exp y) := by
  have hy' : |(y : ℝ)| ≤ 1 := by
    rw [← Rat.cast_abs]
    exact_mod_cast hy
  have h := exp_sum_bounds hy'
  have hs : ((expPoly y : ℚ) : ℝ) = expSum y := by
    simp only [expPoly, expSum, Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]
    push_cast
    ring
  have he : ((expErr y : ℚ) : ℝ) = 13 / (479001600 * 12) * |(y : ℝ)| ^ 12 := by
    simp only [expErr]
    push_cast
    ring
  constructor
  · refine (floor_point _).trans ?_
    push_cast
    linarith [h.1]
  · refine le_trans ?_ (ceil_point _)
    push_cast
    linarith [h.2]

theorem boxPow_holds {b : Box} {v : ℝ} (h : b.Holds v) : ∀ n, (boxPow b n).Holds (v ^ n)
  | 0 => by
    have h1 : point scale = 1 := div_self scale_pos.ne'
    simp only [boxPow, pow_zero]
    exact ⟨h1.le, h1.ge⟩
  | n+1 => by
    rw [pow_succ]
    exact mul_holds (boxPow_holds h n) h

theorem expBox_holds (x : ℚ) (h : |x / expN x| ≤ 1) : (expBox x).Holds (Real.exp x) := by
  have hp := boxPow_holds (expSmall_holds _ h) (expN x)
  rw [← Real.exp_nat_mul] at hp
  have hn : (expN x : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.succ_ne_zero _)
  have hx : (expN x : ℝ) * ((x / expN x : ℚ) : ℝ) = x := by
    push_cast
    field_simp
  rw [hx] at hp
  exact hp

theorem target_le (c : ℚ) : point (target c) ≤ 200000000 * (c : ℝ) := by
  have h := floor_point (200000000 * c)
  push_cast at h
  simpa [target, mul_assoc] using h

theorem target_scaled (b : ℤ) : ((b * 2^64 : ℤ) : ℝ) / Taylor.unit ≤ point b := by
  apply le_of_eq
  simp only [point, Taylor.unit, scale]
  push_cast
  field_simp
  ring

theorem cap_of_capOK (r : Row) {gs : List ℤ} {ws : Weights} {depth : ℕ} {x c : ℚ}
    (ha : r.auxiliary = auxData ws)
    (hg : ∀ z : ℂ, polyValue gs z = (200000000 : ℂ) *
      (z + ∑ j ∈ Finset.Icc 2 r.N, (r.gamma j : ℂ) * z ^ j))
    (h : capOK gs ws depth x c = true) : LogCircleCap r (Real.exp x) c := by
  simp only [capOK, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨hx, hpos⟩, hc⟩, hcheck⟩ := h
  rw [Taylor.fastCellsOK_eq] at hcheck
  apply cap_of_cells r ha hg (expBox_holds x hx) (Real.exp_pos _) (target_le c)
    (Taylor.cell_certificate (Or.inl rfl) hpos hc hcheck (target_scaled _))
    (Taylor.cell_certificate (Or.inr rfl) hpos hc hcheck (target_scaled _))

/-- One Boolean check proves every circle cap of a row. -/
theorem circles_of_check (r : Row) {gs : List ℤ} {ws : Weights}
    (ha : r.auxiliary = auxData ws)
    (hg : ∀ z : ℂ, polyValue gs z = (200000000 : ℂ) *
      (z + ∑ j ∈ Finset.Icc 2 r.N, (r.gamma j : ℂ) * z ^ j))
    (depth : ℕ) {upper bound : ℚ} {grid : List (ℚ × ℚ)}
    (hu : r.upper = upper) (hb : r.B = bound) (hgrid : r.grid = grid)
    (h : rowOK gs ws depth upper bound grid = true) : LogCircleCertificates r := by
  simp only [rowOK, Bool.and_eq_true, List.all_eq_true] at h
  refine ⟨?_, ?_⟩
  · have hc := cap_of_capOK r ha hg h.1
    have hx : (((421807 / 1000000 * upper : ℚ)) : ℝ) = C * r.upper := by
      rw [hu, C, BoydNine.C]
      push_cast
      ring
    rw [hx, ← hb] at hc
    exact hc
  · intro p hp
    rw [hgrid] at hp
    have hc := cap_of_capOK r ha hg (h.2 p hp)
    push_cast at hc
    exact hc

/-- The same check stated with the computable row copy `numeric% r`. -/
theorem circles_of_numeric (r r' : Row) {gs : List ℤ} {ws : Weights}
    (ha : r.auxiliary = auxData ws)
    (hg : ∀ z : ℂ, polyValue gs z = (200000000 : ℂ) *
      (z + ∑ j ∈ Finset.Icc 2 r.N, (r.gamma j : ℂ) * z ^ j))
    (depth : ℕ) (hn : { r with auxiliary := [] } = r')
    (h : rowOK gs ws depth r'.upper r'.B r'.grid = true) : LogCircleCertificates r := by
  subst hn
  exact circles_of_check r ha hg depth rfl rfl rfl h

end BoydClean.BelowCert29c

#print axioms BoydClean.BelowCert29c.circles_of_check
#print axioms BoydClean.BelowCert29c.circles_of_numeric
