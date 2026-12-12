-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/ArmsGe.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Vendor.MlgrahamDimitrov.Realize

/-!
# Every arm of the optimal configuration clears the bound

The assembly. Take the configuration maximising the shortest arm on the margin set, move its tips to
the arc maxima, and observe:

* it maximises the shortest arm over **all** configurations, because everything outside the margin
  set scores below the reference value;
* hence the positions are a local maximum in `ℝⁿ`, so all arms are equal (`Equalize`);
* the Konyagin–Lev point lies inside one of the arcs, so the common value is at least `(2/n)·log 2`.

The conclusion: **a configuration all of whose arms are at least `4^{1/n}`.**
-/

open Real LeanEval.LogPotential

namespace LeanEval.ArmsGe

variable {n : ℕ}

theorem exists_config_arms_ge (hz : 0 < n) (p : Fin n → ℝ)
    (hp : ∀ j, 0 < p j) (hsum : ∑ j, p j = 2) :
    ∃ g s : Fin n → ℝ, (∀ k, 0 < g k) ∧ (∑ k, g k = 2 * π) ∧ (∀ k, 0 < s k) ∧ (∀ k, s k < g k) ∧
      ∀ k, (2 / (n : ℝ)) * Real.log 2 ≤ pot p (Config.pos g) (Config.tip g s k) := by
  classical
  have hne : (Finset.univ : Finset (Fin n)).Nonempty := ⟨⟨0, hz⟩, Finset.mem_univ _⟩
  have hnpos : (0 : ℝ) < n := Nat.cast_pos.2 hz
  have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast hz
  have hlog2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  -- the smallest weight
  obtain ⟨i₀, -, hi₀⟩ := Finset.exists_min_image Finset.univ p hne
  set pmin : ℝ := p i₀ with hpmin_def
  have hpmin : 0 < pmin := hp i₀
  have hpmin' : ∀ j, pmin ≤ p j := fun j => hi₀ j (Finset.mem_univ j)
  -- the target and the reference value
  set target : ℝ := (2 / (n : ℝ)) * Real.log 2 with htarget_def
  have htarget_le : target ≤ 2 * Real.log 2 := by
    rw [htarget_def]
    have : (2 : ℝ) / n ≤ 2 := by
      rw [div_le_iff₀ hnpos]; nlinarith
    nlinarith
  set c : ℝ := min (MaxConfig.obj p hne (MaxConfig.unif n)) target with hc_def
  have hc : c ≤ 2 * Real.log 2 := le_trans (min_le_right _ _) htarget_le
  have hc_target : c ≤ target := min_le_right _ _
  have hc_unif : c ≤ MaxConfig.obj p hne (MaxConfig.unif n) := min_le_left _ _
  -- the margin
  set E : ℝ := Real.exp ((c - 2 * Real.log 2) / pmin) with hE_def
  have hE : 0 < E := Real.exp_pos _
  set δ : ℝ := min (π / n) (E / 2) with hδ_def
  have hδ : 0 < δ := lt_min (by positivity) (by positivity)
  have hδ1 : δ ≤ π / n := min_le_left _ _
  have hδ2 : 2 * δ ≤ E := by
    have := min_le_right (π / n) (E / 2)
    rw [← hδ_def] at this
    linarith
  have hδ3 : δ ≤ E := by linarith
  -- the maximiser on the margin set
  obtain ⟨z, hzmem, hzmax⟩ := MaxConfig.exists_max p hne hδ hδ1
  set g : Fin n → ℝ := z.1 with hg_def
  have hgsum : ∑ k, g k = 2 * π := hzmem.1
  have hgpos : ∀ k, 0 < g k := fun k => MaxConfig.gap_pos_of_mem_margin hδ hzmem k
  have hgap : ∀ k, 2 * δ ≤ g k := fun k => by
    have h1 := hzmem.2.1 k
    have h2 := hzmem.2.2 k
    linarith
  -- move the tips to the arc maxima
  obtain ⟨s, hs1, hs2, hsmax⟩ := MaxInterior.exists_tips_max p hδ hgpos hgsum hgap
  have hspos : ∀ k, 0 < s k := fun k => lt_of_lt_of_le hδ (hs1 k)
  have hslt : ∀ k, s k < g k := fun k => by have := hs2 k; linarith
  have hzmem' : (g, s) ∈ MaxConfig.margin δ := ⟨hgsum, hs1, hs2⟩
  -- the new configuration is at least as good, hence also maximal
  have hbetter : MaxConfig.obj p hne z ≤ MaxConfig.obj p hne (g, s) := by
    refine Finset.le_inf' hne _ fun k _ => ?_
    refine le_trans ?_ (hsmax k (z.2 k) ⟨hzmem.2.1 k, by have := hzmem.2.2 k; linarith⟩)
    exact Finset.inf'_le _ (Finset.mem_univ k)
  set M : ℝ := MaxConfig.obj p hne (g, s) with hM_def
  have hMmax : ∀ w ∈ MaxConfig.margin (n := n) δ, MaxConfig.obj p hne w ≤ M := fun w hw =>
    le_trans (hzmax w hw) hbetter
  -- every configuration whatsoever is compared to it
  have hglobal : ∀ g' s' : Fin n → ℝ, (∀ k, 0 < g' k) → (∑ k, g' k = 2 * π) →
      (∀ k, 0 < s' k) → (∀ k, s' k < g' k) → MaxConfig.obj p hne (g', s') ≤ M := by
    intro g' s' hg' hg's hs' hs'l
    by_cases hmem : (g', s') ∈ MaxConfig.margin δ
    · exact hMmax _ hmem
    · have hlt := MaxInterior.obj_lt_of_not_margin p hne hp hsum hpmin hpmin' hc hδ hδ3
        hg' hg's hs' hs'l hmem
      have hunif : MaxConfig.obj p hne (MaxConfig.unif n) ≤ M :=
        hMmax _ (MaxConfig.unif_mem_margin hz hδ hδ1)
      linarith [hc_unif]
  -- the positions form a local maximum in `ℝⁿ`
  set x : Fin n → ℝ := Config.pos g with hx_def
  set θ : Fin n → ℝ := fun k => Config.tip g s k with hθ_def
  set η : ℝ := δ / 2 with hη_def
  have hη : 0 < η := by positivity
  have hηs : ∀ k, 2 * η ≤ s k := fun k => by
    have := hs1 k; rw [hη_def]; linarith
  have hηg : ∀ k, 2 * η ≤ g k - s k := fun k => by
    have := hs2 k; rw [hη_def]; linarith
  have hlocal : ∀ y ∈ Realize.near η x, ∃ k, pot p y (θ k) ≤ M := by
    intro y hy
    set g' : Fin n → ℝ := Realize.gaps hz y with hg'_def
    set c₀ : ℝ := y ⟨0, hz⟩ with hc₀_def
    set s' : Fin n → ℝ := fun k => θ k - y k with hs'_def
    have hoff := fun k => Realize.offsets_mem hz hgpos hgsum hη hηs hηg hy k
    have hs'pos : ∀ k, 0 < s' k := fun k => (hoff k).1
    have hs'lt : ∀ k, s' k < g' k := fun k => (hoff k).2
    have hg'sum : ∑ k, g' k = 2 * π := Realize.sum_gaps hz y
    have hg'pos : ∀ k, 0 < g' k := fun k => lt_trans (hs'pos k) (hs'lt k)
    have hposeq : ∀ k, Config.pos g' k = y k - c₀ := fun k => Realize.pos_gaps hz y k
    have htipeq : ∀ k, Config.tip g' s' k = θ k - c₀ := by
      intro k
      simp only [Config.tip, hs'_def]
      rw [hposeq k]
      ring
    have hobj := hglobal g' s' hg'pos hg'sum hs'pos hs'lt
    obtain ⟨k, -, hk⟩ := Finset.exists_mem_eq_inf' hne
      (fun k => pot p (Config.pos g') (Config.tip g' s' k))
    refine ⟨k, ?_⟩
    have hval : pot p (Config.pos g') (Config.tip g' s' k) ≤ M := by
      rw [← hk]; exact hobj
    have hrot : pot p (Config.pos g') (Config.tip g' s' k) = pot p y (θ k) := by
      have := pot_rotate p (Config.pos g') (Config.tip g' s' k) c₀
      rw [← this]
      congr 1
      · funext j; rw [hposeq j]; ring
      · rw [htipeq k]; ring
    rwa [hrot] at hval
  -- all arms are equal at the optimum
  have hndg : ∀ k j, Real.sin ((θ k - x j) / 2) ≠ 0 := fun k j =>
    Config.sin_tip_sub_pos_ne_zero hgpos hgsum hspos hslt k j
  have hall : ∀ k, pot p x (θ k) = M := by
    refine Equalize.all_active (L := fun k y => pot p y (θ k))
      (f := fun k => ∑ j, Equalize.row p (θ k) x j •
        (ContinuousLinearMap.proj j : (Fin n → ℝ) →L[ℝ] ℝ))
      (Realize.isOpen_near η x) (Realize.mem_near_self hη x) hp ?_ ?_ ?_ hlocal ?_ ?_ hndg
    · intro k v
      simp
    · intro k
      exact hasFDerivAt_pot p (θ k) x (hndg k)
    · intro k
      exact Finset.inf'_le _ (Finset.mem_univ k)
    · intro a b hab
      by_contra hne'
      exact (CotRows.exp_ne_exp_iff (θ a) (θ b)).2
        (Config.sin_tip_sub_tip_ne_zero hgpos hgsum hspos hslt hne') hab
    · intro a b hab
      by_contra hne'
      exact (CotRows.exp_ne_exp_iff (x a) (x b)).2
        (Config.sin_pos_sub_pos_ne_zero hgpos hgsum hne') hab
  refine ⟨g, s, hgpos, hgsum, hspos, hslt, fun k => ?_⟩
  rw [show Config.tip g s k = θ k from rfl, hall k]
  -- Konyagin–Lev supplies a point of the circle at the target height
  obtain ⟨t, htnd, htge⟩ := exists_pot_ge hz p x hp hsum
  set m₀ : ℤ := ⌊t / (2 * π)⌋ with hm₀
  set t' : ℝ := t - m₀ * (2 * π) with ht'
  have hpi : (0 : ℝ) < 2 * π := by positivity
  have hper : pot p x t' = pot p x t := by
    have h := pot_add_int_two_pi p x t' m₀
    have h2 : t' + (m₀ : ℝ) * (2 * π) = t := by rw [ht']; ring
    rw [h2] at h
    exact h.symm
  have hfr : t' = 2 * π * Int.fract (t / (2 * π)) := by
    rw [Int.fract, ht', hm₀]
    field_simp
  have ht'0 : 0 ≤ t' := by
    rw [hfr]
    exact mul_nonneg hpi.le (Int.fract_nonneg _)
  have ht'2 : t' < 2 * π := by
    rw [hfr]
    nlinarith [Int.fract_lt_one (t / (2 * π)), hpi]
  have htnd' : ∀ j, Real.sin ((t' - x j) / 2) ≠ 0 := by
    intro j
    have h : (t' - x j) / 2 = (t - x j) / 2 + (-m₀ : ℤ) * π := by
      rw [ht']; push_cast; ring
    rw [h, Real.sin_add_int_mul_pi]
    exact mul_ne_zero (zpow_ne_zero _ (by norm_num)) (htnd j)
  -- it lies inside one of the arcs, at distance at least `δ` from both ends
  obtain ⟨k₀, hk₀1, hk₀2⟩ := Config.exists_arc hgpos hgsum hz ht'0 ht'2
  set u : ℝ := t' - Config.pos g k₀ with hu_def
  have hu0 : 0 ≤ u := by rw [hu_def]; linarith
  have hug : u < g k₀ := by rw [hu_def]; linarith
  have hge_c : c ≤ pot p x t' := by rw [hper]; linarith [hc_target, htge]
  have hchord : ∀ i : Fin n, |2 * Real.sin ((t' - x i) / 2)| < E → False := by
    intro i hlt
    have := MaxInterior.pot_lt_of_chord_lt p x hp hsum hpmin hpmin' hc i t' (htnd' i) hlt
    linarith [hge_c]
  have hu1 : δ ≤ u := by
    by_contra hcon
    push Not at hcon
    refine hchord k₀ (lt_of_le_of_lt ?_ (lt_of_lt_of_le hcon hδ3))
    have h1 : t' - x k₀ = u := by rw [hu_def]
    rw [h1]
    have h2 := abs_two_sin_half_le u
    rw [abs_of_nonneg hu0] at h2
    exact h2
  have hu2 : u ≤ g k₀ - δ := by
    by_contra hcon
    push Not at hcon
    have hgu : |g k₀ - u| = g k₀ - u := abs_of_pos (by linarith)
    rcases lt_or_ge ((k₀ : ℕ) + 1) n with hnext | hnext
    · refine hchord ⟨(k₀ : ℕ) + 1, hnext⟩ (lt_of_le_of_lt ?_ (lt_of_lt_of_le (by linarith) hδ3))
      have h1 : t' - x ⟨(k₀ : ℕ) + 1, hnext⟩ = -(g k₀ - u) := by
        rw [hx_def, Config.pos_succ hnext, hu_def]; ring
      rw [h1]
      have := abs_two_sin_half_le (-(g k₀ - u))
      rw [abs_neg] at this
      linarith [this, hgu]
    · have hlast : (k₀ : ℕ) + 1 = n := le_antisymm k₀.isLt hnext
      have hend : Config.pos g k₀ + g k₀ = 2 * π := Config.pos_add_eq_two_pi hgsum hlast
      refine hchord ⟨0, hz⟩ (lt_of_le_of_lt ?_ (lt_of_lt_of_le (by linarith) hδ3))
      have h1 : t' - x ⟨0, hz⟩ = -(g k₀ - u) + 2 * π := by
        rw [hx_def, Config.pos_zero hz, hu_def]
        linarith [hend]
      rw [h1]
      have hshift : |2 * Real.sin ((-(g k₀ - u) + 2 * π) / 2)|
          = |2 * Real.sin ((-(g k₀ - u)) / 2)| := by
        have h2 : (-(g k₀ - u) + 2 * π) / 2 = (-(g k₀ - u)) / 2 + π := by ring
        rw [h2, Real.sin_add_pi]
        simp [abs_mul]
      rw [hshift]
      have := abs_two_sin_half_le (-(g k₀ - u))
      rw [abs_neg] at this
      linarith [this, hgu]
  -- the arc maximum dominates it
  have hdom := hsmax k₀ u ⟨hu1, hu2⟩
  have heq : Config.pos g k₀ + u = t' := by rw [hu_def]; ring
  rw [heq] at hdom
  have : pot p x t' ≤ M := by
    rw [hall k₀] at hdom
    exact hdom
  linarith [hper ▸ htge, this]

end LeanEval.ArmsGe
