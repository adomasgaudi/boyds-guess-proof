import BelowCertTKData

/-! Per-polynomial radius data for the TK cap proofs.

`TK.weightData powers ws = TK.weightsVal tws` is reduced one weight at a time, so that
each kernel reduction (and its cache) covers a single Gram polynomial. -/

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
    ∀ j < n + 1, P j := by
  intro j hj
  rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj | rfl
  · exact h j hj
  · exact hn

theorem weightData_of_each (powers : List Taylor.Ball) (ws : BelowCert.Weights)
    (tws : TK.Weights) (n : Nat) (hlen : ws.length = n ∧ tws.length = n)
    (h : ∀ j < n, weightAt powers ws tws j = true) :
    TK.weightData powers ws = TK.weightsVal tws := by
  induction ws generalizing tws n with
  | nil =>
    cases tws with
    | nil => rfl
    | cons q qs => simp at hlen; omega
  | cons pw ps ih =>
    cases tws with
    | nil => simp at hlen; omega
    | cons q qs =>
      obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by simp at hlen; omega⟩
      have h0 : oneWeight powers pw = (q.1.val, q.2) := by
        have := h 0 (Nat.succ_pos m)
        simpa [weightAt] using this
      have hrest : TK.weightData powers ps = TK.weightsVal qs :=
        ih qs m ⟨by simpa using hlen.1, by simpa using hlen.2⟩
          (fun j hj => by simpa [weightAt] using h (j + 1) (Nat.succ_lt_succ hj))
      rcases pw with ⟨p, w⟩
      simp only [TK.weightData, TK.weightsVal, List.map_cons] at hrest ⊢
      rw [← h0]
      exact congrArg _ hrest

#print axioms weightData_of_each

end BoydClean.BelowCert.TK29
