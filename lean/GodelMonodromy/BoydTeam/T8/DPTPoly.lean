import GodelMonodromy.BoydTeam.T8.DPSchur

/-!
# T8 / DPTree: integer polynomials for kernel computation

AI-only (subagent of Lean team member T8, 13 Dec 2026), unrefereed.  New file, edits nothing.

Polynomials with integer coefficients are lists `[p₀, p₁, …]` (lowest degree first), evaluated at a real
number by Horner's rule (`peval`).  All operations are plain structural recursions on lists of integers,
so the Lean kernel can evaluate them (`decide +kernel`); each one has an evaluation lemma.

Sign test on an interval.  `CI` is an interval `[a/2^e, b/2^e]`.  `subst a w s p` is the polynomial
`R(t) = s^{len p} · p((a + w t)/s)` (exact Taylor substitution, integer coefficients).  For `t ∈ [0,1]`,
`R(t) ≥ R₀ + Σ_{i≥1} min(Rᵢ, 0)` (`lbd`).  Hence `nonneg I p = true` proves `p(c) ≥ 0` on `I`.
-/

namespace BoydTeam.T8.DPT

/-! ## Polynomial operations -/

def addP : List ℤ → List ℤ → List ℤ
  | [], q => q
  | a :: p, [] => a :: p
  | a :: p, b :: q => (a + b) :: addP p q

def smulP (k : ℤ) : List ℤ → List ℤ
  | [] => []
  | a :: p => (k * a) :: smulP k p

def mulP : List ℤ → List ℤ → List ℤ
  | [], _ => []
  | a :: p, q => addP (smulP a q) (0 :: mulP p q)

def subP (p q : List ℤ) : List ℤ := addP p (smulP (-1) q)

def isZ : List ℤ → Bool
  | [] => true
  | a :: p => (a == 0) && isZ p

def trim (p : List ℤ) : List ℤ := (p.reverse.dropWhile (· == 0)).reverse

/-- Long division (a guess; its result is always re-checked by multiplication). -/
def pdivGo (b : List ℤ) (lb : ℤ) : ℕ → List ℤ → List ℤ → List ℤ
  | 0, _, acc => acc
  | f + 1, a, acc =>
    let a := trim a
    if a.length < b.length then acc else
    let t := List.replicate (a.length - b.length) 0 ++ [a.getLastD 0 / lb]
    pdivGo b lb f (subP a (mulP t b)) (addP acc t)

def pdivG (a b : List ℤ) : List ℤ :=
  let b := trim b
  pdivGo b (b.getLastD 1) (a.length + 1) a []

/-- `q` is an exact quotient `a = q b`. -/
def divOK (a b q : List ℤ) : Bool := isZ (subP (mulP q b) a)

/-! ## Evaluation -/

noncomputable def peval : List ℤ → ℝ → ℝ
  | [], _ => 0
  | a :: p, x => (a : ℝ) + x * peval p x

@[simp] theorem peval_nil (x : ℝ) : peval [] x = 0 := rfl
@[simp] theorem peval_cons (a : ℤ) (p : List ℤ) (x : ℝ) : peval (a :: p) x = a + x * peval p x := rfl

theorem peval_addP : ∀ (p q : List ℤ) (x : ℝ), peval (addP p q) x = peval p x + peval q x
  | [], q, x => by simp [addP]
  | a :: p, [], x => by simp [addP]
  | a :: p, b :: q, x => by simp only [addP, peval_cons, peval_addP p q x]; push_cast; ring

theorem peval_smulP (k : ℤ) : ∀ (p : List ℤ) (x : ℝ), peval (smulP k p) x = k * peval p x
  | [], x => by simp [smulP]
  | a :: p, x => by simp only [smulP, peval_cons, peval_smulP k p x]; push_cast; ring

theorem peval_mulP : ∀ (p q : List ℤ) (x : ℝ), peval (mulP p q) x = peval p x * peval q x
  | [], q, x => by simp [mulP]
  | a :: p, q, x => by
    simp only [mulP, peval_addP, peval_smulP, peval_cons, peval_mulP p q x]; push_cast; ring

theorem peval_subP (p q : List ℤ) (x : ℝ) : peval (subP p q) x = peval p x - peval q x := by
  simp only [subP, peval_addP, peval_smulP]; push_cast; ring

theorem peval_isZ : ∀ (p : List ℤ), isZ p = true → ∀ x : ℝ, peval p x = 0
  | [], _, x => rfl
  | a :: p, h, x => by
    simp only [isZ, Bool.and_eq_true, beq_iff_eq] at h
    simp [h.1, peval_isZ p h.2 x]

theorem divOK_eval {a b q : List ℤ} (h : divOK a b q = true) (x : ℝ) :
    peval q x * peval b x = peval a x := by
  have := peval_isZ _ h x
  rw [peval_subP, peval_mulP] at this
  linarith

/-! ## Taylor substitution and the sign test -/

/-- `subst a w s p = s^{len p} · p((a + w t)/s)` as a polynomial in `t`. -/
def subst (a w s : ℤ) : List ℤ → List ℤ
  | [] => []
  | p0 :: p => addP [p0 * s ^ (p.length + 1)] (mulP [a, w] (subst a w s p))

theorem peval_subst (a w s : ℤ) (hs : (s : ℝ) ≠ 0) (t : ℝ) :
    ∀ p : List ℤ, peval (subst a w s p) t = (s : ℝ) ^ p.length * peval p ((a + w * t) / s)
  | [] => by simp [subst]
  | p0 :: p => by
    simp only [subst, peval_addP, peval_mulP, peval_cons, peval_nil, peval_subst a w s hs t p,
      List.length_cons]
    push_cast
    field_simp
    ring

def negPart : List ℤ → ℤ
  | [] => 0
  | r :: R => min r 0 + negPart R

/-- Lower bound of a polynomial on `[0, 1]`. -/
def lbd : List ℤ → ℤ
  | [] => 0
  | r :: R => r + negPart R

theorem negPart_le : ∀ (R : List ℤ) (t : ℝ), 0 ≤ t → t ≤ 1 → ((negPart R : ℤ) : ℝ) ≤ peval R t
  | [], t, _, _ => by simp [negPart]
  | r :: R, t, h0, h1 => by
    have ih := negPart_le R t h0 h1
    have hn : ((negPart R : ℤ) : ℝ) ≤ 0 := by
      have : negPart R ≤ 0 := by
        clear ih
        induction R with
        | nil => simp [negPart]
        | cons r' R' ih' => simp only [negPart]; have := min_le_right r' 0; omega
      exact_mod_cast this
    have hm : min (r : ℝ) 0 ≤ r := min_le_left _ _
    simp only [negPart, peval_cons]
    push_cast
    have : (negPart R : ℝ) ≤ t * peval R t := by
      rcases le_total 0 (peval R t) with h | h
      · nlinarith
      · nlinarith
    linarith

theorem lbd_le (R : List ℤ) (t : ℝ) (h0 : 0 ≤ t) (h1 : t ≤ 1) : ((lbd R : ℤ) : ℝ) ≤ peval R t := by
  cases R with
  | nil => simp [lbd]
  | cons r R =>
    simp only [lbd, peval_cons]; push_cast
    have := negPart_le R t h0 h1
    have hn : ((negPart R : ℤ) : ℝ) ≤ 0 := by
      have : negPart R ≤ 0 := by
        clear this
        induction R with
        | nil => simp [negPart]
        | cons r' R' ih' => simp only [negPart]; have := min_le_right r' 0; omega
      exact_mod_cast this
    have : (negPart R : ℝ) ≤ t * peval R t := by
      rcases le_total 0 (peval R t) with h | h
      · nlinarith
      · nlinarith
    linarith

/-- The interval `[a / 2^e, b / 2^e]`. -/
structure CI where
  a : ℤ
  b : ℤ
  e : ℕ
deriving Repr

noncomputable def CI.lo (I : CI) : ℝ := (I.a : ℝ) / (2 : ℝ) ^ I.e
noncomputable def CI.hi (I : CI) : ℝ := (I.b : ℝ) / (2 : ℝ) ^ I.e

/-- Kernel test: `p ≥ 0` on `I`. -/
def nonneg (I : CI) (p : List ℤ) : Bool :=
  decide (I.a < I.b) && decide (0 ≤ lbd (subst I.a (I.b - I.a) ((2 : ℤ) ^ I.e) p))

def nonpos (I : CI) (p : List ℤ) : Bool := nonneg I (smulP (-1) p)

theorem nonneg_sound {I : CI} {p : List ℤ} (h : nonneg I p = true) {c : ℝ} (hc1 : I.lo ≤ c)
    (hc2 : c ≤ I.hi) : 0 ≤ peval p c := by
  simp only [nonneg, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨hab, hl⟩ := h
  set s : ℤ := (2 : ℤ) ^ I.e with hsdef
  have hsR : (s : ℝ) = (2 : ℝ) ^ I.e := by simp [hsdef]
  have hs : (0 : ℝ) < s := by rw [hsR]; positivity
  have hw : (0 : ℝ) < ((I.b - I.a : ℤ) : ℝ) := by
    have : (0 : ℤ) < I.b - I.a := by omega
    exact_mod_cast this
  set t : ℝ := (c * s - I.a) / ((I.b - I.a : ℤ) : ℝ) with ht
  have hlo : (I.a : ℝ) ≤ c * s := by
    have := hc1; unfold CI.lo at this; rw [← hsR] at this
    rwa [div_le_iff₀ hs] at this
  have hhi : c * s ≤ (I.b : ℝ) := by
    have := hc2; unfold CI.hi at this; rw [← hsR] at this
    rwa [le_div_iff₀ hs] at this
  have ht0 : 0 ≤ t := div_nonneg (by linarith) hw.le
  have ht1 : t ≤ 1 := by
    rw [ht, div_le_one hw]; push_cast; linarith
  have hx : ((I.a : ℝ) + ((I.b - I.a : ℤ) : ℝ) * t) / s = c := by
    rw [ht, mul_div_cancel₀ _ hw.ne']; field_simp; ring
  have key := peval_subst I.a (I.b - I.a) s hs.ne' t p
  rw [hx] at key
  have hlb := lbd_le (subst I.a (I.b - I.a) s p) t ht0 ht1
  have h0 : (0 : ℝ) ≤ (lbd (subst I.a (I.b - I.a) s p) : ℝ) := by exact_mod_cast hl
  have hpos : (0 : ℝ) < (s : ℝ) ^ p.length := pow_pos hs _
  have : 0 ≤ (s : ℝ) ^ p.length * peval p c := by linarith
  by_contra hneg
  push Not at hneg
  have : (s : ℝ) ^ p.length * peval p c < 0 := mul_neg_of_pos_of_neg hpos hneg
  linarith

theorem nonpos_sound {I : CI} {p : List ℤ} (h : nonpos I p = true) {c : ℝ} (hc1 : I.lo ≤ c)
    (hc2 : c ≤ I.hi) : peval p c ≤ 0 := by
  have := nonneg_sound h hc1 hc2
  rw [peval_smulP] at this
  push_cast at this
  linarith

end BoydTeam.T8.DPT
