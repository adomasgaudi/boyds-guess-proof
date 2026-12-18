import GodelMonodromy.BoydClean.LowTrace.Sound
import GodelMonodromy.BoydClean.SmallWedge.Sign

namespace BoydClean.SmallWedge
open LowTrace

/-- After normalization only the upper energy cut is needed at n = 1. -/
def bound (c : Params) (k : ℕ) : Bool :=
  let w := trace 1 (start c) k
  decide (0 < c.q) && decide (c.q < c.p) &&
  decide (23248*c.q^(2*c.d) ≤ 10000*c.p^(2*c.d)) &&
  decide (1 ≤ c.d) && decide (1 < c.m) &&
  decide (w ≤ 0) && decide (c.limit < c.w 1 * w^2)

/-- Keep the expensive kernel reductions independent across first coefficients. -/
def branch (c : Params) (v : ℤ) (t : Tree) : Bool :=
  check c c.d 2 (advance c 1 (start c) v v) t

open scoped Polynomial

theorem of_branches {P : ℤ[X]} (hP : NonReciprocalUnit P) {c : Params}
    (hd : P.natDegree = c.d) (hm : firstIndex P = c.m)
    (ts : List Tree) (hb : bound c ts.length = true)
    (h : each (branch c) 0 ts = true) : BoydIneq plastic P := by
  simp only [bound, Bool.and_eq_true, decide_eq_true_eq] at hb
  obtain ⟨⟨⟨⟨⟨⟨hq,hp⟩,hpow⟩,hd1⟩,hm1⟩,hw₀⟩,he₀⟩ := hb
  by_contra hbad
  obtain ⟨st,v,u,hst,hv,hw⟩ := positive_world (c := c) hP hbad hd hm hq hp hpow
  obtain ⟨heq,_,hbudget,_,hstep⟩ := hw 1 le_rfl hd1
  rw [hst] at hbudget hstep
  have hu : v 1 < 0 + (ts.length : ℤ) := by
    rw [zero_add]
    by_contra hv'
    have hm' := square_anti hw₀ (trace_anti (start c) 1 (not_lt.mp hv'))
    have hp₁ : 0 ≤ c.w 1 := Int.natCast_nonneg _
    exact he₀.not_ge ((mul_le_mul_of_nonneg_left hm' hp₁).trans hbudget)
  obtain ⟨t,ht⟩ := each_sound h hv hu
  rw [heq hm1] at hstep
  unfold branch at ht
  rw [← hstep] at ht
  suffices ∀ f n : ℕ, 1 ≤ n → ∀ tree : Tree, check c f n (st n) tree = true → False from
    this c.d 2 (by decide) t ht
  intro f
  induction f with
  | zero => simp [check]
  | succ f ih =>
    rintro n hn ⟨l, rows⟩ hc
    simp only [check, Bool.and_eq_true, decide_eq_true_eq] at hc
    obtain ⟨⟨⟨⟨⟨hd', ht'⟩, htl⟩, hw'⟩, hwl⟩, hr⟩ := hc
    obtain ⟨he, ha, hbudget', hs, hstep'⟩ := hw n hn hd'
    have hp' : 0 ≤ c.w n := Int.natCast_nonneg _
    have hl : l ≤ v n := by
      by_contra hv'
      have hz := square_mono ht' (trace_anti (st n) n (by omega : v n ≤ l-1))
      exact htl.not_ge ((mul_le_mul_of_nonneg_left hz hp').trans hbudget')
    have hu' : v n < l + rows.length := by
      by_contra hv'
      have hz := square_anti hw' (trace_anti (st n) n (not_lt.mp hv'))
      exact hwl.not_ge ((mul_le_mul_of_nonneg_left hz hp').trans hbudget')
    obtain ⟨r, hr'⟩ := each_sound hr hl hu'
    obtain ⟨t', hc'⟩ := row_sound hr' he ha hs
    rw [← hstep'] at hc'
    exact ih (n+1) (by omega) t' hc'

end BoydClean.SmallWedge
