import Boyd.Regen.Build
import Boyd.LowTrace.Fast

namespace BoydClean.LowTrace.Regen

def Covers (m l r : ℕ) := ∀ d : ℕ, l ≤ d → d < r →
  ∃ p q t, certified ⟨d,p,q,m⟩ t = true

theorem prepend {m l r : ℕ} (h : ∃ p q t, certified ⟨l,p,q,m⟩ t = true)
    (tail : Covers m (l+1) r) : Covers m l r := by
  intro d hd hu
  rcases hd.eq_or_lt with rfl | hl
  · exact h
  exact tail d hl hu

/-- Generate the finite trees at elaboration time. The kernel checks each
closed tree with integer arithmetic, independently of the generator. -/
macro "lowCert% " m:num l:num r:num : term => do
  let mut t ← `(show Covers $m $r $r from by intro d h k; omega)
  for i in [l.getNat:r.getNat] do
    let d := Lean.Syntax.mkNumLit (r.getNat - 1 - (i - l.getNat)).repr
    t ← `(prepend (m := $m) (l := $d) (r := $r)
      ⟨regenP% $d, regenQ% $d, regenTree% $m $d, by decide +kernel⟩ $t)
  return t

theorem join {m l k r : ℕ} (a : Covers m l k) (b : Covers m k r) : Covers m l r := by
  intro d h h'
  exact if e : d < k then a d h e else b d (not_lt.mp e) h'

set_option maxHeartbeats 8000000
set_option maxRecDepth 8192

theorem one : Covers 1 4 15 := lowCert% 1 4 15
theorem two : Covers 2 7 30 := lowCert% 2 7 30

end BoydClean.LowTrace.Regen
