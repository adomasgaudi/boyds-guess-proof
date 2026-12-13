import Mathlib
import GodelMonodromy.BoydTeam.T3.Blaschke2

/-!
# T4: confinement Lemma A — Schur–Cohn test and the inverse Schur recursion (AI-only, unrefereed)

Lean team member T4, 13 Dec 2026.  New file; edits nothing.  Referee check of `f345_code/fc_NOTE.md` Lemma A and
`fc_core.py` (`schur_cohn_inside`, `p_coeffs`, `annulus_ok_1`), in exact real arithmetic (the Arb enclosures of
the program are NOT covered here).

* `scOK k P`: the program's Schur–Cohn test on the coefficient list `c_0..c_k` of `P` (`deg P ≤ k`): for
  `j = 0..k-1`, `c_0² < c_top²` and `P ← (c_top P - c_0 P*)/z` (`P*` = reflection at the current length).
* `scOK_sound`: if the test passes then `P` has exact degree `k` and all complex roots in `|z| < 1` ("if"
  direction of Schur–Cohn, proved from the identity `c_k z P_1 + c_0 P_1* = (c_k² - c_0²) P` and the Blaschke
  inequality `|P_1*(z)| ≤ |P_1(z)|` on `|z| ≥ 1`, T3's `norm_reflect_le`).
* `scOK_outer`, `scOK_inner`: the scaled tests of `annulus_ok_1` give `|z| < ρ_out`, resp. `|z| > ρ_in`, for every
  root `z` of `p`.
* `PQ g s n j`: the inverse Schur recursion of `p_coeffs` / `confine_explore.blaschke` (start `p = s`, `q = 1`;
  `p ← g q + z p`, `q ← q + g z p` for `g = γ_{k-1}, …, γ_0`).
* `PQ_chain`: for a real `u` of degree `k` with roots in the open disc and Schur parameters `γ_j = s · gam(chain u j)`
  (`s = ±1`), the recursion with terminal value `s` returns `p = c · u` with `c ≠ 0`.  So the zeros of the program's
  `p` are exactly the zeros of `u`.
* **`lemmaA`**: combining the two, if both scaled tests pass for `p`, every root `z` of `u` has `ρ_in < |z| < ρ_out`.
-/

namespace BoydTeam.T4

open Polynomial BoydTeam.T3.Blaschke

noncomputable section

/-! ## 1. The Schur–Cohn test and its soundness -/

/-- One Schur–Cohn step at length `N + 1` (degree bound `N`): `(c_N P - c_0 reflect_N P) / X`. -/
def scStep (N : ℕ) (P : ℝ[X]) : ℝ[X] := divX (C (P.coeff N) * P - C (P.coeff 0) * reflect N P)

/-- The program's test `schur_cohn_inside` on the coefficient list `c_0..c_k` of `P`. -/
def scOK : ℕ → ℝ[X] → Prop
  | 0, _ => True
  | k + 1, P => P.coeff 0 ^ 2 < P.coeff (k + 1) ^ 2 ∧ scOK k (scStep (k + 1) P)

theorem scStep_natDegree_le {N : ℕ} {P : ℝ[X]} (hP : P.natDegree ≤ N + 1) :
    (scStep (N + 1) P).natDegree ≤ N := by
  unfold scStep
  rw [natDegree_divX_eq_natDegree_tsub_one]
  have : (C (P.coeff (N + 1)) * P - C (P.coeff 0) * reflect (N + 1) P).natDegree ≤ N + 1 := by
    apply (natDegree_sub_le _ _).trans
    apply max_le
    · exact (natDegree_C_mul_le _ _).trans hP
    · exact (natDegree_C_mul_le _ _).trans natDegree_reflect_le |>.trans (max_le le_rfl hP)
  omega

theorem scStep_coeff_top {N : ℕ} (P : ℝ[X]) :
    (scStep (N + 1) P).coeff N = P.coeff (N + 1) ^ 2 - P.coeff 0 ^ 2 := by
  unfold scStep
  rw [coeff_divX, coeff_sub, coeff_C_mul, coeff_C_mul, coeff_reflect, revAt_le (le_refl _), Nat.sub_self]
  ring

theorem X_mul_scStep {N : ℕ} (P : ℝ[X]) :
    X * scStep (N + 1) P = C (P.coeff (N + 1)) * P - C (P.coeff 0) * reflect (N + 1) P := by
  have h := X_mul_divX_add (C (P.coeff (N + 1)) * P - C (P.coeff 0) * reflect (N + 1) P)
  have h0 : (C (P.coeff (N + 1)) * P - C (P.coeff 0) * reflect (N + 1) P).coeff 0 = 0 := by
    rw [coeff_sub, coeff_C_mul, coeff_C_mul, coeff_reflect, revAt_le (Nat.zero_le _), Nat.sub_zero]
    ring
  rw [h0, C_0, add_zero] at h
  exact h

/-- **Schur–Cohn ("if" direction).**  If the test passes on `c_0..c_k` (`k ≥ 1`, `deg P ≤ k`), then `deg P = k`
and every complex root of `P` lies in `|z| < 1`. -/
theorem scOK_sound : ∀ (k : ℕ) (P : ℝ[X]), 1 ≤ k → P.natDegree ≤ k → scOK k P →
    P.natDegree = k ∧ RootsIn P := by
  intro k
  induction k with
  | zero => intro P h; omega
  | succ k ih =>
    intro P _ hdeg hok
    obtain ⟨hlt, hrest⟩ := hok
    set c0 := P.coeff 0
    set ck := P.coeff (k + 1)
    have hck : ck ≠ 0 := by intro h; rw [h] at hlt; nlinarith [sq_nonneg c0]
    have hdegP : P.natDegree = k + 1 :=
      le_antisymm hdeg (le_natDegree_of_ne_zero hck)
    set P1 := scStep (k + 1) P
    have hP1deg : P1.natDegree ≤ k := scStep_natDegree_le hdeg
    have hP1top : P1.coeff k ≠ 0 := by
      rw [scStep_coeff_top]; intro h; linarith
    -- P1 has exact degree k and roots in the disc
    have hP1 : P1.natDegree = k ∧ RootsIn P1 := by
      rcases Nat.eq_zero_or_pos k with hk | hk
      · subst hk
        refine ⟨by omega, ?_⟩
        intro z hz
        exfalso
        have hc : P1 = C (P1.coeff 0) := eq_C_of_natDegree_le_zero hP1deg
        rw [hc, aeval_C] at hz
        exact hP1top (by simpa using hz)
      · exact ih P1 hk hP1deg hrest
    refine ⟨hdegP, ?_⟩
    -- identities (1) X P1 = ck P - c0 R P, (2) refl P1 = ck R P - c0 P
    have e1 := X_mul_scStep (N := k) P
    have e2 : BoydTeam.T3.Blaschke.refl P1 = C ck * reflect (k + 1) P - C c0 * P := by
      have hm : reflect (1 + k) (X * P1) = reflect 1 X * reflect k P1 :=
        reflect_mul X P1 natDegree_X_le hP1deg
      rw [reflect_one_X, one_mul, show 1 + k = k + 1 by omega, e1, reflect_sub, reflect_C_mul, reflect_C_mul,
        reflect_reflect] at hm
      unfold BoydTeam.T3.Blaschke.refl; rw [hP1.1, ← hm]
    intro z hz
    by_contra hge
    push Not at hge
    have hz1 : aeval z (X * P1) = - (c0 : ℂ) * aeval z (reflect (k + 1) P) := by
      rw [e1]; simp [hz]; left; rfl
    have hz2 : aeval z (BoydTeam.T3.Blaschke.refl P1) = (ck : ℂ) * aeval z (reflect (k + 1) P) := by
      rw [e2]; simp [hz]
    -- |ck| |z| |P1 z| = |c0| |R P (z)|,  |ck| |R P (z)| = |refl P1 z| ≤ |P1 z|
    have hn1 : ‖z‖ * ‖aeval z P1‖ = |c0| * ‖aeval z (reflect (k + 1) P)‖ := by
      have := congrArg norm hz1
      rw [map_mul, aeval_X, norm_mul, norm_mul, norm_neg] at this
      simpa using this
    have hn2 : |ck| * ‖aeval z (reflect (k + 1) P)‖ ≤ ‖aeval z P1‖ := by
      have h := norm_reflect_le hP1.2 z hge
      rw [show reflect P1.natDegree P1 = BoydTeam.T3.Blaschke.refl P1 from rfl, hz2, norm_mul] at h
      simpa using h
    have hP1z : aeval z P1 ≠ 0 := by
      intro h0; have := hP1.2 z h0; linarith
    have hpos : 0 < ‖aeval z P1‖ := norm_pos_iff.mpr hP1z
    have habs : |c0| < |ck| := by
      have := sq_lt_sq.mp hlt; simpa using this
    have hR0 : 0 ≤ ‖aeval z (reflect (k + 1) P)‖ := norm_nonneg _
    -- |ck| ‖P1‖ ≤ |ck| |z| ‖P1‖ = |ck| |c0| ‖RP‖ ≤ |c0| ‖P1‖
    have h3 : |ck| * (‖z‖ * ‖aeval z P1‖) ≤ |c0| * ‖aeval z P1‖ := by
      rw [hn1]
      calc |ck| * (|c0| * ‖aeval z (reflect (k + 1) P)‖)
          = |c0| * (|ck| * ‖aeval z (reflect (k + 1) P)‖) := by ring
        _ ≤ |c0| * ‖aeval z P1‖ := mul_le_mul_of_nonneg_left hn2 (abs_nonneg _)
    have h4 : |ck| * ‖aeval z P1‖ ≤ |ck| * (‖z‖ * ‖aeval z P1‖) := by
      apply mul_le_mul_of_nonneg_left _ (abs_nonneg _)
      nlinarith
    nlinarith

/-! ## 2. The scaled tests of `annulus_ok_1` -/

/-- `p(ρ z)`: coefficients `a_i ρ^i`. -/
def scale (ρ : ℝ) (p : ℝ[X]) : ℝ[X] := p.comp (C ρ * X)

theorem scale_natDegree_le {ρ : ℝ} {p : ℝ[X]} {k : ℕ} (hp : p.natDegree ≤ k) : (scale ρ p).natDegree ≤ k := by
  unfold scale
  apply natDegree_comp_le.trans
  have : (C ρ * X : ℝ[X]).natDegree ≤ 1 := (natDegree_C_mul_le _ _).trans natDegree_X_le
  nlinarith [Nat.zero_le p.natDegree]

theorem aeval_scale (ρ : ℝ) (p : ℝ[X]) (z : ℂ) : aeval z (scale ρ p) = aeval ((ρ : ℂ) * z) p := by
  simp [scale, aeval_comp]

/-- **Outer test**: if the test passes on `p(ρ z)` then every root of `p` has `|z| < ρ`. -/
theorem scOK_outer {k : ℕ} (hk : 1 ≤ k) {ρ : ℝ} (hρ : 0 < ρ) {p : ℝ[X]} (hp : p.natDegree ≤ k)
    (hok : scOK k (scale ρ p)) : ∀ z : ℂ, aeval z p = 0 → ‖z‖ < ρ := by
  obtain ⟨-, hroots⟩ := scOK_sound k _ hk (scale_natDegree_le hp) hok
  intro z hz
  have hρ0 : (ρ : ℂ) ≠ 0 := by exact_mod_cast hρ.ne'
  have h := hroots (z / ρ) (by rw [aeval_scale, mul_div_cancel₀ _ hρ0]; exact hz)
  rw [norm_div, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hρ, div_lt_one hρ] at h
  exact h

/-- **Inner test**: if the test passes on the reversed list of `p(ρ z)` then every root of `p` has `ρ < |z|`. -/
theorem scOK_inner {k : ℕ} (hk : 1 ≤ k) {ρ : ℝ} (hρ : 0 < ρ) {p : ℝ[X]} (hp : p.natDegree ≤ k)
    (hok : scOK k (reflect k (scale ρ p))) : ∀ z : ℂ, aeval z p = 0 → ρ < ‖z‖ := by
  obtain ⟨hdeg, hroots⟩ := scOK_sound k _ hk (natDegree_reflect_le.trans (max_le le_rfl (scale_natDegree_le hp)))
    hok
  -- the top coefficient of the reversed list is p(0) ≠ 0
  have hp0 : p.coeff 0 ≠ 0 := by
    have htop : (reflect k (scale ρ p)).coeff k ≠ 0 := by
      have hne : reflect k (scale ρ p) ≠ 0 := RootsIn.ne_zero hroots
      have := leadingCoeff_ne_zero.mpr hne
      rwa [leadingCoeff, hdeg] at this
    rw [coeff_reflect, revAt_le (le_refl _), Nat.sub_self, scale, comp_C_mul_X_coeff, pow_zero, mul_one]
      at htop
    exact htop
  intro z hz
  have hz0 : z ≠ 0 := by
    rintro rfl
    apply hp0
    have : aeval (0 : ℂ) p = 0 := hz
    rw [← coeff_zero_eq_aeval_zero'] at this
    simpa using this
  have hρ0 : (ρ : ℂ) ≠ 0 := by exact_mod_cast hρ.ne'
  have hw : (ρ : ℂ) / z ≠ 0 := div_ne_zero hρ0 hz0
  have h := hroots ((ρ : ℂ) / z) (by
    rw [aeval_reflect _ k (scale_natDegree_le hp) _ hw, aeval_scale, inv_div, mul_div_cancel₀ _ hρ0, hz,
      mul_zero])
  rw [norm_div, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hρ,
    div_lt_one (norm_pos_iff.mpr hz0)] at h
  exact h

/-! ## 3. The inverse Schur recursion -/

/-- `PQ g s n j`: the pair `(p, q)` for the parameters `g j, …, g (j+n-1)` and terminal value `s`. -/
def PQ (g : ℕ → ℝ) (s : ℝ) : ℕ → ℕ → ℝ[X] × ℝ[X]
  | 0, _ => (C s, 1)
  | n + 1, j => (C (g j) * (PQ g s n (j + 1)).2 + X * (PQ g s n (j + 1)).1,
                 (PQ g s n (j + 1)).2 + C (g j) * X * (PQ g s n (j + 1)).1)

/-- **The program's `p` is a nonzero multiple of `u`.**  `u` real, roots in the open disc, degree `k`,
`γ_j = s · gam(chain u j)`, `s = ±1`. -/
theorem PQ_chain {u : ℝ[X]} (hu : RootsIn u) (s : ℝ) (hs : s = 1 ∨ s = -1) :
    ∀ n j, j + n = u.natDegree →
      ∃ c : ℝ, c ≠ 0 ∧ (PQ (fun i => s * gam (chain u i)) s n j).1 = C c * chain u j ∧
        (PQ (fun i => s * gam (chain u i)) s n j).2 = C (s * c) * BoydTeam.T3.Blaschke.refl (chain u j) := by
  have hs2 : s * s = 1 := by rcases hs with h | h <;> rw [h] <;> norm_num
  intro n
  induction n with
  | zero =>
    intro j hj
    simp only [add_zero] at hj
    obtain ⟨h1, h2⟩ := chain_spec hu j (le_of_eq hj)
    rw [← hj, Nat.sub_self] at h2
    set a := (chain u j).coeff 0
    have hc : chain u j = C a := eq_C_of_natDegree_le_zero h2.le
    have ha : a ≠ 0 := by
      intro h0; apply h1.ne_zero; rw [hc, h0, C_0]
    have hrefl : BoydTeam.T3.Blaschke.refl (chain u j) = C a := by
      unfold BoydTeam.T3.Blaschke.refl; rw [h2, hc, reflect_C, pow_zero, mul_one]
    refine ⟨s / a, div_ne_zero (by rcases hs with h | h <;> rw [h] <;> norm_num) ha, ?_, ?_⟩
    · show C s = _
      rw [hc, ← C_mul, div_mul_cancel₀ _ ha]
    · show (1 : ℝ[X]) = _
      rw [hrefl, ← C_mul, show s * (s / a) * a = s * s by field_simp, hs2, C_1]
  | succ n ih =>
    intro j hj
    obtain ⟨c, hc0, hp, hq⟩ := ih (j + 1) (by omega)
    obtain ⟨h1, h2⟩ := chain_spec hu j (by omega)
    have hn1 : 1 ≤ (chain u j).natDegree := by omega
    have hγ : |gam (chain u j)| < 1 := abs_gam_chain_lt hu (by omega)
    have hX := X_mul_step (chain u j) h1.ne_zero
    have hR := reflect_step h1 hn1
    rw [← chain_succ] at hX hR
    have hCs : C s * C s = (1 : ℝ[X]) := by rw [← C_mul, hs2, C_1]
    refine ⟨c * (1 - gam (chain u j) ^ 2),
      mul_ne_zero hc0 (by nlinarith [abs_nonneg (gam (chain u j)), sq_abs (gam (chain u j))]), ?_, ?_⟩
    · show C (s * gam (chain u j)) * (PQ _ s n (j + 1)).2 + X * (PQ _ s n (j + 1)).1 = _
      rw [hp, hq, mul_left_comm X (C c), hX, hR]
      simp only [C_mul, C_sub, C_1, C_pow]
      linear_combination (C (gam (chain u j)) * C c * BoydTeam.T3.Blaschke.refl (chain u j)
        - C (gam (chain u j)) ^ 2 * C c * chain u j) * hCs
    · show (PQ _ s n (j + 1)).2 + C (s * gam (chain u j)) * X * (PQ _ s n (j + 1)).1 = _
      rw [hp, hq, show C (s * gam (chain u j)) * X * (C c * chain u (j + 1))
        = C (s * gam (chain u j)) * C c * (X * chain u (j + 1)) by ring,
        hX, hR]
      simp only [C_mul, C_sub, C_1, C_pow]
      ring

/-- **Lemma A (exact form).**  `u` real with all roots in the open disc, degree `k ≥ 1`; the program builds `p`
from `γ_j = s · gam(chain u j)` (`j < k`) and terminal value `s = ±1`.  If the outer test on `p(ρ_out z)` and the
inner test on the reversed list of `p(ρ_in z)` both pass, then every root `z` of `u` has `ρ_in < |z| < ρ_out`. -/
theorem lemmaA {u : ℝ[X]} (hu : RootsIn u) (hk : 1 ≤ u.natDegree) (s : ℝ) (hs : s = 1 ∨ s = -1)
    {ρo ρi : ℝ} (hρo : 0 < ρo) (hρi : 0 < ρi)
    (hout : scOK u.natDegree (scale ρo (PQ (fun i => s * gam (chain u i)) s u.natDegree 0).1))
    (hin : scOK u.natDegree (reflect u.natDegree (scale ρi (PQ (fun i => s * gam (chain u i)) s u.natDegree 0).1))) :
    ∀ z : ℂ, aeval z u = 0 → ρi < ‖z‖ ∧ ‖z‖ < ρo := by
  obtain ⟨c, hc0, hp, -⟩ := PQ_chain hu s hs u.natDegree 0 (by omega)
  have hp' : (PQ (fun i => s * gam (chain u i)) s u.natDegree 0).1 = C c * u := hp
  rw [hp'] at hout hin
  have hdeg : (C c * u).natDegree ≤ u.natDegree := natDegree_C_mul_le _ _
  intro z hz
  have hz' : aeval z (C c * u) = 0 := by rw [map_mul, hz, mul_zero]
  exact ⟨scOK_inner hk hρi hdeg hin z hz', scOK_outer hk hρo hdeg hout z hz'⟩

end

end BoydTeam.T4

#print axioms BoydTeam.T4.scOK_sound
#print axioms BoydTeam.T4.PQ_chain
#print axioms BoydTeam.T4.lemmaA
