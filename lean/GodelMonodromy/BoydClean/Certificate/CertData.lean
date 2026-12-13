import GodelMonodromy.BoydClean.Certificate.CertBound
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp

namespace BoydClean

open Polynomial Complex

structure CertData extends BudgetCoeffs where
  n : ℕ
  sign : ℝ
  minDegree : ℝ
  outerRadius : ℝ
  innerRadius : ℝ
  innerLogRadius : ℝ
  sinhRatio : ℝ
  denom : ℕ
  F : ℤ[X]

noncomputable abbrev CertData.Fc (C : CertData) : ℂ[X] := C.F.map (algebraMap ℤ ℂ)

noncomputable def CertData.potential (C : CertData) (β : ℂ) : ℝ := Real.log ‖C.Fc.eval β‖ / C.denom

noncomputable def CertData.outerWeight (C : CertData) (θ : ℝ) : ℝ :=
  C.sinhRatio * max 0 (C.sign * Real.cos (C.n * θ)) - max 0 (-(C.sign * Real.cos (C.n * θ)))

structure CertShape (C : CertData) : Prop where
  denom_pos : 0 < C.denom
  n_pos : 1 ≤ C.n
  F_ne_zero : C.F ≠ 0
  roots_on_circle : ∀ z ∈ C.Fc.roots, ‖z‖ = 1
  minDegree_pos : 0 < C.minDegree

structure OuterRadii (L0 : ℝ) (C : CertData) : Prop where
  outerRadius_ge : Real.exp (L0 / C.minDegree) ≤ C.outerRadius
  sinhRatio_ge : Real.sinh (C.n * L0 / C.minDegree) / (C.n * L0 / C.minDegree) ≤ C.sinhRatio

structure InnerRadii (L0 : ℝ) (C : CertData) : Prop where
  innerRadius_pos : 0 < C.innerRadius
  innerRadius_le : C.innerRadius ≤ Real.exp (-L0)
  innerLogRadius_ge : Real.log (1 / C.innerRadius) ≤ C.innerLogRadius
  innerSlope_nonpos : C.innerSlope ≤ 0

structure OuterValid (L0 : ℝ) (C : CertData) : Prop extends CertShape C, OuterRadii L0 C where
  onUnitCircle_outer : ∀ θ : ℝ, ‖C.Fc.eval (exp (θ * I))‖ ≤ Real.exp (C.denom * C.outerLevel)
  onOuterCircle : ∀ θ : ℝ,
    ‖C.Fc.eval ((C.outerRadius : ℂ) * exp (θ * I))‖ *
        Real.exp (C.denom * (2 * C.n * C.outerWeight θ)) ≤
      Real.exp (C.denom * (C.outerLevel + C.outerSlope))

structure InnerValid (L0 : ℝ) (C : CertData) : Prop extends CertShape C, InnerRadii L0 C where
  onUnitCircle_inner : ∀ θ : ℝ, ‖C.Fc.eval (exp (θ * I))‖ ≤ Real.exp (C.denom * C.innerLevel)
  onInnerCircle : ∀ θ : ℝ,
    ‖C.Fc.eval ((C.innerRadius : ℂ) * exp (θ * I))‖ ≤
      Real.exp (C.denom * (C.innerLevel + C.innerSlope * C.innerLogRadius))

structure CertValid (L0 : ℝ) (C : CertData) : Prop extends OuterValid L0 C, InnerValid L0 C where
  sign_eq : C.sign = 1 ∨ C.sign = -1

theorem CertShape.eval_ne_zero {C : CertData} (hs : CertShape C) {β : ℂ} (hβ : ‖β‖ ≠ 1) :
    C.Fc.eval β ≠ 0 := by
  intro h
  have hne : C.Fc ≠ 0 :=
    (Polynomial.map_ne_zero_iff (RingHom.injective_int (algebraMap ℤ ℂ))).mpr hs.F_ne_zero
  exact hβ (hs.roots_on_circle β ((mem_roots hne).mpr h))

end BoydClean
