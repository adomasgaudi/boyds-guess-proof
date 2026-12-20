import Boyd.LargeDegree.Jet
import Boyd.LargeDegree.Scaled
import Boyd.ScaledEnergy
import Boyd.Nine.Constant
import Boyd.Nine.Weighted

namespace BoydClean.Nine

open Finset PowerSeries
open scoped Polynomial Topology

noncomputable section

def trace (P : ℤ[X]) (i : ℕ) : ℝ :=
  ((rts P).map (fun a => a ^ i)).sum.re

def h (P : ℤ[X]) (r : ℝ) (m i : ℕ) : ℝ :=
  (r ^ i - (r ^ i)⁻¹) * trace P i / m

theorem head_penalty {g : ℝ⟦X⟧} (hg : IsSchur g) {m : ℕ} (hm : 0 < m) :
    |coeff m g| ≤ 1 - (coeff 0 g)^2 -
      (∑ i ∈ range (m - 1), (coeff (i + 1) g)^2) / 2 := by
  have H := LargeDegree.head_cost hg hm
  rw [← Nat.sub_add_cancel hm, sum_range_succ'] at H
  rw [Nat.sub_add_cancel hm] at H
  linarith

theorem mismatch_recurrence {g : ℝ⟦X⟧} (hc : coeff 0 g ≠ 0)
    {m : ℕ} (hm : 0 < m) (H : ℕ → ℝ) (a : ℝ)
    (hlog : ∀ i ∈ range m, logDerivCoeff g (i + 1) =
      (if i + 1 = m then (m : ℝ) * a else 0) - (m : ℝ) * H (i + 1)) :
    coeff 0 g * a = coeff m g + coeff 0 g * H m +
      ∑ i ∈ range (m - 1), H (i + 1) * coeff (m - 1 - i) g := by
  obtain _ | n := m
  · omega
  have hrec := coeff_succ_eq_sum_logDerivCoeff (by simpa only [coeff_zero_eq_constantCoeff_apply]
    using hc) n
  rw [← Nat.cast_succ, sum_congr rfl fun i hi => congrArg (· * coeff (n - i) g) (hlog i hi)] at hrec
  simp only [sub_mul, sum_sub_distrib, ite_mul, zero_mul, Nat.add_right_cancel_iff, sum_ite_eq',
    mem_range, Nat.lt_succ_self, ↓reduceIte, Nat.sub_self, mul_assoc, ← mul_sum] at hrec
  rw [sum_range_succ, Nat.sub_self] at hrec
  have hm' : (n.succ : ℝ) ≠ 0 := by positivity
  simpa using (mul_right_inj' hm').mp (by linarith : (n.succ : ℝ) * (coeff 0 g * a) =
    n.succ * (coeff n.succ g + coeff 0 g * H n.succ + ∑ i ∈ range n, H (i + 1) * coeff (n - i) g))

private def logJet (P : ℤ[X]) (r : ℝ) (i : ℕ) : ℝ :=
  r ^ i * skewTrace P i - (r ^ i - (r ^ i)⁻¹) * ((rts P).map (fun a => a ^ i)).sum.re

private def jetCoeff (P : ℤ[X]) (r : ℝ) (n : ℕ) : ℝ :=
  if _hn : n = 0 then (r ^ P.natDegree)⁻¹
  else (∑ i ∈ range n, logJet P r (i + 1) * jetCoeff P r (n - 1 - i)) / (n : ℝ)
termination_by n
decreasing_by omega

private theorem continuousAt_jetCoeff (P : ℤ[X]) {r : ℝ} (hr : 0 < r) (n : ℕ) :
    ContinuousAt (fun s => jetCoeff P s n) r := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    rw [show (fun s => jetCoeff P s n) = fun s => if _hn : n = 0 then (s ^ P.natDegree)⁻¹ else
      (∑ i ∈ range n, logJet P s (i + 1) * jetCoeff P s (n - 1 - i)) / (n : ℝ) by
        funext s; rw [jetCoeff]]
    split_ifs with hn
    · fun_prop (disch := positivity)
    · exact (tendsto_finsetSum _ fun i _ => (by unfold logJet; fun_prop (disch := positivity) :
        ContinuousAt (fun s => logJet P s (i + 1)) r).mul (ih _ (by omega))).div_const _

theorem scaled_closed {P : ℤ[X]} (hP : NonReciprocalUnit P) {r : ℝ} (hr : 1 < r)
    (hroot : ∀ a ∈ rts P, ‖a‖ ≤ r) :
    ∃ g : ℝ⟦X⟧, IsSchur g ∧ coeff 0 g = (r ^ P.natDegree)⁻¹ ∧
      ∀ n : ℕ, 1 ≤ n → logDerivCoeff g n = r ^ n * skewTrace P n -
        (r ^ n - (r ^ n)⁻¹) * ((rts P).map (fun a => a ^ n)).sum.re := by
  let g (s : ℝ) : ℝ⟦X⟧ := PowerSeries.mk (jetCoeff P s)
  have hr0 : 0 < r := zero_lt_one.trans hr
  have hc (s : ℝ) : coeff 0 (g s) = (s ^ P.natDegree)⁻¹ := by simp [g, jetCoeff]
  have hQ (s : ℝ) : eulerDeriv (g s) =
      PowerSeries.mk (fun n => if n = 0 then 0 else logJet P s n) * g s := by
    ext (_ | n)
    · simp [coeff_eulerDeriv]
    rw [coeff_eulerDeriv, coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk,
      sum_range_succ']
    simp only [g, coeff_mk, ite_true, zero_mul, add_zero, Nat.add_one_ne_zero, ite_false,
      Nat.succ_sub_succ_eq_sub]
    rw [jetCoeff, dite_eq_right (Nat.succ_ne_zero _)]
    field_simp
    simp only [Nat.add_sub_cancel]
  have hlog (s : ℝ) (hs : 0 < s) (n : ℕ) (hn : 1 ≤ n) : logDerivCoeff (g s) n = logJet P s n := by
    rw [logDerivCoeff, hQ, mul_assoc, PowerSeries.mul_inv_cancel _ (by
      rw [← coeff_zero_eq_constantCoeff_apply, hc]; positivity), mul_one]
    simp [show n ≠ 0 by omega]
  refine ⟨g r, fun N p => ?_, hc r, hlog r hr0⟩
  have hcont : ContinuousAt (fun s => ∑ j ∈ range N, coeff j (g s * p) ^ 2) r :=
    tendsto_finsetSum _ fun j _ => (show ContinuousAt (fun s => coeff j (g s * p)) r by
      simp only [coeff_mul, g, coeff_mk]
      exact tendsto_finsetSum _ fun i _ => (continuousAt_jetCoeff P hr0 i.1).mul continuousAt_const).pow 2
  refine le_of_tendsto (hcont.continuousWithinAt (s := Set.Ioi r)) ?_
  filter_upwards [self_mem_nhdsWithin] with s (hs : r < s)
  obtain ⟨f, hf, h0, hl⟩ := LargeDegree.scaled hP (hr.trans hs) fun z hz => (hroot z hz).trans_lt hs
  have hs0 := hr0.trans hs
  have hgf : g s = f := eq_of_logDerivCoeff_eq
    (by rw [← coeff_zero_eq_constantCoeff_apply, hc]; positivity)
    (by rw [← coeff_zero_eq_constantCoeff_apply, ← coeff_zero_eq_constantCoeff_apply, hc, h0])
    fun n hn => by rw [hlog s hs0 n hn, hl n hn]; rfl
  exact hgf ▸ hf N p
