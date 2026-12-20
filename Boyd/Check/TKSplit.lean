import Boyd.Check.TKData
import Boyd.Check.CircleSound

namespace BoydClean.BelowCert.TK29

open BoydClean.BelowCert

def oneWeight (powers : List Taylor.Ball) (pw : List Int × Nat) : Taylor.FixedPoly × Nat :=
  ((Taylor.cosinePoly (Taylor.gram (TK.terms 0 powers pw.1))).reverse, pw.2)

def weightAt (powers : List Taylor.Ball) (ws : BelowCert.Weights) (tws : TK.Weights)
    (j : Nat) : Bool :=
  match ws[j]?, tws[j]? with
  | some pw, some q => decide (oneWeight powers pw = (q.1.val, q.2))
  | _, _ => false

theorem forall_lt_zero {P : Nat → Prop} : ∀ j < 0, P j := fun _ h => absurd h (Nat.not_lt_zero _)

theorem forall_lt_succ {P : Nat → Prop} {n : Nat} (h : ∀ j < n, P j) (hn : P n) :
    ∀ j < n + 1, P j := fun j hj => (Nat.lt_succ_iff_lt_or_eq.1 hj).elim (h j) (· ▸ hn)

theorem weightData_of_each (powers : List Taylor.Ball) (ws : BelowCert.Weights)
    (tws : TK.Weights) (n : Nat) (hlen : ws.length = n ∧ tws.length = n)
    (h : ∀ j < n, weightAt powers ws tws j = true) :
    TK.weightData powers ws = TK.weightsVal tws := by
  apply List.ext_getElem (by simp [TK.weightData, TK.weightsVal, hlen])
  intro j h1 h2
  have := h j (by simpa [TK.weightData, hlen] using h1)
  simp only [weightAt, List.getElem?_eq_getElem (by simpa [TK.weightData] using h1),
    List.getElem?_eq_getElem (by simpa [TK.weightsVal] using h2), decide_eq_true_eq] at this
  simp [TK.weightData, TK.weightsVal, ← this, oneWeight]

end BoydClean.BelowCert.TK29
