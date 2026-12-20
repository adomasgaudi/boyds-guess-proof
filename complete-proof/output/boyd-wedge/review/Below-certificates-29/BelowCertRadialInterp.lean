import Radial

/-! Deriving circle caps from other circle caps (Hadamard three circles, disc maximum).

These lemmas let a row certify only some of its frozen caps directly. -/

namespace BoydClean.BelowCert.RadialInterp

open BoydClean.Below

/-- A cap with a smaller bound implies the cap with a larger bound. -/
theorem cap_mono {r : Row} {radius A c : ℝ} (h : LogCircleCap r radius A) (hc : A ≤ c) :
    LogCircleCap r radius c :=
  fun z hz hn => (h z hz hn).trans hc

/-- Three-circle interpolation: caps on `|z| = exp l` and `|z| = exp U` give the cap on
`|z| = exp m` for every `l ≤ m ≤ U`, at the linear interpolant of their bounds in `log |z|`. -/
theorem cap_of_interp {r : Row} (hw : ∀ q ∈ r.auxiliary, 0 < q.weight) {l m U A B c : ℝ}
    (hlU : l < U) (hlm : l ≤ m) (hmU : m ≤ U)
    (hA : LogCircleCap r (Real.exp l) A) (hB : LogCircleCap r (Real.exp U) B)
    (hc : linearBetween l U A B m ≤ c) : LogCircleCap r (Real.exp m) c := by
  intro z hz hn
  have h := BelowRadial.radialCaps.circle_interp hw hlU hA hB z
    (by rw [hz]; exact Real.exp_le_exp.2 hlm) (by rw [hz]; exact Real.exp_le_exp.2 hmU) hn
  rw [hz, Real.log_exp] at h
  exact h.trans hc

/-- Maximum principle: a cap on a larger circle bounds every smaller circle. -/
theorem cap_of_outer {r : Row} (hw : ∀ q ∈ r.auxiliary, 0 < q.weight) {R ρ A c : ℝ}
    (hR : 0 < R) (hρ : ρ ≤ R) (hA : LogCircleCap r R A) (hc : A ≤ c) :
    LogCircleCap r ρ c := by
  intro z hz hn
  exact (BelowRadial.radialCaps.disc_cap hw hR hA z (hz.symm ▸ hρ) hn).trans hc

/-- The interpolation condition in the rational form checked by the witness:
for depths `yk > yj > yi` (radii `exp (-y)`), with `A` certified at depth `yk` and `B` at `yi`. -/
theorem cap_of_depths {r : Row} (hw : ∀ q ∈ r.auxiliary, 0 < q.weight) {yi yj yk A B c : ℚ}
    (hik : yi < yk) (hij : yi ≤ yj) (hjk : yj ≤ yk)
    (hA : LogCircleCap r (Real.exp (-(yk : ℝ))) A) (hB : LogCircleCap r (Real.exp (-(yi : ℝ))) B)
    (hc : A + (B - A) * (yk - yj) / (yk - yi) ≤ c) :
    LogCircleCap r (Real.exp (-(yj : ℝ))) c := by
  refine cap_of_interp hw (l := -(yk : ℝ)) (U := -(yi : ℝ)) (by exact_mod_cast neg_lt_neg hik)
    (by exact_mod_cast neg_le_neg hjk) (by exact_mod_cast neg_le_neg hij) hA hB ?_
  have hc' : ((A + (B - A) * (yk - yj) / (yk - yi) : ℚ) : ℝ) ≤ (c : ℝ) := by exact_mod_cast hc
  unfold linearBetween
  push_cast at hc'
  rw [show -(yj : ℝ) - -(yk : ℝ) = (yk : ℝ) - yj by ring,
    show -(yi : ℝ) - -(yk : ℝ) = (yk : ℝ) - yi by ring]
  exact hc'

end BoydClean.BelowCert.RadialInterp

#print axioms BoydClean.BelowCert.RadialInterp.cap_mono
#print axioms BoydClean.BelowCert.RadialInterp.cap_of_interp
#print axioms BoydClean.BelowCert.RadialInterp.cap_of_outer
#print axioms BoydClean.BelowCert.RadialInterp.cap_of_depths
