import GodelMonodromy.BoydClean.LowTrace.Dot

namespace BoydClean.LowTrace

structure Params where
  d : ℕ
  p : ℕ
  q : ℕ
  m : ℕ

def Params.a (c : Params) (i : ℕ) : ℤ := ↑(c.q^(c.d-i)*c.p^(c.d+i))
def Params.b (c : Params) (i : ℕ) : ℤ := ↑(c.q^i*c.p^(2*c.d-i))
def Params.w (c : Params) (i : ℕ) : ℤ := ↑(10^8*c.q^(4*i)/(i*c.p^(4*i)) : ℕ)
def Params.limit (c : Params) : ℤ := ↑(2*c.d^2*10^8*(c.p-c.q)/c.q : ℕ)

/-- Reversed coefficient prefixes. The two scaled prefixes include the constant. -/
structure State where
  vs : List ℤ
  ts : List ℤ
  a : List ℤ
  b : List ℤ
  rem : ℤ

def start (c : Params) : State :=
  ⟨[], [], [c.a 0], [c.b 0], c.limit⟩

def trace (n : ℕ) (s : State) (v : ℤ) : ℤ :=
  -(n : ℤ) * v - dot s.vs s.ts.reverse

def advance (c : Params) (n : ℕ) (s : State) (v u : ℤ) : State :=
  let t := trace n s v
  ⟨v :: s.vs, t :: s.ts, c.a n * u :: s.a, c.b n * v :: s.b, s.rem - c.w n * t ^ 2⟩

/-- A violating convolution test excludes a whole ray of numerator coefficients. -/
def cut (c : Params) (n : ℕ) (s : State) (v u : ℤ) (upper : Bool) (x : List ℤ) : Bool :=
  match x with
  | [] => false
  | z :: zs =>
    let A := c.a n * u :: s.a
    let B := c.b n * v :: s.b
    decide (0 ≤ c.a n * z) &&
    (if upper then decide (0 ≤ dot A (z :: zs)) else decide (dot A (z :: zs) ≤ 0)) &&
    decide (ss B (z :: zs) < ss A (z :: zs))

def each {α : Type} (f : ℤ → α → Bool) : ℤ → List α → Bool
  | _, [] => true
  | l, x :: xs => f l x && each f (l+1) xs

inductive Tree where
  | node (lo : ℤ) (rows : List (ℤ × List ℤ × List ℤ × List Tree))

def allowed (c : Params) (n : ℕ) (s : State) (v u : ℤ) : Bool :=
  (decide (n ≠ c.m) || decide (u ≠ v)) &&
  (decide (2*n < c.d) || decide (n = c.d) ||
    let j := (v :: s.vs)[n - (c.d-n)]?.getD 0
    decide (u = j) || decide (u = -j))

def row (c : Params) (n : ℕ) (s : State) (next : State → Tree → Bool)
    (v : ℤ) (r : ℤ × List ℤ × List ℤ × List Tree) : Bool :=
  if n < c.m then
    match r.2.2.2 with
    | [t] => next (advance c n s v v) t
    | _ => false
  else
    cut c n s v (r.1-1) false r.2.1 &&
    cut c n s v (r.1+r.2.2.2.length) true r.2.2.1 &&
    each (fun u t => !allowed c n s v u || next (advance c n s v u) t) r.1 r.2.2.2

def check (c : Params) : ℕ → ℕ → State → Tree → Bool
  | 0, _, _, _ => false
  | fuel+1, n, s, .node l rows =>
    let t := trace n s (l-1)
    let w := trace n s (l+rows.length)
    decide (n ≤ c.d) &&
    decide (0 ≤ t) && decide (s.rem < c.w n * t ^ 2) &&
    decide (w ≤ 0) && decide (s.rem < c.w n * w ^ 2) &&
    each (row c n s (check c fuel (n+1))) l rows

def valid (c : Params) (t : Tree) : Bool :=
  decide (0 < c.q) && decide (c.q < c.p) &&
  decide (23248*c.q^(2*c.d) ≤ 10000*c.p^(2*c.d)) && check c 12 1 (start c) t

end BoydClean.LowTrace

namespace BoydClean.LowTrace
def World (c : Params) : Prop :=
  ∃ (st : ℕ → State) (v u : ℕ → ℤ), st 1 = start c ∧
    ∀ n : ℕ, 1 ≤ n → n ≤ c.d →
      (n < c.m → u n = v n) ∧ allowed c n (st n) (v n) (u n) = true ∧
      c.w n * trace n (st n) (v n) ^ 2 ≤ (st n).rem ∧
      (∀ x : List ℤ, ss (c.a n * u n :: (st n).a) x ≤ ss (c.b n * v n :: (st n).b) x) ∧
      st (n+1) = advance c n (st n) (v n) (u n)
end BoydClean.LowTrace
