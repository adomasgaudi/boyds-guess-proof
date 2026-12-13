import Mathlib

/-!
# T1: Schur–Cohn inequalities for real polynomials without roots in the closed unit disc

AI-only (Lean team member T1, 12 Dec 2026), unrefereed.  New file; edits nothing; imports only Mathlib.

For `p ∈ ℝ[X]` with no complex root in the closed unit disc (`NoDiscRoot p`) and `N ≥ deg p`, write
`p^♮ = reflect N p = X^N p(1/X)`.  Then
* `blaschke_le`: `|p^♮(z)| ≤ |p(z)|` for `|z| ≤ 1` (so `p^♮/p` is a Schur function);
* `coeff_N_lt`: `|p_N| < |p_0|` when `N ≥ 1` (so its value at `0` has modulus `< 1`);
* `noDiscRoot_step`: for `|γ| < 1`, `ε = ±1`, the Schur–Cohn transform `p − γ ε p^♮` again has no root in the
  closed disc.
Proofs: factor `p` over `ℂ`; each factor satisfies `|1 − r z| ≤ |z − r̄|` for `|r| > 1 ≥ |z|`, because
`|z − r̄|² − |1 − r z|² = (1 − |z|²)(|r|² − 1)`; real coefficients give `|p(z̄)| = |p(z)|`.
-/

namespace BoydTeam.T1

open Polynomial Complex

noncomputable section

/-- `p` has no complex root `z` with `|z| ≤ 1`. -/
def NoDiscRoot (p : ℝ[X]) : Prop := ∀ z : ℂ, ‖z‖ ≤ 1 → aeval z p ≠ 0

theorem aeval_conj_real (p : ℝ[X]) (z : ℂ) :
    aeval ((starRingEnd ℂ) z) p = (starRingEnd ℂ) (aeval z p) :=
  aeval_algHom_apply Complex.conjAe.toAlgHom z p

theorem norm_aeval_conj (p : ℝ[X]) (z : ℂ) : ‖aeval ((starRingEnd ℂ) z) p‖ = ‖aeval z p‖ := by
  rw [aeval_conj_real, Complex.norm_conj]

theorem NoDiscRoot.ne_zero {p : ℝ[X]} (h : NoDiscRoot p) : p ≠ 0 := by
  intro h0; exact h 0 (by simp) (by simp [h0])

theorem NoDiscRoot.coeff_zero_ne {p : ℝ[X]} (h : NoDiscRoot p) : p.coeff 0 ≠ 0 := by
  intro h0
  apply h 0 (by simp)
  rw [aeval_def, eval₂_at_zero, h0, map_zero]

/-- Factorisation over `ℂ`: `p(z) = L ∏ (z − r)` over the complex roots `r` of `p`. -/
theorem aeval_eq_prod (p : ℝ[X]) (z : ℂ) :
    aeval z p = (p.leadingCoeff : ℂ) * ((p.aroots ℂ).map (fun r => z - r)).prod := by
  have hs : (p.map (algebraMap ℝ ℂ)).Splits := IsAlgClosed.splits _
  rw [aeval_def, ← eval_map, hs.eval_eq_prod_roots, aroots_def,
    leadingCoeff_map_of_injective (algebraMap ℝ ℂ).injective]
  rfl

theorem card_aroots (p : ℝ[X]) : Multiset.card (p.aroots ℂ) = p.natDegree := by
  have hs : (p.map (algebraMap ℝ ℂ)).Splits := IsAlgClosed.splits _
  rw [aroots_def, ← hs.natDegree_eq_card_roots, natDegree_map_eq_of_injective (algebraMap ℝ ℂ).injective]

theorem NoDiscRoot.root_gt {p : ℝ[X]} (h : NoDiscRoot p) {r : ℂ} (hr : r ∈ p.aroots ℂ) : 1 < ‖r‖ := by
  by_contra hle
  push Not at hle
  exact h r hle (mem_aroots.mp hr).2

/-- One factor: `|1 − r z| ≤ |z − r̄|` for `|z| ≤ 1 ≤ |r|`. -/
theorem factor_le {r z : ℂ} (hr : 1 ≤ ‖r‖) (hz : ‖z‖ ≤ 1) :
    ‖1 - r * z‖ ≤ ‖z - (starRingEnd ℂ) r‖ := by
  have key : ‖z - (starRingEnd ℂ) r‖ ^ 2 - ‖1 - r * z‖ ^ 2 = (1 - ‖z‖ ^ 2) * (‖r‖ ^ 2 - 1) := by
    rw [← Complex.normSq_eq_norm_sq, ← Complex.normSq_eq_norm_sq, ← Complex.normSq_eq_norm_sq,
      ← Complex.normSq_eq_norm_sq]
    simp only [Complex.normSq_apply, Complex.sub_re, Complex.sub_im, Complex.mul_re, Complex.mul_im,
      Complex.conj_re, Complex.conj_im, Complex.one_re, Complex.one_im]
    ring
  have h1 : 0 ≤ 1 - ‖z‖ ^ 2 := by nlinarith [norm_nonneg z]
  have h2 : 0 ≤ ‖r‖ ^ 2 - 1 := by nlinarith
  have h3 : ‖1 - r * z‖ ^ 2 ≤ ‖z - (starRingEnd ℂ) r‖ ^ 2 := by nlinarith [mul_nonneg h1 h2]
  exact (pow_le_pow_iff_left₀ (norm_nonneg _) (norm_nonneg _) two_ne_zero).mp h3

theorem multiset_prod_le {s : Multiset ℂ} (f g : ℂ → ℝ) (h0 : ∀ x ∈ s, 0 ≤ f x)
    (h : ∀ x ∈ s, f x ≤ g x) : (s.map f).prod ≤ (s.map g).prod := by
  induction s using Multiset.induction_on with
  | empty => simp
  | cons a s ih =>
    simp only [Multiset.map_cons, Multiset.prod_cons]
    have ha0 := h0 a (Multiset.mem_cons_self a s)
    have hag := h a (Multiset.mem_cons_self a s)
    have ih' := ih (fun x hx => h0 x (Multiset.mem_cons_of_mem hx)) (fun x hx => h x (Multiset.mem_cons_of_mem hx))
    have hp : 0 ≤ (s.map f).prod := Multiset.prod_nonneg (fun x hx => by
      obtain ⟨y, hy, rfl⟩ := Multiset.mem_map.mp hx
      exact h0 y (Multiset.mem_cons_of_mem hy))
    exact mul_le_mul hag ih' hp (le_trans ha0 hag)

/-- `|p_N| ≤ |p_0|`, strictly if `N ≥ 1` (`N ≥ deg p`, no root in the closed disc). -/
theorem coeff_N_lt {p : ℝ[X]} (h : NoDiscRoot p) {N : ℕ} (hN : p.natDegree ≤ N) (hN1 : 1 ≤ N) :
    |p.coeff N| < |p.coeff 0| := by
  have hp0 : p.coeff 0 ≠ 0 := h.coeff_zero_ne
  rcases lt_or_eq_of_le hN with hlt | heq
  · rw [coeff_eq_zero_of_natDegree_lt hlt, abs_zero]; exact abs_pos.mpr hp0
  · subst heq
    -- `|p_0| = |L| ∏ |r|`
    have e := aeval_eq_prod p 0
    rw [aeval_def, eval₂_at_zero] at e
    have e2 := congrArg (fun w : ℂ => ‖w‖) e
    simp only [norm_mul, Multiset.norm_prod, Multiset.map_map, Function.comp_def, zero_sub,
      norm_neg] at e2
    have hL : ‖((p.leadingCoeff : ℝ) : ℂ)‖ = |p.coeff p.natDegree| := by
      rw [Complex.norm_real, Real.norm_eq_abs]; rfl
    have h0 : ‖(algebraMap ℝ ℂ) (p.coeff 0)‖ = |p.coeff 0| := by
      rw [Complex.coe_algebraMap, Complex.norm_real, Real.norm_eq_abs]
    rw [h0] at e2
    have hcoe : ((p.leadingCoeff : ℝ) : ℂ) = (p.leadingCoeff : ℂ) := rfl
    rw [← hcoe, hL] at e2
    -- `∏ |r| > 1`
    have hne : p.aroots ℂ ≠ 0 := by
      intro h0'
      have := card_aroots p
      rw [h0', Multiset.card_zero] at this
      omega
    obtain ⟨r0, hr0⟩ := Multiset.exists_mem_of_ne_zero hne
    have hgt : 1 < ((p.aroots ℂ).map (fun r => ‖r‖)).prod := by
      rw [← Multiset.cons_erase hr0, Multiset.map_cons, Multiset.prod_cons]
      have h1 : 1 ≤ (((p.aroots ℂ).erase r0).map (fun r => ‖r‖)).prod := by
        have := multiset_prod_le (s := (p.aroots ℂ).erase r0) (fun _ => (1 : ℝ)) (fun r => ‖r‖)
          (fun _ _ => zero_le_one) (fun x hx => (h.root_gt (Multiset.mem_of_mem_erase hx)).le)
        simpa using this
      have h2 := h.root_gt hr0
      nlinarith
    have hLpos : 0 < |p.coeff p.natDegree| := by
      rw [abs_pos]
      have : p.leadingCoeff ≠ 0 := leadingCoeff_ne_zero.mpr h.ne_zero
      exact this
    rw [e2]
    nlinarith

/-- **Blaschke inequality**: `|p^♮(z)| ≤ |p(z)|` on the closed disc, `p^♮ = reflect N p`, `N ≥ deg p`. -/
theorem blaschke_le {p : ℝ[X]} (h : NoDiscRoot p) {N : ℕ} (hN : p.natDegree ≤ N) {z : ℂ} (hz : ‖z‖ ≤ 1) :
    ‖aeval z (reflect N p)‖ ≤ ‖aeval z p‖ := by
  by_cases hz0 : z = 0
  · subst hz0
    rw [aeval_def, aeval_def, eval₂_at_zero, eval₂_at_zero, coeff_reflect, revAt_le (Nat.zero_le N),
      Nat.sub_zero]
    simp only [Complex.coe_algebraMap, Complex.norm_real, Real.norm_eq_abs]
    rcases Nat.eq_zero_or_pos N with h0 | h0
    · subst h0; exact le_refl _
    · exact (coeff_N_lt h hN h0).le
  · -- `p^♮(z) = z^N p(1/z)`
    let _ : Invertible z⁻¹ := invertibleOfNonzero (inv_ne_zero hz0)
    have key := eval₂_reflect_mul_pow (algebraMap ℝ ℂ) z⁻¹ N p hN
    rw [invOf_eq_inv, inv_inv] at key
    have hrefl : aeval z (reflect N p) = z ^ N * aeval z⁻¹ p := by
      rw [aeval_def, aeval_def, ← key, mul_left_comm, ← mul_pow, mul_inv_cancel₀ hz0, one_pow, mul_one]
    rw [hrefl, aeval_eq_prod, ← norm_aeval_conj p z, aeval_eq_prod]
    -- `z^N ∏ (1/z − r) = z^{N−d} ∏ (1 − r z)`
    have hcard := card_aroots p
    have hsplitN : z ^ N = z ^ (N - p.natDegree) * z ^ p.natDegree := by
      rw [← pow_add, Nat.sub_add_cancel hN]
    have hprod : z ^ p.natDegree * ((p.aroots ℂ).map (fun r => z⁻¹ - r)).prod
        = ((p.aroots ℂ).map (fun r => 1 - r * z)).prod := by
      rw [← hcard, ← Multiset.prod_replicate, ← Multiset.map_const', ← Multiset.prod_map_mul]
      congr 1
      apply Multiset.map_congr rfl
      intro r _
      field_simp
    have e : z ^ N * ((p.leadingCoeff : ℂ) * ((p.aroots ℂ).map (fun r => z⁻¹ - r)).prod)
        = z ^ (N - p.natDegree) * (p.leadingCoeff : ℂ) * ((p.aroots ℂ).map (fun r => 1 - r * z)).prod := by
      rw [hsplitN, ← hprod]; ring
    rw [e, norm_mul, norm_mul, norm_mul, Multiset.norm_prod, Multiset.norm_prod, Multiset.map_map,
      Multiset.map_map]
    have hzN : ‖z ^ (N - p.natDegree)‖ ≤ 1 := by
      rw [norm_pow]; exact pow_le_one₀ (norm_nonneg _) hz
    have hP : (((p.aroots ℂ).map ((fun w => ‖w‖) ∘ fun r => 1 - r * z))).prod
        ≤ (((p.aroots ℂ).map ((fun w => ‖w‖) ∘ fun r => (starRingEnd ℂ) z - r))).prod := by
      apply multiset_prod_le
      · intro x _; exact norm_nonneg _
      · intro r hr
        simp only [Function.comp_apply]
        have h1 := factor_le (h.root_gt hr).le hz
        have h2 : ‖(starRingEnd ℂ) z - r‖ = ‖z - (starRingEnd ℂ) r‖ := by
          rw [← Complex.norm_conj, map_sub, Complex.conj_conj]
        rw [h2]; exact h1
    have hnn : 0 ≤ (((p.aroots ℂ).map ((fun w => ‖w‖) ∘ fun r => 1 - r * z))).prod :=
      Multiset.prod_nonneg (fun x hx => by
        obtain ⟨y, _, rfl⟩ := Multiset.mem_map.mp hx; exact norm_nonneg _)
    calc ‖z ^ (N - p.natDegree)‖ * ‖(p.leadingCoeff : ℂ)‖ *
          (((p.aroots ℂ).map ((fun w => ‖w‖) ∘ fun r => 1 - r * z))).prod
        ≤ 1 * ‖(p.leadingCoeff : ℂ)‖ *
          (((p.aroots ℂ).map ((fun w => ‖w‖) ∘ fun r => (starRingEnd ℂ) z - r))).prod := by
          apply mul_le_mul (mul_le_mul_of_nonneg_right hzN (norm_nonneg _)) hP hnn
          positivity
      _ = _ := by rw [one_mul]

/-- **Schur–Cohn step**: `p − γ ε p^♮` has no root in the closed disc when `|γ| < 1`, `|ε| = 1`. -/
theorem noDiscRoot_step {p : ℝ[X]} (h : NoDiscRoot p) {N : ℕ} (hN : p.natDegree ≤ N) {γ ε : ℝ}
    (hγ : |γ| < 1) (hε : |ε| = 1) : NoDiscRoot (p - C (γ * ε) * reflect N p) := by
  intro z hz h0
  rw [map_sub, map_mul, aeval_C, sub_eq_zero] at h0
  have hb := blaschke_le h hN hz
  have hpz : 0 < ‖aeval z p‖ := norm_pos_iff.mpr (h z hz)
  have e := congrArg (fun w : ℂ => ‖w‖) h0
  simp only [norm_mul, Complex.coe_algebraMap, Complex.norm_real, Real.norm_eq_abs, hε,
    mul_one] at e
  have : |γ| * ‖aeval z (reflect N p)‖ < ‖aeval z p‖ := by
    calc |γ| * ‖aeval z (reflect N p)‖ ≤ |γ| * ‖aeval z p‖ :=
          mul_le_mul_of_nonneg_left hb (abs_nonneg _)
      _ < 1 * ‖aeval z p‖ := mul_lt_mul_of_pos_right hγ hpz
      _ = _ := one_mul _
  linarith

end

end BoydTeam.T1

#print axioms BoydTeam.T1.blaschke_le
#print axioms BoydTeam.T1.noDiscRoot_step
