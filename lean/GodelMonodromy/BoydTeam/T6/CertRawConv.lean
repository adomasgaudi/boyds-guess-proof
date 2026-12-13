/-
T6 (AI-only, unrefereed, 13 Dec 2026).  Converter from T2's neutral certificate format (`BoydTeam.T2.CertRaw`,
transcribed verbatim from the JSON files) to the kernel program's configurations, and the generic theorem
`raw_valid`: three accepted kernel checks + the side conditions of the radii ⟹ T4's `CertValid` for the
certificate's own numbers (`toCD`).

Per certificate only three Boolean facts (`rangeOK … = true`, by `decide +kernel`) and a few `decide` facts
remain; the side conditions depend only on `(d0, n)` and are proved once per pair (`SideOK`).
-/
import GodelMonodromy.BoydTeam.T6.GenericCert
import GodelMonodromy.BoydTeam.T6.RawLight
import GodelMonodromy.BoydTeam.T2.CertFormat

namespace BoydTeam.T6.Raw

open BoydTeam.T6 BoydTeam.T2

/-! ## Exact rationals as pairs -/

/-- `z` as a signed pair. -/

theorem toSZ_r (z : ℤ) : (toSZ z).r = z := by
  unfold toSZ SZ.r
  have h := congrArg (fun t : ℤ => (t : ℝ)) (Int.toNat_sub_toNat_neg z)
  simp only [Int.cast_sub, Int.cast_natCast] at h
  exact h

/-- Real value of a pair. -/
noncomputable def qR (p : QR) : ℝ := (p.1 : ℝ) / p.2

theorem qR_eq (p : QR) : qR p = ((qv p : ℚ) : ℝ) := by unfold qR qv; push_cast; ring


theorem qR_add (a b : QR) (ha : 0 < a.2) (hb : 0 < b.2) : qR (qadd a b) = qR a + qR b := by
  unfold qR qadd
  have : (a.2 : ℝ) ≠ 0 := by exact_mod_cast ha.ne'
  have : (b.2 : ℝ) ≠ 0 := by exact_mod_cast hb.ne'
  push_cast; field_simp

theorem qR_mul (a b : QR) : qR (qmul a b) = qR a * qR b := by
  unfold qR qmul; push_cast; ring

theorem qR_min (a b : QR) (ha : 0 < a.2) (hb : 0 < b.2) : qR (qmin a b) = min (qR a) (qR b) := by
  have ha' : (0 : ℝ) < a.2 := by exact_mod_cast ha
  have hb' : (0 : ℝ) < b.2 := by exact_mod_cast hb
  unfold qmin
  split_ifs with h
  · rw [min_eq_left]; unfold qR; rw [div_le_div_iff₀ ha' hb']; exact_mod_cast h
  · rw [min_eq_right]; unfold qR; rw [div_le_div_iff₀ hb' ha']; push Not at h; exact_mod_cast h.le

/-! ## Configurations -/

/-- Weights `(q, num, den)` (numerators are `≥ 0` in well-formed certificates). -/
def cwOf (r : CertRaw) : CertW := r.c.map (fun e => (e.1, e.2.1.toNat, e.2.2))

/-- A common denominator of the weights. -/
def Nof (r : CertRaw) : ℕ := (r.c.map (fun e => e.2.2)).foldl Nat.lcm 1

/-- Constants: `L0`, `r2`, `Lam` (fixed), `R1(d0)`, `kap(n, d0)` (per pair, as `(num, den)`). -/

def T0 (r : CertRaw) : QR := qmin r.a r.w0
def T1 (r : CertRaw) : QR := qadd r.a r.lam
def T2 (r : CertRaw) : QR := qadd r.w0 (qmul r.w1 LamQ)

/-- `(C0)`: radius 1. -/
def cfg0 (r : CertRaw) (K : ℕ × ℕ) : Cfg := ⟨cwOf r, 1, 1, toSZ (T0 r).1, (T0 r).2, none, K.1, K.2⟩
/-- `(C1)`: radius `R1`, extra term `2n max(kap c, c)`, `c = sig cos(nθ)`. -/
def cfg1 (r : CertRaw) (R1 kap : ℕ × ℕ) (K : ℕ × ℕ) : Cfg :=
  ⟨cwOf r, R1.1, R1.2, toSZ (T1 r).1, (T1 r).2, some (r.n, decide (r.sig = -1), kap.1, kap.2), K.1, K.2⟩
/-- `(C2)`: radius `r2`. -/
def cfg2 (r : CertRaw) (K : ℕ × ℕ) : Cfg := ⟨cwOf r, r2N.1, r2N.2, toSZ (T2 r).1, (T2 r).2, none, K.1, K.2⟩

/-- The certificate in T4's format, with its own (JSON) numbers. -/
noncomputable def toCD (r : CertRaw) (R1 kap : ℕ × ℕ) : BoydTeam.T4.CertData :=
  ⟨r.n, (r.sig : ℝ), (r.d0 : ℝ), qR r.a, qR r.lam, qR r.w0, qR r.w1, (R1.1 : ℝ) / R1.2,
    (r2N.1 : ℝ) / r2N.2, qR LamQ, (kap.1 : ℝ) / kap.2, Nof r, Fpoly (Nof r) (cwOf r)⟩

/-- Side conditions of the radii, depending only on `(d0, n)` (and the fixed `L0`, `r2`, `Lam`). -/
structure SideOK (L0 : ℝ) (d0 n : ℕ) (R1 kap : ℕ × ℕ) : Prop where
  hd0 : 0 < d0
  hR1 : Real.exp (L0 / d0) ≤ (R1.1 : ℝ) / R1.2
  hr2L : (r2N.1 : ℝ) / r2N.2 ≤ Real.exp (-L0)
  hLam : Real.log (1 / ((r2N.1 : ℝ) / r2N.2)) ≤ qR LamQ
  hkap : Real.sinh (n * L0 / d0) / (n * L0 / d0) ≤ (kap.1 : ℝ) / kap.2
  hk1 : kap.2 ≤ kap.1
  hkd : 0 < kap.2

/-- `CwOK` as a Boolean. -/
def cwOKB (N : ℕ) (cw : CertW) : Bool :=
  Nat.blt 0 N && cw.all (fun e => Nat.blt 0 e.1 && Nat.blt 0 e.2.1 && Nat.blt 0 e.2.2 && N % e.2.2 == 0)

theorem cwOK_of (N : ℕ) (cw : CertW) (h : cwOKB N cw = true) : CwOK N cw := by
  simp only [cwOKB, Bool.and_eq_true, List.all_eq_true, Nat.blt_eq, beq_iff_eq] at h
  refine ⟨h.1, fun e he => ?_⟩
  obtain ⟨⟨⟨a, b⟩, c⟩, d⟩ := h.2 e he
  exact ⟨a, b, c, Nat.dvd_of_mod_eq_zero d⟩

/-- Cheap per-certificate facts, all decidable. -/
def rawOKB (r : CertRaw) (R1 kap K0 K1 K2 : ℕ × ℕ) : Bool :=
  r.wfB && (cfg0 r K0).wf && (cfg1 r R1 kap K1).wf && (cfg2 r K2).wf &&
    cwOKB (Nof r) (cwOf r) && decide (0 < R1.2)

theorem cw_r (r : CertRaw) (K : ℕ × ℕ) : (cfg0 r K).cw = cwOf r := rfl

/-- **Generic validity from the raw data.** -/
theorem raw_valid (L0 : ℝ) (r : CertRaw) (R1 kap K0 K1 K2 : ℕ × ℕ) (f0 k0 f1 k1 f2 k2 : ℕ)
    (hok : rawOKB r R1 kap K0 K1 K2 = true) (hside : SideOK L0 r.d0 r.n R1 kap)
    (h0 : rangeOK (cfg0 r K0) f0 k0 0 (2 ^ k0) = true) (h1 : rangeOK (cfg1 r R1 kap K1) f1 k1 0 (2 ^ k1) = true)
    (h2 : rangeOK (cfg2 r K2) f2 k2 0 (2 ^ k2) = true) :
    BoydTeam.T4.CertValid L0 (toCD r R1 kap) := by
  simp only [rawOKB, Bool.and_eq_true, decide_eq_true_eq] at hok
  obtain ⟨⟨⟨⟨⟨hwf, w0⟩, w1⟩, w2⟩, hcwB⟩, hR1d⟩ := hok
  have hcw := cwOK_of _ _ hcwB
  -- denominators
  have hwf' := hwf
  simp only [CertRaw.wfB, Bool.and_eq_true, decide_eq_true_eq] at hwf'
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨hsig, hn⟩, _⟩, _⟩, hlam⟩, ha⟩, hw0⟩, hw1⟩, _⟩, _⟩, _⟩, _⟩ := hwf'
  simp only [QR.ok, decide_eq_true_eq] at hlam ha hw0 hw1
  have hLamd : 0 < LamQ.2 := by decide
  have hmuld : 0 < (qmul r.w1 LamQ).2 := Nat.mul_pos hw1 hLamd
  set sg := decide (r.sig = -1) with hsg
  have hsigR : (r.sig : ℝ) = sigR sg := by
    rcases hsig with h | h <;> simp [hsg, h, sigR]
  have hT0 : (cfg0 r K0).T = min (qR r.a) (qR r.w0) := by
    unfold Cfg.T cfg0; rw [toSZ_r, ← qR_min r.a r.w0 ha hw0]; rfl
  have hT1 : (cfg1 r R1 kap K1).T = qR r.a + qR r.lam := by
    unfold Cfg.T cfg1; rw [toSZ_r, ← qR_add r.a r.lam ha hlam]; rfl
  have hT2 : (cfg2 r K2).T = qR r.w0 + qR r.w1 * qR LamQ := by
    unfold Cfg.T cfg2; rw [toSZ_r, ← qR_mul, ← qR_add r.w0 _ hw0 hmuld]; rfl
  have hw1n : qR r.w1 ≤ 0 := by rw [qR_eq]; exact_mod_cast CertRaw.w1_nonpos hwf
  have hkap1 : (1 : ℝ) ≤ (kap.1 : ℝ) / kap.2 := by
    rw [le_div_iff₀ (by exact_mod_cast hside.hkd), one_mul]; exact_mod_cast hside.hk1
  have hv := valid_of_checks (Nof r) (cwOf r) hcw r.n hn sg kap.1 kap.2 L0 (r.d0 : ℝ) (qR r.a) (qR r.lam)
    (qR r.w0) (qR r.w1) ((R1.1 : ℝ) / R1.2) ((r2N.1 : ℝ) / r2N.2) (qR LamQ) ((kap.1 : ℝ) / kap.2)
    (cfg0 r K0) (cfg1 r R1 kap K1) (cfg2 r K2) f0 k0 f1 k1 f2 k2 h0 h1 h2 w0 w1 w2 rfl rfl rfl
    (by simp [Cfg.ρ, cfg0]) hT0 rfl rfl hT1 rfl rfl hkap1 rfl hT2 rfl
    (by exact_mod_cast hside.hd0) hside.hR1 (by unfold r2N; norm_num) hside.hr2L hside.hLam hside.hkap hw1n
  unfold toCD
  rw [hsigR]
  exact hv

end BoydTeam.T6.Raw
