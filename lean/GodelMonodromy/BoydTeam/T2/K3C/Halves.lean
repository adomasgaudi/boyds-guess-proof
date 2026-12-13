import GodelMonodromy.BoydTeam.T6.CellCheck

/-!
# T2: pre-bisected start cells for T6's kernel program (light; AI-only, unrefereed, 13 Dec 2026)

T6's `bisect c (f+1) a k` passes as soon as both halves pass with one less fuel.  So a start cell whose bisection
tree is too big for one kernel declaration (memory) can be checked as several smaller declarations on its
sub-cells and recombined here, with no change to what is proved (`raw_valid` still receives
`rangeOK c f k 0 (2^k) = true`).
-/

namespace BoydTeam.T2.K3C

open BoydTeam.T6

theorem bisect_split {c : Cfg} {f a k : ℕ} (h0 : bisect c f (2 * a) (k + 1) = true)
    (h1 : bisect c f (2 * a + 1) (k + 1) = true) : bisect c (f + 1) a k = true := by
  simp [bisect, h0, h1]

theorem rangeOK_one {c : Cfg} {f k a : ℕ} (h : bisect c f a k = true) : rangeOK c f k a 1 = true := by
  simp [rangeOK, h]

end BoydTeam.T2.K3C
