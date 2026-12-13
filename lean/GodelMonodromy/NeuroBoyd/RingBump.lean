import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Basic.Real.Basic

/-!
# Ring attractor bump: the algebra behind "stable ⟺ exists"

AI-written (12 Dec 2026), unrefereed.  Note: `neuro/STAGE2-NOTE.md` section 2.

Threshold-linear ring, `J(φ) = J0 + J1 cos φ`, bump `m ∝ [cos φ − cos a]_+`.  With `s = sin a`, `c = cos a`,
`π` written `p`, the bump condition is `J1 (a − s c) = 2p`.  The even (amplitude) block of the linearisation is
`M_e = [[J0 a/p, J1 s/p], [J0 s/p, J1 (a + s c)/(2p)]]`.  These are identities of real numbers: `s, c, a, p` are
treated as independent reals (no trigonometry is used), so they hold for every `a`.
-/

namespace NeuroBoyd.RingBump

/-- `det(I − M_e) = −2 s (c + J0 f0)/(a − s c)` with `f0 = (s − a c)/p`: the bump is a saddle/node exactly
where its amplitude equation degenerates. -/
theorem det_identity (a s c p J0 J1 : ℝ) (hp : p ≠ 0) (hq : a - s * c ≠ 0)
    (hJ1 : J1 * (a - s * c) = 2 * p) :
    (1 - J0 * a / p) * (1 - J1 * (a + s * c) / (2 * p)) - (J1 * s / p) * (J0 * s / p)
      = -2 * s * (c + J0 * ((s - a * c) / p)) / (a - s * c) := by
  have hJ : J1 = 2 * p / (a - s * c) := by field_simp; linarith
  subst hJ
  field_simp
  ring

/-- `tr(I − M_e) = 1 − J0 a/p − 2 s c/(a − s c)`. -/
theorem trace_identity (a s c p J0 J1 : ℝ) (hp : p ≠ 0) (hq : a - s * c ≠ 0)
    (hJ1 : J1 * (a - s * c) = 2 * p) :
    (1 - J0 * a / p) + (1 - J1 * (a + s * c) / (2 * p)) = 1 - J0 * a / p - 2 * s * c / (a - s * c) := by
  have hJ : J1 = 2 * p / (a - s * c) := by field_simp; linarith
  subst hJ
  field_simp
  ring

/-- At the existence border `c + J0 f0 = 0` (i.e. `J0 (s − a c) = −c p`):
`tr(I − M_e) · (s − a c)(a − s c) = s (a − 3 s c + 2 a c²)`. -/
theorem trace_at_border (a s c p J0 : ℝ) (hp : p ≠ 0) (hq : a - s * c ≠ 0)
    (hJ0 : J0 * (s - a * c) = -c * p) :
    (1 - J0 * a / p - 2 * s * c / (a - s * c)) * ((s - a * c) * (a - s * c))
      = s * (a - 3 * s * c + 2 * a * c ^ 2) := by
  have key : (1 - J0 * a / p - 2 * s * c / (a - s * c)) * ((s - a * c) * (a - s * c))
      = (s - a * c) * (a - s * c) - a * (a - s * c) * (J0 * (s - a * c)) / p - 2 * s * c * (s - a * c) := by
    field_simp
  rw [key, hJ0]; field_simp; ring

/-- Real 2×2 criterion used by the certificate: if `tr B > 0` and `det B > 0` then every eigenvalue `μ` of `B`
(a root of `μ² − tr μ + det`) with `μ` real is positive, and complex ones have real part `tr/2 > 0`.  Real case: -/
theorem real_root_pos (T D μ : ℝ) (hT : 0 < T) (hD : 0 < D) (hμ : μ ^ 2 - T * μ + D = 0) : 0 < μ := by
  by_contra h
  have h' := not_lt.mp h
  nlinarith

end NeuroBoyd.RingBump
