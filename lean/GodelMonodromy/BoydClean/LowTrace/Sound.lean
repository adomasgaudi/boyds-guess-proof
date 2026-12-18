import GodelMonodromy.BoydClean.LowTrace.Check
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace BoydClean.LowTrace

theorem each_sound {α : Type} {f : ℤ → α → Bool} {l i : ℤ} {xs : List α}
    (h : each f l xs = true) (h₁ : l ≤ i) (h₂ : i < l + xs.length) :
    ∃ a, f i a = true := by
  induction xs generalizing l with
  | nil => simp at h₂; omega
  | cons a xs ih =>
    rw [each, Bool.and_eq_true] at h
    by_cases he : l = i
    · exact ⟨a, he ▸ h.1⟩
    simp only [List.length_cons] at h₂
    exact ih h.2 (by omega) (by omega)

theorem square_mono {a b : ℤ} (ha : 0 ≤ a) (hb : a ≤ b) : a^2 ≤ b^2 := by
  nlinarith

theorem square_anti {a b : ℤ} (ha : a ≤ 0) (hb : b ≤ a) : a^2 ≤ b^2 := by
  nlinarith

theorem cut_sound {c : Params} {n : ℕ} {s : State} {v u j : ℤ}
    {upper : Bool} {x : List ℤ}
    (h : cut c n s v j upper x = true)
    (hs : ∀ y : List ℤ, ss (c.a n * u :: s.a) y ≤ ss (c.b n * v :: s.b) y) :
    if upper then u < j else j < u := by
  cases x with
  | nil => simp [cut] at h
  | cons z zs =>
    simp only [cut, Bool.and_eq_true, decide_eq_true_eq] at h
    have hlt := lt_of_le_of_lt (hs _) h.2
    rw [ss, ss] at hlt
    have hlt' := lt_of_add_lt_add_right hlt
    have hmul := h.1.1
    have hmono : ∀ i k : ℤ, i ≤ k →
        dot (c.a n * i :: s.a) (z :: zs) ≤ dot (c.a n * k :: s.a) (z :: zs) := by
      intro i k hik
      simp only [dot]
      nlinarith [mul_le_mul_of_nonneg_left hik hmul]
    cases upper
    · have hsign := h.1.2
      simp only [Bool.false_eq_true, ↓reduceIte, decide_eq_true_eq] at hsign ⊢
      exact lt_of_not_ge (fun hu => (not_le_of_gt hlt') (square_anti hsign (hmono _ _ hu)))
    · have hsign := h.1.2
      simp only [↓reduceIte, decide_eq_true_eq] at hsign ⊢
      exact lt_of_not_ge (fun hu => (not_le_of_gt hlt') (square_mono hsign (hmono _ _ hu)))

theorem row_sound {c : Params} {n : ℕ} {s : State} {next : State → Tree → Bool}
    {v u : ℤ} {r : ℤ × List ℤ × List ℤ × List Tree} (h : row c n s next v r = true)
    (he : n < c.m → u = v) (ha : allowed c n s v u = true)
    (hs : ∀ y : List ℤ, ss (c.a n * u :: s.a) y ≤ ss (c.b n * v :: s.b) y) :
    ∃ t, next (advance c n s v u) t = true := by
  unfold row at h
  split at h
  · rename_i hn
    rw [he hn]
    split at h
    · exact ⟨_, h⟩
    · contradiction
  · simp only [Bool.and_eq_true] at h
    have hlo : r.1-1 < u := cut_sound h.1.1 hs
    have hhi : u < r.1 + r.2.2.2.length := cut_sound h.1.2 hs
    obtain ⟨t, ht⟩ := each_sound h.2 (by omega : r.1 ≤ u) hhi
    exact ⟨t, by simpa [ha] using ht⟩

theorem trace_anti (s : State) (n : ℕ) {v w : ℤ} (h : v ≤ w) :
    trace n s w ≤ trace n s v := by
  unfold trace
  have hn : (0 : ℤ) ≤ n := Int.natCast_nonneg _
  nlinarith

theorem check_sound {c : Params} {t : Tree} {fuel : ℕ}
    (h : check c fuel 1 (start c) t = true) : ¬ World c := by
  rintro ⟨st, v, u, hst, hw⟩
  rw [← hst] at h
  suffices ∀ f n : ℕ, 1 ≤ n → ∀ tree : Tree, check c f n (st n) tree = true → False from
    this fuel 1 le_rfl t h
  intro f
  induction f with
  | zero => simp [check]
  | succ f ih =>
    rintro n hn ⟨l, rows⟩ hc
    simp only [check, Bool.and_eq_true, decide_eq_true_eq] at hc
    obtain ⟨⟨⟨⟨⟨hd, ht⟩, htl⟩, hw'⟩, hwl⟩, hr⟩ := hc
    obtain ⟨he, ha, hbudget, hs, hstep⟩ := hw n hn hd
    have hp : 0 ≤ c.w n := Int.natCast_nonneg _
    have hl : l ≤ v n := by
      by_contra hv
      have hm := square_mono ht (trace_anti (st n) n (by omega : v n ≤ l-1))
      exact htl.not_ge ((mul_le_mul_of_nonneg_left hm hp).trans hbudget)
    have hu : v n < l + rows.length := by
      by_contra hv
      have hm := square_anti hw' (trace_anti (st n) n (not_lt.mp hv))
      exact hwl.not_ge ((mul_le_mul_of_nonneg_left hm hp).trans hbudget)
    obtain ⟨r, hr'⟩ := each_sound hr hl hu
    obtain ⟨t', ht'⟩ := row_sound hr' he ha hs
    rw [← hstep] at ht'
    exact ih (n+1) (by omega) t' ht'

end BoydClean.LowTrace
