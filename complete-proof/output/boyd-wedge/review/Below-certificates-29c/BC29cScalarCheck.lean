import Lean
import BelowCertInward
import BelowCertBridge

/-! Adaptive bisection for one-variable interval checks, the numeric row copy used
by `native_decide`, and the scalar and head certificates of a row. -/

namespace BoydClean.BelowCert29c

open BoydClean.Below BoydClean.BelowCert Nine.CircleGrid Lean Elab Term Meta

/-- `numeric% row` is the row's literal with the auxiliary polynomials erased,
so it compiles. Every use is checked by `rfl` against `{row with auxiliary := []}`. -/
elab "numeric% " id:ident : term => do
  let c ← realizeGlobalConstNoOverloadWithInfo id
  let some (.defnInfo d) := (← getEnv).find? c | throwError "{c} is not a definition"
  let v := d.value.consumeMData
  unless v.isAppOfArity ``Row.mk 16 do throwError "{c} is not a Row literal"
  return mkAppN v.getAppFn (v.getAppArgs.set! 15 (mkApp (mkConst ``List.nil [0]) (mkConst ``Auxiliary)))

def mid (l r : ℚ) : ℚ := (l + r) / 2
def c : ℚ := 421807 / 1000000

theorem c_cast : (c : ℝ) = C := by norm_num [c, BoydNine.C]

/-- Try the whole interval, otherwise bisect, to depth `n`. -/
def autoU (f : Formula) : ℕ → ℚ → ℚ → Bool
  | 0, l, r => f.positive (qspan l r) (qbox 0)
  | n + 1, l, r => f.positive (qspan l r) (qbox 0) || (autoU f n l (mid l r) && autoU f n (mid l r) r)

def autoY (f : Formula) : ℕ → ℚ → ℚ → Bool
  | 0, l, r => f.positive (qbox 0) (qspan l r)
  | n + 1, l, r => f.positive (qbox 0) (qspan l r) || (autoY f n l (mid l r) && autoY f n (mid l r) r)

theorem autoU_sound {f : Formula} : ∀ {n : ℕ} {l r : ℚ}, autoU f n l r = true → PositiveU f l r
  | 0, _, _, h => positiveU_leaf h
  | n + 1, _, _, h => by
    simp only [autoU, Bool.or_eq_true, Bool.and_eq_true] at h
    rcases h with h | ⟨h₁, h₂⟩
    · exact positiveU_leaf h
    · exact positiveU_split (autoU_sound h₁) (autoU_sound h₂)

theorem autoY_sound {f : Formula} : ∀ {n : ℕ} {l r : ℚ}, autoY f n l r = true → PositiveY f l r
  | 0, _, _, h => positiveY_leaf h
  | n + 1, _, _, h => by
    simp only [autoY, Bool.or_eq_true, Bool.and_eq_true] at h
    rcases h with h | ⟨h₁, h₂⟩
    · exact positiveY_leaf h
    · exact positiveY_split (autoY_sound h₁) (autoY_sound h₂)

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

/-- Bisection depths: head, then the endpoint checks in the ratio. -/
def scalarOK (r : Row) (ws : Weights) : Bool :=
  spectralOK r && decide (r.upper < (r.width : ℚ) / 2) && decide (1/8 < r.head) &&
    decide (0 ≤ r.carlson) && decide (r.carlson < 1) && autoY (headGapF r) 24 0 (1/2) &&
    decide (r.tilt < 4 * c) && ws.all (fun p => decide (0 < p.2)) && decide (r.F ≤ r.B) &&
    autoU (ellF r) 18 r.left r.upper && autoU (xPriceF r) 18 r.left r.upper &&
    autoU (marginF r false) 18 r.left r.upper && autoU (marginF r true) 18 r.left r.upper

theorem scalar_of_check (r : Row) (ws : Weights) (hw : r.auxiliary = auxData ws) (n : Row)
    (hn : {r with auxiliary := []} = n) (h : scalarOK n ws = true) : ScalarCertificates r := by
  subst hn
  simp only [scalarOK, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true] at h
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨hs, hu⟩, hq⟩, hc⟩, hc'⟩, hhead⟩, ho⟩, hws⟩, hB⟩, he⟩, hx⟩, hm₁⟩, hm₂⟩ := h
  obtain ⟨hsp, hl⟩ := spectral_of_ok hs
  have hu' := (Rat.cast_lt (K := ℝ)).mpr hu
  rw [Rat.cast_div, Rat.cast_natCast, Rat.cast_ofNat] at hu'
  have hq' := (Rat.cast_lt (K := ℝ)).mpr hq
  rw [Rat.cast_div, Rat.cast_one, Rat.cast_ofNat] at hq'
  have hh : HeadCertificate r := head_of_positive r hl hu' hq' (by exact_mod_cast hc)
    (by exact_mod_cast hc') (autoY_sound hhead)
  refine scalar_of_positive r hsp hh ?_ ?_ (by exact_mod_cast hB) (autoU_sound he) (autoU_sound hx)
    (autoU_sound hm₁) (autoU_sound hm₂)
  · rw [← c_cast]; exact_mod_cast ho
  · intro q hq
    rw [hw, auxData, List.mem_map] at hq
    obtain ⟨p, hp, rfl⟩ := hq
    have := hws p hp
    exact div_pos (by exact_mod_cast this) (by norm_num)

end BoydClean.BelowCert29c
