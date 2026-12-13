import GodelMonodromy.BoydTeam.T5.Rho

/-!
# T5 / EnumDefs: the exact search, written in Lean (computable definitions only)

AI-written (Lean team member T5, 12 Dec 2026), unrefereed.

A Lean transcription of `rigor_search.js` (same tree, same exact test, integer arithmetic only),
for evaluation by the Lean kernel (`decide +kernel`).  The test vector `U` comes from a
fixed-point Levinson recursion (`levPred`); as in the program, the choice of `U` only affects the
strength of the pruning, never its soundness (the soundness proof in `T5/Enum.lean` works for
every integer `U` with `U₀ ≠ 0`).  The survivors are tagged by `mkTag` (cyclotomic polynomials
computed by exact division, family members) and the tags are checked by `CertOK`.

Conventions: `A = [a₁, …, a_{k-1}]` is the prefix of `P = x^d + a₁ x^{d-1} + ⋯ + a_d`;
`S = [s₀, …, s_{m-1}]` are the power sums; `ρ = p / 2^B`.
-/

namespace BoydTeam.T5

/-- `Σ_{i<n} f i` by structural recursion (kernel-friendly). -/
def rsum : ℕ → (ℕ → ℤ) → ℤ
  | 0, _ => 0
  | n + 1, f => rsum n f + f n

/-- `a_j` from the prefix list (`a₀ = 1`, `a_j = 0` beyond the list). -/
def aOf (A : List ℤ) (j : ℕ) : ℤ := if j = 0 then 1 else A.getD (j - 1) 0

/-- Newton's recursion, next term: with `S = [s₀, …, s_{k-1}]`,
`s_k = -k a_k - Σ_{j=1}^{k-1} a_j s_{k-j}`. -/
def newtonNext (A S : List ℤ) : ℤ :=
  -(S.length : ℤ) * aOf A S.length
    - rsum S.length (fun j => if j = 0 then 0 else aOf A j * S.getD (S.length - j) 0)

/-- `[s₀, …, s_n]`, `s₀ = d`. -/
def newtonList (A : List ℤ) (d : ℕ) : ℕ → List ℤ
  | 0 => [(d : ℤ)]
  | n + 1 => newtonList A d n ++ [newtonNext A (newtonList A d n)]

/-- `p^e 2^{B(m-e)}` (`= ρ^e 2^{Bm}`). -/
def wt (p B m e : ℕ) : ℤ := ((p ^ e * 2 ^ (B * (m - e)) : ℕ) : ℤ)

/-- `|i - j|` (same as `BoydEngine.Toeplitz.nd`). -/
def ndd (i j : ℕ) : ℕ := (i - j) + (j - i)

/-- `Q_U · 2^{Bm} = Σ_{i,j<m} U_i U_j s_{|i-j|} ρ^{|i-j|} 2^{Bm}`. -/
def qv (p B m : ℕ) (U S : List ℤ) : ℤ :=
  rsum m fun i => rsum m fun j =>
    U.getD i 0 * U.getD j 0 * S.getD (ndd i j) 0 * wt p B m (ndd i j)

/-- `REST_U · 2^{Bm}`: the terms `(i, j) ≠ (0, 0)` of `Σ_{i,j<m} U_i U_j c_{|m-i-j|} 2^{Bm}`. -/
def dv (p B m : ℕ) (U S : List ℤ) : ℤ :=
  rsum m fun i => rsum m fun j =>
    if i + j = 0 then 0 else
      U.getD i 0 * U.getD j 0 * S.getD (ndd m (i + j)) 0 * wt p B m (ndd m (i + j))

/-- Fast form of `qv` (proved equal in `T5/Enum.lean`): the autocorrelation of `U` is the
convolution `U * reverse U`. -/
def qvF (p B m : ℕ) (U S : List ℤ) : ℤ :=
  let cv := lmul U U.reverse
  rsum (2 * m) fun q => cv.getD q 0 * (S.getD (ndd q (m - 1)) 0 * wt p B m (ndd q (m - 1)))

/-- Fast form of `dv`: the convolution `U * U`. -/
def dvF (p B m : ℕ) (U S : List ℤ) : ℤ :=
  let cv := lmul U U
  rsum (2 * m) fun q => if q = 0 then 0 else cv.getD q 0 * (S.getD (ndd m q) 0 * wt p B m (ndd m q))

/-- `[lo, lo+1, …, hi]`. -/
def candRange (lo hi : ℤ) : List ℤ := (List.range (hi - lo + 1).toNat).map (fun i : ℕ => lo + (i : ℤ))

/-! ## The test vector: fixed-point Levinson (heuristic only) -/

/-- Fixed-point scale of the heuristic. -/
def fsc : ℤ := 16777216

/-- `t_k ≈ s_k ρ^k / d` in fixed point (`t₀` slightly regularised). -/
def tfix (p B d : ℕ) (S : List ℤ) (k : ℕ) : ℤ :=
  if k = 0 then fsc + fsc / 10000
  else S.getD k 0 * ((p ^ k : ℕ) : ℤ) * fsc / ((2 ^ (B * k) * max d 1 : ℕ) : ℤ)

/-- One Levinson step of order `n` on `(φ₁…φ_{n-1}, E)`; `tl = [t₀, t₁, …]`. -/
def levStep (tl : List ℤ) (st : List ℤ × ℤ) (n : ℕ) : List ℤ × ℤ :=
  let phi := st.1
  let E := st.2
  let acc := (List.zipWith (fun x y => x * y / fsc) phi (tl.take n).reverse).sum
  let kap0 := (tl.getD n 0 - acc) * fsc / E
  let cap := fsc - 16
  let kap := max (-cap) (min cap kap0)
  let phi' := List.zipWith (fun x y => x - kap * y / fsc) phi phi.reverse ++ [kap]
  let E' := max (fsc / 32768) (E * (fsc * fsc - kap * kap) / (fsc * fsc))
  (phi', E')

/-- The test vector `U = (fsc, -φ₁, …, -φ_{m-1})` of the order `m-1` predictor (length `m`). -/
def levPred (p B d m : ℕ) (S : List ℤ) : List ℤ :=
  let tl := (List.range m).map (tfix p B d S)
  let st := (List.range' 1 (m - 1)).foldl (levStep tl) ([], tl.getD 0 0)
  fsc :: (List.range (m - 1)).map (fun j => -(st.1.getD j 0))

/-- `U` with `U₀ ≠ 0` forced (`U₀ := 1` if the heuristic returned `0`). -/
def fixU (U : List ℤ) : List ℤ := if U.getD 0 0 = 0 then 1 :: U.tail else U

/-! ## Tags, computed (unverified; `CertOK` checks them) -/

/-- Division of high-to-low lists by a monic high-to-low divisor `b` (quotient high-to-low). -/
def subScaled : List ℤ → List ℤ → ℤ → List ℤ
  | xs, [], _ => xs
  | [], _, _ => []
  | x :: xs, y :: ys, c => (x - c * y) :: subScaled xs ys c

def divHL (b : List ℤ) : ℕ → List ℤ → List ℤ
  | 0, _ => []
  | n + 1, [] => []
  | n + 1, c :: rest =>
    if rest.length + 1 < b.length then [] else c :: divHL b n (subScaled rest b.tail c)

/-- Quotient of low-to-high `a` by monic low-to-high `b`. -/
def pquo (a b : List ℤ) : List ℤ := (divHL b.reverse a.length a.reverse).reverse

/-- `Φ_1, …, Φ_N` as low-to-high lists (computed by exact division). -/
def cycloTable : ℕ → List (List ℤ)
  | 0 => []
  | N + 1 =>
    let T := cycloTable N
    let n := N + 1
    let prod := ((List.range N).filter (fun m => n % (m + 1) = 0)).foldl
      (fun acc m => lmul acc (T.getD m [1])) [1]
    T ++ [pquo (xpowSubOne n) prod]

/-- Candidate proper factors: cyclotomic polynomials and family members of lower degree. -/
def factorTable (nMax d : ℕ) : List (List ℤ) :=
  cycloTable nMax ++ ((List.range' 1 (d / 3)).flatMap (fun k => [famList k true, famList k false]))

def tryCyc (d : ℕ) (e : List ℤ) (T : List (List ℤ)) : Option Tag :=
  ((List.range T.length).find? (fun i => T.getD i [] == e)).map
    (fun i => Tag.cyc (i + 1) (pquo (xpowSubOne (i + 1)) e))

def trySplit (e : List ℤ) (T : List (List ℤ)) : Option Tag :=
  (T.find? (fun t => decide (1 < t.length) && decide (t.length < e.length) &&
    (lmul t (pquo e t) == e))).map (fun t => Tag.split t (pquo e t))

/-- A tag for the survivor `e` (or a failing dummy tag). -/
def mkTag (nMax d : ℕ) (e : List ℤ) : Tag :=
  if d % 3 = 0 ∧ e = famList (d / 3) true then Tag.fam (d / 3) true
  else if d % 3 = 0 ∧ e = famList (d / 3) false then Tag.fam (d / 3) false
  else match tryCyc d e (cycloTable nMax) with
    | some t => t
    | none => (trySplit e (factorTable nMax d)).getD (Tag.fam 0 true)

/-! ## The tree -/

/-- The values of `a_k` kept at a node of level `k ≤ d` with prefix `A` (length `k - 1`). -/
def nodeRange (d p B k : ℕ) (A : List ℤ) : List ℤ :=
  let S := newtonList A d (k - 1)
  let T := rsum k (fun j => if j = 0 then 0 else aOf A j * S.getD (k - j) 0)
  let U := fixU (levPred p B d k S)
  let Q := qvF p B k U S
  let D := dvF p B k U S
  let mn := U.getD 0 0 * U.getD 0 0 * ((p ^ k : ℕ) : ℤ)
  if Q < 0 then [] else
    if k = d then [-1, 1] else
      let xlo := -((Q + D) / mn)
      let xhi := (Q - D) / mn
      let alo := -((xhi + T) / k)
      let ahi := (-xlo - T) / k
      candRange (if k = 1 then max alo 0 else alo) ahi

/-- The exact test at index `m > d` on the leaf `A` (`a_m = 0`). -/
def leafTest (d p B : ℕ) (S : List ℤ) (m : ℕ) : Bool :=
  let sm := S.getD m 0
  let U := fixU (levPred p B d m S)
  let Q := qvF p B m U S
  let D := dvF p B m U S + U.getD 0 0 * U.getD 0 0 * ((p ^ m : ℕ) : ℤ) * sm
  decide (0 ≤ Q) && decide (D ≤ Q) && decide (-Q ≤ D)

/-- The leaf tests for `m = d+1, …, K`. -/
def leafOK (d p B K : ℕ) (A : List ℤ) : Bool :=
  let S := newtonList A d K
  (List.range' (d + 1) (K - d)).all (leafTest d p B S)

/-- The coefficient vector `[a_d, …, a₁, 1]` (= `[P₀, …, P_d]`) of a leaf. -/
def candOf (d : ℕ) (A : List ℤ) : List ℤ := (List.range (d + 1)).map (fun i => aOf A (d - i))

/-- A leaf is kept if its tag already checks (then the leaf tests are skipped: the tag is all the
classification needs), or if it passes the leaf tests. -/
def keepLeaf (d p B K nMax : ℕ) (A : List ℤ) : Bool :=
  checkTag d (candOf d A) (mkTag nMax d (candOf d A)) || leafOK d p B K A

/-- The search tree below level `k` with prefix `A`; `f` = number of levels left. -/
def enumT (d p B K nMax : ℕ) : ℕ → ℕ → List ℤ → List (List ℤ)
  | 0, _, A => if keepLeaf d p B K nMax A then [A] else []
  | f + 1, k, A => (nodeRange d p B k A).flatMap (fun a => enumT d p B K nMax f (k + 1) (A ++ [a]))

/-- All survivors in degree `d`. -/
def survivors (d p B K nMax : ℕ) : List (List ℤ) := (enumT d p B K nMax d 1 []).map (candOf d)


/-- **The whole computation for degree `d`**: search, tags, and the tag check. -/
def searchCheck (d p B K nMax : ℕ) : Bool :=
  CertOK d ((survivors d p B K nMax).map (fun e => (e, mkTag nMax d e)))

end BoydTeam.T5
