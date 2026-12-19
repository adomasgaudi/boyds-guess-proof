import BelowCertScalar

namespace BoydClean.BelowCert

open BoydClean.Below Nine.CircleGrid Formula

private theorem fixedC_pos : 0 < C := by norm_num [BoydNine.C]

theorem J_nonnegative (L : ℕ) (X : ℝ) : 0 ≤ J L X := by
  let t := 2*(L : ℝ)*X
  have he := Real.add_one_le_exp (-t)
  have hn : 0 ≤ t-1+Real.exp (-t) := by linarith
  exact div_nonneg (mul_nonneg (by positivity) hn) (sq_nonneg t)

theorem fejer_nonneg_ge {L : ℕ} {h X : ℝ} (hs : Spectral L h)
    (hx : 3*C ≤ X) : 0 ≤ fejerFactor L X := by
  have hL : 0 < (L : ℝ) := by exact_mod_cast hs.1
  have hl : 0 < (L : ℝ)*(3*C) := mul_pos hL (by linarith only [fixedC_pos])
  have hm := mul_le_mul_of_nonneg_left hx hL.le
  have hu := hl.trans_le hm
  have hh : 1 + Real.exp (-(L:ℝ)*(3*C)) ≤ (L:ℝ)*(3*C) := by
    have hg := hs.2.2.2
    unfold fejerFactor at hg
    apply (div_le_one hl).mp
    linarith only [hg]
  have hmon : Real.exp (-(L:ℝ)*X) ≤ Real.exp (-(L:ℝ)*(3*C)) := by
    apply Real.exp_le_exp.mpr
    linarith only [hm,neg_mul (L:ℝ) X,neg_mul (L:ℝ) (3*C)]
  unfold fejerFactor
  apply sub_nonneg.mpr
  apply (div_le_one hu).mpr
  linarith only [hh,hmon,hm]

theorem gamma_ge_one {L : ℕ} {h w : ℝ} (hs : Spectral L h) : 1 ≤ Gamma L h w := by
  unfold Gamma
  split
  · exact le_rfl
  · rename_i hnot
    have hw := lt_of_not_ge hnot
    have hd : 0 < w+C := by linarith only [hw,fixedC_pos]
    have hX : 0 < w+3*C := by linarith only [hw,fixedC_pos]
    have h₀ : 0 < 2*C/(w+C) := div_pos (by linarith only [fixedC_pos]) hd
    have h₁ : 2*C/(w+C) < 1 := (div_lt_one hd).mpr (by linarith)
    have hF := fejer_nonneg_ge hs (show 3*C ≤ w+3*C by linarith only [hw,fixedC_pos])
    have hl := Real.log_nonneg (show 1 ≤ 1+2*C/(w+C) by linarith)
    have hn := Real.log_nonpos (show 0 ≤ 1-2*C/(w+C) by linarith)
      (show 1-2*C/(w+C) ≤ 1 by linarith)
    exact le_add_of_nonneg_right (div_nonneg
      (add_nonneg hl (div_nonneg (mul_nonneg hs.2.1 hF) hX.le)) (neg_nonneg.mpr hn))

def fejerF (L : ℕ) (X : Formula) : Formula :=
  let t := .const L * X
  1 - (1 + .exp (-t))/t

def gammaF (r : Row) (w : Formula) : Formula :=
  let t := 2*cF/(w+cF)
  let X := w+3*cF
  1 + (.log (1+t)+.const r.tilt*fejerF r.width X/X)/(- Formula.log (1-t))

theorem gammaF_value (r : Row) (w : Formula) {u y : ℝ} (hw : C < w.value u y) :
    (gammaF r w).value u y = Gamma r.width r.tilt (w.value u y) := by
  rw [Gamma, if_neg (not_le_of_gt hw)]
  simp [gammaF,Formula.value,cF,BoydNine.C,fejerF,fejerFactor]

def wF : Formula := .y / uF

def diagonalF (r : Row) (w : Formula) : Formula :=
  .log (1+2*cF/w)+.const r.tilt/2*jF r.width (2*cF+w)

theorem diagonalF_value (r : Row) (w : Formula) (u y : ℝ) :
    (diagonalF r w).value u y = diagonalIn r.width r.tilt (w.value u y) := by
  simp [diagonalF,Formula.value,cF,BoydNine.C,jF_value,diagonalIn]

theorem diagonal_lower {r : Row} (hs : Spectral r.width r.tilt) {w W : ℝ}
    (hw : 0 < w) (hW : w ≤ W) :
    Real.log (1+2*C/W) ≤ diagonalIn r.width r.tilt w := by
  have hp : 0 < W := hw.trans_le hW
  have hC : 0 ≤ 2*C := by linarith only [fixedC_pos]
  have hm := div_le_div_of_nonneg_left hC hw hW
  have hl : 0 < 1+2*C/W := by linarith [div_nonneg hC hp.le]
  have hlog := Real.log_le_log hl (add_le_add le_rfl hm)
  unfold diagonalIn
  exact hlog.trans (le_add_of_nonneg_right
    (mul_nonneg (div_nonneg hs.2.1 (by norm_num)) (J_nonnegative _ _)))

def stripCapF (a b : ℚ × ℚ) : Formula :=
  .const a.2 + (.const b.2-.const a.2)*(.y-.const a.1)/(.const b.1-.const a.1)

def stripGapF (r : Row) (a b : ℚ × ℚ) (wUpper : Option ℚ) (strongGamma : Bool)
    (yLower : ℚ) : Formula :=
  let D := match wUpper with
    | none => diagonalF r wF
    | some W => .log (1+2*cF/.const W)
  let G := if strongGamma then gammaF r wF else 1
  aF r + .const r.b*wF + kappaF r * (D + 2*G*.log ((.const yLower : Formula).cosh))
    - stripCapF a b

theorem strip_of_gap {r : Row} (hs : Spectral r.width r.tilt) {u y : ℝ}
    (hu : 0 < u) (hy : 0 < y) (hk : 0 ≤ r.kappa u) {a b : ℚ × ℚ}
    {wUpper : Option ℚ} (hw : ∀ W, wUpper = some W → y/u ≤ (W : ℝ))
    {strong : Bool} (hg : strong = true → C < y/u)
    {yl : ℚ} (hl0 : 0 ≤ (yl : ℝ)) (hl : (yl : ℝ) ≤ y)
    (h : 0 ≤ (stripGapF r a b wUpper strong yl).value u y) :
    linearBetween a.1 b.1 a.2 b.2 y ≤
      r.A u + (r.b : ℝ)*(y/u) + r.kappa u*fIn r.width r.tilt (y/u) u := by
  let w := y/u
  have hwpos : 0 < w := div_pos hy hu
  let D := match wUpper with
    | none => diagonalIn r.width r.tilt w
    | some W => Real.log (1+2*C/(W:ℝ))
  have hD : D ≤ diagonalIn r.width r.tilt w := by
    cases wUpper with
    | none => exact le_rfl
    | some W => exact diagonal_lower hs hwpos (hw W rfl)
  let G := if strong then Gamma r.width r.tilt w else 1
  have hG₁ : 1 ≤ G := by
    cases strong
    · exact le_rfl
    · exact gamma_ge_one hs
  have hG₂ : G ≤ Gamma r.width r.tilt w := by
    cases strong
    · exact gamma_ge_one hs
    · exact le_rfl
  have hcosh : Real.cosh (yl : ℝ) ≤ Real.cosh y :=
    Real.cosh_le_cosh.mpr (by simpa [abs_of_nonneg hl0, abs_of_nonneg hy.le] using hl)
  have hlog := Real.log_le_log (Real.cosh_pos _) hcosh
  have hlog₀ := Real.log_nonneg (Real.one_le_cosh (yl : ℝ))
  have hf : D+2*G*Real.log (Real.cosh (yl : ℝ)) ≤ fIn r.width r.tilt w u := by
    have he : u*w = y := by dsimp [w]; field_simp [hu.ne']
    rw [fIn, he]
    exact add_le_add hD (mul_le_mul (mul_le_mul_of_nonneg_left hG₂ (by norm_num)) hlog hlog₀
      (mul_nonneg (by norm_num) ((zero_le_one : (0:ℝ) ≤ 1).trans (gamma_ge_one hs))))
  have hgap : 0 ≤ r.A u + (r.b : ℝ)*w + r.kappa u*(D+2*G*Real.log (Real.cosh (yl:ℝ))) -
      linearBetween a.1 b.1 a.2 b.2 y := by
    have hwF : wF.value u y = w := by rfl
    have heG : (if strong then gammaF r wF else 1).value u y = G := by
      cases strong
      · change ((1 : Formula).value u y) = 1
        simpa only [Nat.cast_one] using (Formula.value_nat (u := u) (y := y) 1)
      · change (gammaF r wF).value u y = Gamma r.width r.tilt w
        rw [gammaF_value r wF (by rw [hwF]; exact hg rfl),hwF]
    have heD : (match wUpper with
        | none => diagonalF r wF
        | some W => Formula.log (1+2*cF/Formula.const W)).value u y = D := by
      cases wUpper <;> simp [D,diagonalF_value,hwF,Formula.value,cF,BoydNine.C]
    rw [stripGapF.eq_def] at h
    simp only [Formula.value_sub,Formula.value_add,Formula.value_mul] at h
    rw [heG,heD,hwF] at h
    simpa [aF_value,kappaF_value r hu,stripCapF,linearBetween,
      Formula.value_cosh,Formula.value] using h
  exact (sub_nonneg.mp hgap).trans (add_le_add le_rfl (mul_le_mul_of_nonneg_left hf hk))

def tailGapF (r : Row) (last : ℚ × ℚ) (slope : Bool) : Formula :=
  let w := .const last.1/uF
  let g := 2*gammaF r w
  if slope then .const r.b + kappaF r*g*uF
  else aF r + .const r.b*w + kappaF r*g*(.const last.1 - .log 2) - .const last.2

theorem tail_of_gap {r : Row} {last : ℚ × ℚ} {u : ℝ} (hu : 0 < u)
    (hw : C < (last.1 : ℝ)/u)
    (hI : 0 ≤ (tailGapF r last false).value u 0)
    (hS : 0 ≤ (tailGapF r last true).value u 0) :
    let w := (last.1 : ℝ)/u
    let g := 2*Gamma r.width r.tilt w
    (last.2 : ℝ) ≤ r.A u + (r.b : ℝ)*w + r.kappa u*g*((last.1 : ℝ)-Real.log 2) ∧
      0 ≤ (r.b : ℝ)+r.kappa u*g*u := by
  have hh : C < ((.const last.1 : Formula)/uF).value u 0 := hw
  have hG : (gammaF r ((Formula.const last.1)/Formula.u)).value u 0 =
      Gamma r.width r.tilt ((last.1 : ℝ)/u) := gammaF_value r _ hh
  refine ⟨sub_nonneg.mp ?_, ?_⟩
  · simpa [tailGapF,aF_value,kappaF_value r hu,hG,Formula.value,uF] using hI
  · simpa [tailGapF,kappaF_value r hu,hG,Formula.value,uF] using hS

end BoydClean.BelowCert


namespace BoydClean.BelowCert

open BoydClean.Below Nine.CircleGrid Formula

def StripChecked (r : Row) (a b : ℚ × ℚ) (uL uR yL yR : ℚ) : Prop :=
  ∀ u y : ℝ, (uL : ℝ) ≤ u → u ≤ (uR : ℝ) → (yL : ℝ) ≤ y → y ≤ (yR : ℝ) →
    0 < y → linearBetween a.1 b.1 a.2 b.2 y ≤
      r.A u + (r.b : ℝ)*(y/u) + r.kappa u*fIn r.width r.tilt (y/u) u

theorem strip_checked {r : Row} {a b : ℚ × ℚ} {uL uR yL yR : ℚ}
    {dropD strong : Bool} (hs : Spectral r.width r.tilt)
    (huL : 0 < (uL : ℝ)) (hyL : 0 ≤ (yL : ℝ))
    (hstrong : strong = true → C < (yL : ℝ)/(uR : ℝ))
    (hk : PositiveU (kappaF r) uL uR)
    (h : (stripGapF r a b (if dropD then some (yR/uL) else none) strong yL).positive
      (qspan uL uR) (qspan yL yR) = true) :
    StripChecked r a b uL uR yL yR := by
  intro u y hul hur hyl hyr hy
  have hu := huL.trans_le hul
  have hk' : 0 ≤ r.kappa u := by
    simpa only [kappaF_value r hu] using (hk u hul hur).le
  refine strip_of_gap hs hu hy hk' (wUpper := if dropD then some (yR/uL) else none)
    (strong := strong) (yl := yL) ?_ ?_ hyL hyl ?_
  · intro W hW
    cases dropD
    · simp at hW
    · simp at hW
      rw [← hW,Rat.cast_div]
      have hR : 0 ≤ (yR : ℝ) := hyL.trans (hyl.trans hyr)
      exact (div_le_div_of_nonneg_right hyr hu.le).trans (div_le_div_of_nonneg_left hR huL hul)
  · intro hbranch
    exact (hstrong hbranch).trans_le ((div_le_div_of_nonneg_left hyL hu hur).trans
      (div_le_div_of_nonneg_right hyl hu.le))
  · exact (Formula.positive_sound (qspan_holds hul hur) (qspan_holds hyl hyr) _ h).le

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
    (hbig : C < (last.1 : ℝ)/(r.upper : ℝ))
    (hi : 0 < (tailGapF r last false).value u 0)
    (hs : 0 < (tailGapF r last true).value u 0) :
    let w := (last.1 : ℝ)/u
    let g := 2*Gamma r.width r.tilt w
    (last.2 : ℝ) ≤ r.A u + (r.b : ℝ)*w + r.kappa u*g*((last.1 : ℝ)-Real.log 2) ∧
      0 ≤ (r.b : ℝ)+r.kappa u*g*u :=
  tail_of_gap hu (hbig.trans_le (div_le_div_of_nonneg_left hl hu hU)) hi.le hs.le

end BoydClean.BelowCert

