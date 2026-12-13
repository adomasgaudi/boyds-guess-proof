import GodelMonodromy.BoydTeam.T8.DPTReal
import Mathlib.Data.List.GetD

/-!
# T8 / DPTree: the kernel checker and its soundness

AI-only (subagent of Lean team member T8, 13 Dec 2026), unrefereed.  New file, edits nothing.

For an integer prefix `q = [u₀, …, u_k]`, `polys q` computes (exactly, over `ℤ[c]`) the two polynomials
`N_k(0)`, `D_k(0)` of the fraction-free Schur recursion of `DPTReal.lean`; every Bareiss division is
re-checked by multiplication (`divOK`), so no correctness of the division routine is assumed.

`nodeChk I tbl f q` checks, for all `c` in the interval `I` and all integer sequences starting with `q`,
that some level `≤ 7` has `N(0)² ≥ D(0)²` (i.e. some `γ_i² ≥ 1`):
* a *kill* at `q`: `N_k(0)² ≥ D_k(0)²` on `I`, possibly after cancelling a common polynomial factor
  listed in `facs` (used at the five Pisot leaves, where both vanish);
* or *children* `u_{k+1} ∈ [lo, lo + n)` (from the table `tbl`), each checked recursively, plus the two
  monotone kills `N ≤ −D` at `u_{k+1} = lo − 1` and `N ≥ D` at `u_{k+1} = lo + n`; since `N_{k+1}(0)` is
  increasing affine in `u_{k+1}` (`rs_affine`), these cover all other integers.
`nodeChk_sound` proves this semantics.
-/

namespace BoydTeam.T8.DPT

/-! ## The computation -/

def iniN (q : List ℤ) : List (List ℤ) :=
  (List.range q.length).map fun j => if j = 0 then [0, q.getD 0 0] else [-(q.getD (j - 1) 0), q.getD j 0]

def iniD (n : ℕ) : List (List ℤ) :=
  (List.range n).map fun j => if j = 0 then [1] else if j = 1 then [0, -1] else []

def rawN (N D : List (List ℤ)) : List (List ℤ) :=
  (List.range (N.length - 1)).map fun j =>
    subP (mulP (D.getD 0 []) (N.getD (j + 1) [])) (mulP (N.getD 0 []) (D.getD (j + 1) []))

def rawD (N D : List (List ℤ)) : List (List ℤ) :=
  (List.range (N.length - 1)).map fun j =>
    subP (mulP (D.getD 0 []) (D.getD j [])) (mulP (N.getD 0 []) (N.getD j []))

def bok (prev : List ℤ) (R : List (List ℤ)) : Bool := R.all fun r => divOK r prev (pdivG r prev)

def bdiv (prev : List ℤ) (R : List (List ℤ)) : List (List ℤ) := R.map fun r => pdivG r prev

def iterL : ℕ → List ℤ → List (List ℤ) → List (List ℤ) → Option (List ℤ × List ℤ)
  | 0, _, N, D => some (N.getD 0 [], D.getD 0 [])
  | f + 1, prev, N, D =>
    if bok prev (rawN N D) && bok prev (rawD N D) then
      iterL f (D.getD 0 []) (bdiv prev (rawN N D)) (bdiv prev (rawD N D))
    else none

/-- `(N_k(0), D_k(0))` as integer polynomials in `c`, for the prefix `q` (`k = len q − 1`). -/
def polys (q : List ℤ) : Option (List ℤ × List ℤ) :=
  iterL (q.length - 1) [1] (iniN q) (iniD q.length)

/-- `a² ≥ b²` on `I`, via the signs of `a − b` and `a + b`. -/
def sq2 (I : CI) (a b : List ℤ) : Bool :=
  (nonneg I (subP a b) && nonneg I (addP a b)) || (nonpos I (subP a b) && nonpos I (addP a b))

def killAny (I : CI) (facs : List (List ℤ × List ℤ)) (q : List ℤ) : Bool :=
  match polys q with
  | none => false
  | some (PN, PD) =>
    match facs.lookup q with
    | none => sq2 I PN PD
    | some m =>
      let a := pdivG PN m
      let b := pdivG PD m
      divOK PN m a && divOK PD m b && sq2 I a b

def killUp (I : CI) (q : List ℤ) : Bool :=
  match polys q with
  | none => false
  | some (PN, PD) => nonneg I (subP PN PD)

def killDown (I : CI) (q : List ℤ) : Bool :=
  match polys q with
  | none => false
  | some (PN, PD) => nonpos I (addP PN PD)

def nodeChk (I : CI) (facs : List (List ℤ × List ℤ)) (tbl : List (List ℤ × ℤ × ℕ)) :
    ℕ → List ℤ → Bool
  | 0, q => decide (q.length ≤ 8) && killAny I facs q
  | f + 1, q =>
    match tbl.lookup q with
    | none => decide (q.length ≤ 8) && killAny I facs q
    | some (lo, n) =>
      decide (q.length < 8) && killDown I (q ++ [lo - 1]) && killUp I (q ++ [lo + n]) &&
        (List.range n).all fun i => nodeChk I facs tbl f (q ++ [lo + i])

/-! ## List helpers -/

theorem getD_map {α β : Type*} (g : α → β) (R : List α) (d : α) (d' : β) (j : ℕ) (hj : j < R.length) :
    (R.map g).getD j d' = g (R.getD j d) := by
  rw [List.getD_eq_getElem _ _ (by simpa using hj), List.getD_eq_getElem _ _ hj, List.getElem_map]

theorem getD_map_range {β : Type*} (F : ℕ → β) (n j : ℕ) (d : β) (hj : j < n) :
    ((List.range n).map F).getD j d = F j := by
  rw [List.getD_eq_getElem _ _ (by simpa using hj), List.getElem_map, List.getElem_range]

theorem getD_mem {α : Type*} (R : List α) (d : α) (j : ℕ) (hj : j < R.length) : R.getD j d ∈ R := by
  rw [List.getD_eq_getElem _ _ hj]; exact List.getElem_mem hj

theorem getD_append_left' (q : List ℤ) (x : ℤ) (i : ℕ) (hi : i < q.length) :
    (q ++ [x]).getD i 0 = q.getD i 0 := by
  rw [List.getD_eq_getElem _ _ (by simp; omega), List.getD_eq_getElem _ _ hi, List.getElem_append_left]

theorem getD_append_last (q : List ℤ) (x : ℤ) : (q ++ [x]).getD q.length 0 = x := by
  rw [List.getD_eq_getElem _ _ (by simp)]; simp

/-! ## Soundness of `polys` -/

theorem iterL_eval (u : ℕ → ℤ) (c : ℝ) : ∀ (f i : ℕ) (prev : List ℤ) (N D : List (List ℤ))
    (PN PD : List ℤ), N.length = f + 1 →
    (∀ j < f + 1, peval (N.getD j []) c = RN u c i j ∧ peval (D.getD j []) c = RD u c i j) →
    peval prev c = RP u c i → (∀ i' < i + f, Tst u c i') →
    iterL f prev N D = some (PN, PD) →
    peval PN c = RN u c (i + f) 0 ∧ peval PD c = RD u c (i + f) 0
  | 0, i, prev, N, D, PN, PD, _, hev, _, _, h => by
    simp only [iterL, Option.some.injEq, Prod.mk.injEq] at h
    obtain ⟨rfl, rfl⟩ := h
    exact hev 0 (by omega)
  | f + 1, i, prev, N, D, PN, PD, hlen, hev, hprev, ht, h => by
    simp only [iterL] at h
    split_ifs at h with hb
    simp only [Bool.and_eq_true] at hb
    obtain ⟨hbN, hbD⟩ := hb
    have hP : 0 < RP u c i := (rs_pos u c i (fun i' hi' => ht i' (by omega))).2
    have hlenR : (rawN N D).length = f + 1 := by simp [rawN, hlen]
    have hlenR' : (rawD N D).length = f + 1 := by simp [rawD, hlen]
    have e0 := hev 0 (by omega)
    -- the divided lists evaluate to the next level
    have key : ∀ (R : List (List ℤ)), bok prev R = true → ∀ j < R.length,
        peval ((bdiv prev R).getD j []) c * RP u c i = peval (R.getD j []) c := by
      intro R hR j hj
      rw [bdiv, getD_map _ _ [] [] j hj, ← hprev]
      exact divOK_eval (List.all_eq_true.mp hR _ (getD_mem R [] j hj)) c
    have ih := iterL_eval u c f (i + 1) (D.getD 0 []) (bdiv prev (rawN N D)) (bdiv prev (rawD N D))
      PN PD (by simp [bdiv, hlenR]) ?_ (by rw [e0.2, RP_succ]) (fun i' hi' => ht i' (by omega)) h
    · rw [show i + (f + 1) = i + 1 + f by omega]; exact ih
    · intro j hj
      constructor
      · have k1 := key _ hbN j (by omega)
        have hr : (rawN N D).getD j [] = subP (mulP (D.getD 0 []) (N.getD (j + 1) []))
            (mulP (N.getD 0 []) (D.getD (j + 1) [])) := by
          unfold rawN; exact getD_map_range _ _ _ _ (by omega)
        rw [hr, peval_subP, peval_mulP, peval_mulP, e0.1, e0.2,
          (hev (j + 1) (by omega)).1, (hev (j + 1) (by omega)).2] at k1
        rw [RN_succ, eq_div_iff hP.ne', k1]
      · have k1 := key _ hbD j (by omega)
        have hr : (rawD N D).getD j [] = subP (mulP (D.getD 0 []) (D.getD j []))
            (mulP (N.getD 0 []) (N.getD j [])) := by
          unfold rawD; exact getD_map_range _ _ _ _ (by omega)
        rw [hr, peval_subP, peval_mulP, peval_mulP, e0.1, e0.2,
          (hev j (by omega)).1, (hev j (by omega)).2] at k1
        rw [RD_succ, eq_div_iff hP.ne', k1]

theorem polys_eval {q : List ℤ} (hq : q ≠ []) {PN PD : List ℤ} (h : polys q = some (PN, PD))
    (u : ℕ → ℤ) (hu : ∀ i < q.length, u i = q.getD i 0) (c : ℝ)
    (ht : ∀ i < q.length - 1, Tst u c i) :
    peval PN c = RN u c (q.length - 1) 0 ∧ peval PD c = RD u c (q.length - 1) 0 := by
  have hl : 0 < q.length := List.length_pos_of_ne_nil hq
  have := iterL_eval u c (q.length - 1) 0 [1] (iniN q) (iniD q.length) PN PD
    (by simp [iniN]; omega) ?_ (by simp [RP_zero]) (by simpa using ht) h
  · simpa using this
  · intro j hj
    have hj' : j < q.length := by omega
    constructor
    · rw [iniN, getD_map_range _ _ _ _ hj', RN_zero]
      split_ifs with h0
      · subst h0; simp [hu 0 hl]
      · simp [hu j hj', hu (j - 1) (by omega)]; ring
    · rw [iniD, getD_map_range _ _ _ _ hj', RD_zero]
      split_ifs <;> simp

/-! ## Soundness of the tests -/

theorem sq2_sound {I : CI} {a b : List ℤ} (h : sq2 I a b = true) {c : ℝ} (h1 : I.lo ≤ c)
    (h2 : c ≤ I.hi) : peval b c ^ 2 ≤ peval a c ^ 2 := by
  simp only [sq2, Bool.or_eq_true, Bool.and_eq_true] at h
  rcases h with ⟨hA, hB⟩ | ⟨hA, hB⟩
  · have e1 := nonneg_sound hA h1 h2; have e2 := nonneg_sound hB h1 h2
    rw [peval_subP] at e1; rw [peval_addP] at e2
    nlinarith
  · have e1 := nonpos_sound hA h1 h2; have e2 := nonpos_sound hB h1 h2
    rw [peval_subP] at e1; rw [peval_addP] at e2
    nlinarith

theorem killAny_sound {I : CI} {facs : List (List ℤ × List ℤ)} {q : List ℤ}
    (h : killAny I facs q = true) {c : ℝ} (h1 : I.lo ≤ c) (h2 : c ≤ I.hi) :
    ∃ PN PD, polys q = some (PN, PD) ∧ peval PD c ^ 2 ≤ peval PN c ^ 2 := by
  unfold killAny at h
  split at h
  · exact absurd h (by simp)
  · rename_i PN PD hpq
    refine ⟨PN, PD, hpq, ?_⟩
    split at h
    · exact sq2_sound h h1 h2
    · rename_i m _
      simp only [Bool.and_eq_true] at h
      obtain ⟨⟨ha, hb⟩, hs⟩ := h
      have e1 := divOK_eval ha c
      have e2 := divOK_eval hb c
      have := sq2_sound hs h1 h2
      rw [← e1, ← e2, mul_pow, mul_pow]
      exact mul_le_mul_of_nonneg_right this (sq_nonneg _)

theorem kill_sound {I : CI} {facs : List (List ℤ × List ℤ)} {q : List ℤ} (hq : q ≠ [])
    (hl : q.length ≤ 8) (h : killAny I facs q = true) {c : ℝ} (h1 : I.lo ≤ c) (h2 : c ≤ I.hi)
    (u : ℕ → ℤ) (hu : ∀ i < q.length, u i = q.getD i 0) (ha : Alive u c) : False := by
  obtain ⟨PN, PD, hp, hsq⟩ := killAny_sound h h1 h2
  obtain ⟨eN, eD⟩ := polys_eval hq hp u hu c (fun i hi => ha i (by omega))
  have := ha (q.length - 1) (by omega)
  unfold Tst at this
  rw [← eN, ← eD] at this
  linarith

theorem nodeChk_sound (I : CI) (facs : List (List ℤ × List ℤ)) (tbl : List (List ℤ × ℤ × ℕ))
    {c : ℝ} (hc0 : 0 < c) (h1 : I.lo ≤ c) (h2 : c ≤ I.hi) :
    ∀ (f : ℕ) (q : List ℤ), q ≠ [] → nodeChk I facs tbl f q = true →
      ∀ u : ℕ → ℤ, (∀ i < q.length, u i = q.getD i 0) → Alive u c → False
  | 0, q, hq, h, u, hu, ha => by
    simp only [nodeChk, Bool.and_eq_true, decide_eq_true_eq] at h
    exact kill_sound hq h.1 h.2 h1 h2 u hu ha
  | f + 1, q, hq, h, u, hu, ha => by
    simp only [nodeChk] at h
    split at h
    · simp only [Bool.and_eq_true, decide_eq_true_eq] at h
      exact kill_sound hq h.1 h.2 h1 h2 u hu ha
    · rename_i lo n _
      simp only [Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true, List.mem_range] at h
      obtain ⟨⟨⟨hlen, hdown⟩, hup⟩, hkids⟩ := h
      set L := q.length with hL
      have hqL : 0 < L := List.length_pos_of_ne_nil hq
      have htL : ∀ i < L, Tst u c i := fun i hi => ha i (by omega)
      obtain ⟨hD0, -⟩ := rs_pos u c L htL
      have hAL := ha L (by omega)
      unfold Tst at hAL
      have hagree : ∀ x : ℤ, ∀ i < L, u i = (fun j => if j = L then x else u j) i := by
        intro x i hi; simp [show i ≠ L by omega]
      have hmod : ∀ x : ℤ, ∀ PN PD, polys (q ++ [x]) = some (PN, PD) →
          ∃ A : ℝ, 0 < A ∧ peval PD c = RD u c L 0 ∧
            RN u c L 0 - peval PN c = A * ((u L : ℝ) - x) := by
        intro x PN PD hp
        set u' : ℕ → ℤ := fun j => if j = L then x else u j with hu'def
        have hag := hagree x
        have hu' : ∀ i < (q ++ [x]).length, u' i = (q ++ [x]).getD i 0 := by
          intro i hi
          simp only [List.length_append, List.length_singleton] at hi
          rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | hi
          · rw [getD_append_left' q x i hi, ← hu i hi]; simp [u', show i ≠ L by omega]
          · rw [hi, getD_append_last]; simp [u', hL]
        have ht' := tst_of_agree hc0 hag htL
        obtain ⟨eN, eD⟩ := polys_eval (by simp) hp u' hu' c (by simpa [hL] using ht')
        obtain ⟨-, hDe, A, hA, hdiff⟩ := rs_affine u u' c hc0 L hag htL
        simp only [List.length_append, List.length_singleton, Nat.add_sub_cancel, ← hL] at eN eD
        refine ⟨A, hA, by rw [eD, hDe], ?_⟩
        rw [eN, hdiff]; simp [u']
      by_cases hlo : u L < lo
      · unfold killDown at hdown
        split at hdown
        · exact absurd hdown (by simp)
        · rename_i PN PD hp
          obtain ⟨A, hA, eD, ed⟩ := hmod (lo - 1) PN PD hp
          have hs := nonpos_sound hdown h1 h2
          rw [peval_addP] at hs
          have hv : (u L : ℝ) - ((lo - 1 : ℤ) : ℝ) ≤ 0 := by
            have : u L ≤ lo - 1 := by omega
            have : ((u L : ℤ) : ℝ) ≤ ((lo - 1 : ℤ) : ℝ) := by exact_mod_cast this
            linarith
          have hm : A * ((u L : ℝ) - ((lo - 1 : ℤ) : ℝ)) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hA.le hv
          have hR : RN u c L 0 ≤ -RD u c L 0 := by linarith
          nlinarith
      by_cases hhi : lo + n ≤ u L
      · unfold killUp at hup
        split at hup
        · exact absurd hup (by simp)
        · rename_i PN PD hp
          obtain ⟨A, hA, eD, ed⟩ := hmod (lo + n) PN PD hp
          have hs := nonneg_sound hup h1 h2
          rw [peval_subP] at hs
          have hv : 0 ≤ (u L : ℝ) - ((lo + n : ℤ) : ℝ) := by
            have : ((lo + n : ℤ) : ℝ) ≤ ((u L : ℤ) : ℝ) := by exact_mod_cast hhi
            linarith
          have hm : 0 ≤ A * ((u L : ℝ) - ((lo + n : ℤ) : ℝ)) := mul_nonneg hA.le hv
          have hR : RD u c L 0 ≤ RN u c L 0 := by linarith
          nlinarith
      have hi : (u L - lo).toNat < n := by omega
      have hv : lo + (((u L - lo).toNat : ℕ) : ℤ) = u L := by omega
      refine nodeChk_sound I facs tbl hc0 h1 h2 f (q ++ [lo + ((u L - lo).toNat : ℕ)]) (by simp)
        (hkids _ hi) u ?_ ha
      intro i hi'
      simp only [List.length_append, List.length_singleton] at hi'
      rcases Nat.lt_succ_iff_lt_or_eq.mp hi' with hi' | hi'
      · rw [getD_append_left' _ _ i hi', hu i hi']
      · rw [hi', getD_append_last]; exact hv.symm

end BoydTeam.T8.DPT
