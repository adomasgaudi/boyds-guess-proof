import Boyd.Check.InwardTree

namespace BoydClean.BelowCert.InwardGroup

open BoydClean.Below Nine.CircleGrid Formula InwardCheck

def midpoint (lo hi : ℚ) : ℚ := (lo + hi) / 2

def c : ℚ := 421807 / 1000000

theorem c_cast : (c : ℝ) = C := by norm_num [c, BoydNine.C]

def checkU (f : Formula) (lo hi : ℚ) : Tree → Bool
  | .leaf => f.positive (qspan lo hi) (qbox 0)
  | .splitU left right =>
    checkU f lo (midpoint lo hi) left && checkU f (midpoint lo hi) hi right
  | .splitY .. => false

def AllStrips (r : Row) (caps : List (ℚ × ℚ)) : Prop :=
  ∀ i : ℕ, i + 1 < caps.length →
    StripChecked r (caps[i]?.getD (0, r.F)) (caps[i + 1]?.getD (0, r.F)) r.left r.upper
      (caps[i]?.getD (0, r.F)).1 (caps[i + 1]?.getD (0, r.F)).1

theorem checkU_sound (f : Formula) (lo hi : ℚ) (tree : Tree)
    (h : checkU f lo hi tree = true) : PositiveU f lo hi := by
  induction tree generalizing lo hi with
  | leaf => exact positiveU_leaf (by simpa only [checkU] using h)
  | splitU left right ihL ihR =>
    simp only [checkU, Bool.and_eq_true] at h
    exact positiveU_split (ihL _ _ h.1) (ihR _ _ h.2)
  | splitY => simp [checkU] at h

theorem strip_of_shape {r : Row} {a b : ℚ × ℚ} {uL uR yL yR : ℚ}
    (hs : Spectral r.width r.tilt) (hk : PositiveU (kappaF r) r.left r.upper)
    (hbox : r.left ≤ uL ∧ uR ≤ r.upper ∧ 0 < uL ∧ 0 ≤ yL) (Y : Formula)
    (hY : ∀ u y : ℝ, (yL : ℝ) ≤ y → Real.log (Real.cosh (Y.value u y)) ≤ Real.log (Real.cosh y))
    (h : ∀ u y : ℝ, (uL : ℝ) ≤ u → u ≤ (uR : ℝ) → (yL : ℝ) ≤ y → y ≤ (yR : ℝ) →
      0 < (gapShape r a b (if decide (yL = 0) then some (yR / uL) else none) (decide (c < yL / uR)) Y).value u y) :
    StripChecked r a b uL uR yL yR := by
  intro u y hul hur hyl hyr hy
  have huL : 0 < (uL : ℝ) := by exact_mod_cast hbox.2.2.1
  have hyL : 0 ≤ (yL : ℝ) := by exact_mod_cast hbox.2.2.2
  have hu := huL.trans_le hul
  have hkappa : 0 ≤ r.kappa u := by
    simpa only [kappaF_value r hu] using (hk u ((by exact_mod_cast hbox.1 : (r.left:ℝ) ≤ uL).trans hul)
      (hur.trans (by exact_mod_cast hbox.2.1))).le

  have hD := diagonalOrF_le (r := r) hs hu hy (wUpper := if decide (yL = 0) then some (yR / uL) else none)
    fun W hW => by
      split_ifs at hW; cases hW; rw [Rat.cast_div]
      exact (div_le_div_of_nonneg_right hyr hu.le).trans
        (div_le_div_of_nonneg_left (hyL.trans (hyl.trans hyr)) huL hul)

  have hG : 1 ≤ (if decide (c < yL / uR) then gammaF r wF else 1).value u y ∧
      (if decide (c < yL / uR) then gammaF r wF else 1).value u y ≤ Gamma r.width r.tilt (y / u) := by
    by_cases hst : c < yL / uR
    · have hC : C < y / u := (by rw [← c_cast]; exact_mod_cast hst : C < (yL:ℝ) / uR).trans_le
        ((div_le_div_of_nonneg_left hyL hu hur).trans (div_le_div_of_nonneg_right hyl hu.le))
      simp only [hst, decide_true, if_true]
      rw [gammaF_value r wF (by simpa [wF, uF, Formula.value] using hC)]
      exact ⟨gamma_ge_one hs, by simp [wF, uF, Formula.value]⟩
    · simp only [hst, decide_false, if_false]
      exact ⟨by simpa using (Formula.value_nat (u := u) (y := y) 1).ge,
        by simpa using (Formula.value_nat (u := u) (y := y) 1).trans_le (by exact_mod_cast gamma_ge_one hs)⟩
  have hL0 := Real.log_nonneg (Real.one_le_cosh (Y.value u y))
  have hgap := (h u y hul hur hyl hyr).le
  simp only [gapShape, Formula.value_sub, Formula.value_add, Formula.value_mul] at hgap
  generalize (diagonalOrF r _).value u y = D at hD hgap
  generalize (if decide (c < yL / uR) then gammaF r wF else 1).value u y = G at hG hgap
  have hcap : linearBetween a.1 b.1 a.2 b.2 y ≤
      r.A u + (r.b : ℝ) * (y / u) + r.kappa u * (D + 2 * G * Real.log (Real.cosh (Y.value u y))) := by
    simpa [aF_value, kappaF_value r hu, stripCapF, linearBetween, wF, uF, Formula.value] using hgap
  have hf : D + 2 * G * Real.log (Real.cosh (Y.value u y)) ≤ fIn r.width r.tilt (y / u) u := by
    rw [fIn, show u * (y / u) = y by field_simp [hu.ne']]
    exact add_le_add hD (mul_le_mul (by linarith [hG.2]) (hY u y hyl) hL0 (by linarith [hG.1]))
  exact hcap.trans (add_le_add le_rfl (mul_le_mul_of_nonneg_left hf hkappa))

theorem allStrips_single (r : Row) (a : ℚ × ℚ) : AllStrips r [a] := fun i hi => by simp at hi

theorem allStrips_cons {r : Row} {a b : ℚ × ℚ} {rest : List (ℚ × ℚ)}
    (h : StripChecked r a b r.left r.upper a.1 b.1) (t : AllStrips r (b :: rest)) :
    AllStrips r (a :: b :: rest) := by
  intro i hi
  cases i with
  | zero => simpa using h
  | succ i => simpa using t i (by simpa using hi)

theorem inward_of_parts (r : Row) (hs : ScalarCertificates r)
    (ho : r.grid.Pairwise (fun a b => a.1 < b.1)) (hn : r.inwardCaps ≠ [])
    (hI : PositiveU (tailGapF r (r.grid.getLast?.getD (0, r.F)) false) r.left r.upper)
    (hS : PositiveU (tailGapF r (r.grid.getLast?.getD (0, r.F)) true) r.left r.upper)
    (hlast : decide (0 ≤ (r.grid.getLast?.getD (0, r.F)).1 ∧
      c < (r.grid.getLast?.getD (0, r.F)).1 / r.upper) = true)
    (hall : AllStrips r r.grid) : InwardArithmetic r := by
  have hlast' := of_decide_eq_true hlast
  refine ⟨ho, hn, ?_, ?_⟩
  · intro u hu i hi
    dsimp only
    exact fun y => hall i hi u y hu.1 hu.2
  intro u hu
  exact tail_checked (hs.head.left_pos.trans_le hu.1) hu.2 (by exact_mod_cast hlast'.1)
    (by rw [← c_cast]; exact_mod_cast hlast'.2) (hI u hu.1 hu.2) (hS u hu.1 hu.2)

end BoydClean.BelowCert.InwardGroup
