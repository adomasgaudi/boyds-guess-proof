-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/MaxInterior.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Vendor.MlgrahamDimitrov.MaxConfig

/-!
# The maximiser is interior, and every configuration is compared to it

The margin `δ` is chosen so that a configuration with a tip within `δ` of a position scores below a
fixed reference value. Everything else follows: the maximiser over the margin set is a maximiser over
*all* configurations, its tips can be moved to the arc maxima without leaving the set, and the point
the Konyagin–Lev bound produces lies inside one of the arcs rather than near a position.
-/

open Real LeanEval.LogPotential

namespace LeanEval.MaxInterior

variable {n : ℕ}

/-- **A small chord forces a small potential**, quantitatively. -/
theorem pot_lt_of_chord_lt (p x : Fin n → ℝ) (hp : ∀ j, 0 < p j) (hsum : ∑ j, p j = 2)
    {pmin : ℝ} (hpmin : 0 < pmin) (hpmin' : ∀ j, pmin ≤ p j)
    {c : ℝ} (hc : c ≤ 2 * Real.log 2) (i : Fin n) (t : ℝ)
    (hne : Real.sin ((t - x i) / 2) ≠ 0)
    (hchord : |2 * Real.sin ((t - x i) / 2)| < Real.exp ((c - 2 * Real.log 2) / pmin)) :
    pot p x t < c := by
  set ε : ℝ := |2 * Real.sin ((t - x i) / 2)| with hεdef
  have hεpos : 0 < ε := by
    rw [hεdef, abs_pos]
    simpa using hne
  have hbound := pot_le_of_chord_le p x (fun j => (hp j).le) hsum i t hεpos hne (le_refl ε)
  -- the logarithm of the chord is below the threshold, and negative
  have hA : Real.log ε < (c - 2 * Real.log 2) / pmin := by
    have := Real.log_lt_log hεpos hchord
    rwa [Real.log_exp] at this
  have hAnonpos : (c - 2 * Real.log 2) / pmin ≤ 0 := by
    apply div_nonpos_of_nonpos_of_nonneg _ hpmin.le
    linarith
  have hlogneg : Real.log ε < 0 := lt_of_lt_of_le hA hAnonpos
  have h1 : p i * Real.log ε ≤ pmin * Real.log ε :=
    mul_le_mul_of_nonpos_right (hpmin' i) hlogneg.le
  have h2 : pmin * Real.log ε < c - 2 * Real.log 2 := by
    have := (lt_div_iff₀ hpmin).1 hA
    linarith [this]
  have h3 : (2 - p i) * Real.log 2 ≤ 2 * Real.log 2 := by
    have hlog2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
    nlinarith [hp i]
  linarith [hbound, h1, h2, h3]

/-- The chord from a tip to its own arc's left endpoint. -/
lemma chord_left (g s : Fin n → ℝ) (k : Fin n) :
    |2 * Real.sin ((Config.tip g s k - Config.pos g k) / 2)| ≤ |s k| := by
  have : Config.tip g s k - Config.pos g k = s k := by simp [Config.tip]
  rw [this]
  exact abs_two_sin_half_le (s k)

/-- The chord from a tip to its own arc's right endpoint, wherever that endpoint sits. -/
lemma chord_right (g s : Fin n → ℝ) (k : Fin n) (y : ℝ) (hy : y = Config.pos g k + g k) :
    |2 * Real.sin ((Config.tip g s k - y) / 2)| ≤ |g k - s k| := by
  have h : Config.tip g s k - y = -(g k - s k) := by
    rw [hy]; simp only [Config.tip]; ring
  rw [h]
  have := abs_two_sin_half_le (-(g k - s k))
  rw [abs_neg] at this
  simpa using this

/-- The same chord, measured against the origin when the arc closes the circle. -/
lemma chord_wrap (g s : Fin n → ℝ) (k : Fin n) (hsum : ∑ l, g l = 2 * π)
    (hlast : (k : ℕ) + 1 = n) (hz : 0 < n) :
    |2 * Real.sin ((Config.tip g s k - Config.pos g ⟨0, hz⟩) / 2)| ≤ |g k - s k| := by
  rw [Config.pos_zero hz]
  have hend : Config.pos g k + g k = 2 * π := Config.pos_add_eq_two_pi hsum hlast
  have h : Config.tip g s k - 0 = -(g k - s k) + 2 * π := by
    simp only [Config.tip, sub_zero]
    linarith [hend]
  rw [h]
  have hshift : |2 * Real.sin ((-(g k - s k) + 2 * π) / 2)|
      = |2 * Real.sin ((-(g k - s k)) / 2)| := by
    have h2 : (-(g k - s k) + 2 * π) / 2 = (-(g k - s k)) / 2 + π := by ring
    rw [h2, Real.sin_add_pi]
    simp [abs_mul]
  rw [hshift]
  have := abs_two_sin_half_le (-(g k - s k))
  rw [abs_neg] at this
  simpa using this

/-- **Outside the margin set, the objective is below the reference value.** -/
theorem obj_lt_of_not_margin (p : Fin n → ℝ) (hne : (Finset.univ : Finset (Fin n)).Nonempty)
    (hp : ∀ j, 0 < p j) (hsum : ∑ j, p j = 2)
    {pmin : ℝ} (hpmin : 0 < pmin) (hpmin' : ∀ j, pmin ≤ p j)
    {c : ℝ} (hc : c ≤ 2 * Real.log 2)
    {δ : ℝ} (hδ : 0 < δ) (hδ' : δ ≤ Real.exp ((c - 2 * Real.log 2) / pmin))
    {g s : Fin n → ℝ} (hg : ∀ k, 0 < g k) (hgsum : ∑ k, g k = 2 * π)
    (hs : ∀ k, 0 < s k) (hs' : ∀ k, s k < g k)
    (hnot : (g, s) ∉ MaxConfig.margin δ) :
    MaxConfig.obj p hne (g, s) < c := by
  classical
  obtain ⟨k, hk⟩ : ∃ k : Fin n, s k < δ ∨ g k - s k < δ := by
    by_contra hcon
    push Not at hcon
    exact hnot ⟨hgsum, fun k => (hcon k).1, fun k => by linarith [(hcon k).2]⟩
  have hz : 0 < n := lt_of_le_of_lt (Nat.zero_le _) k.isLt
  have hbound : ∀ i : Fin n,
      |2 * Real.sin ((Config.tip g s k - Config.pos g i) / 2)| < δ →
      MaxConfig.obj p hne (g, s) < c := by
    intro i hchord
    have hsin : Real.sin ((Config.tip g s k - Config.pos g i) / 2) ≠ 0 :=
      Config.sin_tip_sub_pos_ne_zero hg hgsum hs hs' k i
    have hlt : pot p (Config.pos g) (Config.tip g s k) < c :=
      pot_lt_of_chord_lt p (Config.pos g) hp hsum hpmin hpmin' hc i _ hsin
        (lt_of_lt_of_le hchord hδ')
    refine lt_of_le_of_lt ?_ hlt
    exact Finset.inf'_le _ (Finset.mem_univ k)
  rcases hk with hleft | hright
  · refine hbound k (lt_of_le_of_lt (chord_left g s k) ?_)
    rw [abs_of_pos (hs k)]
    exact hleft
  · rcases lt_or_ge ((k : ℕ) + 1) n with hnext | hnext
    · refine hbound ⟨(k : ℕ) + 1, hnext⟩ (lt_of_le_of_lt
        (chord_right g s k (Config.pos g ⟨(k : ℕ) + 1, hnext⟩) (Config.pos_succ hnext)) ?_)
      rw [abs_of_pos (by linarith [hs' k] : (0 : ℝ) < g k - s k)]
      exact hright
    · have hlast : (k : ℕ) + 1 = n := le_antisymm k.isLt hnext
      refine hbound ⟨0, hz⟩ (lt_of_le_of_lt (chord_wrap g s k hgsum hlast hz) ?_)
      rw [abs_of_pos (by linarith [hs' k] : (0 : ℝ) < g k - s k)]
      exact hright

/-- On each arc the potential attains a maximum on the `δ`-shrunk closed sub-arc. -/
theorem exists_arc_max (p : Fin n → ℝ) {δ : ℝ} (hδ : 0 < δ) {g : Fin n → ℝ}
    (hg : ∀ k, 0 < g k) (hgsum : ∑ k, g k = 2 * π) (k : Fin n) (hk : 2 * δ ≤ g k) :
    ∃ u ∈ Set.Icc δ (g k - δ), ∀ v ∈ Set.Icc δ (g k - δ),
      pot p (Config.pos g) (Config.pos g k + v) ≤ pot p (Config.pos g) (Config.pos g k + u) := by
  have hnonempty : (Set.Icc δ (g k - δ)).Nonempty := ⟨δ, by constructor <;> linarith⟩
  have hcont : ContinuousOn (fun u : ℝ => pot p (Config.pos g) (Config.pos g k + u))
      (Set.Icc δ (g k - δ)) := by
    intro u hu
    refine ContinuousAt.continuousWithinAt ?_
    have hu0 : 0 < u := lt_of_lt_of_le hδ hu.1
    have hu1 : u < g k := lt_of_le_of_lt hu.2 (by linarith)
    have hnd : ∀ j, Real.sin ((Config.pos g k + u - Config.pos g j) / 2) ≠ 0 :=
      fun j => Config.sin_inner_sub_pos_ne_zero hg hgsum hu0 hu1 j
    have houter := continuousAt_pot_right p (Config.pos g) (Config.pos g k + u) hnd
    have hinner : ContinuousAt (fun v : ℝ => Config.pos g k + v) u :=
      continuousAt_const.add continuousAt_id
    exact houter.comp hinner
  obtain ⟨u, hu, hmax⟩ := isCompact_Icc.exists_isMaxOn hnonempty hcont
  exact ⟨u, hu, fun v hv => hmax hv⟩

/-- **The tips may be taken to be arc maxima.** -/
theorem exists_tips_max (p : Fin n → ℝ) {δ : ℝ} (hδ : 0 < δ) {g : Fin n → ℝ}
    (hg : ∀ k, 0 < g k) (hgsum : ∑ k, g k = 2 * π) (hgap : ∀ k, 2 * δ ≤ g k) :
    ∃ s' : Fin n → ℝ, (∀ k, δ ≤ s' k) ∧ (∀ k, s' k + δ ≤ g k) ∧
      ∀ k, ∀ v ∈ Set.Icc δ (g k - δ),
        pot p (Config.pos g) (Config.pos g k + v) ≤ pot p (Config.pos g) (Config.tip g s' k) := by
  choose s' hs'mem hs'max using fun k => exists_arc_max p hδ hg hgsum k (hgap k)
  refine ⟨s', fun k => (hs'mem k).1, fun k => by linarith [(hs'mem k).2], fun k v hv => ?_⟩
  simpa [Config.tip] using hs'max k v hv

end LeanEval.MaxInterior
