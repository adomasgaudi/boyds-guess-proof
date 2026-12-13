import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

/-!
# T8: the coefficient core of Smyth's theorem (real power series)

AI-only (Lean team member T8, 12 Dec 2026), unrefereed.  New file, edits nothing.

Smyth's proof (1971), in the form of Skoruppa's lecture notes *Heights* §1.9 (read second hand), reduces
`M(P) ≥ θ` to the following statement about real power series, which this file proves.

* `ContrR g`: multiplication by `g` is a contraction on every truncation, i.e. for all `N` and all real
  power series `p`, `∑_{j<N} ([z^j] g p)^2 ≤ ∑_{j<N} ([z^j] p)^2` ("Parseval for an inner function":
  for a finite Blaschke product `g`, `‖g p‖₂ = ‖p‖₂` on the circle, and truncation only loses terms).
* **`smyth_core`**: let `a ∈ ℤ[[z]]` with `a(0) = 1`, `a ≠ 1`, and let `g, h` be real power series with
  `ContrR g`, `ContrR h`, `h = a · g` and `g(0) = c > 0`.  Then `c³ + c² ≤ 1`, i.e. `c ≤ 1/θ`.

In the application (`SmythProof.lean`) `a = P(0) P / P*`, `g`, `h` are (rotated real parts of) the Blaschke
products of the roots outside / inside the circle and `c = 1/M(P)`.

Ingredients, all proved here:
* first-order Schur bound `|g_n| ≤ 1 - g_0²` (two-point instance of `ContrR`);
* second-order Schur bounds `g_n² ≤ (1 - c)(1 - c² - g_{2n})`, `g_n² ≤ (1 + c)(1 - c² + g_{2n})`
  (three-point instance plus the Hankel trick `±2 Jx·Tx ≤ |Jx|² + |Tx|²`);
* the regular case (`a_i = 0` for `k < i < 2k`), which gives exactly `c³ + c² ≤ 1`;
* the irregular case (a four-point instance), which gives `40c⁴ - 93c² + 40 ≥ 0`, stronger than needed.
-/
set_option linter.unusedSimpArgs false
set_option linter.deprecated false

namespace BoydTeam.T8

open PowerSeries Finset

noncomputable section

/-! ## 1. Contractions and their finite instances -/

/-- Multiplication by `g` is a contraction on every truncation `ℝ^N` (lower-triangular Toeplitz matrix of
norm `≤ 1`). -/
def ContrR (g : ℝ⟦X⟧) : Prop :=
  ∀ (N : ℕ) (p : ℝ⟦X⟧), ∑ j ∈ range N, (coeff j (g * p)) ^ 2 ≤ ∑ j ∈ range N, (coeff j p) ^ 2

theorem contr_restrict {g : ℝ⟦X⟧} (hg : ContrR g) (S : Finset ℕ) (N : ℕ) (hS : S ⊆ range N)
    (p : ℝ⟦X⟧) (hp : ∀ j ∈ range N, j ∉ S → coeff j p = 0) :
    ∑ j ∈ S, (coeff j (g * p)) ^ 2 ≤ ∑ j ∈ S, (coeff j p) ^ 2 := by
  calc ∑ j ∈ S, (coeff j (g * p)) ^ 2 ≤ ∑ j ∈ range N, (coeff j (g * p)) ^ 2 :=
        Finset.sum_le_sum_of_subset_of_nonneg hS (fun _ _ _ => sq_nonneg _)
    _ ≤ ∑ j ∈ range N, (coeff j p) ^ 2 := hg N p
    _ = ∑ j ∈ S, (coeff j p) ^ 2 := by
        symm
        apply Finset.sum_subset hS
        intro j hj hjS
        rw [hp j hj hjS]
        ring

theorem coeff_mul_CXpow (g : ℝ⟦X⟧) (a : ℝ) (e j : ℕ) :
    coeff j (g * (C a * X ^ e)) = if e ≤ j then a * coeff (j - e) g else 0 := by
  rw [show g * (C a * X ^ e) = C a * (g * X ^ e) by ring, coeff_C_mul, coeff_mul_X_pow']
  split_ifs <;> simp

theorem coeff_CXpow (a : ℝ) (e j : ℕ) :
    coeff j (C a * X ^ e : ℝ⟦X⟧) = if j = e then a else 0 :=
  coeff_C_mul_X_pow a e j

/-- Three-point instance (positions `0, n, 2n`). -/
theorem three_point {g : ℝ⟦X⟧} (hg : ContrR g) {n : ℕ} (hn : 1 ≤ n) (x0 x1 x2 : ℝ) :
    (coeff 0 g * x0) ^ 2 + (coeff n g * x0 + coeff 0 g * x1) ^ 2 +
      (coeff (2 * n) g * x0 + coeff n g * x1 + coeff 0 g * x2) ^ 2 ≤ x0 ^ 2 + x1 ^ 2 + x2 ^ 2 := by
  set p : ℝ⟦X⟧ := C x0 * X ^ 0 + C x1 * X ^ n + C x2 * X ^ (2 * n) with hp
  have h0n : (0 : ℕ) ≠ n := by omega
  have h02 : (0 : ℕ) ≠ 2 * n := by omega
  have hn2 : n ≠ 2 * n := by omega
  have h := contr_restrict hg {0, n, 2 * n} (2 * n + 1)
    (by intro j hj; simp only [mem_insert, mem_singleton] at hj; simp only [mem_range]; omega) p
    (by
      intro j _ hj
      simp only [mem_insert, mem_singleton, not_or] at hj
      simp only [hp, map_add, coeff_CXpow, if_neg hj.1, if_neg hj.2.1, if_neg hj.2.2, add_zero])
  have m1 : (0 : ℕ) ∉ ({n, 2 * n} : Finset ℕ) := by
    simp only [mem_insert, mem_singleton, not_or]; exact ⟨h0n, h02⟩
  have m2 : n ∉ ({2 * n} : Finset ℕ) := by simp only [mem_singleton]; exact hn2
  rw [sum_insert m1, sum_insert m2, sum_singleton, sum_insert m1, sum_insert m2, sum_singleton] at h
  simp only [hp, mul_add, map_add, coeff_mul_CXpow, coeff_CXpow] at h
  have e1 : ¬ n ≤ 0 := by omega
  have e2 : ¬ 2 * n ≤ 0 := by omega
  have e3 : ¬ 2 * n ≤ n := by omega
  have e4 : n ≤ 2 * n := by omega
  have e5 : 2 * n - n = n := by omega
  simp only [e1, e2, e3, e4, e5, le_refl, Nat.sub_self, Nat.sub_zero, if_true, if_false, zero_le,
    h0n, h02, hn2, h0n.symm, h02.symm, hn2.symm, add_zero, zero_add] at h
  nlinarith [h]

/-- Four-point instance (positions `0, m, k, m + k`, `0 < m < k`). -/
theorem four_point {g : ℝ⟦X⟧} (hg : ContrR g) {m k : ℕ} (hm : 1 ≤ m) (hmk : m < k)
    (x0 x1 x2 x3 : ℝ) :
    (coeff 0 g * x0) ^ 2 + (coeff m g * x0 + coeff 0 g * x1) ^ 2 +
      (coeff k g * x0 + coeff (k - m) g * x1 + coeff 0 g * x2) ^ 2 +
      (coeff (m + k) g * x0 + coeff k g * x1 + coeff m g * x2 + coeff 0 g * x3) ^ 2 ≤
      x0 ^ 2 + x1 ^ 2 + x2 ^ 2 + x3 ^ 2 := by
  set p : ℝ⟦X⟧ := C x0 * X ^ 0 + C x1 * X ^ m + C x2 * X ^ k + C x3 * X ^ (m + k) with hp
  have a1 : (0 : ℕ) ≠ m := by omega
  have a2 : (0 : ℕ) ≠ k := by omega
  have a3 : (0 : ℕ) ≠ m + k := by omega
  have a4 : m ≠ k := by omega
  have a5 : m ≠ m + k := by omega
  have a6 : k ≠ m + k := by omega
  have h := contr_restrict hg {0, m, k, m + k} (m + k + 1)
    (by intro j hj; simp only [mem_insert, mem_singleton] at hj; simp only [mem_range]; omega) p
    (by
      intro j _ hj
      simp only [mem_insert, mem_singleton, not_or] at hj
      simp only [hp, map_add, coeff_CXpow, if_neg hj.1, if_neg hj.2.1, if_neg hj.2.2.1,
        if_neg hj.2.2.2, add_zero])
  have m1 : (0 : ℕ) ∉ ({m, k, m + k} : Finset ℕ) := by
    simp only [mem_insert, mem_singleton, not_or]; exact ⟨a1, a2, a3⟩
  have m2 : m ∉ ({k, m + k} : Finset ℕ) := by
    simp only [mem_insert, mem_singleton, not_or]; exact ⟨a4, a5⟩
  have m3 : k ∉ ({m + k} : Finset ℕ) := by simp only [mem_singleton]; exact a6
  rw [sum_insert m1, sum_insert m2, sum_insert m3, sum_singleton, sum_insert m1, sum_insert m2,
    sum_insert m3, sum_singleton] at h
  simp only [hp, mul_add, map_add, coeff_mul_CXpow, coeff_CXpow] at h
  have e1 : ¬ m ≤ 0 := by omega
  have e2 : ¬ k ≤ 0 := by omega
  have e3 : ¬ m + k ≤ 0 := by omega
  have e4 : ¬ k ≤ m := by omega
  have e5 : ¬ m + k ≤ m := by omega
  have e6 : ¬ m + k ≤ k := by omega
  have e7 : m ≤ k := by omega
  have e8 : m ≤ m + k := by omega
  have e9 : k ≤ m + k := by omega
  have f1 : m + k - m = k := by omega
  have f2 : m + k - k = m := by omega
  simp only [e1, e2, e3, e4, e5, e6, e7, e8, e9, f1, f2, le_refl, Nat.sub_self, Nat.sub_zero,
    if_true, if_false, zero_le, a1, a2, a3, a4, a5, a6, a1.symm, a2.symm, a3.symm, a4.symm,
    a5.symm, a6.symm, add_zero, zero_add] at h
  nlinarith [h]

/-! ## 2. Schur bounds -/

/-- First-order Schur bound: `g_0² ≤ 1` and `|g_n| ≤ 1 - g_0²` for `n ≥ 1`. -/
theorem first_order {g : ℝ⟦X⟧} (hg : ContrR g) {n : ℕ} (hn : 1 ≤ n) :
    (coeff 0 g) ^ 2 ≤ 1 ∧ |coeff n g| ≤ 1 - (coeff 0 g) ^ 2 := by
  set c := coeff 0 g
  set b := coeff n g
  have H : ∀ x0 x1 : ℝ, (c * x0) ^ 2 + (b * x0 + c * x1) ^ 2 ≤ x0 ^ 2 + x1 ^ 2 := by
    intro x0 x1
    have := three_point hg hn x0 x1 0
    nlinarith [sq_nonneg (coeff (2 * n) g * x0 + b * x1 + c * 0)]
  have hc1 : c ^ 2 ≤ 1 := by nlinarith [H 1 0, sq_nonneg b]
  refine ⟨hc1, ?_⟩
  have hsq : b ^ 2 ≤ (1 - c ^ 2) ^ 2 := by
    rcases lt_or_eq_of_le hc1 with hlt | heq
    · have hs : 0 < 1 - c ^ 2 := by linarith
      have := H (1 - c ^ 2) (c * b)
      -- (c(1-c²))² + (b(1-c²) + c² b)² ≤ (1-c²)² + c²b²  ⇒  b² (1 - c²) ≤ (1-c²)³
      have h2 : b ^ 2 * (1 - c ^ 2) ≤ (1 - c ^ 2) ^ 3 := by nlinarith
      nlinarith
    · have := H 1 (c * b)
      have hb : b ^ 2 ≤ 0 := by nlinarith
      nlinarith [sq_nonneg b]
  exact abs_le_of_sq_le_sq' hsq (by linarith) |> fun h => abs_le.mpr ⟨h.1, h.2⟩

/-- Second-order Schur bounds at the indices `n, 2n`, with `g_0 = c`. -/
theorem second_order {g : ℝ⟦X⟧} (hg : ContrR g) {n : ℕ} (hn : 1 ≤ n) {c : ℝ}
    (hc : coeff 0 g = c) (hc1 : c < 1) (hcm : -1 < c) :
    (coeff n g) ^ 2 ≤ (1 - c) * (1 - c ^ 2 - coeff (2 * n) g) ∧
      (coeff n g) ^ 2 ≤ (1 + c) * (1 - c ^ 2 + coeff (2 * n) g) := by
  set b := coeff n g
  set e := coeff (2 * n) g
  have H : ∀ x0 x1 x2 : ℝ, (c * x0) ^ 2 + (b * x0 + c * x1) ^ 2 + (e * x0 + b * x1 + c * x2) ^ 2 ≤
      x0 ^ 2 + x1 ^ 2 + x2 ^ 2 := by
    intro x0 x1 x2; have := three_point hg hn x0 x1 x2; rw [hc] at this; exact this
  -- Hankel form `xᵀAx = Jx · Tx`, bounded by `|x|²` in absolute value.
  have hJ : ∀ x0 x1 x2 : ℝ,
      |x2 * (c * x0) + x1 * (b * x0 + c * x1) + x0 * (e * x0 + b * x1 + c * x2)| ≤
        x0 ^ 2 + x1 ^ 2 + x2 ^ 2 := by
    intro x0 x1 x2
    have := H x0 x1 x2
    rw [abs_le]
    constructor
    · nlinarith [sq_nonneg (x2 + c * x0), sq_nonneg (x1 + (b * x0 + c * x1)),
        sq_nonneg (x0 + (e * x0 + b * x1 + c * x2))]
    · nlinarith [sq_nonneg (x2 - c * x0), sq_nonneg (x1 - (b * x0 + c * x1)),
        sq_nonneg (x0 - (e * x0 + b * x1 + c * x2))]
  constructor
  · have h := (abs_le.mp (hJ (1 - c) b (c * (1 - c)))).2
    have h1 : 0 < 1 - c := by linarith
    have : (1 - c) * (b ^ 2) ≤ (1 - c) * ((1 - c) * (1 - c ^ 2 - e)) := by nlinarith
    exact le_of_mul_le_mul_left this h1
  · have h := (abs_le.mp (hJ (1 + c) (-b) (-(c * (1 + c))))).1
    have h1 : 0 < 1 + c := by linarith
    have : (1 + c) * (b ^ 2) ≤ (1 + c) * ((1 + c) * (1 - c ^ 2 + e)) := by nlinarith
    exact le_of_mul_le_mul_left this h1

/-! ## 3. The two final inequalities -/

/-- Regular case, final step: `y ≥ c² + c - 1 ≥ 0` and `E(y) ≤ 0` force `c³ + c² ≤ 1`. -/
theorem regular_final {c y : ℝ} (hc : 0 < c) (hc1 : c < 1) (hy0 : c ^ 2 + c - 1 ≤ y)
    (hy00 : 0 ≤ c ^ 2 + c - 1)
    (hE : (1 - c ^ 2) * y - 2 * (1 - c ^ 2) ^ 2 + y ^ 2 * (1 + c) + (c - y) ^ 2 * (1 - c) ≤ 0) :
    c ^ 3 + c ^ 2 ≤ 1 := by
  set y0 := c ^ 2 + c - 1
  have hid : (1 - c ^ 2) * y - 2 * (1 - c ^ 2) ^ 2 + y ^ 2 * (1 + c) + (c - y) ^ 2 * (1 - c) =
      (1 + c) * (c ^ 3 + c ^ 2 - 1) + (y - y0) * ((1 - c) ^ 2 + 2 * (y + y0)) := by
    simp only [y0]; ring
  have hpos : 0 ≤ (y - y0) * ((1 - c) ^ 2 + 2 * (y + y0)) := by
    apply mul_nonneg (by linarith); nlinarith [sq_nonneg (1 - c)]
  have : (1 + c) * (c ^ 3 + c ^ 2 - 1) ≤ 0 := by linarith
  have h1c : 0 < 1 + c := by linarith
  nlinarith

/-- A concave (or linear) quadratic with positive discriminant takes a positive value. -/
theorem quad_pos {q L K : ℝ} (hq : 0 ≤ q) (hD : 0 < L ^ 2 + 4 * q * K) :
    ∃ γ : ℝ, 0 < -q * γ ^ 2 + L * γ + K := by
  rcases lt_or_eq_of_le hq with hq | hq
  · refine ⟨L / (2 * q), ?_⟩
    have : -q * (L / (2 * q)) ^ 2 + L * (L / (2 * q)) + K = (L ^ 2 + 4 * q * K) / (4 * q) := by
      field_simp; ring
    rw [this]; positivity
  · subst hq
    have hL : L ≠ 0 := by intro h; subst h; simp at hD
    refine ⟨(1 - K) / L, ?_⟩
    have : -0 * ((1 - K) / L) ^ 2 + L * ((1 - K) / L) + K = 1 := by field_simp; ring
    rw [this]; norm_num

/-- `c³ + c² > 1` forces `c > 40/53`. -/
theorem gt_40_53 {c : ℝ} (hc : 0 ≤ c) (h : 1 < c ^ 3 + c ^ 2) : 40 / 53 < c := by
  by_contra h'
  push_neg at h'
  have h2 : c ^ 2 ≤ (40 / 53) ^ 2 := pow_le_pow_left₀ hc h' 2
  have h3 : c ^ 3 ≤ (40 / 53) ^ 3 := pow_le_pow_left₀ hc h' 3
  norm_num at h2 h3
  linarith

/-- The optimal `β` turns the four-point inequality into a quadratic in `γ` (times `4(1 - c²)`). -/
theorem irr_key (c x γ : ℝ) (hs : 1 - c ^ 2 ≠ 0) :
    4 * (1 - c ^ 2) * (5 / 4 * c ^ 2 + (x + c * γ) ^ 2 +
      ((c - x + c * γ) / 2 + c * (c * (c - x + c * γ) / (2 * (1 - c ^ 2)))) ^ 2 - 2 - γ ^ 2 -
      (c * (c - x + c * γ) / (2 * (1 - c ^ 2))) ^ 2) =
    -(4 * (1 - c ^ 2) ^ 2 - c ^ 2) * γ ^ 2 + (8 * (1 - c ^ 2) * c * x + 2 * c * (c - x)) * γ +
      (4 * (1 - c ^ 2) * (5 / 4 * c ^ 2 + x ^ 2 - 2) + (c - x) ^ 2) := by
  field_simp
  ring

/-- Discriminant identity for the irregular case. -/
theorem irr_disc (c x : ℝ) :
    4 * (16 * (8 * c ^ 2 - 5) * (c ^ 2 - 1)) *
      ((8 * (1 - c ^ 2) * c * x + 2 * c * (c - x)) ^ 2 +
        4 * (4 * (1 - c ^ 2) ^ 2 - c ^ 2) * (4 * (1 - c ^ 2) * (5 / 4 * c ^ 2 + x ^ 2 - 2) + (c - x) ^ 2)) =
    (2 * (16 * (8 * c ^ 2 - 5) * (c ^ 2 - 1)) * x + (-32 * c * (2 * c ^ 2 - 1) * (c ^ 2 - 1))) ^ 2 +
      (-256) * (c ^ 2 - 1) ^ 2 * (40 * (c ^ 2) ^ 2 - 93 * c ^ 2 + 40) * (4 * (1 - c ^ 2) ^ 2 - c ^ 2) := by
  ring

/-- Irregular case, final step.  From the four-point inequality for all `γ, β`
(`x = g_{l-k} = h_{l-k}`), `c ≤ 1/θ` (in fact `40c⁴ - 93c² + 40 ≥ 0`). -/
theorem irregular_final {c x : ℝ} (hc : 3 / 4 ≤ c) (hc2 : c ≤ 2 * (1 - c ^ 2)) (hx : |x| ≤ 1 - c ^ 2)
    (H : ∀ γ β : ℝ, 5 / 4 * c ^ 2 + (x + c * γ) ^ 2 + ((c - x + c * γ) / 2 + c * β) ^ 2 ≤
      2 + γ ^ 2 + β ^ 2) :
    c ^ 3 + c ^ 2 ≤ 1 := by
  by_contra hcon
  push_neg at hcon
  have hc0 : 0 < c := by linarith
  have h4053 := gt_40_53 hc0.le hcon
  have hcc : 9 / 16 ≤ c ^ 2 := by nlinarith
  have hcc2 : c ^ 2 < 5 / 8 - 1 / 1000 := by nlinarith
  have hs : 0 < 1 - c ^ 2 := by linarith
  have hc1 : c < 1 := by nlinarith
  have hxs := abs_le.mp hx
  set Q4 := 4 * (1 - c ^ 2) ^ 2 - c ^ 2 with hQ4
  set L4 := 8 * (1 - c ^ 2) * c * x + 2 * c * (c - x) with hL4
  set K4 := 4 * (1 - c ^ 2) * (5 / 4 * c ^ 2 + x ^ 2 - 2) + (c - x) ^ 2 with hK4
  have hQ : ∀ γ : ℝ, -Q4 * γ ^ 2 + L4 * γ + K4 ≤ 0 := by
    intro γ
    have h := H γ (c * (c - x + c * γ) / (2 * (1 - c ^ 2)))
    have key := irr_key c x γ hs.ne'
    rw [← key]
    apply mul_nonpos_of_nonneg_of_nonpos (by linarith)
    linarith
  have hQ0 : 0 ≤ Q4 := by
    have : Q4 = (2 * (1 - c ^ 2) - c) * (2 * (1 - c ^ 2) + c) := by simp only [hQ4]; ring
    rw [this]; apply mul_nonneg <;> linarith
  have hL : 0 < L4 := by
    have hL' : L4 = 2 * c * ((4 * (1 - c ^ 2) - 1) * x + c) := by simp only [hL4]; ring
    have h41 : 0 ≤ 4 * (1 - c ^ 2) - 1 := by linarith
    have h1 : 0 ≤ (4 * (1 - c ^ 2) - 1) * ((1 - c ^ 2) + x) := mul_nonneg h41 (by linarith)
    have h2 : (4 * (1 - c ^ 2) - 1) * (1 - c ^ 2) ≤ 3 / 4 * (7 / 16) := by
      apply mul_le_mul <;> linarith
    rw [hL']
    apply mul_pos (by linarith)
    nlinarith
  have hD : 0 < L4 ^ 2 + 4 * Q4 * K4 := by
    rcases lt_or_eq_of_le hQ0 with hQp | hQz
    · have hid := irr_disc c x
      rw [← hQ4, ← hL4, ← hK4] at hid
      have hA : 0 < 16 * (8 * c ^ 2 - 5) * (c ^ 2 - 1) := by
        have h1 : 8 * c ^ 2 - 5 < 0 := by linarith
        have h2 : c ^ 2 - 1 < 0 := by linarith
        have := mul_pos_of_neg_of_neg h1 h2
        linarith
      have h40 : 40 * (c ^ 2) ^ 2 - 93 * c ^ 2 + 40 < 0 := by
        have hf : 40 * (c ^ 2) ^ 2 - 93 * c ^ 2 + 40 =
            (40 * c - 40) * (c ^ 3 + c ^ 2 - 1) + c * (40 - 53 * c) := by ring
        rw [hf]
        have : (40 * c - 40) * (c ^ 3 + c ^ 2 - 1) < 0 :=
          mul_neg_of_neg_of_pos (by linarith) (by linarith)
        have : c * (40 - 53 * c) < 0 := mul_neg_of_pos_of_neg hc0 (by linarith)
        linarith
      have hC1 : 0 < (c ^ 2 - 1) ^ 2 := by
        have h2 : c ^ 2 - 1 < 0 := by linarith
        nlinarith [mul_pos_of_neg_of_neg h2 h2]
      have hDpos : 0 < (-256) * (c ^ 2 - 1) ^ 2 * (40 * (c ^ 2) ^ 2 - 93 * c ^ 2 + 40) * Q4 := by
        have h3 : 0 < (c ^ 2 - 1) ^ 2 * (-(40 * (c ^ 2) ^ 2 - 93 * c ^ 2 + 40)) :=
          mul_pos hC1 (by linarith)
        have h4 := mul_pos h3 hQp
        nlinarith
      have hprod : 0 < 4 * (16 * (8 * c ^ 2 - 5) * (c ^ 2 - 1)) * (L4 ^ 2 + 4 * Q4 * K4) := by
        rw [hid]
        have := sq_nonneg (2 * (16 * (8 * c ^ 2 - 5) * (c ^ 2 - 1)) * x +
          (-32 * c * (2 * c ^ 2 - 1) * (c ^ 2 - 1)))
        linarith
      exact pos_of_mul_pos_right hprod (by linarith)
    · rw [← hQz]; simp; positivity
  obtain ⟨γ, hγ⟩ := quad_pos hQ0 hD
  linarith [hQ γ]

/-! ## 4. Coefficient bookkeeping -/

/-- `ℤ[[z]] → ℝ[[z]]`. -/
abbrev toR (A : ℤ⟦X⟧) : ℝ⟦X⟧ := PowerSeries.map (Int.castRingHom ℝ) A

theorem coeff_mul_sparse {R : Type*} [CommSemiring R] (A B : R⟦X⟧) (n : ℕ) (S : Finset ℕ)
    (hS : S ⊆ range (n + 1)) (hA : ∀ i ∈ range (n + 1), i ∉ S → coeff i A = 0) :
    coeff n (A * B) = ∑ i ∈ S, coeff i A * coeff (n - i) B := by
  rw [coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk]
  symm
  apply Finset.sum_subset hS
  intro i hi hiS
  simp [hA i hi hiS]

theorem coeff_toR (A : ℤ⟦X⟧) (i : ℕ) : coeff i (toR A) = ((coeff i A : ℤ) : ℝ) := by
  simp [toR, coeff_map]

/-! ## 5. The core theorem -/

set_option maxHeartbeats 1000000 in
/-- **Core, normalised case** `a_k = 1` (first non-zero coefficient after `a_0 = 1`), `c ≥ 3/4`. -/
theorem core_one (A : ℤ⟦X⟧) (g h : ℝ⟦X⟧) (hg : ContrR g) (hh : ContrR h) (hrel : h = toR A * g)
    {c : ℝ} (hc : coeff 0 g = c) (hc34 : 3 / 4 ≤ c) {k : ℕ} (hk : 1 ≤ k) (hA0 : coeff 0 A = 1)
    (hlow : ∀ i, 1 ≤ i → i < k → coeff i A = 0) (hAk : coeff k A = 1) : c ^ 3 + c ^ 2 ≤ 1 := by
  have hc0 : 0 < c := by linarith
  -- relation at index 0 and k
  have r0 : coeff 0 h = c := by
    rw [hrel, coeff_mul_sparse _ _ 0 {0} (by simp) (by intro i hi hiS; simp at hi hiS; omega)]
    simp [coeff_toR, hA0, hc]
  have rk : coeff k h = coeff k g + c := by
    have hk0 : (0 : ℕ) ∉ ({k} : Finset ℕ) := by simp; omega
    rw [hrel, coeff_mul_sparse _ _ k {0, k} (by intro i hi; simp at hi; simp; omega)
      (by
        intro i hi hiS
        simp only [mem_insert, mem_singleton, not_or] at hiS
        simp only [mem_range] at hi
        rw [coeff_toR, hlow i (by omega) (by omega)]; simp)]
    rw [sum_insert hk0, sum_singleton]
    simp [coeff_toR, hA0, hAk, hc]
  have fg := first_order hg hk
  have fh := first_order hh hk
  rw [hc] at fg
  rw [r0] at fh
  have hs1 := abs_le.mp fh.2
  have ht1 := abs_le.mp fg.2
  have hc2 : c ≤ 2 * (1 - c ^ 2) := by linarith
  have hcs : c ^ 2 < 1 := by nlinarith
  have hc1 : c < 1 := by nlinarith
  have hy00 : 0 ≤ c ^ 2 + c - 1 := by nlinarith
  have h1c : 0 ≤ 1 - c := by linarith
  have h1c' : 0 ≤ 1 + c := by linarith
  have hs2 : 0 ≤ 1 - c ^ 2 := by linarith
  by_cases hreg : ∀ i, k < i → i < 2 * k → coeff i A = 0
  · -- regular case
    have r2 : coeff (2 * k) h = coeff (2 * k) g + coeff k g + ((coeff (2 * k) A : ℤ) : ℝ) * c := by
      have m1 : (0 : ℕ) ∉ ({k, 2 * k} : Finset ℕ) := by simp; omega
      have m2 : k ∉ ({2 * k} : Finset ℕ) := by simp; omega
      rw [hrel, coeff_mul_sparse _ _ (2 * k) {0, k, 2 * k} (by intro i hi; simp at hi; simp; omega)
        (by
          intro i hi hiS
          simp only [mem_insert, mem_singleton, not_or] at hiS
          simp only [mem_range] at hi
          rw [coeff_toR]
          rcases Nat.lt_or_gt_of_ne hiS.2.1 with h1 | h1
          · rw [hlow i (by omega) h1]; simp
          · rw [hreg i h1 (by omega)]; simp)]
      rw [sum_insert m1, sum_insert m2, sum_singleton]
      have e1 : 2 * k - k = k := by omega
      simp [coeff_toR, hA0, hAk, hc, e1]
      ring
    have sg := second_order hg hk hc hc1 (by linarith)
    have sh := second_order hh hk r0 hc1 (by linarith)
    rcases le_or_gt 1 (coeff (2 * k) A) with hb1 | hb1
    · -- y = h_k
      have hbr : (1 : ℝ) ≤ ((coeff (2 * k) A : ℤ) : ℝ) := by exact_mod_cast hb1
      have hdiff : coeff k h ≤ coeff (2 * k) h - coeff (2 * k) g := by
        rw [r2, rk]; nlinarith
      apply regular_final (y := coeff k h) hc0 hc1 (by linarith) hy00
      have e := mul_le_mul_of_nonneg_left hdiff hs2
      have e2 := mul_le_mul_of_nonneg_left sh.1 h1c'
      have e3 := mul_le_mul_of_nonneg_left sg.2 h1c
      rw [rk] at e e2 ⊢
      linear_combination e + e2 + e3
    · -- y = -g_k
      have hbr : ((coeff (2 * k) A : ℤ) : ℝ) ≤ 0 := by exact_mod_cast (show coeff (2 * k) A ≤ 0 by omega)
      have hdiff : -coeff k g ≤ coeff (2 * k) g - coeff (2 * k) h := by
        rw [r2]; nlinarith
      apply regular_final (y := -coeff k g) hc0 hc1 (by linarith) hy00
      have e := mul_le_mul_of_nonneg_left hdiff hs2
      have e2 := mul_le_mul_of_nonneg_left sg.1 h1c'
      have e3 := mul_le_mul_of_nonneg_left sh.2 h1c
      rw [rk] at e3
      linear_combination e + e2 + e3
  · -- irregular case
    push_neg at hreg
    have hex : ∃ i, k < i ∧ i < 2 * k ∧ coeff i A ≠ 0 := by
      obtain ⟨i, h1, h2, h3⟩ := hreg; exact ⟨i, h1, h2, h3⟩
    classical
    obtain ⟨⟨hkl, hl2k, hAl⟩, hlmin'⟩ := (Nat.find_eq_iff hex).mp rfl
    set l := Nat.find hex with hl
    have hlmin : ∀ i, k < i → i < l → coeff i A = 0 := by
      intro i h1 h2
      by_contra h3
      exact hlmin' i h2 ⟨h1, by omega, h3⟩
    obtain ⟨m, hm⟩ : ∃ m, m = l - k := ⟨_, rfl⟩
    have hm1 : 1 ≤ m := by omega
    have hmk : m < k := by omega
    have hlmk : l = m + k := by omega
    -- relations
    have rlow : ∀ j, j < k → coeff j h = coeff j g := by
      intro j hj
      rw [hrel, coeff_mul_sparse _ _ j {0} (by simp)
        (by
          intro i hi hiS
          simp only [mem_singleton] at hiS
          simp only [mem_range] at hi
          rw [coeff_toR, hlow i (by omega) (by omega)]; simp)]
      simp [coeff_toR, hA0]
    have rl : coeff l h = coeff l g + coeff m g + ((coeff l A : ℤ) : ℝ) * c := by
      have m1 : (0 : ℕ) ∉ ({k, l} : Finset ℕ) := by simp; omega
      have m2 : k ∉ ({l} : Finset ℕ) := by simp; omega
      rw [hrel, coeff_mul_sparse _ _ l {0, k, l} (by intro i hi; simp at hi; simp; omega)
        (by
          intro i hi hiS
          simp only [mem_insert, mem_singleton, not_or] at hiS
          simp only [mem_range] at hi
          rw [coeff_toR]
          rcases Nat.lt_or_gt_of_ne hiS.2.1 with h1 | h1
          · rw [hlow i (by omega) h1]; simp
          · rw [hlmin i h1 (by omega)]; simp)]
      rw [sum_insert m1, sum_insert m2, sum_singleton]
      have e1 : l - k = m := by omega
      simp [coeff_toR, hA0, hAk, hc, e1]
      ring
    have hxm : coeff m h = coeff m g := rlow m hmk
    have hkm : coeff (k - m) h = coeff (k - m) g := rlow (k - m) (by omega)
    have fl_g := first_order hg (show 1 ≤ l by omega)
    have fl_h := first_order hh (show 1 ≤ l by omega)
    have fm_g := first_order hg hm1
    rw [hc] at fl_g fm_g
    rw [r0] at fl_h
    have hx : |coeff m g| ≤ 1 - c ^ 2 := fm_g.2
    rcases le_or_gt 2 |coeff l A| with hσ2 | hσ2
    · exfalso
      have a1 := abs_le.mp fl_g.2
      have a2 := abs_le.mp fl_h.2
      have a3 := abs_le.mp hx
      have hσr : (2 : ℝ) ≤ |((coeff l A : ℤ) : ℝ)| := by exact_mod_cast hσ2
      have : |((coeff l A : ℤ) : ℝ)| * c ≤ 3 * (1 - c ^ 2) := by
        have e : ((coeff l A : ℤ) : ℝ) * c = coeff l h - coeff l g - coeff m g := by rw [rl]; ring
        have : |((coeff l A : ℤ) : ℝ) * c| ≤ 3 * (1 - c ^ 2) := by
          rw [e, abs_le]; constructor <;> linarith
        rwa [abs_mul, abs_of_pos hc0] at this
      nlinarith
    · have hσ1 : coeff l A = 1 ∨ coeff l A = -1 := by
        rcases abs_lt.mp hσ2 with ⟨h1, h2⟩
        omega
      -- the two four-point inequalities
      have F : ∀ γ β : ℝ, 5 / 4 * c ^ 2 + (coeff m g + c * γ) ^ 2 +
          ((((coeff l A : ℤ) : ℝ) * c - coeff m g + c * γ) / 2 + c * β) ^ 2 ≤
            2 + γ ^ 2 + β ^ 2 := by
        intro γ β
        have Hh := four_point hh hm1 hmk 1 γ (-1) β
        have Hg := four_point hg hm1 hmk 1 γ 1 (-β)
        rw [← hlmk] at Hh Hg
        rw [r0, hxm, hkm, rk, rl] at Hh
        rw [hc] at Hg
        nlinarith [sq_nonneg ((coeff k g + c) * 1 + coeff (k - m) g * γ + c * (-1) +
            (coeff k g * 1 + coeff (k - m) g * γ + c * 1)),
          sq_nonneg ((coeff l g + coeff m g + ((coeff l A : ℤ) : ℝ) * c) * 1 +
            (coeff k g + c) * γ + coeff m g * (-1) + c * β +
            (coeff l g * 1 + coeff k g * γ + coeff m g * 1 + c * (-β)))]
      rcases hσ1 with h1 | h1
      · have hσr : ((coeff l A : ℤ) : ℝ) = 1 := by exact_mod_cast h1
        apply irregular_final hc34 hc2 hx
        intro γ β
        have := F γ β
        rw [hσr] at this
        linarith
      · have hσr : ((coeff l A : ℤ) : ℝ) = -1 := by exact_mod_cast h1
        apply irregular_final hc34 hc2 (x := -coeff m g) (by rwa [abs_neg])
        intro γ β
        have := F (-γ) (-β)
        rw [hσr] at this
        nlinarith

set_option maxHeartbeats 1000000 in
/-- **Smyth's coefficient core.**  `a ∈ ℤ[[z]]`, `a(0) = 1`, `a ≠ 1`; `g, h` contractions with `h = a g`
and `g(0) = c > 0`.  Then `c³ + c² ≤ 1`. -/
theorem smyth_core (A : ℤ⟦X⟧) (hA0 : coeff 0 A = 1) (hnt : ∃ n, 1 ≤ n ∧ coeff n A ≠ 0)
    (g h : ℝ⟦X⟧) (hg : ContrR g) (hh : ContrR h) (hrel : h = toR A * g) {c : ℝ}
    (hc : coeff 0 g = c) (hc0 : 0 < c) : c ^ 3 + c ^ 2 ≤ 1 := by
  by_cases hc34 : c < 3 / 4
  · nlinarith
  push_neg at hc34
  classical
  set k := Nat.find hnt with hk
  obtain ⟨hk1, hAk⟩ := Nat.find_spec hnt
  rw [← hk] at hk1 hAk
  have hlow : ∀ i, 1 ≤ i → i < k → coeff i A = 0 := by
    intro i h1 h2
    by_contra h3
    exact Nat.find_min hnt (hk ▸ h2) ⟨h1, h3⟩
  have r0 : coeff 0 h = c := by
    rw [hrel, coeff_mul_sparse _ _ 0 {0} (by simp) (by intro i hi hiS; simp at hi hiS; omega)]
    simp [coeff_toR, hA0, hc]
  have rk : coeff k h = coeff k g + ((coeff k A : ℤ) : ℝ) * c := by
    have hk0 : (0 : ℕ) ∉ ({k} : Finset ℕ) := by simp; omega
    rw [hrel, coeff_mul_sparse _ _ k {0, k} (by intro i hi; simp at hi; simp; omega)
      (by
        intro i hi hiS
        simp only [mem_insert, mem_singleton, not_or] at hiS
        simp only [mem_range] at hi
        rw [coeff_toR, hlow i (by omega) (by omega)]; simp)]
    rw [sum_insert hk0, sum_singleton]
    simp [coeff_toR, hA0, hc]
  have fg := first_order hg hk1
  have fh := first_order hh hk1
  rw [hc] at fg
  rw [r0] at fh
  rcases le_or_gt 2 |coeff k A| with h2 | h2
  · exfalso
    have a1 := abs_le.mp fg.2
    have a2 := abs_le.mp fh.2
    have hr : (2 : ℝ) ≤ |((coeff k A : ℤ) : ℝ)| := by exact_mod_cast h2
    have : |((coeff k A : ℤ) : ℝ)| * c ≤ 2 * (1 - c ^ 2) := by
      have e : ((coeff k A : ℤ) : ℝ) * c = coeff k h - coeff k g := by rw [rk]; ring
      have : |((coeff k A : ℤ) : ℝ) * c| ≤ 2 * (1 - c ^ 2) := by
        rw [e, abs_le]; constructor <;> linarith
      rwa [abs_mul, abs_of_pos hc0] at this
    nlinarith
  have h1 : coeff k A = 1 ∨ coeff k A = -1 := by
    rcases abs_lt.mp h2 with ⟨h3, h4⟩; omega
  rcases h1 with h1 | h1
  · exact core_one A g h hg hh hrel hc hc34 hk1 hA0 hlow h1
  · -- swap `g` and `h` using `a⁻¹`
    set B := invOfUnit A 1 with hB
    have hAB : A * B = 1 := mul_invOfUnit A 1 (by rw [← coeff_zero_eq_constantCoeff_apply, hA0]; simp)
    have hB0 : coeff 0 B = 1 := by
      rw [coeff_zero_eq_constantCoeff_apply, hB, constantCoeff_invOfUnit]; simp
    have hrel' : g = toR B * h := by
      rw [hrel, ← mul_assoc, ← map_mul, mul_comm B A, hAB, map_one, one_mul]
    have hBlow : ∀ i, 1 ≤ i → i < k → coeff i B = 0 := by
      intro n h1n h2n
      have e := congrArg (coeff n) hAB
      rw [coeff_mul_sparse _ _ n {0} (by simp)
        (by
          intro i hi hiS
          simp only [mem_singleton] at hiS
          simp only [mem_range] at hi
          exact hlow i (by omega) (by omega))] at e
      simp [hA0, coeff_one] at e
      rw [e]; omega
    have hBk : coeff k B = 1 := by
      have e := congrArg (coeff k) hAB
      have hk0 : (0 : ℕ) ∉ ({k} : Finset ℕ) := by simp; omega
      rw [coeff_mul_sparse _ _ k {0, k} (by intro i hi; simp at hi; simp; omega)
        (by
          intro i hi hiS
          simp only [mem_insert, mem_singleton, not_or] at hiS
          simp only [mem_range] at hi
          exact hlow i (by omega) (by omega))] at e
      rw [sum_insert hk0, sum_singleton] at e
      simp [hA0, h1, hB0, coeff_one] at e
      have : k ≠ 0 := by omega
      simp [this] at e
      linarith
    exact core_one B h g hh hg hrel' r0 hc34 hk1 hB0 hBlow hBk

end

end BoydTeam.T8

#print axioms BoydTeam.T8.smyth_core
