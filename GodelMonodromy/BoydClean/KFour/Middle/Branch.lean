import GodelMonodromy.BoydClean.KFour.Check
import GodelMonodromy.BoydClean.SmallWedge.Branch

namespace BoydClean.LowTrace.Four
open SmallWedge (bound)
open scoped Polynomial

/-- Sign normalization removes negative first coefficients. Use one less unit
of fuel because the first step is verified separately by the energy bound. -/
def branch (c : Params) (v : ℤ) (t : Tree) : Bool :=
  fast c 15 2 (advance c 1 (start c) v v) t

def certified16 (c : Params) (ts : List Tree) : Bool :=
  bound c ts.length && each (branch c) 0 ts

theorem of_certified16 {P : ℤ[X]} (hP : NonReciprocalUnit P)
    (hm : firstIndex P = 4)
    (hc : ∃ p q ts, certified16 ⟨P.natDegree,p,q,4⟩ ts = true) :
    BoydIneq plastic P := by
  obtain ⟨p,q,ts,hcert⟩ := hc
  let c : Params := ⟨P.natDegree,p,q,4⟩
  have hd : P.natDegree = c.d := rfl
  change firstIndex P = c.m at hm
  change certified16 c ts = true at hcert
  rw [certified16, Bool.and_eq_true] at hcert
  obtain ⟨hb,h⟩ := hcert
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
  suffices ∀ f n : ℕ, 1 ≤ n → ∀ tree : Tree, fast c f n (st n) tree = true → False from
    this 15 2 (by decide) t ht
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

namespace Packed

def Z : Tree := .node 0 []
def H (t : Tree) : ℤ × List ℤ × List ℤ × List Tree := (0,[],[],[t])
def F (l r : ℤ) (a b : Rows) : Tree := .node l [(r,[],[],[.node 0 a,.node 0 b])]
-- A run of empty fourth-level intervals. Each 14-bit field stores
-- (lower endpoint + 512) * 16 + width. All endpoints are checked.
def J (x : ℕ) : ℤ × List ℤ × List ℤ × List Tree :=
  let l := (↑(x / 16) : ℤ) - 512
  H (F l (l + ↑(x % 16)) [] [])
def unpack : ℕ → ℕ → Rows
  | 0, _ => []
  | n+1, x => J (x % 16384) :: unpack n (x / 16384)
def G (l : ℤ) (n x : ℕ) : Tree := .node l (unpack n x)

-- Balanced digits in base 2b. Both decoded vectors are tested by cut.
def vec (b : ℕ) : ℕ → ℕ → List ℤ
  | 0, _ => []
  | n+1, x => ((↑(x % (2*b)) : ℤ) - b) :: vec b n (x / (2*b))
def C (l : ℤ) (n b x y : ℕ) (ts : List Tree) :
    ℤ × List ℤ × List ℤ × List Tree :=
  (l,vec b n x,vec b n y,ts)

end Packed

end BoydClean.LowTrace.Four
