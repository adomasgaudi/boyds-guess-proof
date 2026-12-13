import Mathlib
import GodelMonodromy.BoydTeam.T10.AnnStage
import GodelMonodromy.BoydTeam.T4.ConfineMode

/-!
# T10b: k = 4, d = 44..48 with the bound restricted to the program's candidates (audit C10)

AI-only (Lean team member T10b, integrator, 13 Dec 2026), unrefereed.  New file; edits nothing.

T10's `CellsE` asked, per leaf containing a counterexample, for SOME real bound `B'` with `sig O_m ≤ B'` and an
accepted mode.  By `cell_contradiction` that is just "no counterexample in this leaf" (audit C10, AUDIT.md §28).
Here the bound is restricted to the finite candidate set that `f345_code/fc_region.py` actually uses, and the
validity `sig O_m ≤ B'` is PROVED instead of assumed:

* the standard cell bound `progBQ` (= `fc_region.cell_B`, standard certificates only, T7 `cellBQstd`), or
* for the top index `m = k = 4` only: the bound `annBQ a = R(corner max)` of an annulus certificate `a` of the
  stage with `(n, sig) = (4, sg)` and `s2 · d0 ≤ 1` (`fc_region.conf_bound`), provided its exact Schur–Cohn
  confinement test passes at the configuration (`AnnConfirmed`, T4's `annulus_obound` premise).

`CellsEP` (the new remaining hypothesis for these five stages) has the fields:
* `Ts`: split trees (program data, C5);
* `acceptedLow`: the program's own acceptance test `AccMS` for every `m < 4` (or the skip test), with the
  program's rationals; recomputable;
* `annValid`: each annulus certificate of the stages satisfies Lemma B's conditions (`T4.CertValidAnn`; the Arb
  check `python fc_region.py verify <file>`);
* `obound`: the standard certificate bounds on the actual `Oout P n` (as in `CellsKP`);
* `top`: for `m = 4`, at the configuration: the program's acceptance `AccMS` with the standard bound, or a mode
  with the standard bound, or a mode with the bound of an annulus candidate whose confinement test passes.  This
  is the per-configuration content of `prove_box_ann`; T4 is asked to derive it from a box-level program claim.

`CellsEP.toE` (PROVED): `CellsEP ⟹ CellsE` (T10/AnnStage), so it plugs into `boyd_of_CellsE_at`.  Uses
T4's `annulus_obound` (the confinement lemma, formalised), T4's standard bounds via `obound`, and the cast lemma
`cornerQ_cast` (the program's rational corner maximum is the real `cornerMax` of `certBound`).
-/

namespace BoydTeam.T10b

open Polynomial BoydAssembly BoydTeam.T2 BoydTeam.T10 BoydF345Chain

noncomputable section

/-! ## 1. The program's rationals and their real meaning -/

theorem qmax_cast (a b : ℚ) : ((BoydTeam.T7.Region3.qmax a b : ℚ) : ℝ) = max (a : ℝ) (b : ℝ) := by
  unfold BoydTeam.T7.Region3.qmax
  split_ifs with h
  · rw [max_eq_right (by exact_mod_cast h)]
  · push Not at h
    rw [max_eq_left (by exact_mod_cast h.le)]

/-- The program's `cert_bound` is the real `certBound` of the certificate's rationals. -/
theorem certBoundQ_cast (a : CertRaw) (k : ℕ) (s x : ℚ) :
    ((BoydTeam.T7.Region3.certBoundQ a k s x : ℚ) : ℝ) =
      certBound ((qv a.lam : ℚ) : ℝ) ((L0q : ℚ) : ℝ) ((qv a.a : ℚ) : ℝ) ((qv a.w0 : ℚ) : ℝ) ((qv a.w1 : ℚ) : ℝ)
        (k : ℝ) (s : ℝ) (x : ℝ) := by
  unfold BoydTeam.T7.Region3.certBoundQ certBound
  push_cast
  rw [qmax_cast]
  push_cast
  ring

/-- The program's corner maximum is the real `cornerMax`. -/
theorem cornerQ_cast (a : CertRaw) (k : ℕ) (s1 s2 x1 x2 : ℚ) :
    ((BoydTeam.T7.Region3.cornerQ a k s1 s2 x1 x2 : ℚ) : ℝ) =
      cornerMax (certBound ((qv a.lam : ℚ) : ℝ) ((L0q : ℚ) : ℝ) ((qv a.a : ℚ) : ℝ) ((qv a.w0 : ℚ) : ℝ)
        ((qv a.w1 : ℚ) : ℝ) (k : ℝ)) (s1 : ℝ) (s2 : ℝ) (x1 : ℝ) (x2 : ℝ) := by
  unfold BoydTeam.T7.Region3.cornerQ cornerMax
  simp only [qmax_cast, certBoundQ_cast]

/-- The annulus certificates the program may use for `(n, sig) = (k, sg)` on the leaf `c`
(`fc_region.conf_bound`): annulus present, `n = k`, `sig = sg`, `s2 · d0 ≤ 1`. -/
def annCands (L : List CertRaw) (k : ℕ) (c : CellQ) (sg : ℤ) : List CertRaw :=
  L.filter (fun a => a.ann.isSome && decide (a.n = k) && decide (a.sig = sg) && decide (c.s2 * a.d0 ≤ 1))

/-- The bound of annulus certificate `a` on the leaf `c`: `R(max over the 4 corners of cert_bound)`
(`fc_region.conf_bound`; the program keeps the minimum per annulus, which is one of these values). -/
def annBQ (a : CertRaw) (k : ℕ) (c : CellQ) : ℚ :=
  Rup (BoydTeam.T7.Region3.cornerQ a k c.s1 c.s2 c.x1 c.x2)

/-- A real certificate `C` (T4's `CertData`) carries the rationals of the transcribed certificate `a`. -/
def CertMatch (a : CertRaw) (C : BoydTeam.T4.CertData) : Prop :=
  C.n = a.n ∧ C.sig = (a.sig : ℝ) ∧ C.d0 = (a.d0 : ℝ) ∧ C.lam = ((qv a.lam : ℚ) : ℝ) ∧
    C.a = ((qv a.a : ℚ) : ℝ) ∧ C.w0 = ((qv a.w0 : ℚ) : ℝ) ∧ C.w1 = ((qv a.w1 : ℚ) : ℝ)

/-- The exact confinement test at the configuration (`fc_core.annulus_ok_1` at the actual parameter point):
for both signs `s`, the Schur–Cohn test puts all zeros of the program's polynomial `p` (built from the inside
chain's parameters by the inverse Schur recursion `PQ`) in `|z| < ρo` and in `|z| > ρi`. -/
def AnnConfirmed {P : ℤ[X]} (hP : Admissible P) (hu : IsUnit (P.coeff 0)) (hr : ¬ Reciprocal P) (m : ℕ)
    (hmk : m ≤ kIn P) (ρo ρi : ℝ) : Prop :=
  ∀ s : ℝ, (s = 1 ∨ s = -1) →
    BoydTeam.T4.scOK (kIn P) (BoydTeam.T4.scale ρo (BoydTeam.T4.PQ (fun j => (BoydTeam.T4.bChain
      (BoydTeam.T4.cIn hP.monic hu (BoydTeam.T1.noUnimodularRoot_of_not_reciprocal hP hr)) m hmk).γ j)
        s (kIn P) 0).1) ∧
    BoydTeam.T4.scOK (kIn P) (reflect (kIn P) (BoydTeam.T4.scale ρi (BoydTeam.T4.PQ (fun j =>
      (BoydTeam.T4.bChain (BoydTeam.T4.cIn hP.monic hu (BoydTeam.T1.noUnimodularRoot_of_not_reciprocal hP hr))
        m hmk).γ j) s (kIn P) 0).1))

/-- The program's acceptance for the indices `m < k` (or the skip test `4 sh < 1`). -/
def LeafAcceptLow (k : ℕ) (sh x1 x2 : ℚ) (B : ℕ → ℤ → ℚ) : Prop :=
  4 * sh < 1 ∨ ∀ m, 1 ≤ m → m < k → ∀ sg : ℤ, (sg = 1 ∨ sg = -1) → AccMS m sg sh x1 x2 B

/-! ## 2. Modes from the program's acceptance (pieces of T10's `leaf_mode`) -/

section modes

variable {k : ℕ} (hk : k ≤ 5) (P : ℤ[X]) (hP : Admissible P) (hu : IsUnit (P.coeff 0)) (hr : ¬ Reciprocal P)
  (hkP : kIn P = k)

/-- `m ≤ 2`: the closed forms (T10 `mode_k2`), from the acceptance of `m = 1, 2`. -/
theorem mode_le2_of (hk2 : 2 ≤ k) (sh x1 x2 : ℚ) (B : ℕ → ℤ → ℚ) (hx2 : xOut P ≤ (x2 : ℝ))
    (hO : ∀ n, 1 ≤ n → n ≤ k → ∀ sg : ℤ, (sg = 1 ∨ sg = -1) → (sg : ℝ) * BoydTeam.T4.Oout P n ≤ B n sg)
    (hall : ∀ m, 1 ≤ m → m ≤ 2 → ∀ sg : ℤ, (sg = 1 ∨ sg = -1) → AccMS m sg sh x1 x2 B)
    (hm2 : (datum k hk P hP hu hr hkP).m ≤ 2) :
    Mode (datum k hk P hP hu hr hkP).m (xOut P) (sh : ℝ)
      (BR B (datum k hk P hP hu hr hkP).m (sigOf (datum k hk P hP hu hr hkP)))
      ((((datum k hk P hP hu hr hkP).S (datum k hk P hP hu hr hkP).m : ℚ)) : ℝ)
      ((datum k hk P hP hu hr hkP).I (datum k hk P hP hu hr hkP).m) (sigOf (datum k hk P hP hu hr hkP)) := by
  set D := datum k hk P hP hu hr hkP with hD
  have hx0 := BoydTeam.T3.xOut_pos_of hP hu hr
  have hOp : ∀ n, 1 ≤ n → n ≤ k → BoydTeam.T4.Oout P n ≤ B n 1 := fun n h1 h2 => by
    have := hO n h1 h2 1 (Or.inl rfl); simpa using this
  have hOm : ∀ n, 1 ≤ n → n ≤ k → -BoydTeam.T4.Oout P n ≤ B n (-1) := fun n h1 h2 => by
    have := hO n h1 h2 (-1) (Or.inr rfl); push_cast at this; linarith
  have a11 := accMS_le2 (hall 1 le_rfl (by norm_num) 1 (Or.inl rfl)) (by norm_num)
  have a1m := accMS_le2 (hall 1 le_rfl (by norm_num) (-1) (Or.inr rfl)) (by norm_num)
  have a21 := accMS_le2 (hall 2 (by norm_num) le_rfl 1 (Or.inl rfl)) le_rfl
  have a2m := accMS_le2 (hall 2 (by norm_num) le_rfl (-1) (Or.inr rfl)) le_rfl
  have c11 : 0 < (1 : ℚ) - B 1 1 - 2 * sh := by
    rcases a11 with ⟨-, h⟩ | ⟨h, -⟩ | ⟨h, -⟩ <;> [push_cast at h; exact absurd h (by norm_num);
      exact absurd h (by norm_num)]
    linarith
  have c1m : 0 < (1 : ℚ) - B 1 (-1) - 2 * sh := by
    rcases a1m with ⟨-, h⟩ | ⟨h, -⟩ | ⟨h, -⟩ <;> [push_cast at h; exact absurd h (by norm_num);
      exact absurd h (by norm_num)]
    linarith
  have c21 : 0 < (2 : ℚ) - B 2 1 - 4 * sh := by
    rcases a21 with ⟨h, -⟩ | ⟨-, -, h⟩ | ⟨-, h, -⟩
    · exact absurd h (by norm_num)
    · push_cast at h; linarith
    · exact absurd h (by norm_num)
  have c2m : x2 / 2 * bmaxQ B 1 ^ 2 < (2 : ℚ) - B 2 (-1) - 4 * sh := by
    rcases a2m with ⟨h, -⟩ | ⟨-, h, -⟩ | ⟨-, -, h⟩
    · exact absurd h (by norm_num)
    · exact absurd h (by norm_num)
    · push_cast at h; linarith
  have hK : K2Accept (sh : ℝ) (x2 : ℝ) (BR B) := by
    right
    rw [BR_one, BR_one, BR_neg, BR_neg]
    refine ⟨by exact_mod_cast c11, by exact_mod_cast c1m, by exact_mod_cast c21, ?_⟩
    have : ((x2 / 2 * bmaxQ B 1 ^ 2 : ℚ) : ℝ) < (((2 : ℚ) - B 2 (-1) - 4 * sh : ℚ) : ℝ) := by
      exact_mod_cast c2m
    simpa [bmaxQ] using this
  have hO2 : ∀ n, 1 ≤ n → n ≤ 2 → ∀ sg : ℝ, (sg = 1 ∨ sg = -1) → sg * D.O n ≤ BR B n sg := by
    intro n h1 h2 sg hsg
    rw [datum_O]
    rcases hsg with rfl | rfl
    · rw [BR_one]; simpa using hOp n h1 (by omega)
    · rw [BR_neg]; have := hOm n h1 (by omega); linarith
  exact mode_k2 D (datum_k2schur_of hk P hP hu hr hkP hm2) hm2 hx0 hx2 hO2 hK

/-- `m ≥ 3`: the crude remainder or the Schur box branch and bound (T3 `datum_mode_direct`, `datum_bb3/4/5`),
from the acceptance `AccMS` of `(m, sg)` with `sg` the sign of `S_m`. -/
theorem mode_ge3_of (sh x1 x2 : ℚ) (B : ℕ → ℤ → ℚ)
    (hx1 : (x1 : ℝ) ≤ xOut P) (hx2 : xOut P ≤ (x2 : ℝ))
    (hO : ∀ n, 1 ≤ n → n ≤ k → ∀ sg : ℤ, (sg = 1 ∨ sg = -1) → (sg : ℝ) * BoydTeam.T4.Oout P n ≤ B n sg)
    {sgZ : ℤ} (hsgZ : sgZ = 1 ∨ sgZ = -1)
    (hm2 : 2 < (datum k hk P hP hu hr hkP).m)
    (hacc : AccMS (datum k hk P hP hu hr hkP).m sgZ sh x1 x2 B) :
    Mode (datum k hk P hP hu hr hkP).m (xOut P) (sh : ℝ) ((B (datum k hk P hP hu hr hkP).m sgZ : ℚ) : ℝ)
      ((((datum k hk P hP hu hr hkP).S (datum k hk P hP hu hr hkP).m : ℚ)) : ℝ)
      ((datum k hk P hP hu hr hkP).I (datum k hk P hP hu hr hkP).m) (sgZ : ℝ) := by
  set D := datum k hk P hP hu hr hkP with hD
  have hmk : D.m ≤ k := datum_index hk P hP hu hr hkP
  have hOp : ∀ n, 1 ≤ n → n ≤ k → BoydTeam.T4.Oout P n ≤ B n 1 := fun n h1 h2 => by
    have := hO n h1 h2 1 (Or.inl rfl); simpa using this
  have hOm : ∀ n, 1 ≤ n → n ≤ k → -BoydTeam.T4.Oout P n ≤ B n (-1) := fun n h1 h2 => by
    have := hO n h1 h2 (-1) (Or.inr rfl); push_cast at this; linarith
  have hbox : ∀ n, 1 ≤ n → n < D.m →
      ((-B n 1 : ℚ) : ℝ) ≤ -BoydTeam.T4.Oout P n ∧ -BoydTeam.T4.Oout P n ≤ ((B n (-1) : ℚ) : ℝ) := by
    intro n h1 h2
    refine ⟨?_, hOm n h1 (by omega)⟩
    push_cast; linarith [hOp n h1 (by omega)]
  have hT : (((D.m : ℚ) - B D.m sgZ - 2 * D.m * sh : ℚ) : ℝ) = D.m - (B D.m sgZ : ℝ) - 2 * D.m * sh := by
    push_cast; ring
  rcases hacc with h | h | h | ⟨-, h⟩ | ⟨h3, h⟩ | ⟨h4, h⟩ | ⟨h5, h⟩
  · exact absurd h.1 (by omega)
  · exact absurd h.1 (by omega)
  · exact absurd h.1 (by omega)
  · refine BoydTeam.T3.datum_mode_direct hk P hP hu hr hkP (fun n => ((bmaxQ B n : ℚ) : ℝ)) ?_ ?_ ?_
    · intro n h1 h2
      obtain ⟨a, b⟩ := hbox n h1 h2
      rw [abs_le]
      simp only [bmaxQ]
      push_cast at a b ⊢
      constructor
      · linarith [le_max_right ((B n 1 : ℚ) : ℝ) ((B n (-1) : ℚ) : ℝ)]
      · linarith [le_max_left ((B n 1 : ℚ) : ℝ) ((B n (-1) : ℚ) : ℝ)]
    · rcases hsgZ with rfl | rfl <;> simp
    · rw [← hT]; exact h
  · obtain ⟨a1, b1⟩ := hbox 1 le_rfl (by omega)
    obtain ⟨a2, b2⟩ := hbox 2 (by norm_num) (by omega)
    exact BoydTeam.T3.datum_bb3 hk P hP hu hr hkP h3 h hx1 hx2 a1 b1 a2 b2 hT
  · obtain ⟨a1, b1⟩ := hbox 1 le_rfl (by omega)
    obtain ⟨a2, b2⟩ := hbox 2 (by norm_num) (by omega)
    obtain ⟨a3, b3⟩ := hbox 3 (by norm_num) (by omega)
    exact BoydTeam.T3.datum_bb4 hk P hP hu hr hkP h4 h hx1 hx2 a1 b1 a2 b2 a3 b3 hT
  · obtain ⟨a1, b1⟩ := hbox 1 le_rfl (by omega)
    obtain ⟨a2, b2⟩ := hbox 2 (by norm_num) (by omega)
    obtain ⟨a3, b3⟩ := hbox 3 (by norm_num) (by omega)
    obtain ⟨a4, b4⟩ := hbox 4 (by norm_num) (by omega)
    exact BoydTeam.T3.datum_bb5 hk P hP hu hr hkP h5 h hx1 hx2 a1 b1 a2 b2 a3 b3 a4 b4 hT

end modes

/-! ## 3. The remaining hypothesis for k = 4, d = 44..48 -/

/-- `d · log house(P) < L0` for a counterexample (as in `BoydAssembly.boyd_of_stage`). -/
theorem L_lt_of_not_boyd {θ : ℝ} (hθ : θ ^ 3 = θ + 1) {P : ℤ[X]} (hP : Admissible P) (hu : IsUnit (P.coeff 0))
    (hB : ¬ BoydIneq θ P) :
    ∃ β0 ∈ BoydAssembly.rts P, (∀ β ∈ BoydAssembly.rts P, ‖β‖ ≤ ‖β0‖) ∧
      (P.natDegree : ℝ) * Real.log ‖β0‖ < ((L0q : ℚ) : ℝ) := by
  obtain ⟨β0, hβ0, hmax⟩ := exists_max_root hP
  refine ⟨β0, hβ0, hmax, ?_⟩
  have hG : ‖β0‖ ^ P.natDegree < θ ^ ((3 : ℝ) / 2) := by
    by_contra h
    push Not at h
    exact hB ⟨β0, hβ0, h⟩
  have h1 := one_le_max hP hu hmax
  have hθ1 := theta_gt_one hθ
  have hp2 : (1 : ℝ) ≤ (p2q : ℝ) := by unfold p2q; norm_num
  have hθp := BoydF345Chain.theta_lt hθ hθ1.le hp2 p2_cubic
  have hL0 := BoydF345Chain.L0_gt (by linarith) hθp exp_L0_gt
  have hGpos : 0 < ‖β0‖ ^ P.natDegree := pow_pos (by linarith) _
  have hlogG := BoydF345Chain.logG_lt (by linarith) hGpos hG hL0
  rw [Real.log_pow] at hlogG
  exact hlogG

/-- **Remaining hypothesis of row k = 4 over the stages `specs` (used for d = 44..48), with the bound restricted to
the program's candidates (audit C10).**  See the module docstring for the plain meaning of each field. -/
structure CellsEP (θ : ℝ) (specs : List StageSpec) (certs : List (List CertRaw)) where
  /-- split trees (program data; `.leaf` where the program did not split) -/
  Ts : StageSpec → ℕ → ℕ → SplitTree
  /-- every leaf passes the program's test for the indices `m < 4` (or the skip test), with the program's own
  rationals `sh = R(sinh_up(x2))` and `B = cell_B` (standard certificates) -/
  acceptedLow : ∀ sp ∈ specs, ∀ c, progMem 4 sp.slo sp.shi sp.ns sp.nx (Ts sp) c →
    LeafAcceptLow 4 (Rup (sinhUpQ c.x2)) c.x1 c.x2 (progBQ 4 specs certs sp c)
  /-- every annulus certificate of the stages satisfies the conditions of Lemma B (fc_NOTE.md) for its annulus
  (`python fc_region.py verify <file>`) -/
  annValid : ∀ sp ∈ specs, ∀ a ∈ certsOf specs certs sp, ∀ ro ri : QR, a.ann = some (ro, ri) →
    ∃ C : BoydTeam.T4.CertData, CertMatch a C ∧
      BoydTeam.T4.CertValidAnn ((L0q : ℚ) : ℝ) C ((qv ro : ℚ) : ℝ) ((qv ri : ℚ) : ℝ)
  /-- the standard cell bounds bound the actual outside sums `Oout P n` (certificate lemma / trivial bound) -/
  obound : ∀ sp ∈ specs, ∀ P : ℤ[X], Admissible P → IsUnit (P.coeff 0) → ¬ Reciprocal P → kIn P = 4 →
    ¬ BoydIneq θ P → ∀ c, progMem 4 sp.slo sp.shi sp.ns sp.nx (Ts sp) c →
      (c.s1 : ℝ) ≤ 1 / (P.natDegree : ℝ) → 1 / (P.natDegree : ℝ) ≤ c.s2 →
      (c.x1 : ℝ) ≤ xOut P → xOut P ≤ c.x2 →
      ∀ n, 1 ≤ n → n ≤ 4 → ∀ sg : ℤ, (sg = 1 ∨ sg = -1) →
        (sg : ℝ) * BoydTeam.T4.Oout P n ≤ progBQ 4 specs certs sp c n sg
  /-- top index `m = 4`, at the configuration of a counterexample in the leaf, with `sg` the sign of `S_4`:
  the program's acceptance with the standard bound, or an accepted mode with the standard bound, or an accepted
  mode with the bound `annBQ` of a candidate annulus certificate whose confinement test passes there
  (what `fc_core.prove_box_ann` establishes on the parameter box containing the configuration) -/
  top : ∀ sp ∈ specs, ∀ P (hP : Admissible P) (hu : IsUnit (P.coeff 0)) (hr : ¬ Reciprocal P) (hk : kIn P = 4),
    ¬ BoydIneq θ P → ∀ c, progMem 4 sp.slo sp.shi sp.ns sp.nx (Ts sp) c →
      (c.s1 : ℝ) ≤ 1 / (P.natDegree : ℝ) → 1 / (P.natDegree : ℝ) ≤ c.s2 →
      (c.x1 : ℝ) ≤ xOut P → xOut P ≤ c.x2 →
      (datum 4 (by norm_num) P hP hu hr hk).m = 4 → ∀ sg : ℤ, (sg = 1 ∨ sg = -1) →
      sigOf (datum 4 (by norm_num) P hP hu hr hk) = (sg : ℝ) →
      AccMS 4 sg (Rup (sinhUpQ c.x2)) c.x1 c.x2 (progBQ 4 specs certs sp c) ∨
      Mode 4 (xOut P) ((Rup (sinhUpQ c.x2) : ℚ) : ℝ) ((progBQ 4 specs certs sp c 4 sg : ℚ) : ℝ)
        (((datum 4 (by norm_num) P hP hu hr hk).S 4 : ℚ) : ℝ) ((datum 4 (by norm_num) P hP hu hr hk).I 4)
        (sg : ℝ) ∨
      ∃ a ∈ annCands (certsOf specs certs sp) 4 c sg, ∃ ro ri : QR, a.ann = some (ro, ri) ∧
        AnnConfirmed hP hu hr 4 hk.symm.le ((qv ro : ℚ) : ℝ) ((qv ri : ℚ) : ℝ) ∧
        Mode 4 (xOut P) ((Rup (sinhUpQ c.x2) : ℚ) : ℝ) ((annBQ a 4 c : ℚ) : ℝ)
          (((datum 4 (by norm_num) P hP hu hr hk).S 4 : ℚ) : ℝ) ((datum 4 (by norm_num) P hP hu hr hk).I 4)
          (sg : ℝ)

theorem mem_certsOf_of_annCands {L : List CertRaw} {k : ℕ} {c : CellQ} {sg : ℤ} {a : CertRaw}
    (h : a ∈ annCands L k c sg) :
    a ∈ L ∧ a.n = k ∧ a.sig = sg ∧ c.s2 * a.d0 ≤ 1 := by
  unfold annCands at h
  rw [List.mem_filter] at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact ⟨h.1, h.2.1.1.2, h.2.1.2, h.2.2⟩

/-- **Validity of a confirmed annulus bound** (T4's confinement lemma `annulus_obound`): if the annulus
certificate `a` (`n = 4`, `sig = sg`, `s2 d0 ≤ 1`) satisfies Lemma B and its confinement test passes at the
configuration, then `sg · Oout P 4 ≤ annBQ a`. -/
theorem ann_bound {θ : ℝ} (hθ : θ ^ 3 = θ + 1) {P : ℤ[X]} (hP : Admissible P) (hu : IsUnit (P.coeff 0))
    (hr : ¬ Reciprocal P) (hkP : kIn P = 4) (hB : ¬ BoydIneq θ P) {c : CellQ}
    (a1 : (c.s1 : ℝ) ≤ 1 / (P.natDegree : ℝ)) (a2 : 1 / (P.natDegree : ℝ) ≤ c.s2)
    (a3 : (c.x1 : ℝ) ≤ xOut P) (a4 : xOut P ≤ c.x2) {a : CertRaw} {C : BoydTeam.T4.CertData}
    (hCm : CertMatch a C) {ro ri : QR}
    (hv : BoydTeam.T4.CertValidAnn ((L0q : ℚ) : ℝ) C ((qv ro : ℚ) : ℝ) ((qv ri : ℚ) : ℝ))
    {sg : ℤ} (han : a.n = 4) (hasig : a.sig = sg) (had0 : c.s2 * a.d0 ≤ 1)
    (hconf : AnnConfirmed hP hu hr 4 hkP.symm.le ((qv ro : ℚ) : ℝ) ((qv ri : ℚ) : ℝ)) :
    (sg : ℝ) * BoydTeam.T4.Oout P 4 ≤ ((annBQ a 4 c : ℚ) : ℝ) := by
  obtain ⟨hCn, hCsig, hCd0, hClam, hCa, hCw0, hCw1⟩ := hCm
  obtain ⟨β0, hβ0, hmax, hL⟩ := L_lt_of_not_boyd hθ hP hu hB
  have hL0 : (0 : ℝ) < ((L0q : ℚ) : ℝ) := by unfold L0q; norm_num
  have hd0 : (c.s2 : ℝ) * C.d0 ≤ 1 := by
    rw [hCd0]; exact_mod_cast had0
  have hcorner : cornerMax (certBound C.lam ((L0q : ℚ) : ℝ) C.a C.w0 C.w1 (kIn P)) c.s1 c.s2 c.x1 c.x2 ≤
      ((annBQ a 4 c : ℚ) : ℝ) := by
    rw [hClam, hCa, hCw0, hCw1, hkP]
    rw [← cornerQ_cast a 4 c.s1 c.s2 c.x1 c.x2]
    unfold annBQ
    exact_mod_cast (Rup_gt _).le
  have key := BoydTeam.T4.annulus_obound hP hu hr (by omega) (m := 4) hkP.symm.le hL0 hv hconf hβ0 hmax hL
    a1 a2 a3 a4 hd0 hcorner
  rw [hCsig, hCn, han, hasig] at key
  exact key

set_option maxHeartbeats 1000000 in
/-- **`CellsEP ⟹ CellsE`** (PROVED).  The bound `B'` of `CellsE` is the standard cell bound or the bound of a
confirmed annulus candidate; its validity `sig · O_m ≤ B'` is proved (from `obound`, resp. from T4's confinement
lemma `annulus_obound` with `annValid`), and the mode comes from the program's acceptance (`m < 4`) or `top`. -/
def CellsEP.toE {θ : ℝ} (hθ : θ ^ 3 = θ + 1) {specs : List StageSpec} {certs : List (List CertRaw)}
    (F : CellsEP θ specs certs) : CellsE θ 4 specs (datum 4 (by norm_num)) where
  Ts := F.Ts
  cells := by
    intro sp hsp P hP hu hr hkP hB c hc a1 a2 a3 a4
    have hO := F.obound sp hsp P hP hu hr hkP hB c hc a1 a2 a3 a4
    set D := datum 4 (by norm_num) P hP hu hr hkP with hD
    have hm1 : 1 ≤ D.m := D.hm1
    have hmk : D.m ≤ 4 := datum_index (by norm_num) P hP hu hr hkP
    obtain ⟨sgZ, hsgZ, hsigR⟩ : ∃ sgZ : ℤ, (sgZ = 1 ∨ sgZ = -1) ∧ sigOf D = (sgZ : ℝ) := by
      rcases (sigOf_spec D).1 with h | h
      · exact ⟨1, Or.inl rfl, by rw [h]; simp⟩
      · exact ⟨-1, Or.inr rfl, by rw [h]; simp⟩
    -- the standard bound is valid
    have hstd : sigOf D * D.O D.m ≤ ((progBQ 4 specs certs sp c D.m sgZ : ℚ) : ℝ) := by
      rw [datum_O, hsigR]; exact hO _ hm1 hmk sgZ hsgZ
    have hlow := F.acceptedLow sp hsp c hc
    by_cases hskip : 4 * Rup (sinhUpQ c.x2) < 1
    · exact ⟨_, hstd, Mode.skip (by exact_mod_cast hskip)⟩
    have hall : ∀ m, 1 ≤ m → m < 4 → ∀ sg : ℤ, (sg = 1 ∨ sg = -1) →
        AccMS m sg (Rup (sinhUpQ c.x2)) c.x1 c.x2 (progBQ 4 specs certs sp c) := by
      rcases hlow with h | h
      · exact absurd h hskip
      · exact h
    by_cases hm4 : D.m = 4
    · have htop := F.top sp hsp P hP hu hr hkP hB c hc a1 a2 a3 a4 hm4 sgZ hsgZ hsigR
      rw [hsigR]
      rw [hsigR] at hstd
      rcases htop with hacc | hmode | ⟨a, ha, ro, ri, hann, hconf, hmode⟩
      · refine ⟨_, hstd, ?_⟩
        have hacc' : AccMS D.m sgZ (Rup (sinhUpQ c.x2)) c.x1 c.x2 (progBQ 4 specs certs sp c) := by
          rw [hm4]; exact hacc
        exact mode_ge3_of (by norm_num) P hP hu hr hkP _ _ _ _ a3 a4 hO hsgZ (by show 2 < D.m; omega) hacc'
      · refine ⟨_, hstd, ?_⟩
        rw [hm4]; exact hmode
      · obtain ⟨haL, han, hasig, had0⟩ := mem_certsOf_of_annCands ha
        obtain ⟨C, hCm, hv⟩ := F.annValid sp hsp a haL ro ri hann
        have key := ann_bound hθ hP hu hr hkP hB a1 a2 a3 a4 hCm hv han hasig had0 hconf
        refine ⟨((annBQ a 4 c : ℚ) : ℝ), ?_, ?_⟩
        · rw [datum_O, hm4]; exact key
        · rw [hm4]; exact hmode
    · -- `m < 4`: the program's own acceptance with the standard bound
      refine ⟨_, hstd, ?_⟩
      by_cases hm2 : D.m ≤ 2
      · have := mode_le2_of (by norm_num) P hP hu hr hkP (by norm_num) _ _ _ _ a4 hO
          (fun m h1 h2 sg hsg => hall m h1 (by omega) sg hsg) hm2
        rw [hsigR] at this ⊢
        rcases hsgZ with rfl | rfl
        · push_cast at this ⊢; rwa [BR_one] at this
        · push_cast at this ⊢; rwa [BR_neg] at this
      · rw [hsigR]
        exact mode_ge3_of (by norm_num) P hP hu hr hkP _ _ _ _ a3 a4 hO hsgZ (by show 2 < D.m; omega)
          (hall D.m hm1 (by omega) sgZ hsgZ)

/-- The five stages `d = 44..48` of row k = 4 with the restricted hypothesis. -/
theorem boyd_k4_4448 {θ : ℝ} (hθ : θ ^ 3 = θ + 1)
    (F : CellsEP θ (BoydTeam.T2.specsK4.take 5) (BoydTeam.T2.CertData.certsK4.take 5))
    {P : ℤ[X]} (hP : Admissible P) (hu : IsUnit (P.coeff 0)) (hr : ¬ Reciprocal P) (hk : kIn P = 4)
    (h1 : 44 ≤ P.natDegree) (h2 : P.natDegree ≤ 48) : BoydIneq θ P := by
  obtain ⟨sp, hsp, hwf, hlo, hhi⟩ := k4_4448_stage P.natDegree h1 h2
  exact boyd_of_CellsE_at hθ (F.toE hθ) hsp hwf hP hu hr hk hlo hhi

end

end BoydTeam.T10b

#print axioms BoydTeam.T10b.cornerQ_cast
#print axioms BoydTeam.T10b.CellsEP.toE
#print axioms BoydTeam.T10b.boyd_k4_4448
