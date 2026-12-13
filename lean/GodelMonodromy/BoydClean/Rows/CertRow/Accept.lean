import GodelMonodromy.BoydClean.Rows.CertRow.Box

namespace BoydClean

open Polynomial

noncomputable section

def maxBound (B : ℕ → ℤ → ℝ) (n : ℕ) : ℝ := max (B n 1) (B n (-1))

def IndexAccepted (m : ℕ) (sig : ℤ) (sh x1 x2 : ℝ) (B : ℕ → ℤ → ℝ) : Prop :=
  (m = 1 ∧ 0 < m - B m sig - 2 * m * sh) ∨
  (m = 2 ∧ if sig = 1 then 0 < m - B m sig - 2 * m * sh
    else x2 / 2 * maxBound B 1 ^ 2 < m - B m sig - 2 * m * sh) ∨
  (3 ≤ m ∧ crudeRemainder (maxBound B) m < m - B m sig - 2 * m * sh) ∨
  (3 ≤ m ∧ ParamBoxBound m sig x1 x2 (fun n => -B n 1) (fun n => B n (-1))
    (m - B m sig - 2 * m * sh))

def CellAccepted (k : ℕ) (sh x1 x2 : ℝ) (B : ℕ → ℤ → ℝ) : Prop :=
  4 * sh < 1 ∨
    ∀ m, 1 ≤ m → m ≤ k → ∀ sig : ℤ, (sig = 1 ∨ sig = -1) → IndexAccepted m sig sh x1 x2 B

theorem skewSign_eq_one_or (P : ℤ[X]) : (skewSign P : ℤ) = 1 ∨ (skewSign P : ℤ) = -1 := by
  unfold skewSign
  split_ifs <;> simp

theorem abs_outsideTrace_le_maxBound {P : ℤ[X]} {B : ℕ → ℤ → ℝ} {n : ℕ}
    (hp : outsideTrace P n ≤ B n 1) (hn : -outsideTrace P n ≤ B n (-1)) :
    |outsideTrace P n| ≤ maxBound B n := by
  rw [abs_le]
  unfold maxBound
  constructor
  · linarith [le_max_right (B n 1) (B n (-1))]
  · linarith [le_max_left (B n 1) (B n (-1))]

theorem verdict_of_indexAccepted {P : ℤ[X]} (hP : NonReciprocalUnit P) {sh x1 x2 : ℝ}
    {B : ℕ → ℤ → ℝ} (hx1 : x1 ≤ logMahler P) (hx2 : logMahler P ≤ x2)
    (hO : ∀ n, 1 ≤ n → n ≤ firstIndex P → ∀ sig : ℤ, (sig = 1 ∨ sig = -1) →
      (sig : ℝ) * outsideTrace P n ≤ B n sig)
    (h : IndexAccepted (firstIndex P) (skewSign P) sh x1 x2 B) :
    CellVerdict P sh (B (firstIndex P) (skewSign P)) := by
  have hp : ∀ n, 1 ≤ n → n ≤ firstIndex P → outsideTrace P n ≤ B n 1 := fun n h1 h2 => by
    simpa using hO n h1 h2 1 (Or.inl rfl)
  have hn : ∀ n, 1 ≤ n → n ≤ firstIndex P → -outsideTrace P n ≤ B n (-1) := fun n h1 h2 => by
    have := hO n h1 h2 (-1) (Or.inr rfl)
    push_cast at this
    linarith
  rcases h with ⟨h1, h⟩ | ⟨h2, h⟩ | ⟨-, h⟩ | ⟨-, h⟩
  · rw [h1] at h ⊢
    exact verdict_of_one hP h1 (by push_cast at h; linarith)
  · rw [h2] at h ⊢
    refine verdict_of_two hP h2 hx2 (abs_outsideTrace_le_maxBound (hp 1 le_rfl (by omega))
      (hn 1 le_rfl (by omega))) (fun hs => ?_) (fun hs => ?_)
    · rw [if_pos (by rw [hs]; rfl)] at h
      push_cast at h
      linarith
    · rw [if_neg (by rw [hs]; norm_num)] at h
      push_cast at h
      linarith
  · exact verdict_of_crude hP (maxBound B) (fun n h1 h2 => abs_outsideTrace_le_maxBound
      (hp n h1 h2.le) (hn n h1 h2.le)) h
  · refine verdict_of_box hP h hx1 hx2 (fun n h1 h2 => ?_) rfl
    rw [insideTrace_eq_neg_outsideTrace hP h1 h2]
    exact ⟨by linarith [hp n h1 h2.le], hn n h1 h2.le⟩

theorem verdict_of_cellAccepted {P : ℤ[X]} (hP : NonReciprocalUnit P) {k : ℕ}
    (hk : firstIndex P ≤ k) {sh x1 x2 : ℝ} {B : ℕ → ℤ → ℝ}
    (hx1 : x1 ≤ logMahler P) (hx2 : logMahler P ≤ x2)
    (hO : ∀ n, 1 ≤ n → n ≤ k → ∀ sig : ℤ, (sig = 1 ∨ sig = -1) →
      (sig : ℝ) * outsideTrace P n ≤ B n sig)
    (h : CellAccepted k sh x1 x2 B) : CellVerdict P sh (B (firstIndex P) (skewSign P)) := by
  rcases h with h | h
  · exact CellVerdict.skip h
  exact verdict_of_indexAccepted hP hx1 hx2 (fun n h1 h2 => hO n h1 (h2.trans hk))
    (h _ (hP.one_le_firstIndex) hk _ (skewSign_eq_one_or P))

end

end BoydClean
