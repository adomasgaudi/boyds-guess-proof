import Boyd.Cert.Rows

open AnalyticTools CertCheck

namespace BoydClean.BC29k

open BoydClean.Below BoydClean.BelowCert AnalyticTools CertCheck

noncomputable def rowN (i : ℕ) : Row := if h : i < 29 then rows29 ⟨i, h⟩ else rows29 0

theorem rowN_eq (i : ℕ) (h : i < 29) : rowN i = rows29 ⟨i, h⟩ := by simp [rowN, h]

noncomputable def coverOK : Bool :=
  decide ((rowN 0).left = 1/9) && decide ((rowN 28).upper = 1/3) &&
    (List.range 28).all fun i => decide ((rowN i).upper = (rowN (i + 1)).left) && !(rowN i).openUpper

theorem rows_cover (h : coverOK = true) (u : ℝ) (hl : 1/9 ≤ u) (hu : u < 1/3) :
    ∃ i, (rows29 i).Admits u := by
  simp only [coverOK, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true, List.mem_range,
    Bool.not_eq_true'] at h
  obtain ⟨⟨h0, h28⟩, hstep⟩ := h
  have hex : ∃ i, u ≤ ((rowN i).upper : ℝ) ∧ i ≤ 28 :=
    ⟨28, by rw [h28]; push_cast; linarith, le_rfl⟩
  classical
  have hk := Nat.find_spec hex
  have hleft : ((rowN (Nat.find hex)).left : ℝ) ≤ u := by
    rcases Nat.eq_zero_or_pos (Nat.find hex) with hk0 | hkpos
    · rw [hk0, h0]; push_cast; linarith
    · obtain ⟨j, hj⟩ : ∃ j, Nat.find hex = j + 1 := ⟨Nat.find hex - 1, by omega⟩
      have hmin := Nat.find_min hex (show j < Nat.find hex by omega)
      rw [hj, ← (hstep j (by omega)).1]
      exact (lt_of_not_ge fun h => hmin ⟨h, by omega⟩).le
  refine ⟨⟨Nat.find hex, by omega⟩, ?_⟩
  rw [← rowN_eq]
  refine ⟨⟨hleft, hk.1⟩, fun ho => ?_⟩
  rcases lt_or_eq_of_le hk.2 with hlt | heq
  · have := (hstep _ hlt).2
    rw [ho] at this
    cases this
  · rw [heq, h28]; push_cast; linarith

end BoydClean.BC29k
