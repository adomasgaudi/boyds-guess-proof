import Boyd.Check.CircleData

namespace BoydClean.BelowCert.TK

private def forceInt {α : Type} (x : Int) (f : Int → α) : α :=
  match x with
  | .ofNat n => withNat n (fun n => f (.ofNat n))
  | .negSucc n => withNat n (fun n => f (.negSucc n))

def powersFrom (r a : Taylor.Ball) : Nat → List Taylor.Ball
  | 0 => []
  | n + 1 =>
    a :: (let next := Taylor.ballMul a r
          forceInt next.1 fun c => forceInt next.2 fun e => powersFrom r (c, e) n)

def radiusPowers (r : Taylor.Ball) (n : Nat) : List Taylor.Ball :=
  powersFrom r Taylor.ballOne n

def terms (k : Nat) : List Taylor.Ball → List Int → List (Taylor.Ball × Nat)
  | a :: as, c :: cs => (Taylor.ballScale a c, k) :: terms (k + 1) as cs
  | _, _ => []

def harmonicData (powers : List Taylor.Ball) (gs : List Int) : Taylor.FixedPoly :=
  (Taylor.cosinePoly (terms 0 powers gs)).reverse

def weightData (powers : List Taylor.Ball) (ws : BelowCert.Weights) : List (Taylor.FixedPoly × Nat) :=
  ws.map fun (p, w) => ((Taylor.cosinePoly (Taylor.gram (terms 0 powers p))).reverse, w)

def weightsFit (n : Nat) (ws : BelowCert.Weights) : Bool :=
  ws.all fun (p, _) => Nat.ble p.length n

private theorem forceInt_eq {α : Type} (x : Int) (f : Int → α) : forceInt x f = f x := by
  cases x <;> simp [forceInt, withNat_eq]

private theorem terms_eq (r : Taylor.Ball) (k n : Nat) (p : List Int) (h : p.length ≤ n) :
    terms k (powersFrom r (Taylor.ballPow r k) n) p = Taylor.harmonicsTerms r k p := by
  induction p generalizing k n with
  | nil => cases n <;> rfl
  | cons c cs ih =>
    obtain ⟨n, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by simp at h; omega⟩
    simp only [powersFrom, forceInt_eq, terms, Taylor.harmonicsTerms]
    exact congrArg _ (ih (k + 1) n (by simpa using h))

theorem harmonicData_eq (r : Taylor.Ball) (n : Nat) (gs : List Int) (h : gs.length ≤ n) :
    harmonicData (radiusPowers r n) gs = Taylor.harmonicData r gs :=
  congrArg (fun ts => (Taylor.cosinePoly ts).reverse) (terms_eq r 0 n gs h)

theorem weightData_eq (r : Taylor.Ball) (n : Nat) (ws : BelowCert.Weights)
    (h : weightsFit n ws = true) :
    weightData (radiusPowers r n) ws = Taylor.weightData r ws :=
  List.map_congr_left fun ⟨p, w⟩ hp => congrArg (fun ts => ((Taylor.cosinePoly (Taylor.gram ts)).reverse, w))
    (terms_eq r 0 n p (Nat.ble_eq.mp (List.all_eq_true.mp h _ hp)))

end BoydClean.BelowCert.TK
