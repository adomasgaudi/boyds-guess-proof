import Boyd.Check.Kernel.ScalarCheck
import Boyd.Check.Kernel.IrreducibleCheck
import Boyd.Check.Exclusions

namespace BoydClean.BelowCert29c

open BoydClean.Below BoydClean.BelowCert BoydClean.Nine Nine.CircleGrid Polynomial

def radius (U : ℚ) : ℚ :=
  match Box.exp (qbox (c * U)) with
  | some B => ((⌈(B.hi : ℚ) * 1000000 / (scale : ℚ)⌉ : ℤ) : ℚ) / 1000000
  | none => 0

theorem radius_sound {U : ℚ} (h : 0 < radius U) : Real.exp (Below.C * U) ≤ (radius U : ℝ) := by
  unfold radius at h ⊢
  cases he : Box.exp (qbox (c * U)) with
  | none => (try simp only [he] at h); exact absurd h (lt_irrefl _)
  | some B =>
    try simp only [he]
    have hB := (expBox_sound (qbox_sound (c * U)) he).2
    have hx : (((c * U : ℚ)) : ℝ) = Below.C * U := by push_cast; rw [c_cast]
    rw [hx] at hB
    refine hB.trans ?_
    have hs : (0 : ℚ) < scale := by exact_mod_cast scale_pos
    have hq : (B.hi : ℚ) / scale ≤ ((⌈(B.hi : ℚ) * 1000000 / (scale : ℚ)⌉ : ℤ) : ℚ) / 1000000 := by
      rw [le_div_iff₀ (by norm_num)]
      refine le_trans (le_of_eq ?_) (Int.le_ceil _)
      field_simp
    unfold point
    exact_mod_cast hq

def autoSteps : ℕ → List ℤ → List TransformRow
  | 0, _ => []
  | n + 1, p =>
    if leadAt p != 0 && decide (|coeffAt p 0| < |leadAt p|) then
      let t := transformCoeffs p
      let g : ℤ := (t.foldl (fun g x => Nat.gcd g x.natAbs) 0 : ℕ)
      if g = 0 then [] else ⟨g, t.map (· / g)⟩ :: autoSteps n (t.map (· / g))
    else []

def houseOK (U : ℚ) (p : List ℤ) : Bool :=
  decide (0 < radius U) &&
    let q := scaleCoeffs (radius U).num (radius U).den p
    rejectsWith q (autoSteps q.length q)

def excludeOK (r : Row) (p : List ℤ) : Bool :=
  (leadAt p != 0 && decide (((p.length - 1 : ℕ) : ℚ) * r.upper < 1)) ||
  (leadAt p != 0 && r.openUpper && decide (((p.length - 1 : ℕ) : ℚ) * r.upper ≤ 1)) ||
  (leadAt p != 0 && leadAt p != 1) ||
  decide (coeffAt p 0 ≠ 1 ∧ coeffAt p 0 ≠ -1) ||
  (leadAt p != 0 && decide (coeffAt p (p.length - 1 - 1) * coeffAt p 0 = coeffAt p 1)) ||
  houseOK r.upper p

theorem excludeOK_sound {r : Row} {p : List ℤ} (h : excludeOK r p = true) :
    FactorExclusion r (Schur.poly p) := by
  simp only [excludeOK, houseOK, Bool.or_eq_true, Bool.and_eq_true, bne_iff_ne, ne_eq,
    decide_eq_true_eq] at h
  rcases h with ((((⟨hl, hd⟩ | ⟨⟨hl, ho⟩, hd⟩) | ⟨hl, h1⟩) | hu) | ⟨hl, ht⟩) | ⟨hR, hrej⟩
  · exact exclude_degree r hl hd
  · exact exclude_open_degree r hl ho hd
  · exact exclude_nonmonic r hl h1
  · exact exclude_nonunit r (by rw [Int.isUnit_iff]; tauto)
  · exact exclude_trace r hl ht
  · refine exclude_house r (Rat.num_pos.mpr hR) (by exact_mod_cast (radius r.upper).den_pos) ?_ hrej
    have he : ((radius r.upper : ℚ) : ℝ) =
        ((radius r.upper).num : ℝ) / (((radius r.upper).den : ℤ) : ℝ) := by
      rw [Int.cast_natCast]; exact Rat.cast_def _
    rw [← he]
    exact radius_sound hR

end BoydClean.BelowCert29c
