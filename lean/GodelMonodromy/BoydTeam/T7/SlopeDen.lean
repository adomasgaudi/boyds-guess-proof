/-
T7 (Lean team, AI-written, 13 Dec 2026, unrefereed).  Denominators of a successfully evaluated expression do
not vanish anywhere on the box.

`DenOK v ρ e`: every division `a / b` inside `e`, evaluated at the point `v` (with the let-environment), has
`b ≠ 0`.  `ev_den`: if `ev B E e = some r` (the evaluator only divides by intervals that exclude 0) then
`DenOK v ρv e` for every `v` in the box.  This is what allows a checker to recover γ_n = (I_n − C_n)/Sl_n at the
actual point (m ≥ 4), without a separate side condition.
-/
import GodelMonodromy.BoydTeam.T7.Slope

namespace BoydTeam.T7

open Finset

/-- No denominator of `e` vanishes at `v` (with environment `ρ`). -/
def DenOK (v : ℕ → ℝ) : List ℝ → Ex → Prop
  | _, .var _ => True
  | _, .const _ => True
  | ρ, .add a b => DenOK v ρ a ∧ DenOK v ρ b
  | ρ, .neg a => DenOK v ρ a
  | ρ, .mul a b => DenOK v ρ a ∧ DenOK v ρ b
  | ρ, .div a b => DenOK v ρ a ∧ DenOK v ρ b ∧ b.eval v ρ ≠ 0
  | _, .bv _ => True
  | ρ, .lett a b => DenOK v ρ a ∧ DenOK v (a.eval v ρ :: ρ) b

theorem ev_den (B : Box) (v : ℕ → ℝ) (hv : InBox B v) (N : ℕ) (hN : B.length ≤ N) :
    ∀ (e : Ex) (E : List Res) (ρv ρc : List ℝ) (r : Res), EnvOK B v N E ρv ρc → ev B E e = some r →
      DenOK v ρv e := by
  intro e
  induction e with
  | var i => intros; trivial
  | const q => intros; trivial
  | add a b iha ihb =>
    intro E ρv ρc r hE hr
    simp only [ev] at hr
    rcases ha : ev B E a with _ | ra <;> rcases hb : ev B E b with _ | rb <;> rw [ha, hb] at hr <;>
      simp only [reduceCtorEq] at hr
    exact ⟨iha E ρv ρc ra hE ha, ihb E ρv ρc rb hE hb⟩
  | neg a iha =>
    intro E ρv ρc r hE hr
    simp only [ev] at hr
    rcases ha : ev B E a with _ | ra <;> rw [ha] at hr <;> simp only [reduceCtorEq] at hr
    exact iha E ρv ρc ra hE ha
  | mul a b iha ihb =>
    intro E ρv ρc r hE hr
    simp only [ev] at hr
    rcases ha : ev B E a with _ | ra <;> rcases hb : ev B E b with _ | rb <;> rw [ha, hb] at hr <;>
      simp only [reduceCtorEq] at hr
    exact ⟨iha E ρv ρc ra hE ha, ihb E ρv ρc rb hE hb⟩
  | div a b iha ihb =>
    intro E ρv ρc r hE hr
    simp only [ev] at hr
    rcases ha : ev B E a with _ | ra <;> rcases hb : ev B E b with _ | rb <;> rw [ha, hb] at hr <;>
      simp only [reduceCtorEq] at hr
    split_ifs at hr with hnz
    simp only [Bool.and_eq_true] at hnz
    have hrep := ev_sound B v hv N hN b E ρv ρc rb hE hb
    exact ⟨iha E ρv ρc ra hE ha, ihb E ρv ρc rb hE hb, Itv.nz_ne hnz.1 hrep.1⟩
  | bv k => intros; trivial
  | lett a b iha ihb =>
    intro E ρv ρc r hE hr
    simp only [ev] at hr
    rcases ha : ev B E a with _ | ra <;> rw [ha] at hr <;> simp only [reduceCtorEq] at hr
    have hrep := ev_sound B v hv N hN a E ρv ρc ra hE ha
    exact ⟨iha E ρv ρc ra hE ha, ihb (ra :: E) (a.eval v ρv :: ρv) (a.eval (ctr B) ρc :: ρc) r ⟨hrep, hE⟩ hr⟩

/-- Top level: `ev B [] e = some r` ⟹ no denominator vanishes at any `v` of the box. -/
theorem ev_den_top {B : Box} {e : Ex} {r : Res} (h : ev B [] e = some r) {v : ℕ → ℝ} (hv : InBox B v) :
    DenOK v [] e :=
  ev_den B v hv B.length le_rfl e [] [] [] r trivial h

/-- `ub B e = some u` ⟹ no denominator of `e` vanishes on the box. -/
theorem ub_den {B : Box} {e : Ex} {u : ℤ} (h : ub B e = some u) {v : ℕ → ℝ} (hv : InBox B v) :
    DenOK v [] e := by
  unfold ub at h
  rcases hr : ev B [] e with _ | r <;> rw [hr] at h <;> simp only [reduceCtorEq] at h
  exact ev_den_top hr hv

end BoydTeam.T7
