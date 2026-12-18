import Boyd.Regen.Build
import Boyd.KFour.Middle.Branch

namespace BoydClean.LowTrace.Regen.Fourth

def Covers (l r : ℕ) := ∀ d : ℕ, l ≤ d → d < r →
  ∃ p q t, Four.certified16 ⟨d,p,q,4⟩ t = true

theorem prepend {l r : ℕ} (h : ∃ p q t, Four.certified16 ⟨l,p,q,4⟩ t = true)
    (tail : Covers (l+1) r) : Covers l r := by
  intro d hd hu
  rcases hd.eq_or_lt with rfl | hl
  · exact h
  exact tail d hl hu

/-- Generate the finite trees at elaboration time. The kernel checks each
closed tree with integer arithmetic, independently of the generator. -/
macro "fourCert% " l:num r:num : term => do
  let mut t ← `(show Covers $r $r from by intro d h k; omega)
  for i in [l.getNat:r.getNat] do
    let d := Lean.Syntax.mkNumLit (r.getNat - 1 - (i - l.getNat)).repr
    t ← `(prepend (l := $d) (r := $r)
      ⟨regenP% $d, regenQ% $d, regenBranches% 4 $d, by decide +kernel⟩ $t)
  return t

theorem join {l k r : ℕ} (a : Covers l k) (b : Covers k r) : Covers l r := by
  intro d h h'
  exact if e : d < k then a d h e else b d (not_lt.mp e) h'

set_option maxHeartbeats 8000000
set_option maxRecDepth 8192

theorem first : Covers 13 18 := fourCert% 13 18

end BoydClean.LowTrace.Regen.Fourth
