import Mathlib
import GodelMonodromy.TheoremJ.PerArc
import Vendor.MlgrahamDimitrov.KonyaginLev

/-!
# Theorem J (multi-length hedgehog inequality), proved

The frozen statement is `Challenge/TheoremJ.lean`. Proof (`explore/SN-ATTEMPT.md` §3.2, in the
vendored chart where `λ = 2/κ`):
1. move the points to `zs j = −w j`, so the boundary function is the vendored `bMod`;
2. every point of the circle lies on some arc, so `bMod ≤ max_k M k < λ` everywhere, and
   `2 − κ·liftC` has no zero on the closed disc (`KonyaginLev.zero_free`);
3. the mean value property gives `∫_{turn} gInt = 2π·log‖2 − κ‖` exactly;
4. the per-arc bound `total_bound_m` gives `∫_{turn} gInt ≥ 2π·log 2 − (1/n)·Σ_k m(M k/λ)`;
5. `log 2 − log|2 − 2/λ| = log(λ/(λ − 1))`.
-/

open Complex Real MeasureTheory Set

namespace GodelMonodromy.TheoremJ

open LeanEval.CircleProduct LeanEval.CircleBoundary LeanEval.TruncProfile
open LeanEval.BoundaryLink LeanEval.ArcPartition LeanEval.KonyaginLev

/-- **Every point of the circle lies on an arc.** If `τ 0 < … < τ m = τ 0 + 2π`, then for each
real `θ` some `k < m` and some integer `z` put `θ − z·2π` in `[τ k, τ (k+1)]`. -/
theorem exists_arc_of_turn {m : ℕ} {τ : ℕ → ℝ} (hm : 0 < m)
    (hturn : τ m = τ 0 + 2 * π) (θ : ℝ) :
    ∃ k < m, ∃ z : ℤ, θ - (z : ℝ) * (2 * π) ∈ Icc (τ k) (τ (k + 1)) := by
  set θ' := toIcoMod Real.two_pi_pos (τ 0) θ with hθ'
  have hmem : θ' ∈ Ico (τ 0) (τ 0 + 2 * π) := toIcoMod_mem_Ico _ _ _
  have hθ'eq : θ' = θ - (toIcoDiv Real.two_pi_pos (τ 0) θ : ℝ) * (2 * π) := by
    rw [hθ', ← self_sub_toIcoDiv_zsmul, zsmul_eq_mul]
  have hex : ∃ k, θ' < τ (k + 1) := ⟨m - 1, by rw [Nat.sub_add_cancel hm, hturn]; exact hmem.2⟩
  classical
  refine ⟨Nat.find hex, ?_, toIcoDiv Real.two_pi_pos (τ 0) θ, ?_⟩
  · have := Nat.find_min' hex (show θ' < τ (m - 1 + 1) by
      rw [Nat.sub_add_cancel hm, hturn]; exact hmem.2)
    omega
  · rw [← hθ'eq]
    refine ⟨?_, (Nat.find_spec hex).le⟩
    rcases Nat.eq_zero_or_pos (Nat.find hex) with h0 | hpos
    · rw [h0]; exact hmem.1
    · have hmin := Nat.find_min hex (show Nat.find hex - 1 < Nat.find hex by omega)
      rw [Nat.sub_add_cancel hpos] at hmin
      exact not_lt.mp hmin

/-- **The mean value identity.** If `2 − κ·liftC` has no zero on the closed unit disc, the integral
of `gInt` over any full turn is `2π·log‖2 − κ‖` (vendored `log_norm_nonneg`, kept as an equality). -/
theorem integral_gInt_turn {N : ℕ} {zs : Fin N → ℂ} {φ p : Fin N → ℝ}
    (hzs : ∀ j, zs j = Complex.exp ((φ j : ℂ) * Complex.I))
    (hp : ∀ j, 0 < p j) {κ : ℝ}
    (hne : ∀ z ∈ Metric.closedBall (0 : ℂ) 1, (2 : ℂ) - (κ : ℂ) * liftC zs p z ≠ 0) (τ₀ : ℝ) :
    (∫ θ in τ₀..(τ₀ + 2 * π), gInt φ p κ θ) = 2 * π * Real.log ‖(2 : ℂ) - (κ : ℂ)‖ := by
  have hpi : (0 : ℝ) < π := Real.pi_pos
  have hshift : (∫ θ in τ₀..(τ₀ + 2 * π), gInt φ p κ θ)
      = ∫ θ in (0 : ℝ)..(0 + 2 * π), gInt φ p κ θ :=
    (periodic_gInt φ p κ).intervalIntegral_add_eq τ₀ 0
  have hident : (∫ θ in (0 : ℝ)..(0 + 2 * π), gInt φ p κ θ)
      = ∫ θ in (0 : ℝ)..(2 * π),
          Real.log ‖(2 : ℂ) - (κ : ℂ) * liftC zs p (circleMap 0 1 θ)‖ := by
    rw [zero_add]
    refine intervalIntegral.integral_congr fun θ _ => ?_
    have hcm : circleMap 0 1 θ = Complex.exp ((θ : ℂ) * Complex.I) := by
      rw [circleMap]
      push_cast
      ring
    rw [gInt, hcm, liftC_circle hzs hp θ]
    push_cast
    ring_nf
  have hnorm : ∀ j, ‖zs j‖ = 1 := fun j => by
    rw [hzs j, Complex.norm_exp_ofReal_mul_I]
  have havg := circleAverage_boundary hnorm hp hne
  rw [Real.circleAverage_def, smul_eq_mul] at havg
  rw [hshift, hident]
  have h2pi : (2 * π) ≠ 0 := by positivity
  rw [← havg]
  field_simp

/-- **Theorem J** (multi-length hedgehog inequality, `explore/SN-ATTEMPT.md` §3.2).
Points `w j` on the unit circle with weights `q j > 0` summing to `2n`; arcs `[τ k, τ (k+1)]`,
`k < m`, covering one turn, whose endpoints are the zeros of `H θ = ∏ⱼ ‖e^{iθ} − w j‖ ^ q j` and
whose interiors contain no zero; caps `M k ≥ H` on arc `k`; and `λ > M k` for every arc. Then
`2π·log(λ/(λ−1)) ≤ (1/n)·Σ_{k<m} ∫₀^{M k/λ} (2/s)·arcsin s ds`. -/
theorem theorem_J {N : ℕ} (w : Fin N → ℂ) (hw : ∀ j, ‖w j‖ = 1)
    (q : Fin N → ℝ) (hq : ∀ j, 0 < q j) (n : ℝ) (hsum : ∑ j, q j = 2 * n)
    (m : ℕ) (τ : ℕ → ℝ) (hτ : ∀ k < m, τ k < τ (k + 1)) (hturn : τ m = τ 0 + 2 * π)
    (hzero : ∀ k ≤ m, ∏ j, ‖Complex.exp ((τ k : ℂ) * Complex.I) - w j‖ ^ q j = 0)
    (hfree : ∀ k < m, ∀ θ ∈ Ioo (τ k) (τ (k + 1)),
      ∏ j, ‖Complex.exp ((θ : ℂ) * Complex.I) - w j‖ ^ q j ≠ 0)
    (M : ℕ → ℝ)
    (hM : ∀ k < m, ∀ θ ∈ Icc (τ k) (τ (k + 1)),
      ∏ j, ‖Complex.exp ((θ : ℂ) * Complex.I) - w j‖ ^ q j ≤ M k)
    (lam : ℝ) (hlam : ∀ k < m, M k < lam) :
    2 * π * Real.log (lam / (lam - 1))
      ≤ (1 / n) * ∑ k ∈ Finset.range m, ∫ s in (0 : ℝ)..(M k / lam), 2 / s * Real.arcsin s := by
  classical
  have hpi : (0 : ℝ) < π := Real.pi_pos
  -- 1. the vendored chart: `zs j = −w j = exp(i φ j)`
  set zs : Fin N → ℂ := fun j => -w j with hzsdef
  set φ : Fin N → ℝ := fun j => Complex.arg (zs j) with hφdef
  have hnormzs : ∀ j, ‖zs j‖ = 1 := fun j => by simp [hzsdef, hw j]
  have hzs : ∀ j, zs j = Complex.exp ((φ j : ℂ) * Complex.I) := by
    intro j
    conv_lhs => rw [← Complex.norm_mul_exp_arg_mul_I (zs j)]
    rw [hnormzs j]
    push_cast
    ring
  have hH : ∀ θ : ℝ, ∏ j, ‖Complex.exp ((θ : ℂ) * Complex.I) - w j‖ ^ q j = bMod φ q θ := by
    intro θ
    rw [← bMod_eq_prod hzs hq θ]
    refine Finset.prod_congr rfl fun j _ => ?_
    rw [hzsdef]
    congr 2
    ring
  -- basic positivity: there are points, arcs, `n > 0`, `M k ≥ 0`, `λ > 0`
  have hm : 0 < m := by
    rcases Nat.eq_zero_or_pos m with h | h
    · rw [h] at hturn; linarith
    · exact h
  have hN : 0 < N := by
    rcases Nat.eq_zero_or_pos N with h | h
    · subst h
      have := hzero 0 (Nat.zero_le _)
      simp at this
    · exact h
  have hn : 0 < n := by
    have : 0 < ∑ j, q j := Finset.sum_pos (fun j _ => hq j) ⟨⟨0, hN⟩, Finset.mem_univ _⟩
    linarith
  have hM0 : ∀ k < m, 0 ≤ M k := by
    intro k hk
    have := hM k hk (τ k) ⟨le_rfl, (hτ k hk).le⟩
    rw [hzero k hk.le] at this
    exact this
  have hlam0 : 0 < lam := lt_of_le_of_lt (hM0 0 hm) (hlam 0 hm)
  -- 2. a global cap below `λ`, hence zero-freeness
  set Mg : ℝ := (Finset.range m).sup' (Finset.nonempty_range_iff.mpr hm.ne') M with hMgdef
  have hMglam : Mg < lam := by
    rw [hMgdef, Finset.sup'_lt_iff]
    exact fun k hk => hlam k (Finset.mem_range.mp hk)
  have hMg0 : 0 ≤ Mg := le_trans (hM0 0 hm)
    (Finset.le_sup' M (Finset.mem_range.mpr hm))
  have hglob : ∀ θ : ℝ, bMod φ q θ ≤ Mg := by
    intro θ
    obtain ⟨k, hk, z, hz⟩ := exists_arc_of_turn hm hturn θ
    have hper : bMod φ q (θ - (z : ℝ) * (2 * π)) = bMod φ q θ :=
      (periodic_bMod φ q).sub_int_mul_eq z
    rw [← hper, ← hH]
    exact le_trans (hM k hk _ hz) (Finset.le_sup' M (Finset.mem_range.mpr hk))
  set κ : ℝ := 2 / lam with hκdef
  have hκ : 0 < κ := by positivity
  have hκM : κ * Mg < 2 := by
    rw [hκdef, div_mul_eq_mul_div, div_lt_iff₀ hlam0]
    linarith
  have hne := zero_free hzs hq hκ hκM hglob
  have hlam1 : lam ≠ 1 := by
    intro h1
    have h0 := hne 0 (Metric.mem_closedBall_self zero_le_one)
    rw [liftC_zero hnormzs, hκdef, h1] at h0
    norm_num at h0
  -- 3. the exact value of the turn integral
  have hval := integral_gInt_turn hzs hq hne (τ 0)
  -- 4. the per-arc lower bound
  have hex : ∀ k, ∀ j : Fin N, ∃ K : ℤ, k < m → ∀ ε ∈ Ioo (τ k) (τ (k + 1)),
      ε - φ j - (K : ℝ) * (2 * π) ∈ Ioo (-π) π := by
    intro k j
    by_cases hk : k < m
    · have hnone : ∀ ε ∈ Ioo (τ k) (τ (k + 1)), red (ε - φ j) ≠ π := by
        intro ε hε hcon
        exact hfree k hk ε hε (by rw [hH]; exact bMod_eq_zero_of_red_pi φ q hq hcon)
      obtain ⟨K, hK⟩ := exists_offset (φ := φ j) (hτ k hk) hnone
      exact ⟨K, fun _ => hK⟩
    · exact ⟨0, fun h => absurd h hk⟩
  choose kk hkk using hex
  set dd : ℕ → ℝ := fun k => -(∑ j, q j * (φ j + (kk k j : ℝ) * (2 * π))) / 2 with hdddef
  have hbarg : ∀ k < m, ∀ θ ∈ Ioo (τ k) (τ (k + 1)), bArg φ q θ = n * θ + dd k := by
    intro k hk θ hθ
    rw [bArg_affine φ q (kk k) (fun j => Ioo_subset_Ioc_self (hkk k j hk θ hθ)), hsum]
    show _ = n * θ + -(∑ j, q j * (φ j + (kk k j : ℝ) * (2 * π))) / 2
    ring
  have hz : ∀ k, k ≤ m → bMod φ q (τ k) = 0 := fun k hk => by rw [← hH]; exact hzero k hk
  have hcont : Continuous (gInt φ q κ) := continuous_gInt hzs hq hne
  have hMb : ∀ k < m, ∀ t, tProfile φ q κ n (dd k) (τ k) (τ (k + 1)) t ≤ κ * M k := by
    intro k hk t
    rw [tProfile, truncMod]
    split_ifs with h1 h2
    · refine mul_le_mul_of_nonneg_left ?_ hκ.le
      rw [← hH]
      exact hM k hk _ ⟨h1, h2⟩
    · exact mul_nonneg hκ.le (hM0 k hk)
    · exact mul_nonneg hκ.le (hM0 k hk)
  have hκM1 : ∀ k < m, κ * M k < 2 := by
    intro k hk
    rw [hκdef, div_mul_eq_mul_div, div_lt_iff₀ hlam0]
    linarith [hlam k hk]
  have hlow := total_bound_m (fun j => (hq j).le) hκ hn τ kk dd (fun k hk => (hτ k hk).le)
    (fun k hk j => hkk k j hk) hz hbarg (fun k => κ * M k)
    (fun k hk => mul_nonneg hκ.le (hM0 k hk)) hκM1 hMb
    (fun k _ => hcont.intervalIntegrable _ _)
  rw [hturn, hval] at hlow
  -- 5. algebra
  have hcap : ∀ k, κ * M k / 2 = M k / lam := fun k => by rw [hκdef]; field_simp
  have hsplit : ∀ k, n⁻¹ * (n * (τ (k + 1) - τ k) * Real.log 2
        + ∫ s in (0 : ℝ)..(κ * M k / 2), -(2 / s * Real.arcsin s))
      = Real.log 2 * (τ (k + 1) - τ k)
        - n⁻¹ * ∫ s in (0 : ℝ)..(M k / lam), 2 / s * Real.arcsin s := by
    intro k
    rw [hcap k, intervalIntegral.integral_neg]
    field_simp
    ring
  rw [Finset.sum_congr rfl fun k _ => hsplit k, Finset.sum_sub_distrib, ← Finset.mul_sum,
    ← Finset.mul_sum, Finset.sum_range_sub τ m, hturn] at hlow
  have hnorm2 : ‖(2 : ℂ) - (κ : ℂ)‖ = |2 * (lam - 1) / lam| := by
    rw [show (2 : ℂ) - (κ : ℂ) = ((2 * (lam - 1) / lam : ℝ) : ℂ) by
      have hl : (lam : ℂ) ≠ 0 := by exact_mod_cast hlam0.ne'
      rw [hκdef]; push_cast; field_simp, Complex.norm_real, Real.norm_eq_abs]
  have hlog : Real.log ‖(2 : ℂ) - (κ : ℂ)‖ = Real.log 2 - Real.log (lam / (lam - 1)) := by
    have hl1 : lam - 1 ≠ 0 := sub_ne_zero.mpr hlam1
    rw [hnorm2, Real.log_abs, Real.log_div (by positivity) hlam0.ne',
      Real.log_mul two_ne_zero hl1, Real.log_div hlam0.ne' hl1]
    ring
  rw [hlog] at hlow
  rw [one_div]
  nlinarith [hlow]

end GodelMonodromy.TheoremJ
