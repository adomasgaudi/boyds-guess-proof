import BC29cScalarCheck
import BC29cIrreducibleCheck
import BelowCertExclusions

/-! Factor exclusions computed by the checker: the house radius comes from a
verified `exp` enclosure and the Schur–Cohn chain is generated, then checked by
`rejectsWith`. A row stores only its weights; irreducibility comes from a table. -/

namespace BoydClean.BelowCert29c

open BoydClean.Below BoydClean.BelowCert BoydClean.Nine Nine.CircleGrid Polynomial

/-- A rational with six decimals above `exp(C U)`, or `0` if the enclosure fails. -/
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

/-- Divide each Schur–Cohn transform by its content until the test stops. -/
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

/-- Irreducibility of each auxiliary: a modular certificate from `certs`, checked here,
or membership in `special`, whose facts are proved separately. -/
def factorsOK (r : Row) (certs : List (List ℤ × List ModCert)) (special : List (List ℤ))
    (ws : Weights) : Bool :=
  ws.all fun w => decide (0 < leadAt w.1) && excludeOK r w.1 &&
    (decide (w.1 ∈ special) || certs.any fun e => decide (e.1 = w.1) && irrOK e.1 e.2 [])

theorem factors_of_check (r : Row) (ws : Weights) (hw : r.auxiliary = auxData ws)
    (certs : List (List ℤ × List ModCert)) (special : List (List ℤ))
    (hs : ∀ p ∈ special, (Schur.poly p).IsPrimitive ∧
      Irreducible ((Schur.poly p).map (algebraMap ℤ ℚ)))
    (n : Row) (hn : {r with auxiliary := []} = n) (h : factorsOK n certs special ws = true) :
    FactorCertificates r := by
  subst hn
  apply singleton_cover r ws hw
  intro p hp
  have hc := List.all_eq_true.mp h p hp
  simp only [Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq, List.any_eq_true] at hc
  obtain ⟨⟨hl, he⟩, hi⟩ := hc
  have hf : (Schur.poly p.1).IsPrimitive ∧ Irreducible ((Schur.poly p.1).map (algebraMap ℤ ℚ)) := by
    rcases hi with hm | ⟨e, -, heq, hok⟩
    · exact hs _ hm
    · rw [← heq]; exact irr_of_check (fun _ _ _ h => by simp at h) hok
  exact ⟨hf.1, by rw [leadAt_poly hl.ne']; exact hl, hf.2, excludeOK_sound he⟩

end BoydClean.BelowCert29c
