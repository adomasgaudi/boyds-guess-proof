import Mathlib
import GodelMonodromy.BoydAssembly
import GodelMonodromy.BoydF345A.Elementary
import GodelMonodromy.BoydF345A.CertOutside
import GodelMonodromy.BoydF345A.CertInside
import GodelMonodromy.BoydTeam.T1.NoUnimodular
import GodelMonodromy.BoydTeam.T4.Reduction
import GodelMonodromy.BoydTeam.T4.InOut

/-!
# T4: the certificate lemma for the actual polynomial `P` (AI-only, unrefereed)

Lean team member T4, 13 Dec 2026.  New file; edits nothing.

BOYD-F.md 10.1 step 3, re-derived in BOYD-REFEREE-F.md §3.  A certificate is a polynomial `F ∈ ℤ[X]`, `F ≠ 0`,
with all complex roots on the unit circle (in the programs `F = ∏ Φ_q^{N c_q}`, so `W = (1/N) log|F|
= Σ c_q log|Φ_q|`), an integer `N > 0` and reals `n, sig, d0, a, lam, w0, w1, R1, r2, Lam, kap` with
(in multiplicative form, so that zeros of `F` on the circle cause no trouble):

* (C0) `|F(e^{iθ})| ≤ exp(N min(a, w0))`;
* (C1) `|F(R1 e^{iθ})| · exp(N · 2n (kap c⁺ - c⁻)) ≤ exp(N (a + lam))`, `c = sig cos(nθ)`;
* (C2) `|F(r2 e^{iθ})| ≤ exp(N (w0 + w1 Lam))`;
* `R1 ≥ exp(L0/d0)`, `0 < r2 ≤ exp(-L0)`, `Lam ≥ log(1/r2)`, `kap ≥ sinh(y)/y` (`y = n L0/d0`), `w1 ≤ 0`.

**Theorem (`cert_lemma`).**  For `P` admissible, `P(0) = ±1`, not reciprocal, of degree `d ≥ d0`, with
`d · log house(P) < L0`:  `sig O_n ≤ lam x + (L0/d) max(0, a (d - k) + k w0 + w1 x)`, where
`O_n = Oout P n = Re Σ_{|β|>1} (β^n - β^{-n})`, `x = log M(P)`, `k` = number of roots inside.
This is `BoydF345Chain.CertBound` for `O = Oout P` (`certBound_of_valid`).

Proof: maximum principle on the outer annulus (`BoydF345A.CertOutside.outside_max`) at each outside root,
on the inner annulus (`CertInside.inside_max`) at each inside root, and `Σ_β log|F(β)| = log|Res(P, F)| ≥ 0`
(Mathlib's `Polynomial.resultant`; `F(β) ≠ 0` because `|β| ≠ 1`).
-/

namespace BoydTeam.T4

open Polynomial Complex BoydAssembly

noncomputable section

/-! ## 1. Elementary facts -/

theorem sinh_div_mono {y1 y2 : ℝ} (h1 : 0 < y1) (h12 : y1 ≤ y2) :
    Real.sinh y1 / y1 ≤ Real.sinh y2 / y2 := by
  have hmono : MonotoneOn (fun y : ℝ => Real.sinh y / y) (Set.Ioi 0) := by
    apply monotoneOn_of_hasDerivWithinAt_nonneg (convex_Ioi 0)
      (f' := fun y => (Real.cosh y * y - Real.sinh y * 1) / y ^ 2)
    · intro y hy
      exact (Real.continuous_sinh.continuousAt.div continuousAt_id (ne_of_gt hy)).continuousWithinAt
    · intro y hy
      rw [interior_Ioi] at hy
      exact ((Real.hasDerivAt_sinh y).div (hasDerivAt_id y) (ne_of_gt hy)).hasDerivWithinAt
    · intro y hy
      rw [interior_Ioi] at hy
      apply div_nonneg _ (sq_nonneg _)
      have := BoydF345A.Elementary.aux_mono (Set.mem_Ici.mpr le_rfl) (Set.mem_Ici.mpr (le_of_lt hy))
        (le_of_lt hy)
      simp only [zero_mul, Real.cosh_zero, Real.sinh_zero, sub_zero] at this
      linarith
  exact hmono h1 (lt_of_lt_of_le h1 h12) h12

theorem one_le_sinh_div {y : ℝ} (hy : 0 < y) : 1 ≤ Real.sinh y / y := by
  rw [le_div_iff₀ hy, one_mul]; exact Real.self_le_sinh_iff.mpr hy.le

/-- `‖r e^{iθ} - ζ‖` is nondecreasing in `r ≥ 1` for `|ζ| = 1`. -/
theorem norm_factor_mono {ζ : ℂ} (hζ : ‖ζ‖ = 1) (θ : ℝ) {r r' : ℝ} (hr : 1 ≤ r) (hrr : r ≤ r') :
    ‖(r : ℂ) * exp (θ * I) - ζ‖ ≤ ‖(r' : ℂ) * exp (θ * I) - ζ‖ := by
  set e := exp (θ * I)
  have he : ‖e‖ = 1 := Complex.norm_exp_ofReal_mul_I θ
  have he0 : e ≠ 0 := Complex.exp_ne_zero _
  set ξ := ζ * e⁻¹
  have hξ : ‖ξ‖ = 1 := by rw [norm_mul, norm_inv, he, hζ]; simp
  have key : ∀ s : ℝ, ‖(s : ℂ) * e - ζ‖ = ‖(s : ℂ) - ξ‖ := by
    intro s
    have : (s : ℂ) * e - ζ = ((s : ℂ) - ξ) * e := by
      simp only [ξ]; field_simp
    rw [this, norm_mul, he, mul_one]
  rw [key, key]
  have hsq : ∀ s : ℝ, ‖(s : ℂ) - ξ‖ ^ 2 = s ^ 2 - 2 * s * ξ.re + 1 := by
    intro s
    have h1 : ξ.re ^ 2 + ξ.im ^ 2 = 1 := by
      have := congrArg (· ^ 2) hξ
      simp only [one_pow] at this
      rw [Complex.sq_norm, Complex.normSq_apply] at this
      nlinarith
    rw [Complex.sq_norm, Complex.normSq_apply]
    simp only [Complex.sub_re, Complex.sub_im, Complex.ofReal_re, Complex.ofReal_im]
    nlinarith
  have hre : ξ.re ≤ 1 := by
    have := Complex.re_le_norm ξ; rw [hξ] at this; exact this
  apply le_of_sq_le_sq _ (norm_nonneg _)
  rw [hsq, hsq]
  nlinarith

/-- `|F(r e^{iθ})|` is nondecreasing in `r ≥ 1` when all roots of `F` are on the unit circle. -/
theorem norm_eval_mono {Fc : ℂ[X]} (hroots : ∀ z ∈ Fc.roots, ‖z‖ = 1) (θ : ℝ) {r r' : ℝ} (hr : 1 ≤ r)
    (hrr : r ≤ r') : ‖Fc.eval ((r : ℂ) * exp (θ * I))‖ ≤ ‖Fc.eval ((r' : ℂ) * exp (θ * I))‖ := by
  have hs : Fc.Splits := IsAlgClosed.splits _
  have hF := C_leadingCoeff_mul_prod_multiset_X_sub_C hs.natDegree_eq_card_roots.symm
  rw [← hF, eval_mul, eval_mul, eval_C, eval_C, eval_multiset_prod, eval_multiset_prod, norm_mul, norm_mul,
    Multiset.map_map, Multiset.map_map]
  apply mul_le_mul_of_nonneg_left _ (norm_nonneg _)
  have gen : ∀ s : Multiset ℂ, (∀ z ∈ s, ‖z‖ = 1) →
      ‖(s.map (fun ζ => ((r : ℂ) * exp (θ * I)) - ζ)).prod‖ ≤
        ‖(s.map (fun ζ => ((r' : ℂ) * exp (θ * I)) - ζ)).prod‖ := by
    intro s
    induction s using Multiset.induction_on with
    | empty => intro _; simp
    | cons a s ih =>
      intro hs
      simp only [Multiset.map_cons, Multiset.prod_cons, norm_mul]
      exact mul_le_mul (norm_factor_mono (hs a (Multiset.mem_cons_self a s)) θ hr hrr)
        (ih fun z hz => hs z (Multiset.mem_cons_of_mem hz)) (norm_nonneg _) (norm_nonneg _)
  have := gen Fc.roots hroots
  simpa [Function.comp] using this

/-- `Σ log x = log ∏ x` for positive reals. -/
theorem sum_log_eq (s : Multiset ℝ) (hs : ∀ x ∈ s, 0 < x) : (s.map Real.log).sum = Real.log s.prod := by
  induction s using Multiset.induction_on with
  | empty => simp
  | cons a s ih =>
    simp only [Multiset.map_cons, Multiset.sum_cons, Multiset.prod_cons]
    have ha := hs a (Multiset.mem_cons_self a s)
    have hp : 0 < s.prod := Multiset.prod_pos (fun x hx => hs x (Multiset.mem_cons_of_mem hx))
    rw [Real.log_mul ha.ne' hp.ne', ih (fun x hx => hs x (Multiset.mem_cons_of_mem hx))]

/-! ## 2. Certificates -/

/-- Certificate data (all real; `F` integer). -/
structure CertData where
  n : ℕ
  sig : ℝ
  d0 : ℝ
  a : ℝ
  lam : ℝ
  w0 : ℝ
  w1 : ℝ
  R1 : ℝ
  r2 : ℝ
  Lam : ℝ
  kap : ℝ
  N : ℕ
  F : ℤ[X]

/-- `F` over `ℂ`. -/
abbrev CertData.Fc (C : CertData) : ℂ[X] := C.F.map (algebraMap ℤ ℂ)

/-- HYPOTHESIS shape `CertValid L0 C`: the certificate conditions (C0)-(C2) and the side conditions, as real
statements (BOYD-REFEREE-F §3).  Checked by the programs in Arb (`fverify.verify_cert`); T6: kernel checks. -/
structure CertValid (L0 : ℝ) (C : CertData) : Prop where
  hN : 0 < C.N
  hsig : C.sig = 1 ∨ C.sig = -1
  hn : 1 ≤ C.n
  hF0 : C.F ≠ 0
  hFroots : ∀ z ∈ C.Fc.roots, ‖z‖ = 1
  hd0 : 0 < C.d0
  hR1 : Real.exp (L0 / C.d0) ≤ C.R1
  hr2 : 0 < C.r2
  hr2L : C.r2 ≤ Real.exp (-L0)
  hLam : Real.log (1 / C.r2) ≤ C.Lam
  hkap : Real.sinh (C.n * L0 / C.d0) / (C.n * L0 / C.d0) ≤ C.kap
  hw1 : C.w1 ≤ 0
  C0 : ∀ θ : ℝ, ‖C.Fc.eval (exp (θ * I))‖ ≤ Real.exp (C.N * min C.a C.w0)
  C1 : ∀ θ : ℝ, ‖C.Fc.eval ((C.R1 : ℂ) * exp (θ * I))‖ *
      Real.exp (C.N * (2 * C.n * (C.kap * max 0 (C.sig * Real.cos (C.n * θ))
        - max 0 (-(C.sig * Real.cos (C.n * θ)))))) ≤ Real.exp (C.N * (C.a + C.lam))
  C2 : ∀ θ : ℝ, ‖C.Fc.eval ((C.r2 : ℂ) * exp (θ * I))‖ ≤ Real.exp (C.N * (C.w0 + C.w1 * C.Lam))

/-! ## 3. The outer annulus: one outside root -/

theorem Fc_differentiable (C : CertData) : Differentiable ℂ (fun z => C.Fc.eval z) :=
  Polynomial.differentiable _

/-- The (C1) passage: from radius `R1` and factor `kap` to radius `e^τ` and `sinh(nτ)/τ`. -/
theorem h1_of_C1 {L0 : ℝ} {C : CertData} (hv : CertValid L0 C) (hL0 : 0 < L0) {τ : ℝ} (hτ : 0 < τ)
    (hτd : τ ≤ L0 / C.d0) (θ : ℝ) :
    ‖C.Fc.eval (exp (τ + θ * I))‖ *
      Real.exp (C.N * C.sig * (2 * Real.sinh (C.n * τ) * Real.cos (C.n * θ)) / τ)
      ≤ Real.exp (C.N * (C.a + C.lam)) := by
  have hn : (0 : ℝ) < C.n := by exact_mod_cast hv.hn
  have hN : (0 : ℝ) ≤ C.N := Nat.cast_nonneg _
  -- radius
  have hrad : exp (τ + θ * I) = ((Real.exp τ : ℝ) : ℂ) * exp (θ * I) := by
    rw [Complex.exp_add, Complex.ofReal_exp]
  have hR : Real.exp τ ≤ C.R1 := le_trans (Real.exp_le_exp.mpr hτd) hv.hR1
  have hmono := norm_eval_mono hv.hFroots θ (Real.one_le_exp hτ.le) hR
  -- factor
  set c := C.sig * Real.cos (C.n * θ)
  set s := Real.sinh (C.n * τ) / (C.n * τ)
  have hnτ : 0 < (C.n : ℝ) * τ := mul_pos hn hτ
  have hs1 : 1 ≤ s := one_le_sinh_div hnτ
  have hsk : s ≤ C.kap := by
    refine le_trans (sinh_div_mono hnτ ?_) hv.hkap
    rw [mul_div_assoc]; exact mul_le_mul_of_nonneg_left hτd hn.le
  have hfac : C.sig * (2 * Real.sinh (C.n * τ) * Real.cos (C.n * θ)) / τ = 2 * C.n * (s * c) := by
    simp only [s, c]; field_simp
  have hsc : s * c ≤ C.kap * max 0 c - max 0 (-c) := by
    rcases le_or_gt 0 c with h | h
    · rw [max_eq_right h, max_eq_left (by linarith : -c ≤ 0)]
      have := mul_le_mul_of_nonneg_right hsk h; linarith
    · rw [max_eq_left h.le, max_eq_right (by linarith : 0 ≤ -c)]
      nlinarith
  have hexp : Real.exp (C.N * C.sig * (2 * Real.sinh (C.n * τ) * Real.cos (C.n * θ)) / τ)
      ≤ Real.exp (C.N * (2 * C.n * (C.kap * max 0 c - max 0 (-c)))) := by
    apply Real.exp_le_exp.mpr
    rw [mul_assoc, mul_div_assoc, hfac]
    apply mul_le_mul_of_nonneg_left _ hN
    exact mul_le_mul_of_nonneg_left hsc (by positivity)
  rw [hrad]
  calc _ ≤ ‖C.Fc.eval ((C.R1 : ℂ) * exp (θ * I))‖ *
        Real.exp (C.N * (2 * C.n * (C.kap * max 0 c - max 0 (-c)))) :=
        mul_le_mul hmono hexp (Real.exp_pos _).le (norm_nonneg _)
    _ ≤ _ := hv.C1 θ

/-- `F(β) ≠ 0` for `|β| ≠ 1`. -/
theorem Fc_ne {C : CertData} {L0 : ℝ} (hv : CertValid L0 C) {β : ℂ} (hβ : ‖β‖ ≠ 1) : C.Fc.eval β ≠ 0 := by
  intro h
  have hne : C.Fc ≠ 0 := (Polynomial.map_ne_zero_iff (RingHom.injective_int (algebraMap ℤ ℂ))).mpr hv.hF0
  exact hβ (hv.hFroots β ((mem_roots hne).mpr h))

/-- **Outside root**: `sig Re(β^n - β^{-n}) ≤ τ a + lam log|β| - τ W(β)`, `W = log|F|/N`. -/
theorem outside_root {L0 : ℝ} {C : CertData} (hv : CertValid L0 C) (hL0 : 0 < L0) {τ : ℝ} (hτ : 0 < τ)
    (hτd : τ ≤ L0 / C.d0) {β : ℂ} (hβ1 : 1 < ‖β‖) (hβτ : ‖β‖ ≤ Real.exp τ) :
    C.sig * (β ^ C.n - β⁻¹ ^ C.n).re ≤
      τ * C.a + C.lam * Real.log ‖β‖ - τ * (Real.log ‖C.Fc.eval β‖ / C.N) := by
  have hβ0 : β ≠ 0 := by intro h; rw [h, norm_zero] at hβ1; linarith
  set w := Complex.log β
  have hw : exp w = β := Complex.exp_log hβ0
  have hwre : w.re = Real.log ‖β‖ := Complex.log_re β
  have hw0 : 0 ≤ w.re := by rw [hwre]; exact Real.log_nonneg hβ1.le
  have hwτ : w.re ≤ τ := by
    rw [hwre]; calc Real.log ‖β‖ ≤ Real.log (Real.exp τ) := Real.log_le_log (by linarith) hβτ
      _ = τ := Real.log_exp τ
  have h0 : ∀ θ : ℝ, ‖C.Fc.eval (exp (θ * I))‖ ≤ Real.exp (C.N * C.a) := fun θ =>
    le_trans (hv.C0 θ) (Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left (min_le_left _ _) (Nat.cast_nonneg _)))
  have hmax := BoydF345A.CertOutside.outside_max (fun z => C.Fc.eval z) (Fc_differentiable C) C.n C.N C.sig
    C.a C.lam τ hτ h0 (h1_of_C1 hv hL0 hτ hτd) w hw0 hwτ
  have hpow : exp (C.n * w) - exp (-(C.n * w)) = β ^ C.n - β⁻¹ ^ C.n := by
    rw [Complex.exp_neg, Complex.exp_nat_mul, hw, inv_pow]
  rw [hw, hpow, hwre] at hmax
  have hF : 0 < ‖C.Fc.eval β‖ := norm_pos_iff.mpr (Fc_ne hv (ne_of_gt hβ1))
  have hN : (0 : ℝ) < C.N := by exact_mod_cast hv.hN
  -- take logs
  have hlog := Real.log_le_log (mul_pos hF (Real.exp_pos _)) hmax
  rw [Real.log_mul hF.ne' (Real.exp_pos _).ne', Real.log_exp, Real.log_exp] at hlog
  -- hlog : log|F| + N sig O / τ ≤ N a + N lam t / τ
  have key : C.N * (C.sig * (β ^ C.n - β⁻¹ ^ C.n).re) ≤
      C.N * (τ * C.a + C.lam * Real.log ‖β‖ - τ * (Real.log ‖C.Fc.eval β‖ / C.N)) := by
    have e1 : C.N * C.sig * (β ^ C.n - β⁻¹ ^ C.n).re / τ * τ = C.N * (C.sig * (β ^ C.n - β⁻¹ ^ C.n).re) := by
      field_simp
    have e2 : C.N * (τ * C.a + C.lam * Real.log ‖β‖ - τ * (Real.log ‖C.Fc.eval β‖ / C.N))
        = (C.N * C.a + C.N * C.lam * Real.log ‖β‖ / τ - Real.log ‖C.Fc.eval β‖) * τ := by
      field_simp
    rw [← e1, e2]
    apply mul_le_mul_of_nonneg_right _ hτ.le
    linarith
  exact le_of_mul_le_mul_left key hN

/-! ## 4. The inner annulus: one inside root -/

/-- **Inside root**: `W(β) ≤ w0 + w1 u`, `|β| = e^{-u}`, if `|β| ≥ r2`. -/
theorem inside_root {L0 : ℝ} {C : CertData} (hv : CertValid L0 C) (hL0 : 0 < L0) {β : ℂ}
    (hβ1 : ‖β‖ < 1) (hβr : C.r2 ≤ ‖β‖) :
    Real.log ‖C.Fc.eval β‖ / C.N ≤ C.w0 + C.w1 * (-Real.log ‖β‖) := by
  have hβ0 : β ≠ 0 := by intro h; rw [h, norm_zero] at hβr; linarith [hv.hr2]
  set w := Complex.log β
  have hw : exp w = β := Complex.exp_log hβ0
  have hwre : w.re = Real.log ‖β‖ := Complex.log_re β
  set ℓ := Real.log (1 / C.r2)
  have hr21 : C.r2 < 1 := lt_of_le_of_lt hv.hr2L (Real.exp_lt_one_iff.mpr (by linarith))
  have hℓ : 0 < ℓ := Real.log_pos (by rw [one_div]; exact one_lt_inv_iff₀.mpr ⟨hv.hr2, hr21⟩)
  have hℓe : Real.exp (-ℓ) = C.r2 := by
    simp only [ℓ, one_div, Real.log_inv, neg_neg, Real.exp_log hv.hr2]
  have h0 : ∀ θ : ℝ, ‖C.Fc.eval (exp (θ * I))‖ ≤ Real.exp (C.N * C.w0) := fun θ =>
    le_trans (hv.C0 θ) (Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left (min_le_right _ _) (Nat.cast_nonneg _)))
  have h2 : ∀ θ : ℝ, ‖C.Fc.eval (exp (-ℓ + θ * I))‖ ≤ Real.exp (C.N * (C.w0 + C.w1 * C.Lam)) := by
    intro θ
    have : exp ((-ℓ : ℝ) + θ * I) = ((C.r2 : ℝ) : ℂ) * exp (θ * I) := by
      rw [Complex.exp_add, ← Complex.ofReal_exp, hℓe]
    push_cast at this
    rw [this]; exact hv.C2 θ
  have hwl : -ℓ ≤ w.re := by
    rw [hwre]
    have : Real.log C.r2 ≤ Real.log ‖β‖ := Real.log_le_log hv.hr2 hβr
    simp only [ℓ, one_div, Real.log_inv, neg_neg]; exact this
  have hw0 : w.re ≤ 0 := by rw [hwre]; exact (Real.log_neg (norm_pos_iff.mpr hβ0) hβ1).le
  have hmax := BoydF345A.CertInside.inside_max (fun z => C.Fc.eval z) (Fc_differentiable C) C.N C.w0 C.w1 ℓ
    C.Lam hℓ hv.hw1 hv.hLam h0 h2 w hwl hw0
  rw [hw, hwre] at hmax
  have hF : 0 < ‖C.Fc.eval β‖ := norm_pos_iff.mpr (Fc_ne hv (ne_of_lt hβ1))
  have hN : (0 : ℝ) < C.N := by exact_mod_cast hv.hN
  have hlog := Real.log_le_log hF hmax
  rw [Real.log_exp] at hlog
  rw [div_le_iff₀ hN]; linarith

/-! ## 5. The resultant: `Σ_β log|F(β)| ≥ 0` -/

theorem sum_log_F_nonneg {P : ℤ[X]} (hm : P.Monic) (hnu : ∀ β ∈ rts P, ‖β‖ ≠ 1) {L0 : ℝ} {C : CertData}
    (hv : CertValid L0 C) : 0 ≤ ((rts P).map (fun β => Real.log ‖C.Fc.eval β‖)).sum := by
  have hs : (P.map (algebraMap ℤ ℂ)).Splits := IsAlgClosed.splits _
  have hres := resultant_eq_prod_eval (P.map (algebraMap ℤ ℂ)) C.Fc C.F.natDegree natDegree_map_le hs
  rw [(hm.map _).leadingCoeff, one_pow, one_mul, hm.natDegree_map, resultant_map_map] at hres
  -- hres : ↑(Res P F) = ∏ F(β)
  have hne : ((rts P).map C.Fc.eval).prod ≠ 0 := by
    apply Multiset.prod_ne_zero
    intro h
    obtain ⟨β, hβ, h0⟩ := Multiset.mem_map.mp h
    exact Fc_ne hv (hnu β hβ) h0
  have hZ : resultant P C.F P.natDegree C.F.natDegree ≠ 0 := by
    intro h; apply hne; rw [rts, aroots_def, ← hres, h, map_zero]
  have h1 : (1 : ℝ) ≤ ‖((rts P).map C.Fc.eval).prod‖ := by
    rw [rts, aroots_def, ← hres]
    have : (1 : ℤ) ≤ |resultant P C.F P.natDegree C.F.natDegree| := Int.one_le_abs hZ
    simp only [eq_intCast, Complex.norm_intCast]
    exact_mod_cast this
  rw [norm_prod_map] at h1
  have hpos : ∀ x ∈ (rts P).map (fun β => ‖C.Fc.eval β‖), 0 < x := by
    intro x hx
    obtain ⟨β, hβ, rfl⟩ := Multiset.mem_map.mp hx
    exact norm_pos_iff.mpr (Fc_ne hv (hnu β hβ))
  have := sum_log_eq _ hpos
  rw [Multiset.map_map] at this
  rw [show ((rts P).map (fun β => Real.log ‖C.Fc.eval β‖)) = (rts P).map (Real.log ∘ fun β => ‖C.Fc.eval β‖)
    from rfl, this]
  exact Real.log_nonneg h1


/-! ## 6. Assembly: the certificate lemma for `P` -/

theorem re_multiset_sum (s : Multiset ℂ) (f : ℂ → ℂ) : ((s.map f).sum).re = (s.map (fun β => (f β).re)).sum := by
  induction s using Multiset.induction_on with
  | empty => simp
  | cons a s ih => simp [ih]

theorem card_Rout {P : ℤ[X]} (hm : P.Monic) (hnu : ∀ β ∈ rts P, ‖β‖ ≠ 1) :
    (Multiset.card (Rout P) : ℝ) = P.natDegree - kIn P := by
  have hs : BoydAssembly.rts P = Rin P + Rout P := rts_split hnu
  have h := card_rts hm
  rw [hs, Multiset.card_add] at h
  have hk : kIn P = Multiset.card (Rin P) := rfl
  rw [hk, ← h]; push_cast; ring

/-- `Σ_{|β|<1} (-log|β|) = x`. -/
theorem sum_in_neglog {P : ℤ[X]} (hm : P.Monic) (hu : IsUnit (P.coeff 0)) (hnu : ∀ β ∈ rts P, ‖β‖ ≠ 1) :
    ((Rin P).map (fun β => -Real.log ‖β‖)).sum = xOut P := by
  have h0 : P.coeff 0 ≠ 0 := fun h => by rw [h] at hu; exact not_isUnit_zero hu
  have hpos : ∀ x ∈ (Rin P).map (fun β => ‖β‖), 0 < x := by
    intro x hx
    obtain ⟨β, hβ, rfl⟩ := Multiset.mem_map.mp hx
    exact norm_pos_iff.mpr (root_ne_zero h0 (Multiset.mem_of_mem_filter hβ))
  have h := sum_log_eq _ hpos
  rw [prod_in_eq hm hu hnu, Real.log_exp, Multiset.map_map] at h
  rw [Multiset.sum_map_neg]
  have : ((Rin P).map (fun β => Real.log ‖β‖)).sum = -xOut P := h
  rw [this, neg_neg]

/-- **The certificate lemma for `P`** (BOYD-F.md 10.1 step 3; BOYD-REFEREE-F §3), in the form of
`BoydF345Chain.certBound` with `s = 1/d`. -/
theorem cert_lemma {P : ℤ[X]} (hP : Admissible P) (hu : IsUnit (P.coeff 0)) (hnr : ¬ Reciprocal P)
    {L0 : ℝ} (hL0 : 0 < L0) {C : CertData} (hv : CertValid L0 C) {β0 : ℂ} (hβ0 : β0 ∈ rts P)
    (hmax : ∀ β ∈ rts P, ‖β‖ ≤ ‖β0‖) (hL : (P.natDegree : ℝ) * Real.log ‖β0‖ < L0)
    (hd0 : C.d0 ≤ P.natDegree) :
    C.sig * Oout P C.n ≤ BoydF345Chain.certBound C.lam L0 C.a C.w0 C.w1 (kIn P) (1 / P.natDegree) (xOut P) := by
  have hnu : ∀ β ∈ rts P, ‖β‖ ≠ 1 := BoydTeam.T1.noUnimodularRoot_of_not_reciprocal hP hnr
  have hm := hP.monic
  set d : ℝ := (P.natDegree : ℝ) with hd_def
  set k : ℝ := (kIn P : ℝ) with hk_def
  set x := xOut P
  set τ := Real.log ‖β0‖
  set W : ℂ → ℝ := fun β => Real.log ‖C.Fc.eval β‖ / C.N
  have hdpos : 0 < d := by simp only [d]; exact_mod_cast natDegree_pos hP
  have h1 := one_le_max hP hu hmax
  have hβ1 : 1 < ‖β0‖ := lt_of_le_of_ne h1 (Ne.symm (hnu β0 hβ0))
  have hτ : 0 < τ := Real.log_pos hβ1
  have hτL : τ < L0 / d := by rw [lt_div_iff₀ hdpos, mul_comm]; exact hL
  have hτd : τ ≤ L0 / C.d0 :=
    le_trans hτL.le (div_le_div_of_nonneg_left hL0.le hv.hd0 hd0)
  have hexpτ : Real.exp τ = ‖β0‖ := Real.exp_log (by linarith)
  -- outside
  have hout : ∀ β ∈ Rout P, C.sig * (β ^ C.n - β⁻¹ ^ C.n).re ≤ τ * C.a + C.lam * Real.log ‖β‖ - τ * W β := by
    intro β hβ
    have hb := Multiset.mem_filter.mp hβ
    exact outside_root hv hL0 hτ hτd hb.2 (by rw [hexpτ]; exact hmax β hb.1)
  have hO : C.sig * Oout P C.n = ((Rout P).map (fun β => C.sig * (β ^ C.n - β⁻¹ ^ C.n).re)).sum := by
    rw [Oout, re_multiset_sum, Multiset.sum_map_mul_left]
  have hsum_out : C.sig * Oout P C.n ≤ τ * C.a * (d - k) + C.lam * x - τ * ((Rout P).map W).sum := by
    rw [hO]
    calc _ ≤ ((Rout P).map (fun β => τ * C.a + C.lam * Real.log ‖β‖ - τ * W β)).sum :=
          Multiset.sum_map_le_sum_map _ _ hout
      _ = _ := by
          have hx' : ((Rout P).map (fun β => Real.log ‖β‖)).sum = x := rfl
          rw [Multiset.sum_map_sub, Multiset.sum_map_add, Multiset.map_const', Multiset.sum_replicate,
            Multiset.sum_map_mul_left, Multiset.sum_map_mul_left, nsmul_eq_mul, card_Rout hm hnu, hx']
          ring
  -- inside
  have hx : x ≤ (d - k) * τ := xOut_le hP hmax h1
  have hk0 : 0 ≤ k := Nat.cast_nonneg _
  have hxL : x < L0 := by
    have : (d - k) * τ ≤ d * τ := by nlinarith
    have : d * τ < L0 := hL
    linarith
  have hin : ∀ β ∈ Rin P, W β ≤ C.w0 + C.w1 * (-Real.log ‖β‖) := by
    intro β hβ
    have hb := Multiset.mem_filter.mp hβ
    have h0 : P.coeff 0 ≠ 0 := fun h => by rw [h] at hu; exact not_isUnit_zero hu
    have hbpos : 0 < ‖β‖ := norm_pos_iff.mpr (root_ne_zero h0 hb.1)
    have hle : -Real.log ‖β‖ ≤ x := by
      rw [show x = ((Rin P).map (fun β => -Real.log ‖β‖)).sum from (sum_in_neglog hm hu hnu).symm]
      apply Multiset.single_le_sum
      · intro y hy
        obtain ⟨β', hβ', rfl⟩ := Multiset.mem_map.mp hy
        have hb' := Multiset.mem_filter.mp hβ'
        have : 0 < ‖β'‖ := norm_pos_iff.mpr (root_ne_zero h0 hb'.1)
        have := Real.log_neg this hb'.2
        linarith
      · exact Multiset.mem_map_of_mem _ hβ
    have hr : C.r2 ≤ ‖β‖ := by
      have h3 : -L0 < Real.log ‖β‖ := by linarith
      calc C.r2 ≤ Real.exp (-L0) := hv.hr2L
        _ ≤ Real.exp (Real.log ‖β‖) := Real.exp_le_exp.mpr h3.le
        _ = ‖β‖ := Real.exp_log hbpos
    exact inside_root hv hL0 hb.2 hr
  have hsum_in : ((Rin P).map W).sum ≤ k * C.w0 + C.w1 * x := by
    calc _ ≤ ((Rin P).map (fun β => C.w0 + C.w1 * (-Real.log ‖β‖))).sum := Multiset.sum_map_le_sum_map _ _ hin
      _ = _ := by
          rw [Multiset.sum_map_add, Multiset.map_const', Multiset.sum_replicate, Multiset.sum_map_mul_left,
            sum_in_neglog hm hu hnu, nsmul_eq_mul]
          rfl
  -- resultant
  have hres : 0 ≤ ((Rin P).map W).sum + ((Rout P).map W).sum := by
    have h := sum_log_F_nonneg hm hnu hv
    have hN : (0 : ℝ) < C.N := by exact_mod_cast hv.hN
    have hs : BoydAssembly.rts P = Rin P + Rout P := rts_split hnu
    have e : ((rts P).map W).sum = ((rts P).map (fun β => Real.log ‖C.Fc.eval β‖)).sum / C.N := by
      simp only [W, div_eq_mul_inv, Multiset.sum_map_mul_right]
    have : 0 ≤ ((rts P).map W).sum := by rw [e]; exact div_nonneg h hN.le
    have hs' : rts P = Rin P + Rout P := hs
    rw [hs', Multiset.map_add, Multiset.sum_add] at this
    exact this
  -- combine
  set B := C.a * (d - k) + k * C.w0 + C.w1 * x
  have hmain : C.sig * Oout P C.n ≤ C.lam * x + τ * B := by
    have := mul_le_mul_of_nonneg_left (by linarith : -((Rout P).map W).sum ≤ ((Rin P).map W).sum) hτ.le
    simp only [B]; nlinarith
  have hB : τ * B ≤ L0 * max 0 (C.a * (1 - k * (1 / d)) + 1 / d * (k * C.w0 + C.w1 * x)) := by
    have e : C.a * (1 - k * (1 / d)) + 1 / d * (k * C.w0 + C.w1 * x) = B / d := by
      simp only [B]; field_simp; ring
    rw [e]
    rcases le_or_gt 0 B with h | h
    · rw [max_eq_right (div_nonneg h hdpos.le)]
      have : τ * B ≤ (L0 / d) * B := mul_le_mul_of_nonneg_right hτL.le h
      calc τ * B ≤ L0 / d * B := this
        _ = L0 * (B / d) := by ring
    · have : τ * B ≤ 0 := by nlinarith
      have : 0 ≤ L0 * max 0 (B / d) := mul_nonneg hL0.le (le_max_left _ _)
      linarith
  unfold BoydF345Chain.certBound
  linarith

/-- **`BoydF345Chain.CertBound` for `P`** (the hypothesis of `cellB_sound`), with `O = Oout P`. -/
theorem certBound_of_valid {P : ℤ[X]} (hP : Admissible P) (hu : IsUnit (P.coeff 0)) (hnr : ¬ Reciprocal P)
    {L0 : ℝ} (hL0 : 0 < L0) {C : CertData} (hv : CertValid L0 C) {β0 : ℂ} (hβ0 : β0 ∈ rts P)
    (hmax : ∀ β ∈ rts P, ‖β‖ ≤ ‖β0‖) (hL : (P.natDegree : ℝ) * Real.log ‖β0‖ < L0) :
    BoydF345Chain.CertBound L0 (kIn P) P.natDegree (xOut P) (Oout P)
      ⟨C.n, C.sig, C.d0, C.a, C.lam, C.w0, C.w1⟩ :=
  fun hd0 => cert_lemma hP hu hnr hL0 hv hβ0 hmax hL hd0

end

end BoydTeam.T4

#print axioms BoydTeam.T4.cert_lemma
#print axioms BoydTeam.T4.certBound_of_valid
