/-
T7 (Lean team, AI-written, 13 Dec 2026, unrefereed).  The Schur-remainder branch and bound for m = 4:
a kernel-checkable certificate format and its soundness, `check4T_sound : … → BoydTeam.T3.RemBound4 …`
(statement owned by T3, `T3/RemBound45.lean`).

Coordinates 0 = S, 1 = K, 2 = I1, 3 = I2, 4 = I3 (the feasible set is the box).  With let-bound
  γ1 = I1/(2S),  γ2 = (I2 − C2)/(4S(1−γ1²)),  γ3 = (I3 − C3)/(6S(1−γ1²)(1−γ2²)),
  Φ = sig·C4(γ1, γ2, γ3) + 8S((1−γ1²)(1−γ2²)(1−γ3²) − 1)  ≥  sig·I4 − 8 sinh x   (|γ4| ≤ 1),
  cap = 4S(1−γ1²)(1−γ2²).
A leaf passes if the verified upper bound of Φ is < T or that of the cap is < 1.  The evaluator only divides by
intervals that exclude 0 (`SlopeDen.ev_den`), so at the actual point the γ's are recovered exactly.
C4 is T1's Horner form (`T1/ExC45.lean`, checked against `BoydF345A.SchurAlgebra5.C4` by `ring`).
-/
import GodelMonodromy.BoydTeam.T7.BBGen
import GodelMonodromy.BoydTeam.T1.ExC45
import GodelMonodromy.BoydTeam.T3.RemBound45

namespace BoydTeam.T7.Rem4

open BoydTeam.T7 BoydTeam.T7.Ex BoydTeam.T7.Rem3 BoydTeam.T1.ExC45
open BoydTeam.T3 (RemBound4 In1 In2 In3 In4)

/-! ## Expressions -/

/-- `1 − b²` for a let-bound value `bv k`. -/
def omB (k : ℕ) : Ex := sub (const 1) (mul (bv k) (bv k))
/-- γ2 in env [om1, γ1]. -/
def eG2 : Ex :=
  div (sub (var 3) (mul (const (-4)) (mul eS (mul eK (mul (bv 1) (bv 1)))))) (mul (const 4) (mul eS (bv 0)))
/-- C3 = S·(−6 γ1 (1−γ1²) γ2 (γ2 + 2K) + (8K² − 2) γ1³), from sub-expressions. -/
def eC3 (g1 om1 g2 : Ex) : Ex :=
  mul eS (add (mul (const (-6)) (mul g1 (mul om1 (mul g2 (add g2 (mul (const 2) eK))))))
    (mul (sub (mul (const 8) (mul eK eK)) (const 2)) (mul g1 (mul g1 g1))))
/-- γ3 in env [om2, γ2, om1, γ1]. -/
def eG3 : Ex :=
  div (sub (var 4) (eC3 (bv 3) (bv 2) (bv 1))) (mul (const 6) (mul eS (mul (bv 2) (bv 0))))
/-- Body in env [om3, γ3, om2, γ2, om1, γ1]. -/
def ePhiBody (sig : ℤ) : Ex :=
  add (mul (const sig) (eC4 eS eK (bv 5) (bv 3) (bv 1)))
    (mul (const 8) (mul eS (sub (mul (bv 4) (mul (bv 2) (bv 0))) (const 1))))
def ePhi (sig : ℤ) : Ex :=
  lett eG1 (lett (omB 0) (lett eG2 (lett (omB 0) (lett eG3 (lett (omB 0) (ePhiBody sig))))))
def eCap : Ex :=
  lett eG1 (lett (omB 0) (lett eG2 (mul (const 4) (mul eS (mul (bv 1) (omB 0))))))

/-! ## Certificate check -/

def box4 (sI kI i1I i2I i3I : Itv) : Box := [sI, kI, i1I, i2I, i3I]

def sideOK4 (sig : ℤ) (x1 x2 : ℚ) (sI kI i1I i2I i3I : Itv) (lo1 hi1 lo2 hi2 lo3 hi3 : ℚ) : Bool :=
  (decide (sig = 1) || decide (sig = -1)) && decide (0 ≤ x1) && decide (x2 ≤ 1) &&
  decide ((sI.lo : ℚ) ≤ sinhLo x1 * D) && decide (sinhHi x2 * D ≤ sI.hi) &&
  decide ((kI.lo : ℚ) ≤ coshLo x1 * D) && decide (coshHi x2 * D ≤ kI.hi) &&
  decide ((i1I.lo : ℚ) ≤ lo1 * D) && decide (hi1 * D ≤ i1I.hi) &&
  decide ((i2I.lo : ℚ) ≤ lo2 * D) && decide (hi2 * D ≤ i2I.hi) &&
  decide ((i3I.lo : ℚ) ≤ lo3 * D) && decide (hi3 * D ≤ i3I.hi) && decide (0 < sI.lo)

/-- **Certificate check, m = 4.** -/
def check4T (sig : ℤ) (x1 x2 : ℚ) (sI kI i1I i2I i3I : Itv) (lo1 hi1 lo2 hi2 lo3 hi3 T : ℚ) (t : BTree) :
    Bool :=
  sideOK4 sig x1 x2 sI kI i1I i2I i3I lo1 hi1 lo2 hi2 lo3 hi3 &&
  checkTE (ePhi sig) eCap T t (box4 sI kI i1I i2I i3I)

/-! ## Soundness -/

noncomputable def pt5 (S K i1 i2 i3 : ℝ) : ℕ → ℝ
  | 0 => S
  | 1 => K
  | 2 => i1
  | 3 => i2
  | 4 => i3
  | _ => 0

theorem C3_eq5 (S K a b c d e : ℝ) : BoydF345A.SchurAlgebra5.C3 S K a b c d e =
    S * ((-6) * (a * ((1 - a * a) * (b * (b + 2 * K)))) + (8 * (K * K) - 2) * (a * (a * a))) := by
  unfold BoydF345A.SchurAlgebra5.C3; ring

theorem C2_eq5 (S K a b c d e : ℝ) : BoydF345A.SchurAlgebra5.C2 S K a b c d e = -4 * S * K * a ^ 2 := by
  unfold BoydF345A.SchurAlgebra5.C2; ring

theorem C1_eq5 (S K a b c d e : ℝ) : BoydF345A.SchurAlgebra5.C1 S K a b c d e = 0 := by
  unfold BoydF345A.SchurAlgebra5.C1; ring

theorem omB_eval (v : ℕ → ℝ) (g : ℝ) (ρ : List ℝ) : (omB 0).eval v (g :: ρ) = 1 - g * g := by
  simp [omB]

theorem rem4_of_good {sig : ℤ} {x1 x2 lo1 hi1 lo2 hi2 lo3 hi3 T : ℚ} {sI kI i1I i2I i3I : Itv}
    (hside : sideOK4 sig x1 x2 sI kI i1I i2I i3I lo1 hi1 lo2 hi2 lo3 hi3 = true)
    (hgood : ∀ v, InBox (box4 sI kI i1I i2I i3I) v → GoodE (ePhi sig) eCap T v) :
    RemBound4 sig x1 x2 lo1 hi1 lo2 hi2 lo3 hi3 T := by
  intro x γ1 γ2 γ3 γ4 hx1 hx2 hg1 hg2 hg3 hg4 hl1 hh1 hl2 hh2 hl3 hh3
  simp only [sideOK4, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at hside
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨hsig, hx0⟩, hx21⟩, hs1⟩, hs2⟩, hk1⟩, hk2⟩, hb1⟩, hb2⟩, hb3⟩, hb4⟩, hb5⟩, hb6⟩,
    hSpos⟩ := hside
  set S := Real.sinh x with hSdef
  set K := Real.cosh x with hKdef
  obtain ⟨s1, s2, c1, c2⟩ := sinh_cosh_mem hx0 hx1 hx2 hx21
  have s1 : val sI.lo ≤ S := le_trans (val_le_of hs1) s1
  have s2 : S ≤ val sI.hi := le_trans s2 (le_val_of hs2)
  have c1 : val kI.lo ≤ K := le_trans (val_le_of hk1) c1
  have c2 : K ≤ val kI.hi := le_trans c2 (le_val_of hk2)
  have hS : 0 < S := lt_of_lt_of_le (val_pos hSpos) s1
  set i1 := In1 x γ1 with hi1def
  set i2 := In2 x γ1 γ2 with hi2def
  set i3 := In3 x γ1 γ2 γ3 with hi3def
  have hv : InBox (box4 sI kI i1I i2I i3I) (pt5 S K i1 i2 i3) := by
    intro j
    match j with
    | 0 => exact ⟨s1, s2⟩
    | 1 => exact ⟨c1, c2⟩
    | 2 => exact ⟨le_trans (val_le_of hb1) hl1, le_trans hh1 (le_val_of hb2)⟩
    | 3 => exact ⟨le_trans (val_le_of hb3) hl2, le_trans hh2 (le_val_of hb4)⟩
    | 4 => exact ⟨le_trans (val_le_of hb5) hl3, le_trans hh3 (le_val_of hb6)⟩
    | j + 5 => simp [box4, Box.get, pt5, Itv.mem_zero]
  have hgd := hgood _ hv
  set p := pt5 S K i1 i2 i3 with hp
  -- γ1
  have eG1' : eG1.eval p [] = γ1 := by
    simp only [eG1, eS, Ex.eval_div, Ex.eval_mul, Ex.eval_const, Ex.eval_var, hp, pt5]
    show i1 / (((2 : ℤ) : ℝ) * S) = γ1
    rw [hi1def, In1, C1_eq5]; simp only [← hSdef, ← hKdef]; push_cast
    rw [div_eq_iff (by positivity)]; ring
  -- γ2, given that its denominator does not vanish
  have eG2' : ((mul (const 4) (mul eS (bv 0))).eval p [1 - γ1 * γ1, γ1] ≠ 0) →
      eG2.eval p [1 - γ1 * γ1, γ1] = γ2 := by
    intro hd
    simp only [eS, Ex.eval_mul, Ex.eval_const, Ex.eval_var, Ex.eval_bv, List.getD_cons_zero, hp, pt5] at hd
    simp only [eG2, eS, eK, Ex.eval_div, Ex.eval_sub, Ex.eval_mul, Ex.eval_const, Ex.eval_var, Ex.eval_bv,
      List.getD_cons_zero, List.getD_cons_succ, hp, pt5]
    rw [hi2def, In2, C2_eq5]; simp only [← hSdef, ← hKdef]; push_cast at hd ⊢
    rw [div_eq_iff hd]; ring
  -- γ3
  have eG3' : ((mul (const 6) (mul eS (mul (bv 2) (bv 0)))).eval p
      [1 - γ2 * γ2, γ2, 1 - γ1 * γ1, γ1] ≠ 0) → eG3.eval p [1 - γ2 * γ2, γ2, 1 - γ1 * γ1, γ1] = γ3 := by
    intro hd
    simp only [eS, Ex.eval_mul, Ex.eval_const, Ex.eval_var, Ex.eval_bv, List.getD_cons_zero,
      List.getD_cons_succ, hp, pt5] at hd
    simp only [eG3, eC3, eS, eK, Ex.eval_div, Ex.eval_sub, Ex.eval_add, Ex.eval_mul, Ex.eval_const, Ex.eval_var,
      Ex.eval_bv, List.getD_cons_zero, List.getD_cons_succ, hp, pt5]
    rw [hi3def, In3, C3_eq5]; simp only [← hSdef, ← hKdef]; push_cast at hd ⊢
    rw [div_eq_iff hd]; ring
  rcases hgd with ⟨hlt, hden⟩ | ⟨hlt, hden⟩
  · -- objective branch
    left
    obtain ⟨-, hden⟩ := hden
    rw [eG1'] at hden
    obtain ⟨-, hden⟩ := hden
    rw [omB_eval] at hden
    obtain ⟨⟨-, -, hd2⟩, hden⟩ := hden
    rw [eG2' hd2] at hden
    obtain ⟨-, hden⟩ := hden
    rw [omB_eval] at hden
    obtain ⟨⟨-, -, hd3⟩, -⟩ := hden
    have hval : (ePhi sig).eval p [] = sig * BoydF345A.SchurAlgebra5.C4 S K γ1 γ2 γ3 γ4 0
        + 8 * (S * ((1 - γ1 * γ1) * ((1 - γ2 * γ2) * (1 - γ3 * γ3)) - 1)) := by
      simp only [ePhi, Ex.eval_lett, eG1', omB_eval, eG2' hd2, eG3' hd3]
      simp only [ePhiBody, Ex.eval_add, Ex.eval_mul, Ex.eval_sub, Ex.eval_const, Ex.eval_bv,
        List.getD_cons_zero, List.getD_cons_succ]
      rw [eval_eC4' p _ eS eK (bv 5) (bv 3) (bv 1) γ4 0]
      simp only [eS, eK, Ex.eval_var, Ex.eval_bv, List.getD_cons_zero, List.getD_cons_succ, hp, pt5]
      push_cast; ring
    rw [hval] at hlt
    have a1 := one_sub_sq_nonneg' hg1
    have a2 := one_sub_sq_nonneg' hg2
    have a3 := one_sub_sq_nonneg' hg3
    set Sl := 2 * 4 * S * (1 - γ1 ^ 2) * (1 - γ2 ^ 2) * (1 - γ3 ^ 2) with hSl
    have hSl0 : 0 ≤ Sl := by
      have := mul_nonneg (mul_nonneg (mul_nonneg (by linarith : (0:ℝ) ≤ 2 * 4 * S) a1) a2) a3
      exact this
    have hsg : (sig : ℝ) * γ4 ≤ 1 := by
      rcases hsig with hs | hs <;> subst hs <;> push_cast <;> linarith [abs_le.mp hg4]
    have hmul : (sig : ℝ) * (Sl * γ4) ≤ Sl := by
      have := mul_le_mul_of_nonneg_left hsg hSl0
      have e : (sig : ℝ) * (Sl * γ4) = Sl * (sig * γ4) := by ring
      rw [e]; simpa using this
    have key : (sig : ℝ) * In4 x γ1 γ2 γ3 γ4 - 2 * 4 * Real.sinh x
        = (sig * BoydF345A.SchurAlgebra5.C4 S K γ1 γ2 γ3 γ4 0
            + 8 * (S * ((1 - γ1 * γ1) * ((1 - γ2 * γ2) * (1 - γ3 * γ3)) - 1)))
          + ((sig : ℝ) * (Sl * γ4) - Sl) := by
      rw [In4, hSl]; simp only [← hSdef, ← hKdef]; ring
    rw [key]; linarith
  · -- cap branch
    right
    obtain ⟨-, hden⟩ := hden
    rw [eG1'] at hden
    obtain ⟨-, hden⟩ := hden
    rw [omB_eval] at hden
    obtain ⟨⟨-, -, hd2⟩, -⟩ := hden
    have hval : eCap.eval p [] = 4 * (S * ((1 - γ1 * γ1) * (1 - γ2 * γ2))) := by
      simp only [eCap, Ex.eval_lett, eG1', omB_eval, eG2' hd2]
      simp only [eS, Ex.eval_mul, Ex.eval_const, Ex.eval_var, Ex.eval_bv, omB_eval, List.getD_cons_zero,
        List.getD_cons_succ, hp, pt5]
      push_cast; ring
    rw [hval] at hlt
    have e : 4 * Real.sinh x * (1 - γ1 ^ 2) * (1 - γ2 ^ 2) = 4 * (S * ((1 - γ1 * γ1) * (1 - γ2 * γ2))) := by
      rw [hSdef]; ring
    rw [e]; exact hlt

/-- **check4T_sound**: a passing certificate proves T3's `RemBound4`. -/
theorem check4T_sound {sig : ℤ} {x1 x2 lo1 hi1 lo2 hi2 lo3 hi3 T : ℚ} {sI kI i1I i2I i3I : Itv} {t : BTree}
    (h : check4T sig x1 x2 sI kI i1I i2I i3I lo1 hi1 lo2 hi2 lo3 hi3 T t = true) :
    RemBound4 sig x1 x2 lo1 hi1 lo2 hi2 lo3 hi3 T := by
  unfold check4T at h; rw [Bool.and_eq_true] at h
  exact rem4_of_good h.1 (checkTE_sound t _ h.2)

end BoydTeam.T7.Rem4
