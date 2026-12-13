import GodelMonodromy.BoydTeam.T8.DPTPoly

namespace BoydClean

open BoydTeam.T8
open BoydTeam.T8.DPT (addP smulP mulP subP isZ divOK subst lbd CI nonneg nonpos)

noncomputable section

def evalCoeffs : List ℤ → ℝ → ℝ
  | [], _ => 0
  | a :: p, x => (a : ℝ) + x * evalCoeffs p x

@[simp] theorem evalCoeffs_nil (x : ℝ) : evalCoeffs [] x = 0 := rfl

@[simp] theorem evalCoeffs_cons (a : ℤ) (p : List ℤ) (x : ℝ) :
    evalCoeffs (a :: p) x = a + x * evalCoeffs p x := rfl

theorem evalCoeffs_addP :
    ∀ (p q : List ℤ) (x : ℝ), evalCoeffs (addP p q) x = evalCoeffs p x + evalCoeffs q x
  | [], q, x => by simp [addP]
  | a :: p, [], x => by simp [addP]
  | a :: p, b :: q, x => by
    simp only [addP, evalCoeffs_cons, evalCoeffs_addP p q x]; push_cast; ring

theorem evalCoeffs_smulP (k : ℤ) :
    ∀ (p : List ℤ) (x : ℝ), evalCoeffs (smulP k p) x = k * evalCoeffs p x
  | [], x => by simp [smulP]
  | a :: p, x => by simp only [smulP, evalCoeffs_cons, evalCoeffs_smulP k p x]; push_cast; ring

theorem evalCoeffs_mulP :
    ∀ (p q : List ℤ) (x : ℝ), evalCoeffs (mulP p q) x = evalCoeffs p x * evalCoeffs q x
  | [], q, x => by simp [mulP]
  | a :: p, q, x => by
    simp only [mulP, evalCoeffs_addP, evalCoeffs_smulP, evalCoeffs_cons, evalCoeffs_mulP p q x]
    push_cast
    ring

theorem evalCoeffs_subP (p q : List ℤ) (x : ℝ) :
    evalCoeffs (subP p q) x = evalCoeffs p x - evalCoeffs q x := by
  simp only [subP, evalCoeffs_addP, evalCoeffs_smulP]; push_cast; ring

theorem evalCoeffs_of_isZ : ∀ (p : List ℤ), isZ p = true → ∀ x : ℝ, evalCoeffs p x = 0
  | [], _, x => rfl
  | a :: p, h, x => by
    simp only [isZ, Bool.and_eq_true, beq_iff_eq] at h
    simp [h.1, evalCoeffs_of_isZ p h.2 x]

theorem evalCoeffs_of_divOK {a b q : List ℤ} (h : divOK a b q = true) (x : ℝ) :
    evalCoeffs q x * evalCoeffs b x = evalCoeffs a x := by
  have := evalCoeffs_of_isZ _ h x
  rw [evalCoeffs_subP, evalCoeffs_mulP] at this
  linarith

theorem evalCoeffs_subst (a w s : ℤ) (hs : (s : ℝ) ≠ 0) (t : ℝ) :
    ∀ p : List ℤ, evalCoeffs (subst a w s p) t =
      (s : ℝ) ^ p.length * evalCoeffs p ((a + w * t) / s)
  | [] => by simp [subst]
  | p0 :: p => by
    simp only [subst, evalCoeffs_addP, evalCoeffs_mulP, evalCoeffs_cons, evalCoeffs_nil,
      evalCoeffs_subst a w s hs t p, List.length_cons]
    push_cast
    field_simp
    ring

theorem negPart_nonpos : ∀ R : List ℤ, DPT.negPart R ≤ 0
  | [] => le_rfl
  | r :: R => by
    simp only [DPT.negPart]; have := negPart_nonpos R; have := min_le_right r 0; omega

theorem negPart_le_evalCoeffs :
    ∀ (R : List ℤ) (t : ℝ), 0 ≤ t → t ≤ 1 → ((DPT.negPart R : ℤ) : ℝ) ≤ evalCoeffs R t
  | [], t, _, _ => by simp [DPT.negPart]
  | r :: R, t, h0, h1 => by
    have ih := negPart_le_evalCoeffs R t h0 h1
    have hn : ((DPT.negPart R : ℤ) : ℝ) ≤ 0 := by exact_mod_cast negPart_nonpos R
    have hm : min (r : ℝ) 0 ≤ r := min_le_left _ _
    simp only [DPT.negPart, evalCoeffs_cons]
    push_cast
    have : (DPT.negPart R : ℝ) ≤ t * evalCoeffs R t := by
      rcases le_total 0 (evalCoeffs R t) with h | h <;> nlinarith
    linarith

theorem lbd_le_evalCoeffs (R : List ℤ) (t : ℝ) (h0 : 0 ≤ t) (h1 : t ≤ 1) :
    ((lbd R : ℤ) : ℝ) ≤ evalCoeffs R t := by
  cases R with
  | nil => simp [lbd]
  | cons r R =>
    simp only [lbd, evalCoeffs_cons]
    push_cast
    have := negPart_le_evalCoeffs R t h0 h1
    have hn : ((DPT.negPart R : ℤ) : ℝ) ≤ 0 := by exact_mod_cast negPart_nonpos R
    have : (DPT.negPart R : ℝ) ≤ t * evalCoeffs R t := by
      rcases le_total 0 (evalCoeffs R t) with h | h <;> nlinarith
    linarith

theorem evalCoeffs_nonneg_of_nonneg {I : CI} {p : List ℤ} (h : nonneg I p = true) {c : ℝ}
    (hc1 : I.lo ≤ c) (hc2 : c ≤ I.hi) : 0 ≤ evalCoeffs p c := by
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
  have key := evalCoeffs_subst I.a (I.b - I.a) s hs.ne' t p
  rw [hx] at key
  have hlb := lbd_le_evalCoeffs (subst I.a (I.b - I.a) s p) t ht0 ht1
  have h0 : (0 : ℝ) ≤ (lbd (subst I.a (I.b - I.a) s p) : ℝ) := by exact_mod_cast hl
  have hpos : (0 : ℝ) < (s : ℝ) ^ p.length := pow_pos hs _
  by_contra hneg
  push Not at hneg
  have : (s : ℝ) ^ p.length * evalCoeffs p c < 0 := mul_neg_of_pos_of_neg hpos hneg
  linarith

theorem evalCoeffs_nonpos_of_nonpos {I : CI} {p : List ℤ} (h : nonpos I p = true) {c : ℝ}
    (hc1 : I.lo ≤ c) (hc2 : c ≤ I.hi) : evalCoeffs p c ≤ 0 := by
  have := evalCoeffs_nonneg_of_nonneg h hc1 hc2
  rw [evalCoeffs_smulP] at this
  push_cast at this
  linarith

end

end BoydClean
