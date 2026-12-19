import GodelMonodromy.BoydClean.LargeDegree.Jet
import GodelMonodromy.BoydClean.LargeDegree.Scaled
import GodelMonodromy.BoydClean.ScaledEnergy
import Mathlib.Analysis.Convex.Deriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp

namespace BoydClean.Nine

open Finset PowerSeries
open scoped Polynomial Topology

noncomputable section

def x (m i : ℕ) : ℝ := (i : ℝ) / m

def trace (P : ℤ[X]) (i : ℕ) : ℝ :=
  ((rts P).map (fun a => a ^ i)).sum.re

def h (P : ℤ[X]) (r : ℝ) (m i : ℕ) : ℝ :=
  (r ^ i - (r ^ i)⁻¹) * trace P i / m

def sinhc (v : ℝ) : ℝ := if v = 0 then 1 else Real.sinh v / v

def energySq (C u : ℝ) : ℝ :=
  8 * C ^ 2 * (C * u) * Real.exp (4 * (C * u)) * sinhc (C * u) ^ 2

private theorem sinhc_nonneg (v : ℝ) (hv : 0 < v) : 0 ≤ sinhc v := by
  rw [sinhc, ite_eq_right hv.ne']
  exact div_nonneg (Real.sinh_nonneg_iff.mpr hv.le) hv.le

theorem sinhc_mono_of_pos {v w : ℝ} (hv : 0 < v) (hvw : v ≤ w) :
    sinhc v ≤ sinhc w := by
  have hw := hv.trans_le hvw
  have hconv : ConvexOn ℝ (Set.Ici 0) Real.sinh := by
    apply MonotoneOn.convexOn_of_deriv (convex_Ici (0 : ℝ))
      Real.continuous_sinh.continuousOn Real.differentiable_sinh.differentiableOn
    rw [Real.deriv_sinh]
    intro a ha b hb hab
    have ha' : 0 ≤ a := Set.mem_Ici.mp (interior_subset ha)
    have hb' : 0 ≤ b := Set.mem_Ici.mp (interior_subset hb)
    exact Real.cosh_le_cosh.mpr (by simpa [abs_of_nonneg ha', abs_of_nonneg hb'] using hab)
  have hs := hconv.slope_mono (x := 0) (Set.mem_Ici.mpr le_rfl)
    (show v ∈ Set.Ici 0 \ {0} from ⟨hv.le, hv.ne'⟩)
    (show w ∈ Set.Ici 0 \ {0} from ⟨hw.le, hw.ne'⟩) hvw
  simpa [sinhc, hv.ne', hw.ne', slope_def_field, Real.sinh_zero] using hs

/-- Express the mismatch error in terms of the normalized ordinary trace. -/
theorem abs_error_eq {P : ℤ[X]} {C : ℝ} (hC : 0 < C) (hd : 0 < P.natDegree)
    {m : ℕ} (hm : 0 < m) :
    |h P (Real.exp (C / P.natDegree)) m m| =
      2 * C * sinhc (C * ((m : ℝ) / P.natDegree)) *
        (|trace P m| / P.natDegree) := by
  have hd' : 0 < (P.natDegree : ℝ) := by exact_mod_cast hd
  have hm' : 0 < (m : ℝ) := by exact_mod_cast hm
  let v := C * ((m : ℝ) / P.natDegree)
  have hv : 0 < v := by dsimp [v]; positivity
  have hv' : (m : ℝ) * (C / P.natDegree) = v := by dsimp [v]; ring
  change |h P (Real.exp (C / P.natDegree)) m m| = 2 * C * sinhc v * _
  have he : Real.exp v - (Real.exp v)⁻¹ = 2 * Real.sinh v := by
    rw [Real.sinh_eq, Real.exp_neg]
    ring
  rw [h, ← Real.exp_nat_mul, hv', he, abs_div, abs_mul,
    abs_of_nonneg (by positivity : 0 ≤ 2 * Real.sinh v), abs_of_pos hm',
    sinhc, ite_eq_right hv.ne']
  dsimp only [v]
  field_simp [hd'.ne', hm'.ne', hC.ne']

/-- Equation (1), with positive indices written as successors. -/
theorem scaled_prefix_energy {P : ℤ[X]} (hP : NonReciprocalUnit P)
    {C : ℝ} (hC : 0 < C) (m : ℕ) (hm : 0 < m)
    (hroot : ∀ a ∈ rts P, ‖a‖ < Real.exp (C / P.natDegree)) :
    ∑ i ∈ range m, h P (Real.exp (C / P.natDegree)) m (i + 1) ^ 2 /
      x m (i + 1) ^ 3 ≤ energySq C ((m : ℝ) / P.natDegree) := by
  let d : ℝ := P.natDegree
  let a := C / d
  let r := Real.exp a
  have hd : 0 < d := by
    change 0 < (P.natDegree : ℝ)
    exact_mod_cast hP.admissible.natDegree_pos
  have hm' : 0 < (m : ℝ) := by exact_mod_cast hm
  have ha : 0 < a := div_pos hC hd
  have hr : 1 < r := Real.one_lt_exp_iff.mpr ha
  let A (i : ℕ) : ℝ := (trace P i / (r ^ i) ^ 2) ^ 2 / i
  let M (v : ℝ) : ℝ := 4 * (m : ℝ) * a ^ 2 * Real.exp (4 * v) * sinhc v ^ 2
  have hA : ∑ i ∈ range m, A (i + 1) ≤ 2 * d ^ 2 * a := by
    have he := scaled_energy hP hr hroot m
    have e : Icc 1 m = Ico 1 (m + 1) := by ext; simp
    rw [e, sum_Ico_eq_sum_range] at he
    simpa only [Nat.add_sub_cancel, Nat.add_comm 1, A, trace, r, Real.log_exp] using he
  change ∑ i ∈ range m, h P r m (i + 1) ^ 2 / x m (i + 1) ^ 3 ≤ _
  calc
    _ ≤ M ((m : ℝ) * a) * ∑ i ∈ range m, A (i + 1) := by
      rw [mul_sum]
      apply sum_le_sum
      intro k hk
      let i := k + 1
      have hi : 0 < (i : ℝ) := by exact_mod_cast (show 0 < i by omega)
      have him : (i : ℝ) ≤ m := by exact_mod_cast (show i ≤ m from mem_range.mp hk)
      have hiv : 0 < (i : ℝ) * a := mul_pos hi ha
      have hvm : (i : ℝ) * a ≤ (m : ℝ) * a := mul_le_mul_of_nonneg_right him ha.le
      change h P r m i ^ 2 / x m i ^ 3 ≤ M ((m : ℝ) * a) * A i
      calc
        _ = M ((i : ℝ) * a) * A i := by
          have hpow : r ^ i = Real.exp ((i : ℝ) * a) := Real.exp_nat_mul a i |>.symm
          have h4 : Real.exp (4 * ((i : ℝ) * a)) = (r ^ i) ^ 4 := by
            rw [hpow, ← Real.exp_nat_mul]
            norm_num
          have hdiff : r ^ i - (r ^ i)⁻¹ = 2 * Real.sinh ((i : ℝ) * a) := by
            rw [hpow, Real.sinh_eq, Real.exp_neg]
            ring
          simp only [h, x, M, A, sinhc, ite_eq_right hiv.ne', h4, hdiff]
          have hr0 : r ^ i ≠ 0 := (pow_pos (zero_lt_one.trans hr) _).ne'
          field_simp [hm'.ne', hi.ne', ha.ne', hr0]
          ring
        _ ≤ _ := by
          have hexp : Real.exp (4 * ((i : ℝ) * a)) ≤ Real.exp (4 * ((m : ℝ) * a)) :=
            Real.exp_le_exp.mpr (by linarith)
          have hs := pow_le_pow_left₀ (sinhc_nonneg _ hiv) (sinhc_mono_of_pos hiv hvm) 2
          apply mul_le_mul_of_nonneg_right _ (by dsimp only [A]; positivity)
          exact mul_le_mul
            (mul_le_mul_of_nonneg_left hexp (by positivity)) hs
            (sq_nonneg _) (by positivity)
    _ ≤ M ((m : ℝ) * a) * (2 * d ^ 2 * a) :=
      mul_le_mul_of_nonneg_left hA (by dsimp only [M]; positivity)
    _ = _ := by
      have e : (m : ℝ) * a = C * ((m : ℝ) / d) := by dsimp [a]; ring
      dsimp only [M]
      rw [e, energySq]
      change _ = 8 * C ^ 2 * (C * ((m : ℝ) / d)) * _ * _
      dsimp only [a]
      field_simp [hd.ne']
      ring

/-- The contribution of the last index to (1) is the square of its error. -/
theorem energy_tail {m : ℕ} (hm : 0 < m) (H : ℕ → ℝ) (E : ℝ)
    (he : ∑ i ∈ range m, H (i + 1) ^ 2 / x m (i + 1) ^ 3 ≤ E) :
    ∑ i ∈ range (m - 1), H (i + 1) ^ 2 / x m (i + 1) ^ 3 ≤ E - |H m| ^ 2 := by
  have en : m - 1 + 1 = m := by omega
  have hm' : (m : ℝ) ≠ 0 := by exact_mod_cast hm.ne'
  have hr := sum_range_succ (fun i => H (i + 1) ^ 2 / x m (i + 1) ^ 3) (m - 1)
  rw [en, x, div_self hm', one_pow, div_one] at hr
  rw [hr] at he
  rw [sq_abs]
  linarith

/-- Equation (3), using the existing Schur head bound with the constant term separated. -/
theorem head_penalty {g : ℝ⟦X⟧} (hg : IsSchur g) {m : ℕ} (hm : 0 < m) :
    |coeff m g| ≤ 1 - (coeff 0 g)^2 -
      (∑ i ∈ range (m - 1), (coeff (i + 1) g)^2) / 2 := by
  have e : m - 1 + 1 = m := by omega
  have H := LargeDegree.head_cost hg hm
  rw [← e, sum_range_succ'] at H
  rw [e] at H
  linarith

/-- Equation (2) at the mismatch index, for a general scaled logarithmic jet. -/
theorem mismatch_recurrence {g : ℝ⟦X⟧} (hc : coeff 0 g ≠ 0)
    {m : ℕ} (hm : 0 < m) (H : ℕ → ℝ) (a : ℝ)
    (hlog : ∀ i ∈ range m, logDerivCoeff g (i + 1) =
      (if i + 1 = m then (m : ℝ) * a else 0) - (m : ℝ) * H (i + 1)) :
    coeff 0 g * a = coeff m g + coeff 0 g * H m +
      ∑ i ∈ range (m - 1), H (i + 1) * coeff (m - 1 - i) g := by
  obtain _ | n := m
  · omega
  have hrec := coeff_succ_eq_sum_logDerivCoeff
    (by simpa only [coeff_zero_eq_constantCoeff_apply] using hc) n
  rw [← Nat.cast_succ] at hrec
  rw [sum_congr rfl (fun i hi => congrArg (fun z => z * coeff (n-i) g) (hlog i hi))] at hrec
  simp only [sub_mul, sum_sub_distrib, ite_mul, zero_mul, Nat.add_right_cancel_iff,
    sum_ite_eq', mem_range, Nat.lt_succ_self, ↓reduceIte, Nat.sub_self] at hrec
  simp only [mul_assoc, ← mul_sum] at hrec
  rw [sum_range_succ, Nat.sub_self] at hrec
  have hm' : 0 < (n.succ : ℝ) := by positivity
  have he : (n.succ : ℝ) * (coeff 0 g * a) =
      (n.succ : ℝ) * (coeff n.succ g + coeff 0 g * H n.succ +
        ∑ i ∈ range n, H (i + 1) * coeff (n - i) g) := by linarith
  simpa using (mul_right_inj' hm'.ne').mp he

/-- The auxiliary error series has zero constant coefficient. -/
def errorSeries (H : ℕ → ℝ) : ℝ⟦X⟧ :=
  PowerSeries.mk (fun i => if i = 0 then 0 else H i)

/-- The below-mismatch part of (2). -/
theorem prefix_recurrence {g : ℝ⟦X⟧} (hc : coeff 0 g ≠ 0)
    {m : ℕ} (hm : 0 < m) (H : ℕ → ℝ) {j : ℕ} (hj : 0 < j) (hjm : j < m)
    (hlog : ∀ i, 0 < i → i < m → logDerivCoeff g i = -(m : ℝ) * H i) :
    x m j * coeff j g = -coeff j (g * errorSeries H) := by
  obtain _ | n := j
  · omega
  have hrec := coeff_succ_eq_sum_logDerivCoeff
    (by simpa only [coeff_zero_eq_constantCoeff_apply] using hc) n
  rw [← Nat.cast_succ] at hrec
  rw [sum_congr rfl (fun i hi => congrArg (fun z => z * coeff (n-i) g)
    (hlog (i+1) (by omega) (by have := mem_range.mp hi; omega)))] at hrec
  simp only [mul_assoc, ← mul_sum] at hrec
  rw [mul_comm g, coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk, sum_range_succ']
  simp only [errorSeries, coeff_mk, ite_true, zero_mul, add_zero, Nat.add_one_ne_zero,
    ite_false, Nat.succ_sub_succ_eq_sub]
  have hm' : (m : ℝ) ≠ 0 := by exact_mod_cast hm.ne'
  unfold x
  field_simp
  simpa only [neg_mul] using hrec

/-- Equation (4) follows by testing the Schur contraction on the error series. -/
theorem prefix_contraction {g : ℝ⟦X⟧} (hg : IsSchur g) (hc : coeff 0 g ≠ 0)
    {m : ℕ} (hm : 0 < m) (H : ℕ → ℝ) {N : ℕ} (hN : N < m)
    (hlog : ∀ i, 0 < i → i < m → logDerivCoeff g i = -(m : ℝ) * H i) :
    ∑ i ∈ range N, x m (i + 1) ^ 2 * (coeff (i + 1) g)^2 ≤
      ∑ i ∈ range N, (H (i + 1)) ^ 2 := by
  have htest := hg (N + 1) (errorSeries H)
  rw [sum_range_succ', sum_range_succ'] at htest
  have hz : coeff 0 (errorSeries H) = 0 := by simp [errorSeries]
  have hzp : coeff 0 (g * errorSeries H) = 0 := by
    have hz' : constantCoeff (errorSeries H) = 0 := by simpa only
      [coeff_zero_eq_constantCoeff_apply] using hz
    rw [coeff_zero_eq_constantCoeff_apply, map_mul, hz', mul_zero]
  simp only [hz, hzp, zero_pow (by decide : (2 : ℕ) ≠ 0), add_zero] at htest
  refine le_trans (le_of_eq ?_) (htest.trans (le_of_eq ?_))
  · apply sum_congr rfl
    intro i hi
    rw [← mul_pow, prefix_recurrence hc hm H (by omega)
      (by have := mem_range.mp hi; omega) hlog, neg_sq]
  · apply sum_congr rfl
    intro i _
    simp [errorSeries]

private def logJet (P : ℤ[X]) (r : ℝ) (i : ℕ) : ℝ :=
  r ^ i * skewTrace P i -
    (r ^ i - (r ^ i)⁻¹) * ((rts P).map (fun a => a ^ i)).sum.re

/-- The Euler differential equation determines the coefficients successively. -/
private def jetCoeff (P : ℤ[X]) (r : ℝ) (n : ℕ) : ℝ :=
  if _hn : n = 0 then (r ^ P.natDegree)⁻¹
  else (∑ i ∈ range n, logJet P r (i + 1) * jetCoeff P r (n - 1 - i)) / (n : ℝ)
termination_by n
decreasing_by omega

private theorem continuousAt_logJet (P : ℤ[X]) {r : ℝ} (hr : 0 < r) (i : ℕ) :
    ContinuousAt (fun s => logJet P s i) r := by
  unfold logJet
  fun_prop (disch := positivity)

private theorem continuousAt_jetCoeff (P : ℤ[X]) {r : ℝ} (hr : 0 < r) (n : ℕ) :
    ContinuousAt (fun s => jetCoeff P s n) r := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    by_cases hn : n = 0
    · subst n
      have e : (fun s : ℝ => jetCoeff P s 0) = fun s => (s ^ P.natDegree)⁻¹ := by
        funext s
        rw [jetCoeff, dite_eq_left rfl]
      rw [e]
      fun_prop (disch := positivity)
    · have e : (fun s : ℝ => jetCoeff P s n) =
          fun s => (∑ i ∈ range n, logJet P s (i + 1) * jetCoeff P s (n - 1 - i)) / (n : ℝ) := by
        funext s
        rw [jetCoeff, dite_eq_right hn]
      rw [e]
      apply ContinuousAt.div_const
      exact tendsto_finsetSum _ (fun i _ =>
        (continuousAt_logJet P hr (i + 1)).mul (ih _ (by omega)))

private theorem eq_jetCoeff {P : ℤ[X]} {r : ℝ} (hr : 0 < r)
    {g : ℝ⟦X⟧} (hc : coeff 0 g = (r ^ P.natDegree)⁻¹)
    (hlog : ∀ i, 1 ≤ i → logDerivCoeff g i = logJet P r i) (n : ℕ) :
    coeff n g = jetCoeff P r n := by
  have hc' : constantCoeff g ≠ 0 := by
    rw [← coeff_zero_eq_constantCoeff_apply, hc]
    positivity
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    obtain _ | n := n
    · rw [jetCoeff, dite_eq_left rfl, hc]
    · rw [jetCoeff, dite_eq_right (Nat.succ_ne_zero _)]
      have hn : (n.succ : ℝ) ≠ 0 := by positivity
      apply (eq_div_iff hn).mpr
      rw [mul_comm, Nat.cast_succ, coeff_succ_eq_sum_logDerivCoeff hc']
      apply sum_congr rfl
      intro i hi
      rw [hlog (i + 1) (by omega), ih (n - i) (by omega)]
      rfl

/-- The finite Schur tests hold at the boundary radius by coefficientwise
limits from larger radii. -/
theorem scaled_closed {P : ℤ[X]} (hP : NonReciprocalUnit P) {r : ℝ} (hr : 1 < r)
    (hroot : ∀ a ∈ rts P, ‖a‖ ≤ r) :
    ∃ g : ℝ⟦X⟧, IsSchur g ∧ coeff 0 g = (r ^ P.natDegree)⁻¹ ∧
      ∀ n : ℕ, 1 ≤ n → logDerivCoeff g n = r ^ n * skewTrace P n -
        (r ^ n - (r ^ n)⁻¹) * ((rts P).map (fun a => a ^ n)).sum.re := by
  let g (s : ℝ) : ℝ⟦X⟧ := PowerSeries.mk (jetCoeff P s)
  have hr0 : 0 < r := zero_lt_one.trans hr
  have hc (s : ℝ) : coeff 0 (g s) = (s ^ P.natDegree)⁻¹ := by
    rw [show g s = PowerSeries.mk (jetCoeff P s) from rfl, coeff_mk, jetCoeff, dite_eq_left rfl]
  have hg (s : ℝ) (hs : r < s) : IsSchur (g s) := by
    obtain ⟨f, hf, h0, hl⟩ := LargeDegree.scaled hP (hr.trans hs)
      (fun z hz => (hroot z hz).trans_lt hs)
    have he : f = g s := PowerSeries.ext fun n => by
      rw [show g s = PowerSeries.mk (jetCoeff P s) from rfl, coeff_mk]
      exact eq_jetCoeff (hr0.trans hs) h0 hl n
    exact he ▸ hf
  have hcont (p : ℝ⟦X⟧) (n : ℕ) :
      ContinuousAt (fun s => coeff n (g s * p)) r := by
    simp only [coeff_mul, g, coeff_mk]
    exact tendsto_finsetSum _ (fun (i : ℕ × ℕ) _ =>
      (continuousAt_jetCoeff P hr0 i.1).mul continuousAt_const)
  refine ⟨g r, ?_, hc r, ?_⟩
  · intro N p
    have hsum : ContinuousAt (fun s => ∑ j ∈ range N, (coeff j (g s * p)) ^ 2) r :=
      tendsto_finsetSum _ (fun j _ => (hcont p j).pow _)
    exact le_of_tendsto
      (hsum.continuousWithinAt (s := Set.Ioi r)) <| by
        filter_upwards [self_mem_nhdsWithin] with s hs
        exact hg s hs N p
  · let Q : ℝ⟦X⟧ := PowerSeries.mk (fun n => if n = 0 then 0 else logJet P r n)
    have hQ : eulerDeriv (g r) = Q * g r := by
      apply PowerSeries.ext
      intro i
      rw [coeff_eulerDeriv, coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk]
      obtain _ | n := i
      · simp [Q]
      · rw [sum_range_succ']
        simp only [Q, g, coeff_mk, ite_true, zero_mul, add_zero, Nat.add_one_ne_zero,
          ite_false, Nat.succ_sub_succ_eq_sub]
        rw [jetCoeff, dite_eq_right (Nat.succ_ne_zero _)]
        have hn : (n.succ : ℝ) ≠ 0 := by positivity
        field_simp [hn]
        simp only [Nat.add_sub_cancel]
    have hcn : constantCoeff (g r) ≠ 0 := by
      rw [← coeff_zero_eq_constantCoeff_apply, hc]
      positivity
    intro n hn
    rw [logDerivCoeff, hQ, mul_assoc, PowerSeries.mul_inv_cancel _ hcn, mul_one]
    simp [Q, show n ≠ 0 by omega, logJet]

/-- The first mismatch, the head penalty and all proper prefix contractions
for the same bounded quotient at radius `exp (C / d)`. -/
theorem scaled_jet_closed {P : ℤ[X]} (hP : NonReciprocalUnit P)
    {C : ℝ} (hC : 0 < C) (hroot : ∀ a ∈ rts P, ‖a‖ ≤ Real.exp (C / P.natDegree)) :
    let m := firstIndex P
    let r := Real.exp (C / P.natDegree)
    let c := Real.exp (-C)
    let H := h P r m
    let Z := skewTrace P m / (m : ℝ)
    1 ≤ |Z| ∧ ∃ g : ℝ⟦X⟧, coeff 0 g = c ∧
      c * (Real.exp (C * ((m : ℝ) / P.natDegree)) * Z) =
        coeff m g + c * H m +
          ∑ i ∈ range (m - 1), H (i + 1) * coeff (m - 1 - i) g ∧
      |coeff m g| ≤ 1 - c ^ 2 -
        (∑ i ∈ range (m - 1), (coeff (i + 1) g) ^ 2) / 2 ∧
      ∀ N < m, ∑ i ∈ range N, x m (i + 1) ^ 2 * (coeff (i + 1) g) ^ 2 ≤
        ∑ i ∈ range N, H (i + 1) ^ 2 := by
  let m := firstIndex P
  let d : ℝ := P.natDegree
  let r := Real.exp (C / d)
  let c := Real.exp (-C)
  let H := h P r m
  let Z := skewTrace P m / (m : ℝ)
  let a := Real.exp (C * ((m : ℝ) / d)) * Z
  change 1 ≤ |Z| ∧ ∃ g : ℝ⟦X⟧, coeff 0 g = c ∧
    c * a = coeff m g + c * H m +
      ∑ i ∈ range (m - 1), H (i + 1) * coeff (m - 1 - i) g ∧
    |coeff m g| ≤ 1 - c ^ 2 -
      (∑ i ∈ range (m - 1), (coeff (i + 1) g) ^ 2) / 2 ∧
    ∀ N < m, ∑ i ∈ range N, x m (i + 1) ^ 2 * (coeff (i + 1) g) ^ 2 ≤
      ∑ i ∈ range N, H (i + 1) ^ 2
  have hd : 0 < d := by
    change 0 < (P.natDegree : ℝ)
    exact_mod_cast hP.admissible.natDegree_pos
  have hm : 0 < m := hP.one_le_firstIndex
  have hm' : 0 < (m : ℝ) := by exact_mod_cast hm
  have hr : 1 < r := Real.one_lt_exp_iff.mpr (div_pos hC hd)
  have hz : 1 ≤ |Z| := by
    unfold Z
    rw [abs_div, abs_of_pos hm', le_div_iff₀ hm', one_mul]
    exact firstIndex_le_abs_skewTrace hP.monic hP.unit hP.notReciprocal
  obtain ⟨g, hg, hc, hlog⟩ := scaled_closed hP hr hroot
  have hcd : (r ^ P.natDegree)⁻¹ = c := by
    unfold r c
    rw [← Real.exp_nat_mul, show (P.natDegree : ℝ) = d from rfl, mul_div_cancel₀ _ hd.ne',
      Real.exp_neg]
  rw [hcd] at hc
  have hcn : coeff 0 g ≠ 0 := by rw [hc]; exact (Real.exp_pos _).ne'
  have ha : (m : ℝ) * a = r ^ m * skewTrace P m := by
    unfold a Z r
    rw [← Real.exp_nat_mul, show C * ((m : ℝ) / d) = (m : ℝ) * (C / d) by ring]
    field_simp [hm'.ne']
  have hHi (i : ℕ) : (m : ℝ) * H i = (r ^ i - (r ^ i)⁻¹) * trace P i := by
    unfold H h
    field_simp [hm'.ne']
  refine ⟨hz, g, hc, ?_, ?_, ?_⟩
  · have hlast := mismatch_recurrence hcn hm H a (by
      intro i hi
      have hi' := mem_range.mp hi
      rw [hlog (i + 1) (by omega), hHi]
      change r ^ (i + 1) * skewTrace P (i + 1) - _ = _
      by_cases he : i + 1 = m
      · simp only [he, ite_eq_left, ha, trace]
      · rw [ite_eq_right he, skewTrace_of_lt hP.one_le_firstIndex
          (show i + 1 < firstIndex P by change i + 1 < m; omega), mul_zero]
        rfl)
    simpa only [hc] using hlast
  · simpa only [hc] using head_penalty hg hm
  · intro N hN
    apply prefix_contraction hg hcn hm H hN
    intro i hi him
    rw [hlog i hi, neg_mul, hHi, skewTrace_of_lt hP.one_le_firstIndex him, mul_zero, zero_sub]
    rfl

/-- The first mismatch, the head penalty and all proper prefix contractions
for the same bounded quotient at radius `exp (C / d)`. -/
theorem scaled_jet {P : ℤ[X]} (hP : NonReciprocalUnit P)
    {C : ℝ} (hC : 0 < C) (hroot : ∀ a ∈ rts P, ‖a‖ < Real.exp (C / P.natDegree)) :
    let m := firstIndex P
    let r := Real.exp (C / P.natDegree)
    let c := Real.exp (-C)
    let H := h P r m
    let Z := skewTrace P m / (m : ℝ)
    1 ≤ |Z| ∧ ∃ g : ℝ⟦X⟧, coeff 0 g = c ∧
      c * (Real.exp (C * ((m : ℝ) / P.natDegree)) * Z) =
        coeff m g + c * H m +
          ∑ i ∈ range (m - 1), H (i + 1) * coeff (m - 1 - i) g ∧
      |coeff m g| ≤ 1 - c ^ 2 -
        (∑ i ∈ range (m - 1), (coeff (i + 1) g) ^ 2) / 2 ∧
      ∀ N < m, ∑ i ∈ range N, x m (i + 1) ^ 2 * (coeff (i + 1) g) ^ 2 ≤
        ∑ i ∈ range N, H (i + 1) ^ 2 :=
  scaled_jet_closed hP hC (fun a ha => (hroot a ha).le)

/-- Equation (1) also holds when some root has modulus exactly the radius. -/
theorem scaled_prefix_energy_closed {P : ℤ[X]} (hP : NonReciprocalUnit P)
    {C : ℝ} (hC : 0 < C) (m : ℕ) (hm : 0 < m)
    (hroot : ∀ a ∈ rts P, ‖a‖ ≤ Real.exp (C / P.natDegree)) :
    ∑ i ∈ range m, h P (Real.exp (C / P.natDegree)) m (i + 1) ^ 2 /
      x m (i + 1) ^ 3 ≤ energySq C ((m : ℝ) / P.natDegree) := by
  let d : ℝ := P.natDegree
  let u := (m : ℝ) / d
  have hd : 0 < d := by
    change 0 < (P.natDegree : ℝ)
    exact_mod_cast hP.admissible.natDegree_pos
  have hu : 0 < u := by dsimp [u]; positivity
  let F (c : ℝ) :=
    ∑ i ∈ range m, h P (Real.exp (c / d)) m (i + 1) ^ 2 / x m (i + 1) ^ 3
  let G (c : ℝ) := 8 * c ^ 2 * (c * u) * Real.exp (4 * (c * u)) *
    (Real.sinh (c * u) / (c * u)) ^ 2
  have hF : Continuous F := by
    apply continuous_finsetSum
    intro i _
    unfold h
    have he : Continuous (fun c : ℝ => Real.exp (c / d) ^ (i + 1)) := by fun_prop
    have hi : Continuous (fun c : ℝ => (Real.exp (c / d) ^ (i + 1))⁻¹) :=
      he.inv₀ (fun c => (pow_pos (Real.exp_pos _) _).ne')
    fun_prop
  have hG : ContinuousAt G C := by
    unfold G
    fun_prop (disch := positivity)
  have hGeq (c : ℝ) (hc : 0 < c) : G c = energySq c u := by
    simp [G, energySq, sinhc, (mul_pos hc hu).ne']
  change F C ≤ energySq C u
  rw [← hGeq C hC]
  apply le_of_tendsto_of_tendsto
    (hF.continuousAt.continuousWithinAt (s := Set.Ioi C))
    (hG.continuousWithinAt (s := Set.Ioi C))
  filter_upwards [self_mem_nhdsWithin] with c hc
  have hc' : C < c := hc
  have hc0 := hC.trans hc'
  rw [hGeq c hc0]
  exact scaled_prefix_energy hP hc0 m hm (fun z hz =>
    (hroot z hz).trans_lt (Real.exp_lt_exp.mpr ((div_lt_div_iff_of_pos_right hd).mpr hc')))

#print axioms scaled_prefix_energy
#print axioms scaled_prefix_energy_closed
#print axioms abs_error_eq
#print axioms energy_tail
#print axioms head_penalty
#print axioms prefix_recurrence
#print axioms prefix_contraction
#print axioms scaled_closed
#print axioms scaled_jet_closed
#print axioms scaled_jet

end

end BoydClean.Nine
