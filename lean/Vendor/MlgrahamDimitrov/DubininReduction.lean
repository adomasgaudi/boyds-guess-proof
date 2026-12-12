-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/DubininReduction.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib
import Vendor.MlgrahamDimitrov.DescentInduction
import Vendor.MlgrahamDimitrov.P2Irreducible
import Vendor.MlgrahamDimitrov.SpikeCount
import Vendor.MlgrahamDimitrov.HedgehogOf
import Vendor.MlgrahamDimitrov.RootOfUnity
import Vendor.MlgrahamDimitrov.StarContainment

/-!
# Discharging the conformal input

`DubininFor α` is an `α`-flavoured statement: it mentions the minimal polynomial's roots, the
benchmark threshold and the Riemann map. This file discharges all of that bookkeeping against the
containment of `StarContainment`:

> a hedgehog with `N` distinct spike directions and spikes of length at most `R` is contained in
> `R·4^{−1/N} · (an omitted set)`.

Because the containing set's conformal map is an explicit formula with derivative `1`, the dilated
one has derivative exactly `R·4^{−1/N}` — which the arithmetic below drives below `1`.

The arithmetic that connects them has **no slack at all**: `house α < 2^{1/(4m)}` gives
`house α⁴ < 2^{1/m}`, and `N ≤ 2m` gives `4^{−1/N} ≤ 2^{−1/m}`, so the product is below `1`
exactly — and would not be for any weaker constant than the `4` supplied by Konyagin–Lev.
-/

open Polynomial Finset NumberField Set Metric
open scoped Topology

namespace LeanEval.DubininReduction

open LeanEval.InvertedComplement LeanEval.MainChain LeanEval.DescentInduction
open LeanEval.Scaling LeanEval.StarContainment LeanEval.ExtRiemann LeanEval.FaberGeneral

variable {K : Type*} [Field K] [NumberField K]

/-- The number of distinct spike directions of the `x`-indexed hedgehog. -/
noncomputable def spikeArgCard {d : ℕ} (x : Fin d → ℂ) : ℕ :=
  (Finset.univ.image fun j : Fin d ⊕ Fin d => (spikes x j).arg).card

/-- The `x`-indexed spike directions are among the embedding-indexed ones. -/
theorem spikeArgCard_le {α : K} (hα : IsIntegral ℤ α) {d : ℕ} {x : Fin d → ℂ}
    (hmp : (minpoly ℤ α).map (Int.castRingHom ℂ) = ∏ i, (Polynomial.X - Polynomial.C (x i)))
    (hα0 : α ≠ 0) :
    spikeArgCard x ≤ 2 * (Finset.univ.image fun σ : K →+* ℂ => (σ α).arg).card := by
  classical
  refine le_trans (Finset.card_le_card ?_)
    (LeanEval.SpikeCount.card_spikes_le_two_mul α hα0)
  intro θ hθ
  obtain ⟨j, -, rfl⟩ := Finset.mem_image.mp hθ
  cases j with
  | inl i =>
      obtain ⟨σ, hσ⟩ := LeanEval.P2Irreducible.exists_embedding_eq hα hmp i
      refine Finset.mem_union_left _ (Finset.mem_image.mpr ⟨σ, Finset.mem_univ σ, ?_⟩)
      show (σ (α ^ 2)).arg = (spikes x (Sum.inl i)).arg
      rw [map_pow, hσ]
      rfl
  | inr i =>
      obtain ⟨σ, hσ⟩ := LeanEval.P2Irreducible.exists_embedding_eq hα hmp i
      refine Finset.mem_union_right _ (Finset.mem_image.mpr ⟨σ, Finset.mem_univ σ, ?_⟩)
      show (σ (α ^ 4)).arg = (spikes x (Sum.inr i)).arg
      rw [map_pow, hσ]
      rfl

/-- The spikes are bounded by `house α ^ 4`. -/
theorem norm_spikes_le {α : K} (hα : IsIntegral ℤ α) (h1 : 1 ≤ house α) {d : ℕ} {x : Fin d → ℂ}
    (hmp : (minpoly ℤ α).map (Int.castRingHom ℂ) = ∏ i, (Polynomial.X - Polynomial.C (x i)))
    (j : Fin d ⊕ Fin d) : ‖spikes x j‖ ≤ house α ^ 4 := by
  have h0 : (0 : ℝ) ≤ house α := house_nonneg α
  cases j with
  | inl i =>
      obtain ⟨σ, hσ⟩ := LeanEval.P2Irreducible.exists_embedding_eq hα hmp i
      have hle : ‖σ α‖ ≤ house α := norm_embedding_le_house α σ
      have : ‖spikes x (Sum.inl i)‖ = ‖σ α‖ ^ 2 := by
        show ‖x i ^ 2‖ = ‖σ α‖ ^ 2
        rw [← hσ, norm_pow]
      rw [this]
      calc ‖σ α‖ ^ 2 ≤ house α ^ 2 := pow_le_pow_left₀ (norm_nonneg _) hle 2
        _ ≤ house α ^ 4 := pow_le_pow_right₀ h1 (by norm_num)
  | inr i =>
      obtain ⟨σ, hσ⟩ := LeanEval.P2Irreducible.exists_embedding_eq hα hmp i
      have hle : ‖σ α‖ ≤ house α := norm_embedding_le_house α σ
      have : ‖spikes x (Sum.inr i)‖ = ‖σ α‖ ^ 4 := by
        show ‖x i ^ 4‖ = ‖σ α‖ ^ 4
        rw [← hσ, norm_pow]
      rw [this]
      exact pow_le_pow_left₀ (norm_nonneg _) hle 4

/-! ### The reduction -/

/-- **The conformal input, proved.**

The hedgehog of the conjugate squares and fourth powers sits inside `t · (an omitted set)` with
`t = house α ^ 4 · 4^{−1/N} < 1` — the containment of `StarContainment`, together with the
zero-slack arithmetic above. The dilated omitted set carries an explicit conformal map of derivative
exactly `t`, so no Riemann map of the hedgehog itself is ever needed. -/
theorem dubininFor (α : K) : DubininFor α := by
  classical
  intro hα0 hint hnru n hm hhouse d x hmp
  have h1 : 1 ≤ house α := NumberField.one_le_house_of_isIntegral hint hα0
  have hinjZC : Function.Injective (Int.castRingHom ℂ) := fun a b hab => by simpa using hab
  -- the degree is positive
  have hdd : d = (minpoly ℤ α).natDegree := by
    have h := congrArg Polynomial.natDegree hmp
    rw [Polynomial.natDegree_map_eq_of_injective hinjZC,
      Polynomial.natDegree_prod _ _ fun i _ => Polynomial.X_sub_C_ne_zero _] at h
    simp only [Polynomial.natDegree_X_sub_C, Finset.sum_const, Finset.card_univ,
      Fintype.card_fin, smul_eq_mul, mul_one] at h
    exact h.symm
  have hd : 0 < d := by
    rw [hdd]
    exact minpoly.natDegree_pos hint
  have hnonempty : Nonempty (Fin d ⊕ Fin d) := ⟨Sum.inl ⟨0, hd⟩⟩
  -- the bound on the spikes
  set R : ℝ := house α ^ 4 with hR
  have hR0 : 0 < R := by
    rw [hR]
    have : (0 : ℝ) < house α := lt_of_lt_of_le zero_lt_one h1
    positivity
  have hbb : ∀ j, ‖spikes x j‖ ≤ R := fun j => norm_spikes_le hint h1 hmp j
  refine ⟨R, hR0, hbb, ?_⟩
  -- the containment into a scaled omitted set
  obtain ⟨m, zs, p, hzs, hp, hsum, hsub⟩ :=
    StarContainment.exists_scaled_omitted (spikes x) hR0 hbb
  set N : ℕ := (Finset.univ.image fun j : Fin d ⊕ Fin d => (spikes x j).arg).card with hN
  set c : ℝ := (4 : ℝ) ^ ((1 : ℝ) / (N : ℝ)) with hc
  have hc0 : 0 < c := Real.rpow_pos_of_pos (by norm_num) _
  set t : ℝ := R / c with ht
  have ht0 : 0 < t := by rw [ht]; positivity
  have htne : ((t : ℝ) : ℂ) ≠ 0 := by exact_mod_cast ne_of_gt ht0
  -- the arithmetic: `t < 1`
  have hNle : N ≤ 2 * n := by
    rw [hN, ← hm]
    exact spikeArgCard_le hint hmp hα0
  have hNpos : 0 < N := by
    rw [hN]
    exact Finset.card_pos.mpr ⟨(spikes x (Sum.inl ⟨0, hd⟩)).arg,
      Finset.mem_image.mpr ⟨Sum.inl ⟨0, hd⟩, Finset.mem_univ _, rfl⟩⟩
  have hnpos : 0 < n := by
    rcases Nat.eq_zero_or_pos n with rfl | h
    · omega
    · exact h
  have hnR : (0 : ℝ) < (n : ℝ) := by exact_mod_cast hnpos
  have hNR : (0 : ℝ) < (N : ℝ) := by exact_mod_cast hNpos
  have hpow : R < (2 : ℝ) ^ ((1 : ℝ) / (n : ℝ)) := by
    have hlt : house α ^ 4 < ((2 : ℝ) ^ ((1 : ℝ) / (4 * (n : ℝ)))) ^ 4 :=
      pow_lt_pow_left₀ hhouse (house_nonneg α) (by norm_num)
    have heq : ((2 : ℝ) ^ ((1 : ℝ) / (4 * (n : ℝ)))) ^ 4 = (2 : ℝ) ^ ((1 : ℝ) / (n : ℝ)) := by
      rw [← Real.rpow_natCast ((2 : ℝ) ^ ((1 : ℝ) / (4 * (n : ℝ)))) 4, ← Real.rpow_mul (by norm_num)]
      congr 1
      have hne : (n : ℝ) ≠ 0 := ne_of_gt hnR
      push_cast
      field_simp
    rw [hR, ← heq]
    exact hlt
  have hfour : (2 : ℝ) ^ ((1 : ℝ) / (n : ℝ)) ≤ c := by
    have h4 : (4 : ℝ) = (2 : ℝ) ^ (2 : ℝ) := by
      rw [show (2 : ℝ) = ((2 : ℕ) : ℝ) by norm_num, Real.rpow_natCast]
      norm_num
    rw [hc, h4, ← Real.rpow_mul (by norm_num)]
    refine Real.rpow_le_rpow_of_exponent_le (by norm_num) ?_
    have hNn : (N : ℝ) ≤ 2 * (n : ℝ) := by exact_mod_cast hNle
    have hstep : (1 : ℝ) / (n : ℝ) ≤ 2 / (N : ℝ) := by
      rw [div_le_div_iff₀ hnR hNR]
      linarith [hNn]
    calc (1 : ℝ) / (n : ℝ) ≤ 2 / (N : ℝ) := hstep
      _ = 2 * (1 / (N : ℝ)) := by ring
  have ht1 : t < 1 := by
    rw [ht, div_lt_one hc0]
    exact lt_of_lt_of_le hpow hfour
  -- the dilated omitted set, and its explicit conformal map
  set S : Set ℂ := omitted zs p with hS
  set U : Set ℂ := invComplOf (dil ((t : ℝ) : ℂ) S) with hU
  set F : ℂ → ℂ := dilMap ((t : ℝ) : ℂ) (rmap zs p) with hF
  have hSopen : IsOpen (invComplOf S) := isOpen_invComplOf_omitted hzs hp hsum
  have hScon : IsPreconnected (invComplOf S) := isPreconnected_invComplOf_omitted hzs hp hsum
  have hSd : DifferentiableOn ℂ (rmap zs p) (invComplOf S) := differentiableOn_rmap hzs hp hsum
  have hSbij : Set.BijOn (rmap zs p) (invComplOf S) (ball (0 : ℂ) 1) := bijOn_rmap hzs hp hsum
  have hS0 : rmap zs p 0 = 0 := rmap_zero hzs hp hsum
  have hSderiv : deriv (rmap zs p) 0 = 1 := deriv_rmap_zero hzs hp hsum
  have hderivF : deriv F 0 = ((t : ℝ) : ℂ) := by
    rw [hF, deriv_dilMap_zero htne hSopen hSd, hSderiv, mul_one]
  refine ⟨U, F, ?_, isOpen_invComplOf_dil htne hSopen,
    isPreconnected_invComplOf_dil htne hScon, zero_mem_invComplOf,
    differentiableOn_dilMap htne hSd, bijOn_dilMap htne hSbij, dilMap_zero hS0, ?_, ?_⟩
  · rw [hU, invCompl_eq_invComplOf]
    exact invComplOf_mono hsub
  · rw [hderivF]
    exact htne
  · rw [hderivF, Complex.norm_real, Real.norm_eq_abs, abs_of_pos ht0]
    exact ht1

end LeanEval.DubininReduction
