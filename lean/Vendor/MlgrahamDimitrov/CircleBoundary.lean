-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/CircleBoundary.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36; all other comments removed (kept in a separate archive).
import Mathlib
import Vendor.MlgrahamDimitrov.BoundaryProfile

open Complex Real

namespace LeanEval.CircleBoundary

noncomputable def red (x : ℝ) : ℝ := toIocMod Real.two_pi_pos (-π) x

theorem red_mem (x : ℝ) : red x ∈ Set.Ioc (-π) π := by
  have h := toIocMod_mem_Ioc Real.two_pi_pos (-π) x
  rwa [show -π + 2 * π = π by ring] at h

theorem red_lt (x : ℝ) : -π < red x := (red_mem x).1
theorem red_le (x : ℝ) : red x ≤ π := (red_mem x).2

theorem exp_red (x : ℝ) :
    Complex.exp (((red x : ℝ)) * Complex.I) = Complex.exp ((x : ℝ) * Complex.I) := by
  have hdiff : red x - x = -(toIocDiv Real.two_pi_pos (-π) x : ℤ) * (2 * π) := by
    rw [red]
    simpa using toIocMod_sub_self_eq_mul Real.two_pi_pos (-π) x
  have : ((red x : ℝ) : ℂ) * Complex.I
      = ((x : ℝ) : ℂ) * Complex.I
        + ((-(toIocDiv Real.two_pi_pos (-π) x : ℤ) : ℝ) : ℂ) * (2 * (π : ℂ) * Complex.I) := by
    have := congrArg (fun r : ℝ => ((r : ℂ))) hdiff
    push_cast at this ⊢
    linear_combination Complex.I * this
  rw [this, Complex.exp_add]
  rw [show ((-(toIocDiv Real.two_pi_pos (-π) x : ℤ) : ℝ) : ℂ) * (2 * (π : ℂ) * Complex.I)
      = ((-(toIocDiv Real.two_pi_pos (-π) x : ℤ) : ℤ) : ℂ) * (2 * (π : ℂ) * Complex.I) by
    push_cast; ring]
  rw [Complex.exp_int_mul_two_pi_mul_I, mul_one]

theorem one_add_exp_polar (ψ : ℝ) :
    (1 : ℂ) + Complex.exp ((ψ : ℝ) * Complex.I)
      = ((2 * Real.cos (red ψ / 2) : ℝ) : ℂ)
        * Complex.exp (((red ψ / 2 : ℝ) : ℂ) * Complex.I) := by
  rw [← exp_red ψ]
  have := LeanEval.BoundaryProfile.one_add_exp (red ψ)
  rw [this]
  push_cast
  ring

theorem cos_red_half_pos {ψ : ℝ} (h : red ψ ≠ π) : 0 < Real.cos (red ψ / 2) := by
  refine LeanEval.BoundaryProfile.cos_half_pos ⟨red_lt ψ, ?_⟩
  exact lt_of_le_of_ne (red_le ψ) h

theorem norm_one_add_exp_boundary (ψ : ℝ) :
    ‖(1 : ℂ) + Complex.exp ((ψ : ℝ) * Complex.I)‖ = 2 * |Real.cos (red ψ / 2)| := by
  rw [← exp_red ψ]
  exact LeanEval.BoundaryProfile.norm_one_add_exp (red ψ)

theorem red_eq_sub {k : ℤ} {x : ℝ} (h : x - k * (2 * π) ∈ Set.Ioc (-π) π) :
    red x = x - k * (2 * π) := by
  rw [red, toIocMod_eq_iff]
  refine ⟨?_, k, ?_⟩
  · rwa [show -π + 2 * π = π by ring]
  · push_cast
    ring

noncomputable def bArg {n : ℕ} (φ p : Fin n → ℝ) (θ : ℝ) : ℝ :=
  ∑ j, p j * (red (θ - φ j) / 2)

theorem bArg_affine {n : ℕ} (φ p : Fin n → ℝ) (k : Fin n → ℤ) {θ : ℝ}
    (hk : ∀ j, θ - φ j - (k j : ℝ) * (2 * π) ∈ Set.Ioc (-π) π) :
    bArg φ p θ
      = (∑ j, p j) / 2 * θ - (∑ j, p j * (φ j + (k j : ℝ) * (2 * π))) / 2 := by
  have hterm : ∀ j : Fin n, p j * (red (θ - φ j) / 2)
      = p j / 2 * θ - p j * (φ j + (k j : ℝ) * (2 * π)) / 2 := by
    intro j
    have hin : θ - φ j - (k j : ℝ) * (2 * π) ∈ Set.Ioc (-π) π := hk j
    rw [red_eq_sub hin]
    ring
  have h1 : ∑ j, (p j / 2 * θ) = (∑ j, p j) / 2 * θ := by
    rw [← Finset.sum_mul, ← Finset.sum_div]
  have h2 : ∑ j, (p j * (φ j + (k j : ℝ) * (2 * π)) / 2)
      = (∑ j, p j * (φ j + (k j : ℝ) * (2 * π))) / 2 := by
    rw [← Finset.sum_div]
  rw [bArg, Finset.sum_congr rfl fun j _ => hterm j, Finset.sum_sub_distrib, h1, h2]

noncomputable def bLogMod {n : ℕ} (φ p : Fin n → ℝ) (θ : ℝ) : ℝ :=
  ∑ j, p j * Real.log (2 * Real.cos (red (θ - φ j) / 2))

theorem concaveOn_shift {c : ℝ} {S : Set ℝ} (hS : Convex ℝ S)
    (hmem : ∀ τ ∈ S, τ - c ∈ Set.Ioo (-π) π) :
    ConcaveOn ℝ S (fun θ => Real.log (2 * Real.cos ((θ - c) / 2))) := by
  have hbase := LeanEval.BoundaryProfile.concaveOn_logCosHalf
  have hcomp := hbase.comp_affineMap (AffineMap.id ℝ ℝ - AffineMap.const ℝ ℝ c)
  refine ConcaveOn.subset hcomp ?_ hS
  intro τ hτ
  simpa using hmem τ hτ

theorem concaveOn_bLogMod {n : ℕ} (φ p : Fin n → ℝ) (k : Fin n → ℤ) {S : Set ℝ}
    (hS : Convex ℝ S) (hp : ∀ j, 0 ≤ p j)
    (hk : ∀ j, ∀ τ ∈ S, τ - φ j - (k j : ℝ) * (2 * π) ∈ Set.Ioo (-π) π) :
    ConcaveOn ℝ S (bLogMod φ p) := by
  have hterm : ∀ j : Fin n, ConcaveOn ℝ S
      (fun θ => p j * Real.log (2 * Real.cos (red (θ - φ j) / 2))) := by
    intro j
    have hshift : ConcaveOn ℝ S
        (fun θ => Real.log (2 * Real.cos ((θ - (φ j + (k j : ℝ) * (2 * π))) / 2))) := by
      refine concaveOn_shift hS fun τ hτ => ?_
      have := hk j τ hτ
      simpa [sub_sub] using this
    have hcongr : Set.EqOn (fun θ => Real.log (2 * Real.cos (red (θ - φ j) / 2)))
        (fun θ => Real.log (2 * Real.cos ((θ - (φ j + (k j : ℝ) * (2 * π))) / 2)))
        S := by
      intro τ hτ
      have hin : τ - φ j - (k j : ℝ) * (2 * π) ∈ Set.Ioo (-π) π := hk j τ hτ
      simp only
      rw [red_eq_sub ⟨hin.1, le_of_lt hin.2⟩]
      ring_nf
    have hcong : ConcaveOn ℝ S
        (fun θ => Real.log (2 * Real.cos (red (θ - φ j) / 2))) := by
      refine ⟨hS, fun u hu v hv a b ha hb hab => ?_⟩
      have h := hshift.2 hu hv ha hb hab
      rw [hcongr hu, hcongr hv, hcongr (hS hu hv ha hb hab)]
      exact h
    refine ⟨hS, fun u hu v hv a b ha hb hab => ?_⟩
    have h := hcong.2 hu hv ha hb hab
    simp only [smul_eq_mul] at h ⊢
    nlinarith [hp j, h]
  refine ⟨hS, fun u hu v hv a b ha hb hab => ?_⟩
  have hj := fun j => (hterm j).2 hu hv ha hb hab
  simp only [bLogMod, smul_eq_mul, Finset.mul_sum] at hj ⊢
  rw [← Finset.sum_add_distrib]
  exact Finset.sum_le_sum fun j _ => hj j

theorem abs_cos_red_half (x : ℝ) : |Real.cos (red x / 2)| = |Real.cos (x / 2)| := by
  obtain ⟨k, hk⟩ : ∃ k : ℤ, red x = x - k * (2 * π) := by
    refine ⟨toIocDiv Real.two_pi_pos (-π) x, ?_⟩
    rw [red]
    simpa using toIocMod_sub_self_eq_mul Real.two_pi_pos (-π) x
  have hhalf : red x / 2 = x / 2 - (k : ℝ) * π := by rw [hk]; ring
  rw [hhalf, Real.cos_sub, Real.sin_int_mul_pi, mul_zero, add_zero, abs_mul]
  have hcos : |Real.cos ((k : ℝ) * π)| = 1 := by
    have hpy := Real.sin_sq_add_cos_sq ((k : ℝ) * π)
    rw [Real.sin_int_mul_pi] at hpy
    have : Real.cos ((k : ℝ) * π) ^ 2 = 1 := by nlinarith
    have habs : |Real.cos ((k : ℝ) * π)| ^ 2 = 1 := by rwa [sq_abs]
    nlinarith [abs_nonneg (Real.cos ((k : ℝ) * π))]
  rw [hcos, mul_one]

noncomputable def bMod {n : ℕ} (φ p : Fin n → ℝ) (θ : ℝ) : ℝ :=
  ∏ j, (2 * |Real.cos ((θ - φ j) / 2)|) ^ (p j)

theorem bMod_nonneg {n : ℕ} (φ p : Fin n → ℝ) (θ : ℝ) : 0 ≤ bMod φ p θ :=
  Finset.prod_nonneg fun j _ => Real.rpow_nonneg (by positivity) _

theorem continuous_bMod {n : ℕ} (φ p : Fin n → ℝ) (hp : ∀ j, 0 ≤ p j) :
    Continuous (bMod φ p) := by
  refine continuous_finsetProd _ fun j _ => ?_
  refine Continuous.rpow_const ?_ fun x => Or.inr (hp j)
  fun_prop

theorem log_bMod {n : ℕ} (φ p : Fin n → ℝ) {θ : ℝ}
    (hpos : ∀ j, 0 < Real.cos (red (θ - φ j) / 2)) :
    Real.log (bMod φ p θ) = bLogMod φ p θ := by
  have hfac : ∀ j : Fin n,
      2 * |Real.cos ((θ - φ j) / 2)| = 2 * Real.cos (red (θ - φ j) / 2) := by
    intro j
    rw [← abs_cos_red_half, abs_of_pos (hpos j)]
  have hne : ∀ j ∈ Finset.univ, (2 * |Real.cos ((θ - φ j) / 2)|) ^ (p j) ≠ 0 := by
    intro j _
    rw [hfac j]
    exact ne_of_gt (Real.rpow_pos_of_pos (by linarith [hpos j]) _)
  rw [bMod, bLogMod, Real.log_prod hne]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [hfac j, Real.log_rpow (by linarith [hpos j])]

theorem log_polar {r a : ℝ} (hr : 0 < r) (h1 : -π < a) (h2 : a ≤ π) :
    Complex.log ((r : ℂ) * Complex.exp ((a : ℂ) * Complex.I))
      = (Real.log r : ℂ) + (a : ℂ) * Complex.I := by
  have hrw : (r : ℂ) * Complex.exp ((a : ℂ) * Complex.I)
      = Complex.exp ((Real.log r : ℂ) + (a : ℂ) * Complex.I) := by
    rw [Complex.exp_add, ← Complex.ofReal_exp, Real.exp_log hr]
  rw [hrw, Complex.log_exp]
  · simpa using h1
  · simpa using h2

theorem log_one_add_exp {ψ : ℝ} (hpos : 0 < Real.cos (red ψ / 2)) :
    Complex.log ((1 : ℂ) + Complex.exp ((ψ : ℝ) * Complex.I))
      = (Real.log (2 * Real.cos (red ψ / 2)) : ℂ) + ((red ψ / 2 : ℝ) : ℂ) * Complex.I := by
  rw [one_add_exp_polar ψ]
  refine log_polar (by linarith) ?_ ?_
  · have := red_lt ψ
    linarith [Real.pi_pos]
  · have := red_le ψ
    linarith [Real.pi_pos]

theorem lift_boundary {n : ℕ} (φ p : Fin n → ℝ) {θ : ℝ}
    (hpos : ∀ j, 0 < Real.cos (red (θ - φ j) / 2)) :
    Complex.exp (∑ j, (p j : ℂ)
        * Complex.log ((1 : ℂ) + Complex.exp (((θ - φ j : ℝ) : ℂ) * Complex.I)))
      = ((bMod φ p θ : ℝ) : ℂ) * Complex.exp (((bArg φ p θ : ℝ) : ℂ) * Complex.I) := by
  have hterm : ∀ j : Fin n, (p j : ℂ)
      * Complex.log ((1 : ℂ) + Complex.exp (((θ - φ j : ℝ) : ℂ) * Complex.I))
      = ((p j * Real.log (2 * Real.cos (red (θ - φ j) / 2)) : ℝ) : ℂ)
        + ((p j * (red (θ - φ j) / 2) : ℝ) : ℂ) * Complex.I := by
    intro j
    rw [log_one_add_exp (hpos j)]
    push_cast
    ring
  rw [Finset.sum_congr rfl fun j _ => hterm j, Finset.sum_add_distrib, ← Finset.sum_mul,
    ← Complex.ofReal_sum, ← Complex.ofReal_sum, Complex.exp_add]
  congr 1
  have hbpos : 0 < bMod φ p θ := by
    refine Finset.prod_pos fun j _ => ?_
    refine Real.rpow_pos_of_pos ?_ _
    have habs : |Real.cos ((θ - φ j) / 2)| = |Real.cos (red (θ - φ j) / 2)| :=
      (abs_cos_red_half _).symm
    rw [abs_of_pos (hpos j)] at habs
    linarith [hpos j, habs]
  have hb : Real.log (bMod φ p θ) = bLogMod φ p θ := log_bMod φ p hpos
  rw [show (∑ i, p i * Real.log (2 * Real.cos (red (θ - φ i) / 2))) = bLogMod φ p θ from rfl,
    ← hb, ← Complex.ofReal_exp, Real.exp_log hbpos]

theorem red_add_two_pi (x : ℝ) : red (x + 2 * π) = red x := by
  have hmem := red_mem x
  obtain ⟨k, hk⟩ : ∃ k : ℤ, red x = x - (k : ℝ) * (2 * π) := by
    refine ⟨toIocDiv Real.two_pi_pos (-π) x, ?_⟩
    rw [red]
    simpa using toIocMod_sub_self_eq_mul Real.two_pi_pos (-π) x
  have hshift : x + 2 * π - ((k : ℤ) + 1 : ℤ) * (2 * π) = x - (k : ℝ) * (2 * π) := by
    push_cast
    ring
  have hstep : red (x + 2 * π) = x + 2 * π - ((k : ℤ) + 1 : ℤ) * (2 * π) := by
    refine red_eq_sub ?_
    rw [hshift, ← hk]
    exact hmem
  rw [hstep, hshift, ← hk]

theorem periodic_bMod {n : ℕ} (φ p : Fin n → ℝ) : Function.Periodic (bMod φ p) (2 * π) := by
  intro θ
  refine Finset.prod_congr rfl fun j _ => ?_

  rw [show (θ + 2 * π - φ j) / 2 = (θ - φ j) / 2 + π by ring, Real.cos_add_pi, abs_neg]

theorem periodic_bArg {n : ℕ} (φ p : Fin n → ℝ) : Function.Periodic (bArg φ p) (2 * π) := by
  intro θ
  refine Finset.sum_congr rfl fun j _ => ?_
  congr 2
  rw [show θ + 2 * π - φ j = (θ - φ j) + 2 * π by ring, red_add_two_pi]

theorem exists_offset_of_red_eq {x y : ℝ} (h : red x = red y) :
    ∃ k : ℤ, x - y = (k : ℝ) * (2 * π) := by
  obtain ⟨k₁, hk₁⟩ : ∃ k : ℤ, red x = x - (k : ℝ) * (2 * π) := by
    refine ⟨toIocDiv Real.two_pi_pos (-π) x, ?_⟩
    rw [red]
    simpa using toIocMod_sub_self_eq_mul Real.two_pi_pos (-π) x
  obtain ⟨k₂, hk₂⟩ : ∃ k : ℤ, red y = y - (k : ℝ) * (2 * π) := by
    refine ⟨toIocDiv Real.two_pi_pos (-π) y, ?_⟩
    rw [red]
    simpa using toIocMod_sub_self_eq_mul Real.two_pi_pos (-π) y
  refine ⟨k₁ - k₂, ?_⟩
  rw [hk₁, hk₂] at h
  push_cast
  linarith

theorem red_eq_pi_of_shift {x : ℝ} {k : ℤ} (h : x = π + (k : ℝ) * (2 * π)) : red x = π := by
  have hmem : x - (k : ℝ) * (2 * π) ∈ Set.Ioc (-π) π := by
    rw [h]
    constructor
    · have := Real.pi_pos
      linarith
    · linarith
  rw [red_eq_sub hmem, h]
  ring

theorem bMod_eq_zero_of_red_pi {n : ℕ} (φ p : Fin n → ℝ) (hp : ∀ j, 0 < p j) {θ : ℝ}
    {j₀ : Fin n} (h : red (θ - φ j₀) = π) : bMod φ p θ = 0 := by
  refine Finset.prod_eq_zero (Finset.mem_univ j₀) ?_
  have habs : |Real.cos ((θ - φ j₀) / 2)| = |Real.cos (red (θ - φ j₀) / 2)| :=
    (abs_cos_red_half _).symm
  rw [h] at habs
  have hcos : Real.cos (π / 2) = 0 := Real.cos_pi_div_two
  rw [hcos, abs_zero] at habs
  rw [habs, mul_zero]
  exact Real.zero_rpow (ne_of_gt (hp j₀))

theorem bMod_eq_zero_of_red_mem {n : ℕ} (φ p : Fin n → ℝ) (hp : ∀ j, 0 < p j) {θ : ℝ}
    {j₀ : Fin n} (h : red θ = red (φ j₀ + π)) : bMod φ p θ = 0 := by
  obtain ⟨k, hk⟩ := exists_offset_of_red_eq h
  refine bMod_eq_zero_of_red_pi φ p hp (j₀ := j₀) ?_
  refine red_eq_pi_of_shift (k := k) ?_
  linarith [hk]

theorem red_eq_of_sub_mem {x y : ℝ} {k : ℤ} (h : x - y = (k : ℝ) * (2 * π)) :
    red x = red y := by
  obtain ⟨k₁, hk₁⟩ : ∃ k : ℤ, red x = x - (k : ℝ) * (2 * π) := by
    refine ⟨toIocDiv Real.two_pi_pos (-π) x, ?_⟩
    rw [red]
    simpa using toIocMod_sub_self_eq_mul Real.two_pi_pos (-π) x
  have hmemx := red_mem x
  have hmem : y - ((k₁ - k : ℤ) : ℝ) * (2 * π) ∈ Set.Ioc (-π) π := by
    push_cast
    rw [show y - ((k₁ : ℝ) - (k : ℝ)) * (2 * π) = x - (k₁ : ℝ) * (2 * π) by linarith [h], ← hk₁]
    exact hmemx
  rw [red_eq_sub hmem, hk₁]
  push_cast
  linarith [h]

theorem red_eq_antipode {ε : ℝ} {n : ℕ} {φ : Fin n → ℝ} {j : Fin n}
    (h : red (ε - φ j) = π) : red ε = red (φ j + π) := by
  have hpi : red π = π := by
    refine red_eq_pi_of_shift (k := 0) ?_
    push_cast
    ring
  obtain ⟨k, hk⟩ := exists_offset_of_red_eq (h.trans hpi.symm)
  refine red_eq_of_sub_mem (k := k) ?_
  linarith [hk]

end LeanEval.CircleBoundary
