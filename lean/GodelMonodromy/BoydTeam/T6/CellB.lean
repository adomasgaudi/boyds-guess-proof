/-
T6 (AI-only, unrefereed, 13 Dec 2026).  The programs' cell bound `cellBQ` (T7's exact transcription of
`spec_region.cell_B`) is at least the trivial value or at least the corner maximum of one of the matching
certificates (`cellBQ_choice`), and the corner maximum in `ℚ` is the chain's `cornerMax ∘ certBound` (`cornerQ_cast`).
These are the two facts needed to feed `T4.obound_of_cell` from a list of valid certificates.
-/
import GodelMonodromy.BoydTeam.T6.Side
import GodelMonodromy.BoydTeam.T7.Region3Std
import GodelMonodromy.BoydTeam.T4.OBound

namespace BoydTeam.T6.Raw

open BoydTeam.T2 BoydTeam.T7.Region3

theorem foldl_qmin_attained {α : Type*} (f : α → ℚ) :
    ∀ (l : List α) (b : ℚ), l.foldl (fun b c => BoydTeam.T7.Region3.qmin b (f c)) b = b ∨
      ∃ c ∈ l, l.foldl (fun b c => BoydTeam.T7.Region3.qmin b (f c)) b = f c := by
  intro l
  induction l with
  | nil => intro b; left; rfl
  | cons c l ih =>
    intro b
    simp only [List.foldl_cons]
    rcases ih (BoydTeam.T7.Region3.qmin b (f c)) with h | ⟨c', hc', h⟩
    · rw [h]; unfold BoydTeam.T7.Region3.qmin; split_ifs
      · left; rfl
      · right; exact ⟨c, List.mem_cons_self .., rfl⟩
    · right; exact ⟨c', List.mem_cons_of_mem _ hc', h⟩

/-- `cell_B` is (rounded up from) the trivial value or one matching certificate's corner maximum. -/
theorem cellBQ_choice (certs : List CertRaw) (k : ℕ) (s1 s2 x1 x2 : ℚ) (n : ℕ) (sg : ℤ) :
    2 * n * shcUpQ (n * L0q * s2) * x2 ≤ cellBQ certs k s1 s2 x1 x2 n sg ∨
      ∃ c ∈ certs, c.n = n ∧ c.sig = sg ∧ s2 * c.d0 ≤ 1 ∧ cornerQ c k s1 s2 x1 x2 ≤ cellBQ certs k s1 s2 x1 x2 n sg := by
  unfold cellBQ
  simp only
  set L := certs.filter (fun c => decide (c.n = n) && decide (c.sig = sg) && decide (s2 * c.d0 ≤ 1))
  set v := L.foldl (fun b c => BoydTeam.T7.Region3.qmin b (cornerQ c k s1 s2 x1 x2)) (2 * n * shcUpQ (n * L0q * s2) * x2)
  have hR := (Rup_gt v).le
  rcases foldl_qmin_attained (fun c => cornerQ c k s1 s2 x1 x2) L (2 * n * shcUpQ (n * L0q * s2) * x2) with h | ⟨c, hc, h⟩
  · left; have : v = 2 * n * shcUpQ (n * L0q * s2) * x2 := h
    rw [← this]; exact hR
  · right
    have hc' := List.mem_filter.mp hc
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hc'
    have : v = cornerQ c k s1 s2 x1 x2 := h
    exact ⟨c, hc'.1, hc'.2.1.1, hc'.2.1.2, hc'.2.2, by rw [← this]; exact hR⟩

theorem qmax_cast (a b : ℚ) : ((qmax a b : ℚ) : ℝ) = max (a : ℝ) (b : ℝ) := by
  unfold qmax; split_ifs with h
  · rw [max_eq_right (by exact_mod_cast h)]
  · rw [max_eq_left (by push Not at h; exact_mod_cast h.le)]

theorem L0q_cast : ((L0q : ℚ) : ℝ) = L0R := by unfold L0q L0R; push_cast; ring

theorem cornerQ_cast (c : CertRaw) (k : ℕ) (s1 s2 x1 x2 : ℚ) :
    ((cornerQ c k s1 s2 x1 x2 : ℚ) : ℝ) = BoydF345Chain.cornerMax
      (BoydF345Chain.certBound (qR c.lam) L0R (qR c.a) (qR c.w0) (qR c.w1) k) s1 s2 x1 x2 := by
  unfold cornerQ BoydF345Chain.cornerMax certBoundQ BoydF345Chain.certBound
  simp only [qmax_cast, Rat.cast_add, Rat.cast_mul, Rat.cast_sub, Rat.cast_natCast, Rat.cast_zero,
    Rat.cast_one, L0q_cast, qR_eq]

end BoydTeam.T6.Raw
