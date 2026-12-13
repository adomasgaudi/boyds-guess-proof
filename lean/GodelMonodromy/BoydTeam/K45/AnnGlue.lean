/-
K45 (AI-only, unrefereed, 13 Dec 2026).  **Lemma B's certificate conditions from kernel checks** (the two-circle
variant of T6's `raw_valid`, for the confinement-annulus certificates of k = 4, d = 44..48).

T4's `CertValidAnn L0 C ρo ρi` (= the clean `BoydClean.AnnulusValid`) asks for
(C0') `‖F‖ ≤ e^{N a}` on `|z| = 1`, (C1) as for standard certificates, and (C2') `‖F‖ ≤ e^{N (w0 + w1 log(1/ρ))}` on
the two circles `ρ = ρo, ρi`, plus `0 < ρi < ρo ≤ 1`.  T6's program checks `W + Ext ≤ T` on any circle
(`circle_bound`; here its copy `P.circle_boundP` for the spread-out program `ProgP`), so each condition is one accepted configuration:
* `cfgA0`: radius 1, threshold `a`;
* `cfg1` (T6): radius `R1`, threshold `a + lam`, extra term (unchanged);
* `cfgA2 r ρ Λ`: radius `ρ`, threshold `w0 + w1 Λ`, with a rational `Λ ≥ log(1/ρ)` (since `w1 ≤ 0`, the threshold at
  `Λ` is at most the one at `log(1/ρ)`).
`raw_valid_annP` turns the four checks into `CertValidAnn` for the certificate's own numbers (`toCD`).
-/
import GodelMonodromy.BoydTeam.K45.SoundP
import GodelMonodromy.BoydTeam.T4.ConfineP
import GodelMonodromy.BoydTeam.K45.AnnLight

namespace BoydTeam.T6.Raw

open BoydTeam.T6 BoydTeam.T6.P BoydTeam.T2 Complex Polynomial

/-- (C0'): radius 1, threshold `a`. -/
def cfgA0 (r : CertRaw) (K : ℕ × ℕ) : Cfg := ⟨cwOf r, 1, 1, toSZ r.a.1, r.a.2, none, K.1, K.2⟩

/-- (C2') on `|z| = ρ`: threshold `w0 + w1 Λ`. -/
def cfgA2 (r : CertRaw) (rho : ℕ × ℕ) (lam : ℤ × ℕ) (K : ℕ × ℕ) : Cfg :=
  ⟨cwOf r, rho.1, rho.2, toSZ (qadd r.w0 (qmul r.w1 lam)).1, (qadd r.w0 (qmul r.w1 lam)).2, none, K.1, K.2⟩

/-- Cheap facts for the annulus checks, all decidable. -/
def annOKB (r : CertRaw) (K0 K2 : ℕ × ℕ) (ro ri : ℕ × ℕ) (lo li : ℤ × ℕ) : Bool :=
  (cfgA0 r K0).wf && (cfgA2 r ro lo K2).wf && (cfgA2 r ri li K2).wf && decide (0 < lo.2) && decide (0 < li.2) &&
    decide (0 < ri.1) && decide (ri.1 * ro.2 < ro.1 * ri.2) && decide (ro.1 ≤ ro.2)

/-- A configuration without extra term bounds `‖F‖` on its circle by `e^{N T}`. -/
theorem circle_bound_plain (c : Cfg) (hwf : c.wf = true) (fuel k : ℕ) (h : rangeOKP c fuel k 0 (2 ^ k) = true)
    (N : ℕ) {cw : CertW} {ρ : ℝ} (hcwe : c.cw = cw) (hρe : c.ρ = ρ) (hcw : CwOK N cw) (hx : c.ext = none) (θ : ℝ) :
    ‖Fc N cw ((ρ : ℂ) * exp (θ * I))‖ ≤ Real.exp (N * c.T) := by
  have := circle_boundP c hwf fuel k h N (hcwe ▸ hcw) θ
  rw [hx, hcwe, hρe] at this
  simpa [Ext] using this

theorem cfgA2_T (r : CertRaw) (rho : ℕ × ℕ) (lam : ℤ × ℕ) (K : ℕ × ℕ) (hw0 : 0 < r.w0.2) (hw1 : 0 < r.w1.2)
    (hl : 0 < lam.2) : (cfgA2 r rho lam K).T = qR r.w0 + qR r.w1 * qR lam := by
  have hmuld : 0 < (qmul r.w1 lam).2 := Nat.mul_pos hw1 hl
  unfold Cfg.T cfgA2; rw [toSZ_r, ← qR_mul, ← qR_add r.w0 _ hw0 hmuld]; rfl

/-- **Lemma B's conditions from four accepted kernel checks.** -/
theorem raw_valid_annP (L0 : ℝ) (r : CertRaw) (R1 kap K0 K1 K2 : ℕ × ℕ) (ro ri : ℕ × ℕ) (lo li : ℤ × ℕ)
    (f0 k0 f1 k1 f2 k2 f3 k3 : ℕ)
    (hok : rawOKB r R1 kap K0 K1 K2 = true) (hann : annOKB r K0 K2 ro ri lo li = true)
    (hside : SideOK L0 r.d0 r.n R1 kap)
    (hlo : Real.log (1 / ((ro.1 : ℝ) / ro.2)) ≤ qR lo) (hli : Real.log (1 / ((ri.1 : ℝ) / ri.2)) ≤ qR li)
    (h0 : rangeOKP (cfgA0 r K0) f0 k0 0 (2 ^ k0) = true) (h1 : rangeOKP (cfg1 r R1 kap K1) f1 k1 0 (2 ^ k1) = true)
    (h2 : rangeOKP (cfgA2 r ro lo K2) f2 k2 0 (2 ^ k2) = true)
    (h3 : rangeOKP (cfgA2 r ri li K2) f3 k3 0 (2 ^ k3) = true) :
    BoydTeam.T4.CertValidAnn L0 (toCD r R1 kap) ((ro.1 : ℝ) / ro.2) ((ri.1 : ℝ) / ri.2) := by
  simp only [rawOKB, Bool.and_eq_true, decide_eq_true_eq] at hok
  obtain ⟨⟨⟨⟨⟨hwf, _⟩, wf1⟩, _⟩, hcwB⟩, _⟩ := hok
  simp only [annOKB, Bool.and_eq_true, decide_eq_true_eq] at hann
  obtain ⟨⟨⟨⟨⟨⟨⟨wa0, wa2⟩, wa3⟩, hlo2⟩, hli2⟩, hri1⟩, hlt⟩, hle⟩ := hann
  have hcw := cwOK_of _ _ hcwB
  have hwf' := hwf
  simp only [CertRaw.wfB, Bool.and_eq_true, decide_eq_true_eq] at hwf'
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨hsig, hn⟩, _⟩, _⟩, hlam⟩, ha⟩, hw0⟩, hw1⟩, _⟩, _⟩, _⟩, _⟩ := hwf'
  simp only [QR.ok, decide_eq_true_eq] at hlam ha hw0 hw1
  -- radii denominators
  have hrod : 0 < ro.2 := by
    have := wa2; simp only [Cfg.wf, cfgA2, Bool.and_eq_true, Nat.blt_eq] at this; exact this.1.1.1
  have hrid : 0 < ri.2 := by
    have := wa3; simp only [Cfg.wf, cfgA2, Bool.and_eq_true, Nat.blt_eq] at this; exact this.1.1.1
  have hrod' : (0 : ℝ) < ro.2 := by exact_mod_cast hrod
  have hrid' : (0 : ℝ) < ri.2 := by exact_mod_cast hrid
  have hρi : (0 : ℝ) < (ri.1 : ℝ) / ri.2 := div_pos (by exact_mod_cast hri1) hrid'
  have hρ : (ri.1 : ℝ) / ri.2 < (ro.1 : ℝ) / ro.2 := by
    rw [div_lt_div_iff₀ hrid' hrod']; exact_mod_cast hlt
  have hρo : (ro.1 : ℝ) / ro.2 ≤ 1 := by
    rw [div_le_one hrod']; exact_mod_cast hle
  have hw1n : qR r.w1 ≤ 0 := by rw [qR_eq]; exact_mod_cast CertRaw.w1_nonpos hwf
  set sg := decide (r.sig = -1) with hsg
  have hsigR : (r.sig : ℝ) = sigR sg := by
    rcases hsig with h | h <;> simp [hsg, h, sigR]
  have hkap1 : (1 : ℝ) ≤ (kap.1 : ℝ) / kap.2 := by
    rw [le_div_iff₀ (by exact_mod_cast hside.hkd), one_mul]; exact_mod_cast hside.hk1
  have hT1 : (cfg1 r R1 kap K1).T = qR r.a + qR r.lam := by
    unfold Cfg.T cfg1; rw [toSZ_r, ← qR_add r.a r.lam ha hlam]; rfl
  have hTa : (cfgA0 r K0).T = qR r.a := by
    unfold Cfg.T cfgA0 qR; rw [toSZ_r]
  -- the (C2') step on one circle
  have c2 : ∀ (rho : ℕ × ℕ) (lam : ℤ × ℕ) (f k : ℕ), (cfgA2 r rho lam K2).wf = true → 0 < lam.2 →
      Real.log (1 / ((rho.1 : ℝ) / rho.2)) ≤ qR lam → rangeOKP (cfgA2 r rho lam K2) f k 0 (2 ^ k) = true →
      ∀ θ : ℝ, ‖(toCD r R1 kap).Fc.eval ((((rho.1 : ℝ) / rho.2 : ℝ) : ℂ) * exp (θ * I))‖ ≤
        Real.exp ((toCD r R1 kap).N * ((toCD r R1 kap).w0 + (toCD r R1 kap).w1 *
          Real.log (1 / ((rho.1 : ℝ) / rho.2)))) := by
    intro rho lam f k hwfA hl hlog hchk θ
    change ‖((Fpoly (Nof r) (cwOf r)).map (algebraMap ℤ ℂ)).eval _‖ ≤
      Real.exp ((Nof r : ℝ) * (qR r.w0 + qR r.w1 * Real.log (1 / ((rho.1 : ℝ) / rho.2))))
    rw [Fpoly_eval]
    have h := circle_bound_plain (cfgA2 r rho lam K2) hwfA f k hchk (Nof r) (cw := cwOf r) (ρ := (rho.1 : ℝ) / rho.2) rfl rfl hcw rfl θ
    rw [cfgA2_T r rho lam K2 hw0 hw1 hl] at h
    refine le_trans h (Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left ?_ (Nat.cast_nonneg _)))
    have := mul_le_mul_of_nonpos_left hlog hw1n
    linarith
  exact {
    hN := hcw.1
    hn := hn
    hF0 := (Fpoly_monic _ _).ne_zero
    hFroots := by
      intro z hz
      by_contra hne
      have h := (Polynomial.mem_roots'.mp hz).2
      change ((Fpoly (Nof r) (cwOf r)).map (algebraMap ℤ ℂ)).eval z = 0 at h
      rw [Fpoly_eval] at h
      have := norm_Fc_of_ne (Nof r) (cwOf r) hcw z
        (fun e he => cyclo_ne_zero_of_norm_ne_one e.1 (hcw.2 e he).1 z hne)
      rw [h, norm_zero] at this
      exact (Real.exp_pos _).ne' this.symm
    hd0 := by show (0 : ℝ) < r.d0; exact_mod_cast hside.hd0
    hR1 := hside.hR1
    hkap := hside.hkap
    C0a := by
      intro θ
      change ‖((Fpoly (Nof r) (cwOf r)).map (algebraMap ℤ ℂ)).eval (exp (θ * I))‖ ≤
        Real.exp ((Nof r : ℝ) * qR r.a)
      rw [Fpoly_eval]
      have hρ1 : (cfgA0 r K0).ρ = 1 := by simp [Cfg.ρ, cfgA0]
      have h := circle_bound_plain (cfgA0 r K0) wa0 f0 k0 h0 (Nof r) (cw := cwOf r) rfl hρ1 hcw rfl θ
      rw [hTa] at h
      simpa using h
    C1 := by
      intro θ
      change ‖((Fpoly (Nof r) (cwOf r)).map (algebraMap ℤ ℂ)).eval ((((R1.1 : ℝ) / R1.2 : ℝ) : ℂ) * exp (θ * I))‖ *
        Real.exp ((Nof r : ℝ) * (2 * r.n * ((kap.1 : ℝ) / kap.2 * max 0 ((r.sig : ℝ) * Real.cos (r.n * θ))
          - max 0 (-((r.sig : ℝ) * Real.cos (r.n * θ)))))) ≤ Real.exp ((Nof r : ℝ) * (qR r.a + qR r.lam))
      rw [Fpoly_eval, hsigR]
      have h := circle_boundP (cfg1 r R1 kap K1) wf1 f1 k1 h1 (Nof r) hcw θ
      rw [show (cfg1 r R1 kap K1).cw = cwOf r from rfl, show (cfg1 r R1 kap K1).ρ = (R1.1 : ℝ) / R1.2 from rfl,
        show (cfg1 r R1 kap K1).ext = some (r.n, sg, kap.1, kap.2) from rfl] at h
      rw [hT1, ext_eq r.n sg kap.1 kap.2 _ rfl hkap1 θ] at h
      calc _ ≤ Real.exp ((Nof r : ℝ) * (qR r.a + qR r.lam - 2 * r.n * ((kap.1 : ℝ) / kap.2 *
              max 0 (sigR sg * Real.cos (r.n * θ)) - max 0 (-(sigR sg * Real.cos (r.n * θ)))))) *
            Real.exp ((Nof r : ℝ) * (2 * r.n * ((kap.1 : ℝ) / kap.2 * max 0 (sigR sg * Real.cos (r.n * θ))
              - max 0 (-(sigR sg * Real.cos (r.n * θ)))))) :=
            mul_le_mul_of_nonneg_right h (Real.exp_pos _).le
        _ = _ := by rw [← Real.exp_add]; ring_nf
    hρi := hρi
    hρ := hρ
    hρo := hρo
    C2o := c2 ro lo f2 k2 wa2 hlo2 hlo h2
    C2i := c2 ri li f3 k3 wa3 hli2 hli h3 }

end BoydTeam.T6.Raw

#print axioms BoydTeam.T6.Raw.raw_valid_annP
