import BelowCertTaylorCompute

namespace BoydClean.BelowCert.Taylor

abbrev Ball := Int × Int

def ballOne : Ball := (unit,0)

def ballAdd (a b : Ball) : Ball := (a.1+b.1,a.2+b.2)

def ballScale (a : Ball) (k : Int) : Ball := (k*a.1,absInt k*a.2)

def ballMul (a b : Ball) : Ball :=
  (a.1*b.1/unit,ceilDiv (a.2*absInt b.1+b.2*absInt a.1+a.2*b.2) unit+6)

def ballPow (a : Ball) : Nat → Ball
  | 0 => ballOne
  | n+1 => ballMul (ballPow a n) a

def polyAdd {A : Type} (add : A → A → A) : List A → List A → List A
  | [], bs => bs
  | as, [] => as
  | a::as, b::bs => add a b :: polyAdd add as bs

def chebPair : Nat → List Int × List Int
  | 0 => ([1], [0,1])
  | n+1 =>
    let (a,b) := chebPair n
    (b, polyAdd (· + ·) (0 :: b.map (2*·)) (a.map (-·)))

def cheb (n : Nat) : List Int := (chebPair n).1

theorem cheb_step (n : Nat) :
    cheb (n+2) = polyAdd (· + ·) (0 :: (cheb (n+1)).map (2*·)) ((cheb n).map (-·)) := by
  unfold cheb
  rw [chebPair, chebPair]

def harmonicsTerms (r : Ball) (k : Nat) : List Int → List (Ball × Nat)
  | [] => []
  | a :: as => (ballScale (ballPow r k) a,k) :: harmonicsTerms r (k+1) as

def gram (ts : List (Ball × Nat)) : List (Ball × Nat) :=
  ts.flatMap fun (a,i) => ts.map fun (b,j) => (ballMul a b,(i-j)+(j-i))

def cosinePoly (ts : List (Ball × Nat)) : FixedPoly :=
  ts.foldr (fun (b,k) ps =>
    let midpoint := (cheb k).map (ballScale (b.1, 0))
    polyAdd ballAdd (polyAdd ballAdd midpoint [(0, b.2)]) ps) []

def harmonicData (r : Ball) (gs : List Int) : FixedPoly :=
  (cosinePoly (harmonicsTerms r 0 gs)).reverse

def normData (r : Ball) (p : List Int) : FixedPoly :=
  (cosinePoly (gram (harmonicsTerms r 0 p))).reverse

def weightData (r : Ball) (ws : List (List Int × Nat)) : List (FixedPoly × Nat) :=
  ws.map fun (p,w) => (normData r p,w)

end BoydClean.BelowCert.Taylor
