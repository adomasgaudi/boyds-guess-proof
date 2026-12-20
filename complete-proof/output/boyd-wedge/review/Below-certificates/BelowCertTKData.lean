import BelowCertTKSound

namespace BoydClean.BelowCert.TK

set_option maxHeartbeats 0

private def forceInt {α : Type} (x : Int) (f : Int → α) : α :=
  match x with
  | .ofNat n => withNat n (fun n => f (.ofNat n))
  | .negSucc n => withNat n (fun n => f (.negSucc n))

@[simp] private theorem forceInt_eq {α : Type} (x : Int) (f : Int → α) :
    forceInt x f = f x := by cases x <;> simp [forceInt]

def powersFrom (r a : Taylor.Ball) : Nat → List Taylor.Ball
  | 0 => []
  | n+1 =>
    a :: (let next := Taylor.ballMul a r
          forceInt next.1 fun c => forceInt next.2 fun e => powersFrom r (c,e) n)

def radiusPowers (r : Taylor.Ball) (n : Nat) : List Taylor.Ball :=
  powersFrom r Taylor.ballOne n

/-- All auxiliary polynomials and the harmonic polynomial read the same radius powers. -/
def terms (k : Nat) : List Taylor.Ball → List Int → List (Taylor.Ball × Nat)
  | a :: as, c :: cs => (Taylor.ballScale a c,k) :: terms (k+1) as cs
  | _, _ => []

private theorem terms_eq (r : Taylor.Ball) (k n : Nat) (p : List Int) (h : p.length ≤ n) :
    terms k (powersFrom r (Taylor.ballPow r k) n) p = Taylor.harmonicsTerms r k p := by
  induction p generalizing k n with
  | nil => cases n <;> simp [terms, Taylor.harmonicsTerms]
  | cons c cs ih =>
    cases n with
    | zero => simp at h
    | succ n =>
      have hn : cs.length ≤ n := by simpa using h
      simp only [powersFrom, forceInt_eq, Prod.eta, terms, Taylor.harmonicsTerms]
      exact congrArg ((Taylor.ballScale (Taylor.ballPow r k) c,k) :: ·) (ih (k+1) n hn)

def harmonicData (powers : List Taylor.Ball) (gs : List Int) : Taylor.FixedPoly :=
  (Taylor.cosinePoly (terms 0 powers gs)).reverse

def weightData (powers : List Taylor.Ball) (ws : BelowCert.Weights) : List (Taylor.FixedPoly × Nat) :=
  ws.map fun (p,w) => ((Taylor.cosinePoly (Taylor.gram (terms 0 powers p))).reverse,w)

theorem harmonicData_eq (r : Taylor.Ball) (n : Nat) (gs : List Int) (h : gs.length ≤ n) :
    harmonicData (radiusPowers r n) gs = Taylor.harmonicData r gs := by
  unfold harmonicData radiusPowers Taylor.harmonicData
  exact congrArg (fun ts => (Taylor.cosinePoly ts).reverse) (terms_eq r 0 n gs h)

def weightsFit (n : Nat) (ws : BelowCert.Weights) : Bool :=
  ws.all fun (p,_) => Nat.ble p.length n

theorem weightData_eq (r : Taylor.Ball) (n : Nat) (ws : BelowCert.Weights)
    (h : weightsFit n ws = true) :
    weightData (radiusPowers r n) ws = Taylor.weightData r ws := by
  unfold weightData radiusPowers Taylor.weightData
  apply List.map_congr_left
  intro pw hp
  rcases pw with ⟨p,w⟩
  have hn := Nat.ble_eq.mp (List.all_eq_true.mp h (p,w) hp)
  simp only [Taylor.normData]
  exact congrArg (fun ts => ((Taylor.cosinePoly (Taylor.gram ts)).reverse,w)) (terms_eq r 0 n p hn)

end BoydClean.BelowCert.TK

#print axioms BoydClean.BelowCert.TK.harmonicData_eq
#print axioms BoydClean.BelowCert.TK.weightData_eq

