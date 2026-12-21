import Lean
import Boyd.Check.Inward
import Boyd.Check.Bridge

open AnalyticTools CertCheck CertCheck.CircleGrid

namespace BoydClean.BelowCert29c

open BoydClean.Below BoydClean.BelowCert Lean Elab Term Meta AnalyticTools CertCheck CertCheck.CircleGrid

elab "numeric% " id:ident : term => do
  let c ← realizeGlobalConstNoOverloadWithInfo id
  let some (.defnInfo d) := (← getEnv).find? c | throwError "{c} is not a definition"
  let v := d.value.consumeMData
  unless v.isAppOfArity ``Row.mk 16 do throwError "{c} is not a Row literal"
  return mkAppN v.getAppFn (v.getAppArgs.set! 15 (mkApp (mkConst ``List.nil [0]) (mkConst ``Auxiliary)))

def mid (l r : ℚ) : ℚ := (l + r) / 2
def c : ℚ := 421807 / 1000000

theorem c_cast : (c : ℝ) = C := by norm_num [c, BoydNine.C]

def fejerAt (r : Row) : Formula :=
  1 - (1 + Formula.exp (- Formula.const r.width * (3*cF))) / (Formula.const r.width * (3*cF))

def spectralOK (r : Row) : Bool :=
  decide (0 < r.width) && decide (0 ≤ r.tilt) && decide (r.tilt < 4 / (r.width : ℚ)) &&
    (fejerAt r).positive (qspan 0 0) (qbox 0) && decide (0 < r.left)

theorem spectral_of_ok {r : Row} (h : spectralOK r = true) :
    Spectral r.width r.tilt ∧ 0 < (r.left : ℝ) := by
  simp only [spectralOK, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨hL, ht⟩, ht'⟩, hf⟩, hl⟩ := h
  have ht'' := (Rat.cast_lt (K := ℝ)).mpr ht'
  rw [Rat.cast_div, Rat.cast_natCast, Rat.cast_ofNat] at ht''
  exact ⟨spectral_of_checked r hL (by exact_mod_cast ht) ht'' (positiveU_leaf hf),
    by exact_mod_cast hl⟩

end BoydClean.BelowCert29c
