import Boyd.Check.Scalar

open AnalyticTools CertCheck CertCheck.CircleGrid

namespace BoydClean.BelowCert

open BoydClean.Below Formula AnalyticTools CertCheck.CircleGrid

private theorem fixedC_pos : 0 < C := by norm_num [BoydNine.C]

private theorem J_nonnegative (L : ℕ) (X : ℝ) : 0 ≤ J L X := by
  let t := 2 * (L : ℝ) * X
  have he := Real.add_one_le_exp (-t)
  have hn : 0 ≤ t - 1 + Real.exp (-t) := by linarith
  exact div_nonneg (mul_nonneg (by positivity) hn) (sq_nonneg t)

private theorem fejer_nonneg_ge {L : ℕ} {h X : ℝ} (hs : Spectral L h)
    (hx : 3 * C ≤ X) : 0 ≤ fejerFactor L X := by
  have hL : 0 < (L : ℝ) := by exact_mod_cast hs.1
  have hl : 0 < (L : ℝ) * (3 * C) := mul_pos hL (by linarith only [fixedC_pos])
  have hm := mul_le_mul_of_nonneg_left hx hL.le
  have hu := hl.trans_le hm
  have hh : 1 + Real.exp (-(L:ℝ) * (3 * C)) ≤ (L:ℝ) * (3 * C) := by
    have hg := hs.2.2.2
    unfold fejerFactor at hg
    apply (div_le_one hl).mp
    linarith only [hg]
  have hmon : Real.exp (-(L:ℝ) * X) ≤ Real.exp (-(L:ℝ) * (3 * C)) := by
    apply Real.exp_le_exp.mpr
    linarith only [hm, neg_mul (L:ℝ) X, neg_mul (L:ℝ) (3 * C)]
  unfold fejerFactor
  apply sub_nonneg.mpr
  apply (div_le_one hu).mpr
  linarith only [hh, hmon, hm]

theorem gamma_ge_one {L : ℕ} {h w : ℝ} (hs : Spectral L h) : 1 ≤ Gamma L h w := by
  unfold Gamma
  split
  · exact le_rfl
  · rename_i hnot
    have hw := lt_of_not_ge hnot
    have hd : 0 < w + C := by linarith only [hw, fixedC_pos]
    have hX : 0 < w + 3 * C := by linarith only [hw, fixedC_pos]
    have h₀ : 0 < 2 * C / (w + C) := div_pos (by linarith only [fixedC_pos]) hd
    have h₁ : 2 * C / (w + C) < 1 := (div_lt_one hd).mpr (by linarith)
    have hF := fejer_nonneg_ge hs (show 3 * C ≤ w + 3 * C by linarith only [hw, fixedC_pos])
    have hl := Real.log_nonneg (show 1 ≤ 1 + 2 * C / (w + C) by linarith)
    have hn := Real.log_nonpos (show 0 ≤ 1 - 2 * C / (w + C) by linarith)
      (show 1 - 2 * C / (w + C) ≤ 1 by linarith)
    exact le_add_of_nonneg_right (div_nonneg
      (add_nonneg hl (div_nonneg (mul_nonneg hs.2.1 hF) hX.le)) (neg_nonneg.mpr hn))

def fejerF (L : ℕ) (X : Formula) : Formula :=
  let t := .const L * X
  1 - (1 + .exp (-t)) / t

def gammaF (r : Row) (w : Formula) : Formula :=
  let t := 2 * cF / (w + cF)
  let X := w + 3 * cF
  1 + (.log (1 + t)+.const r.tilt * fejerF r.width X / X) / (- Formula.log (1 - t))

theorem gammaF_value (r : Row) (w : Formula) {u y : ℝ} (hw : C < w.value u y) :
    (gammaF r w).value u y = Gamma r.width r.tilt (w.value u y) := by
  rw [Gamma, if_neg (not_le_of_gt hw)]
  simp [gammaF, Formula.value, cF, BoydNine.C, fejerF, fejerFactor]

def wF : Formula := .y / uF

def diagonalF (r : Row) (w : Formula) : Formula :=
  .log (1 + 2 * cF / w)+.const r.tilt / 2 * jF r.width (2 * cF + w)

theorem diagonalF_value (r : Row) (w : Formula) (u y : ℝ) :
    (diagonalF r w).value u y = diagonalIn r.width r.tilt (w.value u y) := by
  simp [diagonalF, Formula.value, cF, BoydNine.C, jF_value, diagonalIn]

theorem diagonal_lower {r : Row} (hs : Spectral r.width r.tilt) {w W : ℝ}
    (hw : 0 < w) (hW : w ≤ W) :
    Real.log (1 + 2 * C / W) ≤ diagonalIn r.width r.tilt w := by
  have hp : 0 < W := hw.trans_le hW
  have hC : 0 ≤ 2 * C := by linarith only [fixedC_pos]
  have hm := div_le_div_of_nonneg_left hC hw hW
  have hl : 0 < 1 + 2 * C / W := by linarith [div_nonneg hC hp.le]
  have hlog := Real.log_le_log hl (add_le_add le_rfl hm)
  unfold diagonalIn
  exact hlog.trans (le_add_of_nonneg_right
    (mul_nonneg (div_nonneg hs.2.1 (by norm_num)) (J_nonnegative _ _)))

def stripCapF (a b : ℚ × ℚ) : Formula :=
  .const a.2 + (.const b.2-.const a.2) * (.y-.const a.1) / (.const b.1-.const a.1)

def tailGapF (r : Row) (last : ℚ × ℚ) (slope : Bool) : Formula :=
  let w := .const last.1 / uF
  let g := 2 * gammaF r w
  if slope then .const r.b + kappaF r * g * uF
  else aF r + .const r.b * w + kappaF r * g * (.const last.1 - .log 2) - .const last.2

theorem tail_of_gap {r : Row} {last : ℚ × ℚ} {u : ℝ} (hu : 0 < u)
    (hw : C < (last.1 : ℝ) / u)
    (hI : 0 ≤ (tailGapF r last false).value u 0)
    (hS : 0 ≤ (tailGapF r last true).value u 0) :
    let w := (last.1 : ℝ) / u
    let g := 2 * Gamma r.width r.tilt w
    (last.2 : ℝ) ≤ r.A u + (r.b : ℝ) * w + r.kappa u * g * ((last.1 : ℝ) - Real.log 2) ∧
      0 ≤ (r.b : ℝ) + r.kappa u * g * u := by
  have hh : C < ((.const last.1 : Formula) / uF).value u 0 := hw
  have hG : (gammaF r ((Formula.const last.1) / Formula.u)).value u 0 =
      Gamma r.width r.tilt ((last.1 : ℝ) / u) := gammaF_value r _ hh
  refine ⟨sub_nonneg.mp ?_, ?_⟩
  · simpa [tailGapF, aF_value, kappaF_value r hu, hG, Formula.value, uF] using hI
  · simpa [tailGapF, kappaF_value r hu, hG, Formula.value, uF] using hS

def StripChecked (r : Row) (a b : ℚ × ℚ) (uL uR yL yR : ℚ) : Prop :=
  ∀ u y : ℝ, (uL : ℝ) ≤ u → u ≤ (uR : ℝ) → (yL : ℝ) ≤ y → y ≤ (yR : ℝ) →
    0 < y → linearBetween a.1 b.1 a.2 b.2 y ≤
      r.A u + (r.b : ℝ) * (y / u) + r.kappa u * fIn r.width r.tilt (y / u) u

def diagonalOrF (r : Row) : Option ℚ → Formula
  | none => diagonalF r wF
  | some W => .log (1 + 2 * cF/.const W)

def gapShape (r : Row) (a b : ℚ × ℚ) (wUpper : Option ℚ) (strong : Bool) (Y : Formula) : Formula :=
  aF r + .const r.b * wF + kappaF r * (diagonalOrF r wUpper +
    2 * (if strong then gammaF r wF else 1)*.log Y.cosh) - stripCapF a b

theorem diagonalOrF_le {r : Row} (hs : Spectral r.width r.tilt) {u y : ℝ} (hu : 0 < u) (hy : 0 < y)
    {wUpper : Option ℚ} (hw : ∀ W, wUpper = some W → y / u ≤ (W : ℝ)) :
    (diagonalOrF r wUpper).value u y ≤ diagonalIn r.width r.tilt (y / u) := by
  cases wUpper with
  | none => simp [diagonalOrF, diagonalF_value, wF, uF, Formula.value]
  | some W =>
    simpa [diagonalOrF, Formula.value, cF, BoydNine.C] using diagonal_lower hs (div_pos hy hu) (hw W rfl)

theorem strip_y_split {r : Row} {a b : ℚ × ℚ} {uL uR yL yM yR : ℚ}
    (hl : StripChecked r a b uL uR yL yM) (hr : StripChecked r a b uL uR yM yR) :
    StripChecked r a b uL uR yL yR := by
  intro u y hul hur hyl hyr hy
  rcases le_total y (yM : ℝ) with h | h
  · exact hl u y hul hur hyl h hy
  · exact hr u y hul hur h hyr hy

theorem strip_u_split {r : Row} {a b : ℚ × ℚ} {uL uM uR yL yR : ℚ}
    (hl : StripChecked r a b uL uM yL yR) (hr : StripChecked r a b uM uR yL yR) :
    StripChecked r a b uL uR yL yR := by
  intro u y hul hur hyl hyr hy
  rcases le_total u (uM : ℝ) with h | h
  · exact hl u y hul h hyl hyr hy
  · exact hr u y h hur hyl hyr hy

theorem tail_checked {r : Row} {last : ℚ × ℚ} {u : ℝ} (hu : 0 < u)
    (hU : u ≤ (r.upper : ℝ)) (hl : 0 ≤ (last.1 : ℝ))
    (hbig : C < (last.1 : ℝ) / (r.upper : ℝ))
    (hi : 0 < (tailGapF r last false).value u 0)
    (hs : 0 < (tailGapF r last true).value u 0) :
    let w := (last.1 : ℝ) / u
    let g := 2 * Gamma r.width r.tilt w
    (last.2 : ℝ) ≤ r.A u + (r.b : ℝ) * w + r.kappa u * g * ((last.1 : ℝ) - Real.log 2) ∧
      0 ≤ (r.b : ℝ) + r.kappa u * g * u :=
  tail_of_gap hu (hbig.trans_le (div_le_div_of_nonneg_left hl hu hU)) hi.le hs.le

end BoydClean.BelowCert
