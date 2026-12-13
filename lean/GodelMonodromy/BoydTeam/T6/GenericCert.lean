/-
T6 (AI-only, unrefereed, 13 Dec 2026).  Generic template: ANY certificate whose three conditions are accepted by
the kernel-checked program (`rangeOK … = true`) and whose side conditions hold is valid in T4's sense
(`BoydTeam.T4.CertValid`), hence gives `BoydF345Chain.CertBound` through `T4.certBound_of_valid`.

Per certificate one then needs only: the data (weights `cw`, `n`, `sig`, `d0`, `a`, `lam`, `w0`, `w1`), three
configurations `c0 c1 c2` (radius 1 / R1 / r2, thresholds `min a w0`, `a + lam`, `w0 + w1 Lam`), the three kernel
checks, and the side conditions (exact rational inequalities plus `exp`/`log`/`sinh` bounds, by `norm_num` with
`Real.exp_bound'` as in `CertK2D22.lean`).
-/
import GodelMonodromy.BoydTeam.T6.CertGlue
import GodelMonodromy.BoydTeam.T4.CertLemma

namespace BoydTeam.T6

open Complex Polynomial

/-- `F = ∏ Φ_q^{(N/den)·num}` as an integer polynomial. -/
noncomputable def Fpoly (N : ℕ) (cw : CertW) : ℤ[X] :=
  (cw.map (fun e => cyclotomic e.1 ℤ ^ (N / e.2.2 * e.2.1))).prod

theorem Fpoly_eval (N : ℕ) (cw : CertW) (z : ℂ) :
    ((Fpoly N cw).map (algebraMap ℤ ℂ)).eval z = Fc N cw z := by
  unfold Fc Fpoly
  induction cw with
  | nil => simp
  | cons e l ih =>
    simp only [List.map_cons, List.prod_cons, Polynomial.map_mul, Polynomial.eval_mul, ih,
      Polynomial.map_pow, Polynomial.eval_pow, map_cyclotomic]

theorem Fpoly_monic (N : ℕ) (cw : CertW) : (Fpoly N cw).Monic := by
  unfold Fpoly
  induction cw with
  | nil => simp
  | cons e l ih =>
    simp only [List.map_cons, List.prod_cons]
    exact ((cyclotomic.monic e.1 ℤ).pow _).mul ih

/-- The `(C1)` extra term of the program equals the one in `CertValid`. -/
theorem ext_eq (n : ℕ) (sg : Bool) (kn kd : ℕ) (kap : ℝ) (hk : (kn : ℝ) / kd = kap) (hk1 : 1 ≤ kap) (θ : ℝ) :
    Ext (some (n, sg, kn, kd)) θ = 2 * n * (kap * max 0 (sigR sg * Real.cos (n * θ))
      - max 0 (-(sigR sg * Real.cos (n * θ)))) := by
  unfold Ext
  dsimp only
  rw [hk]
  set c := sigR sg * Real.cos (n * θ)
  congr 1
  rcases le_total 0 c with hc | hc
  · rw [max_eq_right hc, max_eq_left (by nlinarith), max_eq_left (by linarith)]; ring
  · rw [max_eq_left hc, max_eq_right (by nlinarith), max_eq_right (by linarith)]; ring

/-- **Generic validity.**  Three accepted configurations + side conditions ⟹ `T4.CertValid`. -/
theorem valid_of_checks (N : ℕ) (cw : CertW) (hcw : CwOK N cw)
    (n : ℕ) (hn : 1 ≤ n) (sg : Bool) (kn kd : ℕ)
    (L0 d0 a lam w0 w1 R1 r2 Lam kap : ℝ)
    (c0 c1 c2 : Cfg) (f0 k0 f1 k1 f2 k2 : ℕ)
    (h0 : rangeOK c0 f0 k0 0 (2 ^ k0) = true) (h1 : rangeOK c1 f1 k1 0 (2 ^ k1) = true)
    (h2 : rangeOK c2 f2 k2 0 (2 ^ k2) = true)
    (wf0 : c0.wf = true) (wf1 : c1.wf = true) (wf2 : c2.wf = true)
    (e0 : c0.cw = cw) (e1 : c1.cw = cw) (e2 : c2.cw = cw)
    (ρ0 : c0.ρ = 1) (T0 : c0.T = min a w0) (x0 : c0.ext = none)
    (ρ1 : c1.ρ = R1) (T1 : c1.T = a + lam) (x1 : c1.ext = some (n, sg, kn, kd))
    (hk : (kn : ℝ) / kd = kap) (hk1 : 1 ≤ kap)
    (ρ2 : c2.ρ = r2) (T2 : c2.T = w0 + w1 * Lam) (x2 : c2.ext = none)
    (hd0 : 0 < d0) (hR1 : Real.exp (L0 / d0) ≤ R1) (hr2 : 0 < r2) (hr2L : r2 ≤ Real.exp (-L0))
    (hLam : Real.log (1 / r2) ≤ Lam) (hkap : Real.sinh (n * L0 / d0) / (n * L0 / d0) ≤ kap) (hw1 : w1 ≤ 0) :
    BoydTeam.T4.CertValid L0 ⟨n, sigR sg, d0, a, lam, w0, w1, R1, r2, Lam, kap, N, Fpoly N cw⟩ where
  hN := hcw.1
  hsig := by cases sg <;> simp [sigR]
  hn := hn
  hF0 := (Fpoly_monic N cw).ne_zero
  hFroots := by
    intro z hz
    by_contra hne
    have h := (Polynomial.mem_roots'.mp hz).2
    change ((Fpoly N cw).map (algebraMap ℤ ℂ)).eval z = 0 at h
    rw [Fpoly_eval] at h
    have := norm_Fc_of_ne N cw hcw z
      (fun e he => cyclo_ne_zero_of_norm_ne_one e.1 (hcw.2 e he).1 z hne)
    rw [h, norm_zero] at this
    exact (Real.exp_pos _).ne' this.symm
  hd0 := hd0
  hR1 := hR1
  hr2 := hr2
  hr2L := hr2L
  hLam := hLam
  hkap := hkap
  hw1 := hw1
  C0 := by
    intro θ
    change ‖((Fpoly N cw).map (algebraMap ℤ ℂ)).eval (exp (θ * I))‖ ≤ Real.exp (N * min a w0)
    rw [Fpoly_eval]
    have h := circle_bound c0 wf0 f0 k0 h0 N (e0 ▸ hcw) θ
    rw [ρ0, T0, x0, e0] at h
    simpa [Ext] using h
  C1 := by
    intro θ
    change ‖((Fpoly N cw).map (algebraMap ℤ ℂ)).eval ((R1 : ℂ) * exp (θ * I))‖ *
      Real.exp (N * (2 * n * (kap * max 0 (sigR sg * Real.cos (n * θ))
        - max 0 (-(sigR sg * Real.cos (n * θ)))))) ≤ Real.exp (N * (a + lam))
    rw [Fpoly_eval]
    have h := circle_bound c1 wf1 f1 k1 h1 N (e1 ▸ hcw) θ
    rw [ρ1, T1, x1, e1, ext_eq n sg kn kd kap hk hk1 θ] at h
    calc _ ≤ Real.exp (N * (a + lam - 2 * n * (kap * max 0 (sigR sg * Real.cos (n * θ))
            - max 0 (-(sigR sg * Real.cos (n * θ)))))) *
          Real.exp (N * (2 * n * (kap * max 0 (sigR sg * Real.cos (n * θ))
            - max 0 (-(sigR sg * Real.cos (n * θ)))))) :=
          mul_le_mul_of_nonneg_right h (Real.exp_pos _).le
      _ = _ := by rw [← Real.exp_add]; ring_nf
  C2 := by
    intro θ
    change ‖((Fpoly N cw).map (algebraMap ℤ ℂ)).eval ((r2 : ℂ) * exp (θ * I))‖ ≤ Real.exp (N * (w0 + w1 * Lam))
    rw [Fpoly_eval]
    have h := circle_bound c2 wf2 f2 k2 h2 N (e2 ▸ hcw) θ
    rw [ρ2, T2, x2, e2] at h
    simpa [Ext] using h

end BoydTeam.T6

#print axioms BoydTeam.T6.valid_of_checks
