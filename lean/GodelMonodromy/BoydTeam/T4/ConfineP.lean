import Mathlib
import GodelMonodromy.BoydAssembly
import GodelMonodromy.BoydF345A.StripMax
import GodelMonodromy.BoydTeam.T4.CertLemma
import GodelMonodromy.BoydTeam.T4.SchurOfP
import GodelMonodromy.BoydTeam.T4.ConfineA

/-!
# T4: the confinement lemma for the actual polynomial `P` (AI-only, unrefereed)

Lean team member T4, 13 Dec 2026.  New file; edits nothing.  Referee check of `f345_code/fc_NOTE.md`.

* `confine_inside` (Lemma A for `P`): the program's Schur–Cohn tests, run on the Schur parameters
  `γ_0 = e^{-x}, γ_1, …, γ_{k-1}` of `c_in` (the reduction datum's chain `cin`) and BOTH terminal values
  `σ = ±1`, confine every inside root of `P` to `ρ_in < |β| < ρ_out`.
* `cert_lemma_ann` (Lemma B): the certificate lemma with (C0') `|F| ≤ e^{Na}` on the unit circle, (C1)
  unchanged, (C2') `|F(ρ e^{iθ})| ≤ exp(N (w0 + w1 log(1/ρ)))` on the two circles `ρ = ρ_out, ρ_in`
  (`w1` of any sign), for `P` whose inside roots lie in `ρ_in ≤ |β| ≤ ρ_out`:
  `sig O_n ≤ certBound(lam, L0, a, w0, w1, k, 1/d, x)`.
* `confined_certBound`: A + B together.
-/

namespace BoydTeam.T4

open Polynomial Complex BoydAssembly

noncomputable section

/-! ## 1. Lemma A for `P` -/

theorem bChain_γ {P : ℤ[X]} {deg : ℕ} {L : ℕ → ℝ} (B : BSeries P deg L) (m : ℕ) (hm : m ≤ deg) (j : ℕ) :
    (bChain B m hm).γ j = B.σ * BoydTeam.T3.Blaschke.gam (BoydTeam.T3.Blaschke.chain B.p j) := by
  show (rawChain B m hm).γ j = _
  unfold rawChain
  split_ifs with h
  · rw [h, one_mul]; rfl
  · rw [B.hσ.resolve_left h]
    show -(BoydTeam.T3.Blaschke.toTrunc _ _ _ _ _).γ j = _
    rw [neg_one_mul]; rfl

/-- **Lemma A for `P`.**  `D` = the inside chain of the reduction datum (any depth).  If, for both terminal values
`s = ±1`, the program's outer test on `p(ρ_out z)` and inner test on the reversed `p(ρ_in z)` pass, where `p` is
built from `D.γ 0 = e^{-x}, D.γ 1, …, D.γ (k-1)` and `s`, then every inside root `β` of `P` has
`ρ_in < |β| < ρ_out`. -/
theorem confine_inside {P : ℤ[X]} (hm : P.Monic) (hu : IsUnit (P.coeff 0)) (hnu : ∀ β ∈ rts P, ‖β‖ ≠ 1)
    (hk : 1 ≤ kIn P) {m : ℕ} (hmk : m ≤ kIn P) {ρo ρi : ℝ} (hρo : 0 < ρo) (hρi : 0 < ρi)
    (htest : ∀ s : ℝ, (s = 1 ∨ s = -1) →
      scOK (kIn P) (scale ρo (PQ (fun j => (bChain (cIn hm hu hnu) m hmk).γ j) s (kIn P) 0).1) ∧
      scOK (kIn P) (reflect (kIn P) (scale ρi (PQ (fun j => (bChain (cIn hm hu hnu) m hmk).γ j) s (kIn P) 0).1))) :
    ∀ β ∈ Rin P, ρi < ‖β‖ ∧ ‖β‖ < ρo := by
  set B := cIn hm hu hnu
  have hg : (fun j => (bChain B m hmk).γ j) = fun j => B.σ * BoydTeam.T3.Blaschke.gam (BoydTeam.T3.Blaschke.chain B.p j) :=
    funext (bChain_γ B m hmk)
  obtain ⟨h1, h2⟩ := htest B.σ B.hσ
  rw [hg] at h1 h2
  have hdeg : B.p.natDegree = kIn P := B.hdeg
  set g := fun i => B.σ * BoydTeam.T3.Blaschke.gam (BoydTeam.T3.Blaschke.chain B.p i)
  have h1' : scOK B.p.natDegree (scale ρo (PQ g B.σ B.p.natDegree 0).1) := by rw [hdeg]; exact h1
  have h2' : scOK B.p.natDegree (reflect B.p.natDegree (scale ρi (PQ g B.σ B.p.natDegree 0).1)) := by
    rw [hdeg]; exact h2
  have hk' : 1 ≤ B.p.natDegree := by rw [hdeg]; exact hk
  have hA := lemmaA (rootsIn_of B) hk' B.σ B.hσ hρo hρi h1' h2'
  intro β hβ
  apply hA
  have hps : B.p.map Complex.ofRealHom = cprod (Rin P) := (pin_spec hm).1
  rw [aeval_def, ← eval_map]
  show eval β (B.p.map Complex.ofRealHom) = 0
  rw [hps, cprod, eval_multiset_prod, Multiset.map_map]
  apply Multiset.prod_eq_zero
  exact Multiset.mem_map.mpr ⟨β, hβ, by simp⟩

/-! ## 2. Lemma B: the certificate lemma with an annulus -/

/-- The outer-annulus part of a certificate (C0' and C1 with their side conditions). -/
structure OuterValid (L0 : ℝ) (C : CertData) : Prop where
  hN : 0 < C.N
  hn : 1 ≤ C.n
  hF0 : C.F ≠ 0
  hFroots : ∀ z ∈ C.Fc.roots, ‖z‖ = 1
  hd0 : 0 < C.d0
  hR1 : Real.exp (L0 / C.d0) ≤ C.R1
  hkap : Real.sinh (C.n * L0 / C.d0) / (C.n * L0 / C.d0) ≤ C.kap
  C0a : ∀ θ : ℝ, ‖C.Fc.eval (exp (θ * I))‖ ≤ Real.exp (C.N * C.a)
  C1 : ∀ θ : ℝ, ‖C.Fc.eval ((C.R1 : ℂ) * exp (θ * I))‖ *
      Real.exp (C.N * (2 * C.n * (C.kap * max 0 (C.sig * Real.cos (C.n * θ))
        - max 0 (-(C.sig * Real.cos (C.n * θ)))))) ≤ Real.exp (C.N * (C.a + C.lam))

/-- HYPOTHESIS shape `CertValidAnn L0 C ρo ρi` (fc_NOTE Lemma B): (C0'), (C1), (C2') on `|z| = ρo` and `|z| = ρi`,
`0 < ρi < ρo ≤ 1`. -/
structure CertValidAnn (L0 : ℝ) (C : CertData) (ρo ρi : ℝ) : Prop extends OuterValid L0 C where
  hρi : 0 < ρi
  hρ : ρi < ρo
  hρo : ρo ≤ 1
  C2o : ∀ θ : ℝ, ‖C.Fc.eval ((ρo : ℂ) * exp (θ * I))‖ ≤ Real.exp (C.N * (C.w0 + C.w1 * Real.log (1 / ρo)))
  C2i : ∀ θ : ℝ, ‖C.Fc.eval ((ρi : ℂ) * exp (θ * I))‖ ≤ Real.exp (C.N * (C.w0 + C.w1 * Real.log (1 / ρi)))

/-! ## 3. Outer annulus (copied from CertLemma with `OuterValid`) -/

/-- The (C1) passage: from radius `R1` and factor `kap` to radius `e^τ` and `sinh(nτ)/τ`. -/
theorem h1_of_C1' {L0 : ℝ} {C : CertData} (hv : OuterValid L0 C) (hL0 : 0 < L0) {τ : ℝ} (hτ : 0 < τ)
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
theorem Fc_ne' {C : CertData} {L0 : ℝ} (hv : OuterValid L0 C) {β : ℂ} (hβ : ‖β‖ ≠ 1) : C.Fc.eval β ≠ 0 := by
  intro h
  have hne : C.Fc ≠ 0 := (Polynomial.map_ne_zero_iff (RingHom.injective_int (algebraMap ℤ ℂ))).mpr hv.hF0
  exact hβ (hv.hFroots β ((mem_roots hne).mpr h))

/-- **Outside root**: `sig Re(β^n - β^{-n}) ≤ τ a + lam log|β| - τ W(β)`, `W = log|F|/N`. -/
theorem outside_root' {L0 : ℝ} {C : CertData} (hv : OuterValid L0 C) (hL0 : 0 < L0) {τ : ℝ} (hτ : 0 < τ)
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
  have h0 : ∀ θ : ℝ, ‖C.Fc.eval (exp (θ * I))‖ ≤ Real.exp (C.N * C.a) := hv.C0a
  have hmax := BoydF345A.CertOutside.outside_max (fun z => C.Fc.eval z) (Fc_differentiable C) C.n C.N C.sig
    C.a C.lam τ hτ h0 (h1_of_C1' hv hL0 hτ hτd) w hw0 hwτ
  have hpow : exp (C.n * w) - exp (-(C.n * w)) = β ^ C.n - β⁻¹ ^ C.n := by
    rw [Complex.exp_neg, Complex.exp_nat_mul, hw, inv_pow]
  rw [hw, hpow, hwre] at hmax
  have hF : 0 < ‖C.Fc.eval β‖ := norm_pos_iff.mpr (Fc_ne' hv (ne_of_gt hβ1))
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


/-- **Inside root in the annulus**: `W(β) ≤ w0 + w1 u`, `|β| = e^{-u}`, `ρi ≤ |β| ≤ ρo`. -/
theorem inside_root_ann {L0 ρo ρi : ℝ} {C : CertData} (hv : CertValidAnn L0 C ρo ρi) {β : ℂ}
    (hβi : ρi ≤ ‖β‖) (hβo : ‖β‖ ≤ ρo) (hβ1 : ‖β‖ < 1) :
    Real.log ‖C.Fc.eval β‖ / C.N ≤ C.w0 + C.w1 * (-Real.log ‖β‖) := by
  have hβ0 : β ≠ 0 := by intro h; rw [h, norm_zero] at hβi; linarith [hv.hρi]
  have hρo0 : 0 < ρo := lt_trans hv.hρi hv.hρ
  set w := Complex.log β
  have hw : exp w = β := Complex.exp_log hβ0
  have hwre : w.re = Real.log ‖β‖ := Complex.log_re β
  set N : ℝ := (C.N : ℝ)
  set H : ℂ → ℂ := fun v => C.Fc.eval (exp v) * exp (-(N * C.w0 : ℂ) + (N * C.w1 : ℂ) * v) with hHdef
  have hnorm : ∀ v : ℂ, ‖H v‖ = ‖C.Fc.eval (exp v)‖ * Real.exp (-(N * C.w0) + N * C.w1 * v.re) := by
    intro v
    simp only [hHdef, norm_mul, Complex.norm_exp]
    congr 2
    simp
  have hHd : Differentiable ℂ H := by
    apply Differentiable.mul ((Fc_differentiable C).comp differentiable_exp)
    apply Differentiable.cexp
    fun_prop
  have hper : ∀ v, ‖H (v + 2 * Real.pi * I)‖ = ‖H v‖ := by
    intro v
    rw [hnorm, hnorm]
    have e1 : exp (v + 2 * Real.pi * I) = exp v := by rw [Complex.exp_add, Complex.exp_two_pi_mul_I, mul_one]
    rw [e1]; simp
  have hN : (0 : ℝ) ≤ N := Nat.cast_nonneg _
  have edge : ∀ ρ : ℝ, 0 < ρ →
      (∀ θ : ℝ, ‖C.Fc.eval ((ρ : ℂ) * exp (θ * I))‖ ≤ Real.exp (N * (C.w0 + C.w1 * Real.log (1 / ρ)))) →
      ∀ v : ℂ, v.re = Real.log ρ → ‖H v‖ ≤ 1 := by
    intro ρ hρ hC v hv
    rw [hnorm, hv]
    have hv' : exp v = (ρ : ℂ) * exp (v.im * I) := by
      have : v = (Real.log ρ : ℂ) + (v.im : ℂ) * I := by apply Complex.ext <;> simp [hv]
      rw [this, Complex.exp_add, ← Complex.ofReal_exp, Real.exp_log hρ]
      simp
    rw [hv']
    have h1 := hC v.im
    have hlog : Real.log (1 / ρ) = -Real.log ρ := by rw [one_div, Real.log_inv]
    rw [hlog] at h1
    calc ‖C.Fc.eval ((ρ : ℂ) * exp (v.im * I))‖ * Real.exp (-(N * C.w0) + N * C.w1 * Real.log ρ)
        ≤ Real.exp (N * (C.w0 + C.w1 * -Real.log ρ)) * Real.exp (-(N * C.w0) + N * C.w1 * Real.log ρ) :=
          mul_le_mul_of_nonneg_right h1 (Real.exp_pos _).le
      _ = 1 := by rw [← Real.exp_add]; ring_nf; simp
  have hab : Real.log ρi < Real.log ρo := Real.log_lt_log hv.hρi hv.hρ
  have hb := BoydF345A.StripMax.strip_bound H (Real.log ρi) (Real.log ρo) hab hHd hper
    (edge ρi hv.hρi hv.C2i) (edge ρo hρo0 hv.C2o) w
    (by rw [hwre]; exact Real.log_le_log hv.hρi hβi) (by rw [hwre]; exact Real.log_le_log (norm_pos_iff.mpr hβ0) hβo)
  rw [hnorm, hw, hwre] at hb
  have hF : 0 < ‖C.Fc.eval β‖ := norm_pos_iff.mpr (Fc_ne' hv.toOuterValid (ne_of_lt hβ1))
  have hNpos : (0 : ℝ) < C.N := by exact_mod_cast hv.hN
  have hE := Real.exp_pos (-(N * C.w0) + N * C.w1 * Real.log ‖β‖)
  have hlog := Real.log_le_log (mul_pos hF hE) hb
  rw [Real.log_mul hF.ne' hE.ne', Real.log_exp, Real.log_one] at hlog
  rw [div_le_iff₀ hNpos]
  simp only [N] at hlog
  nlinarith

/-- `Σ_β log|F(β)| ≥ 0` (copy of `sum_log_F_nonneg` for `OuterValid`). -/
theorem sum_log_F_nonneg' {P : ℤ[X]} (hm : P.Monic) (hnu : ∀ β ∈ rts P, ‖β‖ ≠ 1) {L0 : ℝ} {C : CertData}
    (hv : OuterValid L0 C) : 0 ≤ ((rts P).map (fun β => Real.log ‖C.Fc.eval β‖)).sum := by
  have hs : (P.map (algebraMap ℤ ℂ)).Splits := IsAlgClosed.splits _
  have hres := resultant_eq_prod_eval (P.map (algebraMap ℤ ℂ)) C.Fc C.F.natDegree natDegree_map_le hs
  rw [(hm.map _).leadingCoeff, one_pow, one_mul, hm.natDegree_map, resultant_map_map] at hres
  have hne : ((rts P).map C.Fc.eval).prod ≠ 0 := by
    apply Multiset.prod_ne_zero
    intro h
    obtain ⟨β, hβ, h0⟩ := Multiset.mem_map.mp h
    exact Fc_ne' hv (hnu β hβ) h0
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
    exact norm_pos_iff.mpr (Fc_ne' hv (hnu β hβ))
  have := sum_log_eq _ hpos
  rw [Multiset.map_map] at this
  rw [show ((rts P).map (fun β => Real.log ‖C.Fc.eval β‖)) = (rts P).map (Real.log ∘ fun β => ‖C.Fc.eval β‖)
    from rfl, this]
  exact Real.log_nonneg h1

/-- **Lemma B (fc_NOTE): the certificate lemma with an annulus**, for `P` whose inside roots lie in
`ρi ≤ |β| ≤ ρo`. -/
theorem cert_lemma_ann {P : ℤ[X]} (hP : Admissible P) (hu : IsUnit (P.coeff 0)) (hnr : ¬ Reciprocal P)
    {L0 : ℝ} (hL0 : 0 < L0) {C : CertData} {ρo ρi : ℝ} (hv : CertValidAnn L0 C ρo ρi) {β0 : ℂ} (hβ0 : β0 ∈ rts P)
    (hmax : ∀ β ∈ rts P, ‖β‖ ≤ ‖β0‖) (hL : (P.natDegree : ℝ) * Real.log ‖β0‖ < L0)
    (hd0 : C.d0 ≤ P.natDegree) (hann : ∀ β ∈ Rin P, ρi ≤ ‖β‖ ∧ ‖β‖ ≤ ρo) :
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
    exact outside_root' hv.toOuterValid hL0 hτ hτd hb.2 (by rw [hexpτ]; exact hmax β hb.1)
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
    exact inside_root_ann hv (hann β hβ).1 (hann β hβ).2 (Multiset.mem_filter.mp hβ).2
  have hsum_in : ((Rin P).map W).sum ≤ k * C.w0 + C.w1 * x := by
    calc _ ≤ ((Rin P).map (fun β => C.w0 + C.w1 * (-Real.log ‖β‖))).sum := Multiset.sum_map_le_sum_map _ _ hin
      _ = _ := by
          rw [Multiset.sum_map_add, Multiset.map_const', Multiset.sum_replicate, Multiset.sum_map_mul_left,
            sum_in_neglog hm hu hnu, nsmul_eq_mul]
          rfl
  -- resultant
  have hres : 0 ≤ ((Rin P).map W).sum + ((Rout P).map W).sum := by
    have h := sum_log_F_nonneg' hm hnu hv.toOuterValid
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

/-- **Confinement, A + B**: the Schur–Cohn tests on the datum's inside chain and a certificate valid on the
annulus give `CertBound` for `P`. -/
theorem confined_certBound {P : ℤ[X]} (hP : Admissible P) (hu : IsUnit (P.coeff 0)) (hnr : ¬ Reciprocal P)
    (hk : 1 ≤ kIn P) {m : ℕ} (hmk : m ≤ kIn P)
    {L0 : ℝ} (hL0 : 0 < L0) {C : CertData} {ρo ρi : ℝ} (hv : CertValidAnn L0 C ρo ρi)
    (htest : ∀ s : ℝ, (s = 1 ∨ s = -1) →
      scOK (kIn P) (scale ρo (PQ (fun j => (bChain (cIn hP.monic hu (BoydTeam.T1.noUnimodularRoot_of_not_reciprocal hP hnr)) m hmk).γ j) s (kIn P) 0).1) ∧
      scOK (kIn P) (reflect (kIn P) (scale ρi (PQ (fun j => (bChain (cIn hP.monic hu (BoydTeam.T1.noUnimodularRoot_of_not_reciprocal hP hnr)) m hmk).γ j) s (kIn P) 0).1)))
    {β0 : ℂ} (hβ0 : β0 ∈ rts P) (hmax : ∀ β ∈ rts P, ‖β‖ ≤ ‖β0‖)
    (hL : (P.natDegree : ℝ) * Real.log ‖β0‖ < L0) :
    BoydF345Chain.CertBound L0 (kIn P) P.natDegree (xOut P) (Oout P)
      ⟨C.n, C.sig, C.d0, C.a, C.lam, C.w0, C.w1⟩ := by
  intro hd0
  have hA := confine_inside hP.monic hu (BoydTeam.T1.noUnimodularRoot_of_not_reciprocal hP hnr) hk hmk
    (lt_trans hv.hρi hv.hρ) hv.hρi htest
  exact cert_lemma_ann hP hu hnr hL0 hv hβ0 hmax hL hd0 (fun β hβ => ⟨(hA β hβ).1.le, (hA β hβ).2.le⟩)

end

end BoydTeam.T4

#print axioms BoydTeam.T4.confine_inside
#print axioms BoydTeam.T4.cert_lemma_ann
#print axioms BoydTeam.T4.confined_certBound
