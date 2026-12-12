-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/ArmBridge.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Vendor.MlgrahamDimitrov.ArmWeights
import Vendor.MlgrahamDimitrov.ArmsGe
import Vendor.MlgrahamDimitrov.EquilateralReduction
import Vendor.MlgrahamDimitrov.ExtRiemann
import Vendor.MlgrahamDimitrov.ExtBoundary
import Vendor.MlgrahamDimitrov.StarArms
import Vendor.MlgrahamDimitrov.SegmentImage

/-!
# From the configuration to the containment

The analytic half produced a configuration of positions on the circle whose every arm reaches
`4^{1/N}`. This file turns that into the statement `ArmMatchingInput` asks for: the star of arms
`4^{1/N}` in the prescribed directions sits inside the omitted set.

Three things have to line up.

* **Coordinates.** The exterior map's positions `ψ` are the *antipodes* of the configuration's, and
  the boundary parameter runs the other way: `ψ_j = x_j + π + c` and the boundary point is
  `e^{-i(u+c)}`. Then `‖F‖` at that point is exactly the weighted product at `u`.
* **Directions.** On the arc past `x_k` the reduction offsets are `0` below `k` and `-1` above, so
  the constant direction is `−(Σ p_j ψ_j)/2 + π·Σ_{j>k} p_j`. One rotation `c` fixes the base, and
  `ArmWeights` makes the partial sums the prescribed directions.
* **Segments.** The modulus starts at `0` at the arc's own endpoint and reaches the arm at the tip,
  so the intermediate value theorem fills the whole segment.
-/

open Set Metric Complex Real Finset

namespace LeanEval.ArmBridge

open LeanEval.CircleBoundary LeanEval.ExtBoundary LeanEval.Starlike

variable {N : ℕ}

/-- The reduction offsets on the arc past `x k`. -/
def off (k : Fin N) (j : Fin N) : ℤ := if j ≤ k then 0 else -1

/-- The weighted product at `u`, written as a `bMod`. -/
theorem bMod_shift (p x : Fin N → ℝ) (c u : ℝ) :
    bMod (fun j => x j + π + c) p (u + c)
      = ∏ j, (2 * |Real.sin ((u - x j) / 2)|) ^ (p j) := by
  rw [bMod]
  refine Finset.prod_congr rfl fun j _ => ?_
  congr 2
  have h : (u + c - (x j + π + c)) / 2 = (u - x j) / 2 - π / 2 := by ring
  rw [h, Real.cos_sub_pi_div_two]

/-- **On an arc the exterior map has constant direction.** -/
theorem ext_arc (x p : Fin N → ℝ) (c u : ℝ) (k : Fin N)
    (hsum : ∑ j, p j = 2)
    (hu1 : ∀ j, -(2 * π) < u - x j) (hu2 : ∀ j, u - x j < 2 * π)
    (hlt : ∀ j, j ≤ k → x j < u) (hge : ∀ j, k < j → u < x j) :
    Starlike.ext (fun j => Complex.exp (((x j + π + c : ℝ) : ℂ) * Complex.I)) p
        (Complex.exp (((-(u + c) : ℝ) : ℂ) * Complex.I))
      = ((bMod (fun j => x j + π + c) p (u + c) : ℝ) : ℂ) *
        Complex.exp (((-(∑ j, p j * (x j + π + c)) / 2
          + π * ∑ j ∈ Finset.univ.filter (fun j => k < j), p j : ℝ) : ℂ) * Complex.I) := by
  classical
  set ψ : Fin N → ℝ := fun j => x j + π + c with hψ
  have hkey : ∀ j, -(-(u + c)) - ψ j = u - x j - π := by
    intro j; rw [hψ]; ring
  have hk : ∀ j, -(-(u + c)) - ψ j - (off k j : ℝ) * (2 * π) ∈ Set.Ioc (-π) π := by
    intro j
    rw [hkey j, off]
    by_cases hj : j ≤ k
    · rw [if_pos hj]
      have := hlt j hj
      push_cast
      constructor <;> [linarith [hu2 j]; linarith [hu2 j]]
    · rw [if_neg hj]
      have := hge j (lt_of_not_ge hj)
      push_cast
      constructor <;> [linarith [hu1 j]; linarith]
  have hpos : ∀ j, 0 < Real.cos (red (-(-(u + c)) - ψ j) / 2) := by
    intro j
    refine cos_red_half_pos ?_
    rw [red_eq_sub (hk j), hkey j, off]
    by_cases hj : j ≤ k
    · rw [if_pos hj]
      have := hlt j hj
      have := hu2 j
      intro hcon
      push_cast at hcon
      linarith
    · rw [if_neg hj]
      have := hge j (lt_of_not_ge hj)
      intro hcon
      push_cast at hcon
      linarith
  have hzs : ∀ j, (fun j => Complex.exp (((ψ j : ℝ) : ℂ) * Complex.I)) j
      = Complex.exp (((ψ j : ℝ) : ℂ) * Complex.I) := fun j => rfl
  have hmain := ext_boundary' (zs := fun j => Complex.exp (((ψ j : ℝ) : ℂ) * Complex.I))
    (ψ := ψ) (p := p) hzs hsum (θ := -(u + c)) hpos (off k) hk
  rw [hmain]
  have hsplit : ∑ j, p j * (ψ j + (off k j : ℝ) * (2 * π))
      = (∑ j, p j * ψ j) + 2 * π * ∑ j, p j * (off k j : ℝ) := by
    rw [Finset.mul_sum, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun j _ => ?_
    ring
  have hoffsum : ∑ j, p j * (off k j : ℝ)
      = -∑ j ∈ Finset.univ.filter (fun j => k < j), p j := by
    have hpt : ∀ j : Fin N, p j * (off k j : ℝ) = if k < j then -p j else 0 := by
      intro j
      simp only [off]
      by_cases hj : j ≤ k
      · rw [if_pos hj, if_neg (not_lt.2 hj)]
        simp
      · rw [if_neg hj, if_pos (lt_of_not_ge hj)]
        push_cast
        ring
    rw [Finset.sum_congr rfl (fun j (_ : j ∈ Finset.univ) => hpt j), ← Finset.sum_filter,
      ← Finset.sum_neg_distrib]
  have hreal : spikeArg ψ p (off k)
      = -(∑ j, p j * (x j + π + c)) / 2
        + π * ∑ j ∈ Finset.univ.filter (fun j => k < j), p j := by
    rw [spikeArg, hsplit, hoffsum]
    have hpsi : ∑ j, p j * ψ j = ∑ j, p j * (x j + π + c) := by
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [hψ]
    rw [hpsi]
    ring
  rw [hreal, neg_neg]

/-- **The arm-matching input**: for prescribed directions there is a configuration on the circle
whose omitted set contains the star with those directions and arms `4^{1/N}`. -/
def ArmMatchingInput : Prop :=
  ∀ {N : ℕ}, 0 < N → ∀ θ : Fin N → ℝ, StrictMono θ → (∀ k, θ k ∈ Set.Ioc (-Real.pi) Real.pi) →
    ∃ zs : Fin N → ℂ, ∃ p : Fin N → ℝ,
      (∀ j, ‖zs j‖ = 1) ∧ (∀ j, 0 < p j) ∧ (∑ j, p j = 2) ∧
      Hedgehog.hedgehog (fun k => (((4 : ℝ) ^ ((1 : ℝ) / (N : ℝ)) : ℝ) : ℂ) *
        EquilateralReduction.unitStar θ k) ⊆ ExtRiemann.omitted zs p

/-- Zero is never a value of the exterior map. -/
theorem zero_mem_omitted (zs : Fin N → ℂ) (p : Fin N → ℝ) :
    (0 : ℂ) ∈ ExtRiemann.omitted zs p := by
  rintro ⟨w, hw, hval⟩
  have hw0 : w ≠ 0 := by
    intro h
    rw [h] at hw
    simp only [Set.mem_setOf_eq, norm_zero] at hw
    linarith
  rw [Starlike.ext] at hval
  exact (mul_ne_zero hw0 (Complex.exp_ne_zero _)) hval

/-- `4^{1/n}` is the exponential of `(2/n)·log 2`. -/
lemma exp_target (n : ℝ) (hn : n ≠ 0) :
    Real.exp ((2 / n) * Real.log 2) = (4 : ℝ) ^ ((1 : ℝ) / n) := by
  rw [Real.rpow_def_of_pos (by norm_num : (0:ℝ) < 4)]
  congr 1
  have h4 : Real.log 4 = 2 * Real.log 2 := by
    rw [show (4 : ℝ) = 2 ^ (2 : ℕ) by norm_num, Real.log_pow]
    push_cast
    ring
  rw [h4]
  field_simp

/-- **The arm-matching input.** -/
theorem armMatchingInput : ArmMatchingInput := by
  intro N hN θ hmono hmem
  obtain ⟨M, rfl⟩ : ∃ M, N = M + 1 := ⟨N - 1, by omega⟩
  classical
  have hrange : θ ⟨M, Nat.lt_succ_self M⟩ - θ ⟨0, Nat.succ_pos M⟩ < 2 * π := by
    have h1 := (hmem ⟨M, Nat.lt_succ_self M⟩).2
    have h2 := (hmem ⟨0, Nat.succ_pos M⟩).1
    linarith
  set p : Fin (M + 1) → ℝ := ArmWeights.wt θ with hp_def
  have hp : ∀ i, 0 < p i := fun i => ArmWeights.wt_pos hmono hrange i
  have hsum : ∑ i, p i = 2 := ArmWeights.sum_wt θ
  obtain ⟨g, s, hgpos, hgsum, hspos, hslt, harm⟩ :=
    ArmsGe.exists_config_arms_ge (Nat.succ_pos M) p hp hsum
  set x : Fin (M + 1) → ℝ := Config.pos g with hx_def
  set c : ℝ := -(∑ j, p j * x j) / 2 - π - ArmWeights.dir θ ⟨M, Nat.lt_succ_self M⟩ with hc_def
  set ψ : Fin (M + 1) → ℝ := fun j => x j + π + c with hψ_def
  set zs : Fin (M + 1) → ℂ := fun j => Complex.exp (((ψ j : ℝ) : ℂ) * Complex.I) with hzs_def
  have hzsnorm : ∀ j, ‖zs j‖ = 1 := by
    intro j
    rw [hzs_def]
    simp [Complex.norm_exp]
  refine ⟨zs, p, hzsnorm, hp, hsum, ?_⟩
  -- positions and tips
  have hx0 : ∀ j, 0 ≤ x j := fun j => Config.pos_nonneg (fun l => (hgpos l).le) j
  have hx2 : ∀ j, x j < 2 * π := fun j => Config.pos_lt_two_pi hgpos hgsum j
  have htip_lt : ∀ k, Config.tip g s k < 2 * π := fun k =>
    Config.tip_lt_two_pi hgpos hgsum hslt k
  have hx_lt_tip : ∀ k, x k < Config.tip g s k := fun k => Config.pos_lt_tip hspos k
  -- the direction attached to each arc is the prescribed one
  have hdir : ∀ k : Fin (M + 1),
      -(∑ j, p j * (x j + π + c)) / 2 + π * ∑ j ∈ Finset.univ.filter (fun j => k < j), p j
        = ArmWeights.dir θ k := by
    intro k
    have h1 : ∑ j, p j * (x j + π + c) = (∑ j, p j * x j) + (π + c) * 2 := by
      rw [← hsum, Finset.mul_sum, ← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl fun j _ => ?_
      ring
    rw [h1, ArmWeights.pi_mul_sum_gt θ k, hc_def]
    ring
  -- each arc contributes its whole segment
  have hseg : ∀ k : Fin (M + 1),
      segment ℝ 0 ((((4 : ℝ) ^ ((1 : ℝ) / ((M + 1 : ℕ) : ℝ)) : ℝ) : ℂ) *
          Complex.exp (((ArmWeights.dir θ k : ℝ) : ℂ) * Complex.I))
        ⊆ ExtRiemann.omitted zs p := by
    intro k
    set tk : ℝ := Config.tip g s k with htk_def
    set f : ℝ → ℝ := fun u => bMod ψ p (u + c) with hf_def
    have hcont : ContinuousOn f (Set.Icc (x k) tk) :=
      ((continuous_bMod ψ p (fun j => (hp j).le)).comp (continuous_id.add continuous_const))
        |>.continuousOn
    have hf0 : f (x k) = 0 := by
      rw [hf_def, hψ_def]
      simp only []
      rw [bMod_shift p x c (x k)]
      refine Finset.prod_eq_zero (Finset.mem_univ k) ?_
      simp only [sub_self]
      rw [show (0 : ℝ) / 2 = 0 by ring, Real.sin_zero, abs_zero, mul_zero,
        Real.zero_rpow (hp k).ne']
    -- the boundary values of the modulus lie in the omitted set
    have himg : ∀ u ∈ Set.Icc (x k) tk,
        ((f u : ℝ) : ℂ) * Complex.exp (((ArmWeights.dir θ k : ℝ) : ℂ) * Complex.I)
          ∈ ExtRiemann.omitted zs p := by
      intro u hu
      rcases eq_or_lt_of_le hu.1 with heq | hlt
      · rw [← heq, hf0]
        simpa using zero_mem_omitted zs p
      · have hu1 : ∀ j, -(2 * π) < u - x j := fun j => by
          have := hx0 k; have := hx2 j; linarith [hu.1]
        have hu2 : ∀ j, u - x j < 2 * π := fun j => by
          have := hx0 j; have := htip_lt k; linarith [hu.2]
        have hltj : ∀ j, j ≤ k → x j < u := by
          intro j hj
          rcases eq_or_lt_of_le hj with rfl | hjk
          · exact hlt
          · exact lt_trans (Config.pos_lt_pos hgpos hjk) hlt
        have hgej : ∀ j, k < j → u < x j := by
          intro j hj
          have h1 : Config.pos g k + g k ≤ Config.pos g j :=
            Config.pos_add_le_pos (fun l => (hgpos l).le) hj
          have h2 : tk < Config.pos g k + g k := Config.tip_lt_next hslt k
          exact lt_of_le_of_lt hu.2 (lt_of_lt_of_le h2 h1)
        have hext := ext_arc x p c u k hsum hu1 hu2 hltj hgej
        rw [hdir k] at hext
        -- the evaluation point is not an antipode, so the continuous extension agrees
        have hnd_u : ∀ j, Real.sin ((u - x j) / 2) ≠ 0 := by
          intro j
          have h1 : 0 < u - x k := by linarith
          have h2 : u - x k < g k := by
            have h3 := Config.tip_lt_next hslt k
            linarith [hu.2]
          have h4 := Config.sin_inner_sub_pos_ne_zero hgpos hgsum h1 h2 j
          have h5 : Config.pos g k + (u - x k) = u := by rw [hx_def]; ring
          rwa [h5] at h4
        set b : ℂ := Complex.exp (((-(u + c) : ℝ) : ℂ) * Complex.I) with hb_def
        have hbinv : b⁻¹ = Complex.exp ((((u + c) : ℝ) : ℂ) * Complex.I) := by
          rw [hb_def, ← Complex.exp_neg]
          congr 1
          push_cast
          ring
        have hnoroot : ¬ ∃ j, zs j + b⁻¹ = 0 := by
          rintro ⟨j, hj⟩
          rw [hbinv, hzs_def] at hj
          have heq : Complex.exp ((((u + c) : ℝ) : ℂ) * Complex.I)
              = Complex.exp ((((ψ j + π : ℝ)) : ℂ) * Complex.I) := by
            have hneg : Complex.exp ((((ψ j + π : ℝ)) : ℂ) * Complex.I)
                = -Complex.exp (((ψ j : ℝ) : ℂ) * Complex.I) := by
              rw [show (((ψ j + π : ℝ)) : ℂ) * Complex.I
                  = ((ψ j : ℝ) : ℂ) * Complex.I + (π : ℂ) * Complex.I by push_cast; ring,
                Complex.exp_add, Complex.exp_pi_mul_I]
              ring
            rw [hneg]
            simp only [] at hj
            linear_combination hj
          have hsin := (CotRows.exp_ne_exp_iff (u + c) (ψ j + π)).1
          have hcontra : Real.sin ((u + c - (ψ j + π)) / 2) = 0 := by
            by_contra hne0
            exact (CotRows.exp_ne_exp_iff (u + c) (ψ j + π)).2 hne0 heq
          have harg : (u + c - (ψ j + π)) / 2 = (u - x j) / 2 - π := by
            rw [hψ_def]; ring
          rw [harg, Real.sin_sub_pi] at hcontra
          exact hnd_u j (by linarith [hcontra])
        have hextC : ExtImage.extC zs p b = Starlike.ext zs p b := by
          rw [ExtImage.extC, CircleProduct.liftC, if_neg hnoroot, Starlike.ext]
        have hmembd : Starlike.ext zs p b ∈ ExtRiemann.omitted zs p := by
          rw [← hextC]
          refine StarArms.boundary_subset_omitted hzsnorm hp hsum ⟨b, ?_, rfl⟩
          rw [hb_def]
          simp [Metric.mem_sphere, Complex.norm_exp]
        rw [hzs_def, hψ_def] at hmembd ⊢
        rw [← hext]
        exact hmembd
    -- the tip reaches the target
    have hnd : ∀ j, Real.sin ((tk - x j) / 2) ≠ 0 := fun j =>
      Config.sin_tip_sub_pos_ne_zero hgpos hgsum hspos hslt k j
    have hftk : (4 : ℝ) ^ ((1 : ℝ) / ((M + 1 : ℕ) : ℝ)) ≤ f tk := by
      have h1 : f tk = Real.exp (LogPotential.pot p x tk) := by
        rw [hf_def, hψ_def]
        simp only []
        rw [bMod_shift p x c tk, LogPotential.exp_pot_eq_prod p x tk hnd]
      rw [h1]
      have h2 := harm k
      have h3 : Real.exp ((2 / ((M + 1 : ℕ) : ℝ)) * Real.log 2)
          ≤ Real.exp (LogPotential.pot p x tk) := Real.exp_le_exp.2 h2
      rwa [exp_target ((M + 1 : ℕ) : ℝ) (by positivity)] at h3
    have hbase := SegmentImage.segment_subset_of_ivt (le_of_lt (hx_lt_tip k)) hcont hf0
      (Set.right_mem_Icc.2 (le_of_lt (hx_lt_tip k)))
      (le_trans (Real.rpow_nonneg (by norm_num) _) hftk)
      (fun u _ => rfl) himg
    exact fun z hz => hbase (SegmentImage.segment_mono
      (Real.rpow_nonneg (by norm_num) _) hftk hz)
  -- every prescribed direction is one of the arcs
  intro z hz
  obtain ⟨i, hi⟩ := Hedgehog.mem_hedgehog.1 hz
  have hrev : EquilateralReduction.unitStar θ i
      = Complex.exp (((ArmWeights.dir θ i.rev : ℝ) : ℂ) * Complex.I) := by
    rw [EquilateralReduction.unitStar, ArmWeights.dir, Fin.rev_rev]
  rw [hrev] at hi
  exact hseg i.rev hi

end LeanEval.ArmBridge
