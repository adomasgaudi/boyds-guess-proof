-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/KonyaginLev.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib
import Vendor.MlgrahamDimitrov.BoundaryLink
import Vendor.MlgrahamDimitrov.ArcPartition

/-!
# Konyagin–Lev

Every hypothesis of `total_bound` now has a supplier. This file discharges them all at once and
runs fedja's contradiction to the end:

> for `n ≥ 1` points on the unit circle and weights `pⱼ > 0` summing to `n`, some point of the
> circle has `∏ⱼ ‖z + zⱼ‖^{pⱼ} ≥ 2`.

The arcs come from `exists_partition` applied to the **antipode set** `{red (φⱼ + π)}`: those are
exactly the points where `bMod` vanishes and where `bArg` jumps, so on each open arc `bArg` is
affine (`bArg_affine`, fed by `exists_offset`) and both endpoints are zeros of `bMod`.
-/

open Complex Real Set

namespace LeanEval.KonyaginLev

open LeanEval.CircleProduct LeanEval.CircleBoundary LeanEval.TruncProfile
open LeanEval.BoundaryLink LeanEval.ArcPartition

variable {n : ℕ} {zs : Fin n → ℂ} {φ p : Fin n → ℝ}

/-- The boundary modulus **is** the weighted product. -/
theorem bMod_eq_prod (hzs : ∀ j, zs j = Complex.exp ((φ j : ℂ) * Complex.I))
    (hp : ∀ j, 0 < p j) (θ : ℝ) :
    (∏ j, ‖zs j + Complex.exp ((θ : ℂ) * Complex.I)‖ ^ p j) = bMod φ p θ := by
  have hnorm : ∀ j, ‖zs j‖ = 1 := fun j => by rw [hzs j, Complex.norm_exp_ofReal_mul_I]
  rw [← norm_liftC hnorm hp, liftC_circle hzs hp θ, norm_mul, Complex.norm_exp_ofReal_mul_I,
    mul_one, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (bMod_nonneg φ p θ)]

/-- A uniform bound on the circle is a uniform bound on the closed disc — maximum modulus. -/
theorem prod_le_of_circle_le (hnorm : ∀ j, ‖zs j‖ = 1) (hp : ∀ j, 0 < p j) {M : ℝ}
    (hcirc : ∀ w ∈ Metric.sphere (0 : ℂ) 1, (∏ j, ‖zs j + w‖ ^ p j) ≤ M)
    {z : ℂ} (hz : z ∈ Metric.closedBall (0 : ℂ) 1) : ‖liftC zs p z‖ ≤ M := by
  rw [norm_liftC hnorm hp]
  have hz1 : ‖z‖ ≤ 1 := by simpa [Metric.mem_closedBall, dist_zero_right] using hz
  rcases eq_or_lt_of_le hz1 with heq | hlt
  · exact hcirc z (by simp [Metric.mem_sphere, dist_zero_right, heq])
  · have hzb : z ∈ Metric.ball (0 : ℂ) 1 := by
      simpa [Metric.mem_ball, dist_zero_right] using hlt
    have hnoroot : ∀ j, zs j + z ≠ 0 := by
      intro j hcon
      have : ‖z‖ = 1 := by
        have hzeq : z = -zs j := by linear_combination hcon
        rw [hzeq, norm_neg, hnorm j]
      linarith
    have hlift : liftC zs p z = lift zs p z := by
      rw [liftC, if_neg]
      push_neg
      exact hnoroot
    obtain ⟨w, hw, hwM⟩ := exists_sphere_one_ge (p := p) hnorm (fun j => (hp j).le) hzb
      (le_of_eq (by rw [← hlift, norm_liftC hnorm hp]))
    exact hwM.trans (hcirc w hw)

/-- Under a strict circle bound, `2 − κ·liftC` has no zero on the closed disc. -/
theorem zero_free (hzs : ∀ j, zs j = Complex.exp ((φ j : ℂ) * Complex.I))
    (hp : ∀ j, 0 < p j) {κ M : ℝ} (hκ : 0 < κ) (hκM : κ * M < 2)
    (hMb : ∀ θ : ℝ, bMod φ p θ ≤ M) :
    ∀ z ∈ Metric.closedBall (0 : ℂ) 1, (2 : ℂ) - (κ : ℂ) * liftC zs p z ≠ 0 := by
  have hnorm : ∀ j, ‖zs j‖ = 1 := fun j => by rw [hzs j, Complex.norm_exp_ofReal_mul_I]
  have hcirc : ∀ w ∈ Metric.sphere (0 : ℂ) 1, (∏ j, ‖zs j + w‖ ^ p j) ≤ M := by
    intro w hw
    have hw1 : ‖w‖ = 1 := by simpa [Metric.mem_sphere, dist_zero_right] using hw
    have hweq : w = Complex.exp ((Complex.arg w : ℂ) * Complex.I) := by
      conv_lhs => rw [← Complex.norm_mul_exp_arg_mul_I w]
      rw [hw1]
      push_cast
      ring
    rw [hweq, bMod_eq_prod hzs hp]
    exact hMb _
  intro z hz hcon
  have hle : ‖liftC zs p z‖ ≤ M := prod_le_of_circle_le hnorm hp hcirc hz
  have heq : (κ : ℂ) * liftC zs p z = 2 := by linear_combination -hcon
  have h2 : ‖(κ : ℂ) * liftC zs p z‖ = 2 := by rw [heq]; simp
  rw [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hκ] at h2
  nlinarith [norm_nonneg (liftC zs p z)]

/-- **The instantiation.** All eight hypotheses of `total_bound`, discharged. -/
theorem exists_turn_bound (hzs : ∀ j, zs j = Complex.exp ((φ j : ℂ) * Complex.I))
    (hp : ∀ j, 0 < p j) {nw : ℕ} (hnw : 0 < nw) (hNn : n ≤ nw) (hsum : ∑ j, p j = (nw : ℝ))
    {κ M : ℝ} (hκ : 0 < κ) (hM0 : 0 ≤ M) (hκM : κ * M < 2)
    (hMb : ∀ θ : ℝ, bMod φ p θ ≤ M) :
    ∃ τ₀ : ℝ, 0 ≤ ∫ θ in τ₀..(τ₀ + 2 * π), gInt φ p κ θ := by
  classical
  -- an empty index set would force `nw = 0`
  have hn : 0 < n := by
    rcases Nat.eq_zero_or_pos n with h | h
    · subst h
      simp only [Finset.univ_eq_empty, Finset.sum_empty] at hsum
      exact absurd (Nat.cast_eq_zero.mp hsum.symm) (by omega)
    · exact h
  set A : Finset ℝ := Finset.image (fun j : Fin n => red (φ j + π)) Finset.univ with hAdef
  have hmemA : ∀ j : Fin n, red (φ j + π) ∈ A := fun j =>
    Finset.mem_image_of_mem _ (Finset.mem_univ j)
  have hAne : A.Nonempty := ⟨_, hmemA ⟨0, hn⟩⟩
  have hAsub : ∀ x ∈ A, x ∈ Ioc (-π) π := by
    intro x hx
    obtain ⟨j, -, rfl⟩ := Finset.mem_image.mp hx
    exact red_mem _
  obtain ⟨m, τ, hmpos, hmcard, htot, hmono, hτA, hfree⟩ := exists_partition A hAne hAsub
  -- `m ≤ n`
  have hmn : m ≤ nw := by
    rw [hmcard, hAdef]
    calc (Finset.image (fun j : Fin n => red (φ j + π)) Finset.univ).card
        ≤ (Finset.univ : Finset (Fin n)).card := Finset.card_image_le
      _ = n := by simp
      _ ≤ nw := hNn
  -- the nodes are zeros of `bMod`
  have hz : ∀ k, k ≤ m → bMod φ p (τ k) = 0 := by
    intro k hk
    obtain ⟨j, -, hj⟩ := Finset.mem_image.mp (hτA k hk)
    exact bMod_eq_zero_of_red_mem φ p hp hj.symm
  -- the per-arc reduction offsets
  have hex : ∀ k, ∀ j : Fin n, ∃ K : ℤ, k < m → ∀ ε ∈ Ioo (τ k) (τ (k + 1)),
      ε - φ j - (K : ℝ) * (2 * π) ∈ Ioo (-π) π := by
    intro k j
    by_cases hk : k < m
    · rcases lt_or_eq_of_le (hmono k hk) with hlt | heq
      · have hnone : ∀ ε ∈ Ioo (τ k) (τ (k + 1)), red (ε - φ j) ≠ π := by
          intro ε hε hcon
          exact hfree k hk ε hε (by rw [red_eq_antipode hcon]; exact hmemA j)
        obtain ⟨K, hK⟩ := exists_offset (φ := φ j) hlt hnone
        exact ⟨K, fun _ => hK⟩
      · refine ⟨0, fun _ ε hε => absurd hε ?_⟩
        rw [← heq]
        simp
    · exact ⟨0, fun h => absurd h hk⟩
  choose kk hkk using hex
  set dd : ℕ → ℝ := fun k => -(∑ j, p j * (φ j + (kk k j : ℝ) * (2 * π))) / 2 with hdddef
  -- `bArg` is affine on each open arc
  have hbarg : ∀ k < m, ∀ θ ∈ Ioo (τ k) (τ (k + 1)),
      bArg φ p θ = (nw : ℝ) / 2 * θ + dd k := by
    intro k hk θ hθ
    rw [bArg_affine φ p (kk k) (fun j => Ioo_subset_Ioc_self (hkk k j hk θ hθ)), hsum]
    show _ = (nw : ℝ) / 2 * θ + -(∑ j, p j * (φ j + (kk k j : ℝ) * (2 * π))) / 2
    ring
  -- zero-freeness, hence continuity of the integrand
  have hne := zero_free hzs hp hκ hκM hMb
  have hcont : Continuous (gInt φ p κ) := continuous_gInt hzs hp hne
  -- the ceiling
  have hMb' : ∀ k, k < m → ∀ t,
      tProfile φ p κ ((nw : ℝ) / 2) (dd k) (τ k) (τ (k + 1)) t ≤ κ * M := by
    intro k _ t
    rw [tProfile, truncMod]
    split_ifs
    · exact mul_le_mul_of_nonneg_left (hMb _) hκ.le
    · positivity
    · positivity
  have hmain := total_bound (φ := φ) (p := p) (fun j => (hp j).le) hκ hnw hmn
    (c := (nw : ℝ) / 2) rfl τ htot kk dd hmono (fun k hk j => hkk k j hk) hz hbarg
    (by positivity) hκM hMb' (fun k _ => hcont.intervalIntegrable _ _)
  refine ⟨τ 0, ?_⟩
  have hτm : τ m = τ 0 + 2 * π := by linarith [htot]
  rwa [hτm] at hmain

/-- **Konyagin–Lev.** -/
theorem konyagin_lev (hnorm : ∀ j, ‖zs j‖ = 1) (hp : ∀ j, 0 < p j)
    {nw : ℕ} (hnw : 0 < nw) (hNn : n ≤ nw) (hsum : ∑ j, p j = (nw : ℝ)) :
    ∃ z : ℂ, ‖z‖ = 1 ∧ 2 ≤ ∏ j, ‖zs j + z‖ ^ p j := by
  classical
  by_contra hcon
  push_neg at hcon
  set Φ : ℂ → ℝ := fun z => ∏ j, ‖zs j + z‖ ^ p j with hΦdef
  have hΦc : Continuous Φ := continuous_wprodAdd (fun j => (hp j).le)
  obtain ⟨w, hw, hmax⟩ := (isCompact_sphere (0 : ℂ) 1).exists_isMaxOn
    (NormedSpace.sphere_nonempty.mpr zero_le_one) hΦc.continuousOn
  set M : ℝ := Φ w with hMdef
  have hw1 : ‖w‖ = 1 := by simpa [Metric.mem_sphere, dist_zero_right] using hw
  have hM2 : M < 2 := hcon w hw1
  have hM0 : 0 ≤ M := Finset.prod_nonneg fun j _ => Real.rpow_nonneg (norm_nonneg _) _
  -- the phases
  set φ : Fin n → ℝ := fun j => Complex.arg (zs j) with hφdef
  have hzs : ∀ j, zs j = Complex.exp ((φ j : ℂ) * Complex.I) := by
    intro j
    conv_lhs => rw [← Complex.norm_mul_exp_arg_mul_I (zs j)]
    rw [hnorm j]
    push_cast
    ring
  have hMb : ∀ θ : ℝ, bMod φ p θ ≤ M := by
    intro θ
    rw [← bMod_eq_prod hzs hp θ]
    refine hmax ?_
    simp [Metric.mem_sphere, dist_zero_right, Complex.norm_exp_ofReal_mul_I]
  -- fedja's `a > 1`
  set κ : ℝ := 1 + (2 - M) / 8 with hκdef
  have hκ1 : 1 < κ := by rw [hκdef]; linarith
  have hκ2 : κ < 2 := by rw [hκdef]; linarith
  have hκ0 : 0 < κ := by linarith
  have hκM : κ * M < 2 := by
    rw [hκdef]
    nlinarith [hM0, hM2]
  obtain ⟨τ₀, hturn⟩ := exists_turn_bound hzs hp hnw hNn hsum hκ0 hM0 hκM hMb
  have hfinal := log_norm_nonneg hzs hp (zero_free hzs hp hκ0 hκM hMb) hturn
  have hnormval : ‖(2 : ℂ) - (κ : ℂ)‖ = 2 - κ := by
    rw [show (2 : ℂ) - (κ : ℂ) = ((2 - κ : ℝ) : ℂ) by push_cast; ring,
      Complex.norm_real, Real.norm_eq_abs, abs_of_pos (by linarith)]
  rw [hnormval] at hfinal
  have : Real.log (2 - κ) < 0 := Real.log_neg (by linarith) (by linarith)
  linarith

/-- **Konyagin–Lev, in the form of the conjecture**: for `n ≥ 1` points on the unit circle and
weights `pⱼ > 0` summing to `n`, some point of the circle has `∏ⱼ ‖z − zⱼ‖^{pⱼ} ≥ 2`. -/
theorem konyagin_lev_sub (hnorm : ∀ j, ‖zs j‖ = 1) (hp : ∀ j, 0 < p j)
    {nw : ℕ} (hnw : 0 < nw) (hNn : n ≤ nw) (hsum : ∑ j, p j = (nw : ℝ)) :
    ∃ z : ℂ, ‖z‖ = 1 ∧ 2 ≤ ∏ j, ‖z - zs j‖ ^ p j := by
  obtain ⟨z, hz1, hz2⟩ := konyagin_lev (zs := fun j => -zs j) (p := p)
    (fun j => by rw [norm_neg]; exact hnorm j) hp hnw hNn hsum
  refine ⟨z, hz1, ?_⟩
  refine le_trans hz2 (le_of_eq (Finset.prod_congr rfl fun j _ => ?_))
  congr 2
  ring

/-- **The Konyagin–Lev conjecture, verbatim**: `n` points on the unit circle and `n` weights
`pⱼ ≥ 0` summing to `n` admit a point `z` of the circle with `∏ⱼ ‖z − zⱼ‖^{pⱼ} ≥ 2`.

Zero weights are dropped by reindexing: they contribute `‖·‖^0 = 1` to the product, and the
positive-weight indices still number at most `n` while summing to `n`. -/
theorem konyagin_lev_conjecture (hn : 0 < n) (hnorm : ∀ j, ‖zs j‖ = 1) (hp : ∀ j, 0 ≤ p j)
    (hsum : ∑ j, p j = (n : ℝ)) :
    ∃ z : ℂ, ‖z‖ = 1 ∧ 2 ≤ ∏ j, ‖z - zs j‖ ^ p j := by
  classical
  set S : Finset (Fin n) := Finset.univ.filter (fun j => 0 < p j) with hSdef
  have hmem_iff : ∀ j : Fin n, j ∈ S ↔ 0 < p j := by
    intro j
    rw [hSdef]
    simp
  set e := S.equivFin with hedef
  set zs' : Fin S.card → ℂ := fun i => zs (e.symm i) with hzs'
  set p' : Fin S.card → ℝ := fun i => p (e.symm i) with hp'
  have hmemS : ∀ i : Fin S.card, ((e.symm i : Fin n)) ∈ S := fun i => (e.symm i).2
  have hppos : ∀ i, 0 < p' i := fun i => (hmem_iff _).mp (hmemS i)
  -- the sum is unchanged
  have hsum' : ∑ i, p' i = (n : ℝ) := by
    rw [hp', ← hsum]
    rw [show (∑ i : Fin S.card, p ((e.symm i : Fin n))) = ∑ x : {x // x ∈ S}, p (x : Fin n) from
      Equiv.sum_comp e.symm (fun x : {x // x ∈ S} => p (x : Fin n))]
    rw [Finset.sum_coe_sort S (fun j => p j)]
    refine Finset.sum_subset (Finset.subset_univ S) fun j _ hj => ?_
    exact le_antisymm (not_lt.mp fun h => hj ((hmem_iff j).mpr h)) (hp j)
  have hcard : S.card ≤ n := by
    calc S.card ≤ (Finset.univ : Finset (Fin n)).card := Finset.card_le_card (Finset.subset_univ S)
      _ = n := by simp
  obtain ⟨z, hz1, hz2⟩ := konyagin_lev_sub (zs := zs') (p := p')
    (fun i => hnorm _) hppos hn hcard hsum'
  refine ⟨z, hz1, le_trans hz2 (le_of_eq ?_)⟩
  rw [hzs', hp']
  rw [show (∏ i : Fin S.card, ‖z - zs ((e.symm i : Fin n))‖ ^ p ((e.symm i : Fin n)))
      = ∏ x : {x // x ∈ S}, ‖z - zs (x : Fin n)‖ ^ p (x : Fin n) from
    Equiv.prod_comp e.symm (fun x : {x // x ∈ S} => ‖z - zs (x : Fin n)‖ ^ p (x : Fin n))]
  rw [Finset.prod_coe_sort S (fun j => ‖z - zs j‖ ^ p j)]
  refine Finset.prod_subset (Finset.subset_univ S) fun j _ hj => ?_
  have : p j = 0 := le_antisymm (not_lt.mp fun h => hj ((hmem_iff j).mpr h)) (hp j)
  rw [this, Real.rpow_zero]

end LeanEval.KonyaginLev
