import Mathlib.Analysis.Polynomial.MahlerMeasure

namespace BoydClean

open Polynomial Real

noncomputable section

def countInDisc (p : ℂ[X]) (r : ℝ) : ℕ := Multiset.card (p.roots.filter fun a => ‖a‖ < r)

def onRadius (p : ℂ[X]) (r : ℝ) : ℂ[X] := p.comp (C (r : ℂ) * X)

theorem mahlerMeasure_onRadius (p : ℂ[X]) {r : ℝ} (hr : 0 < r) :
    (onRadius p r).mahlerMeasure = ‖p.leadingCoeff‖ * (p.roots.map fun a => max r ‖a‖).prod := by
  rw [onRadius]
  nth_rw 1 [(IsAlgClosed.splits p).eq_prod_roots]
  rw [mul_comp, C_comp, multiset_prod_comp, mahlerMeasure_mul, mahlerMeasure_const,
    prod_mahlerMeasure_eq_mahlerMeasure_prod, Multiset.map_map, Multiset.map_map]
  congr 2
  apply Multiset.map_congr rfl
  intro a _
  have e : (X - C a).comp (C (r : ℂ) * X) = C (r : ℂ) * X + C (-a) := by
    rw [sub_comp, X_comp, C_comp, map_neg, sub_eq_add_neg]
  simp only [Function.comp_apply, e, mahlerMeasure_C_mul_X_add_C, norm_neg, Complex.norm_real,
    Real.norm_eq_abs, abs_of_pos hr]

theorem prod_max_eq_mul_pow (s : Multiset ℂ) {r₁ r₂ : ℝ} (h₁ : 0 < r₁) (h₁₂ : r₁ ≤ r₂)
    (hs : ∀ a ∈ s, ‖a‖ < r₁ ∨ r₂ < ‖a‖) :
    (s.map fun a => max r₂ ‖a‖).prod =
      (s.map fun a => max r₁ ‖a‖).prod *
        (r₂ / r₁) ^ Multiset.card (s.filter fun a => ‖a‖ < r₁) := by
  induction s using Multiset.induction_on with
  | empty => simp
  | cons a s ih =>
    have ih' := ih fun b hb => hs b (Multiset.mem_cons_of_mem hb)
    simp only [Multiset.map_cons, Multiset.prod_cons]
    rcases hs a (Multiset.mem_cons_self a s) with ha | ha
    · rw [Multiset.filter_cons_of_pos (p := fun b : ℂ => ‖b‖ < r₁) s ha, Multiset.card_cons,
        pow_succ, ih',
        max_eq_left (by linarith), max_eq_left ha.le]
      field_simp
    · rw [Multiset.filter_cons_of_neg (p := fun b : ℂ => ‖b‖ < r₁) s (by linarith), ih',
        max_eq_right ha.le,
        max_eq_right (by linarith)]
      ring

theorem logMahlerMeasure_onRadius_eq {p : ℂ[X]} (hp : p ≠ 0) {r₁ r₂ : ℝ} (h₁ : 0 < r₁)
    (h₁₂ : r₁ < r₂) (hroots : ∀ a ∈ p.roots, ‖a‖ < r₁ ∨ r₂ < ‖a‖) :
    (onRadius p r₂).logMahlerMeasure =
      (onRadius p r₁).logMahlerMeasure + countInDisc p r₁ * log (r₂ / r₁) := by
  have hpos : 0 < (p.roots.map fun a => max r₁ ‖a‖).prod :=
    Multiset.prod_pos fun x hx => by
      obtain ⟨a, _, rfl⟩ := Multiset.mem_map.mp hx
      exact lt_max_of_lt_left h₁
  have hlead : 0 < ‖p.leadingCoeff‖ := norm_pos_iff.mpr (leadingCoeff_ne_zero.mpr hp)
  have hq : 0 < r₂ / r₁ := div_pos (by linarith) h₁
  rw [logMahlerMeasure_eq_log_MahlerMeasure, logMahlerMeasure_eq_log_MahlerMeasure,
    mahlerMeasure_onRadius p (by linarith), mahlerMeasure_onRadius p h₁,
    prod_max_eq_mul_pow _ h₁ h₁₂.le hroots, ← mul_assoc,
    log_mul (by positivity) (by positivity), log_pow, countInDisc]

end

end BoydClean
