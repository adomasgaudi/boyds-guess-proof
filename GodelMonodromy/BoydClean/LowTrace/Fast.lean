import GodelMonodromy.BoydClean.LowTrace.Sound
import GodelMonodromy.BoydClean.KThree.Cubic

namespace BoydClean.LowTrace

/-- At the first unequal coefficient, eliminate a central interval of the
denominator coefficients. The numerator differs by at least one, so the
extremal cases occur at the two endpoints. -/
def gap (c : Params) (n : ℕ) (s : State) (l r : ℤ) : Bool :=
  match s.a, s.b with
  | [a2,a1,a], [b2,b1,b] =>
    let c1 := b*a1 - a*b1
    let c2 := b^2*a2 - b*a*b2 - c1*b1
    let t := b*c1*b2 + c2*b1
    let A := b^3*c.a n
    let D := A - b^2*a*c.b n
    let B := b^2*(b^2-a^2)
    decide (n = c.m) && decide (0 ≤ a) && decide (a < b) &&
    decide (0 ≤ A) && decide (0 ≤ D) &&
    decide (B < A + D*l - t) && decide (A + t - D*(r-1) > B)
  | _, _ => false

private theorem linear_gap {A D t B l r u v : ℤ}
    (hA : 0 ≤ A) (hD : 0 ≤ D)
    (hl : B < A + D*l - t) (hr : A + t - D*(r-1) > B)
    (hb : |A*(u-v) + D*v - t| ≤ B)
    (hle : l ≤ v) (hlt : v < r) (hne : u ≠ v) : False := by
  rw [abs_le] at hb
  rcases lt_or_gt_of_ne hne with h | h
  · have h₁ := mul_le_mul_of_nonneg_left (by omega : u-v ≤ -1) hA
    have h₂ := mul_le_mul_of_nonneg_left (by omega : v ≤ r-1) hD
    linarith only [h₁, h₂, hr, hb.1]
  · have h₁ := mul_le_mul_of_nonneg_left (by omega : 1 ≤ u-v) hA
    have h₂ := mul_le_mul_of_nonneg_left hle hD
    linarith only [h₁, h₂, hl, hb.2]

theorem gap_sound {c : Params} {n : ℕ} {s : State} {v u l r : ℤ}
    (h : gap c n s l r = true)
    (ha : allowed c n s v u = true)
    (hs : ∀ y : List ℤ, ss (c.a n * u :: s.a) y ≤ ss (c.b n * v :: s.b) y)
    (hle : l ≤ v) (hlt : v < r) : False := by
  unfold gap at h
  split at h
  · rename_i a2 a1 a b2 b1 b ea eb
    simp only [Bool.and_eq_true, decide_eq_true_eq] at h
    obtain ⟨⟨⟨⟨⟨⟨hm, hp⟩, hab⟩, hA⟩, hD⟩, hl⟩, hr⟩ := h
    rw [ea, eb] at hs
    have hbound := cubic hp hab hs
    have hne : u ≠ v := by
      simp only [allowed, Bool.and_eq_true] at ha
      have hh := ha.1
      simpa [hm] using hh
    refine linear_gap hA hD hl hr ?_ hle hlt hne
    convert hbound using 2
    congr 1
    ring
  · contradiction

abbrev Rows := List (ℤ × List ℤ × List ℤ × List Tree)

/-- The optional interval [l+left.length,r) is encoded by two sublists. -/
def parts (l : ℤ) : Rows → Rows × ℤ × Rows
  | [(r,[],[],[.node _ left,.node _ right])] => (left,r,right)
  | rows => (rows,l+rows.length,[])

def fast (c : Params) : ℕ → ℕ → State → Tree → Bool
  | 0, _, _, _ => false
  | fuel+1, n, s, .node l rows =>
    let p := parts l rows
    let t := trace n s (l-1)
    let w := trace n s (p.2.1+p.2.2.length)
    let test := row c n s (fast c fuel (n+1))
    decide (n ≤ c.d) &&
    decide (0 ≤ t) && decide (s.rem < c.w n * t ^ 2) &&
    decide (w ≤ 0) && decide (s.rem < c.w n * w ^ 2) &&
    each test l p.1 &&
    (decide (p.2.1 ≤ l+p.1.length) || gap c n s (l+p.1.length) p.2.1) &&
    each test p.2.1 p.2.2

def certified (c : Params) (t : Tree) : Bool :=
  decide (0 < c.q) && decide (c.q < c.p) &&
  decide (23248*c.q^(2*c.d) ≤ 10000*c.p^(2*c.d)) && fast c 12 1 (start c) t

theorem fast_sound {c : Params} {t : Tree} {fuel : ℕ}
    (h : fast c fuel 1 (start c) t = true) : ¬ World c := by
  rintro ⟨st, v, u, hst, hw⟩
  rw [← hst] at h
  suffices ∀ f n : ℕ, 1 ≤ n → ∀ tree : Tree, fast c f n (st n) tree = true → False from
    this fuel 1 le_rfl t h
  intro f
  induction f with
  | zero => simp [fast]
  | succ f ih =>
    rintro n hn ⟨l, rows⟩ hc
    simp only [fast, Bool.and_eq_true, decide_eq_true_eq] at hc
    obtain ⟨⟨⟨⟨⟨⟨⟨hd, ht⟩, htl⟩, hw'⟩, hwl⟩, hleft⟩, hg⟩, hright⟩ := hc
    obtain ⟨he, ha, hbudget, hs, hstep⟩ := hw n hn hd
    have hp : 0 ≤ c.w n := Int.natCast_nonneg _
    have hl : l ≤ v n := by
      by_contra hv
      have hm := square_mono ht (trace_anti (st n) n (by omega : v n ≤ l-1))
      exact htl.not_ge ((mul_le_mul_of_nonneg_left hm hp).trans hbudget)
    let p := parts l rows
    have hu : v n < p.2.1 + p.2.2.length := by
      by_contra hv
      have hm := square_anti hw' (trace_anti (st n) n (not_lt.mp hv))
      exact hwl.not_ge ((mul_le_mul_of_nonneg_left hm hp).trans hbudget)
    have hr : ∃ r, row c n (st n) (fast c f (n+1)) (v n) r = true := by
      by_cases h₁ : v n < l+p.1.length
      · exact each_sound hleft hl h₁
      by_cases h₂ : p.2.1 ≤ v n
      · exact each_sound hright h₂ hu
      rw [Bool.or_eq_true] at hg
      rcases hg with h | h
      · exact False.elim (h₂ ((of_decide_eq_true h).trans (not_lt.mp h₁)))
      · exact False.elim (gap_sound h ha hs (not_lt.mp h₁) (not_le.mp h₂))
    obtain ⟨r, hr'⟩ := hr
    obtain ⟨t', ht'⟩ := row_sound hr' he ha hs
    rw [← hstep] at ht'
    exact ih (n+1) (by omega) t' ht'

end BoydClean.LowTrace
