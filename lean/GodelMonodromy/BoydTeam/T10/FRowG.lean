import Mathlib
import GodelMonodromy.BoydAssembly

/-!
# T10: certificate rows with the code's cell model (bounds per `(m, sig)`)

AI-only (Lean team member T10, integrator, 12 Dec 2026), unrefereed.  New file; edits nothing.

`BoydAssembly.FRowInputs` fixes its stages (hence one bound `Bfun i j` per cell) before `P`, while the region
programs (`unified/spec_region.py`, `f345_code/pipe.py`, `f_code/fverify.py`) compute a bound `B(m, sig)` per cell
AND per `(m, sig)` and test acceptance per `(m, sig)`.  So `FRowInputs.cells` asks for more than the programs
check.  Here a stage carries `B i j m sig`; the per-configuration `Stage` handed to `BoydAssembly.boyd_of_stage` is
built after `m = R.m` and `sig = sigOf R` are known.  The index bound `m ≤ k` (the programs test only
`m = 1..k`) is an explicit field.

Plain statement of `boyd_of_FRowG`: let `P` be admissible, a unit, non-reciprocal, with `k` roots in `|z| < 1`
and degree `d ≥ dmin`.  Assume `FRowGInputs θ k dmin` (stage list covering `d ≥ dmin`, stage numerics, reduction
data, index bound, and for each cell: `sig O_m ≤ B(m, sig)` and the acceptance test in one of the modes of
`BoydF345Chain.Mode`), and no root on the unit circle.  Then `house(P)^d ≥ θ^{3/2}`.
-/

namespace BoydTeam.T10

open Polynomial BoydF345Chain BoydAssembly

noncomputable section

/-- A stage with per-`(m, sig)` cell bounds: `B i j m sig ≥ sig O_m` on cell `(i, j)`. -/
structure StageG where
  k : ℕ
  slo : ℝ
  shi : ℝ
  ns : ℕ
  nx : ℕ
  L0 : ℝ
  p2 : ℝ
  B : ℕ → ℕ → ℕ → ℝ → ℝ
  sh : ℕ → ℕ → ℝ

/-- The `BoydAssembly.Stage` for one `(m, sig)`. -/
def StageG.toStage (st : StageG) (m : ℕ) (sig : ℝ) : Stage :=
  { k := st.k, slo := st.slo, shi := st.shi, ns := st.ns, nx := st.nx, L0 := st.L0, p2 := st.p2,
    Bfun := fun i j => st.B i j m sig, sh := st.sh }

theorem StageG.numerics_any (st : StageG) {m m' : ℕ} {s s' : ℝ} (h : StageNumerics (st.toStage m s)) :
    StageNumerics (st.toStage m' s') :=
  { hns := h.hns, hnx := h.hnx, hL0 := h.hL0, hp2 := h.hp2, hp2c := h.hp2c, hexp := h.hexp, hshv := h.hshv }

/-- HYPOTHESIS bundle for certificate row `k`, `d ≥ dmin`, in the code's cell model.
* `numerics`: `StageNumerics` (grid sizes, `p2³ − p2 − 1 > 0`, `exp(2 L0) > p2³`, `sinh(x2) ≤ sh` per cell);
* `cover`: the stages cover every `d ≥ dmin`;
* `R`: ONE chosen reduction datum per `P` (T2: from `SchurInputK k` + the affine formula).  The other fields
  speak about this datum, not about every `ReductionData P` (which does not pin `C`, `m`, `O` to `P`);
* `index`: its first index satisfies `m ≤ k`;
* `cells`: for the configuration's `(m, sig)`, on its cell: `sig O_m ≤ B(m, sig)` (certificate lemma) and the
  cell is accepted in a mode of `BoydF345Chain.Mode` with that bound (program output + Schur closed forms /
  branch and bound). -/
structure FRowGInputs (θ : ℝ) (k dmin : ℕ) where
  R : ∀ P : ℤ[X], Admissible P → IsUnit (P.coeff 0) → ¬ Reciprocal P → kIn P = k → ReductionData P
  index : ∀ P hP hu hr hk, (R P hP hu hr hk).m ≤ k
  stages : List StageG
  numerics : ∀ st ∈ stages, StageNumerics (st.toStage 0 0) ∧ st.k = k
  cover : ∀ d : ℕ, dmin ≤ d → ∃ st ∈ stages, st.slo ≤ 1 / (d : ℝ) ∧ 1 / (d : ℝ) ≤ st.shi
  cells : ∀ st ∈ stages, ∀ P hP hu hr hk,
    st.slo ≤ 1 / (P.natDegree : ℝ) → 1 / (P.natDegree : ℝ) ≤ st.shi → ¬ BoydIneq θ P →
    CellsValid (st.toStage (R P hP hu hr hk).m (sigOf (R P hP hu hr hk))) P.natDegree (xOut P)
      (R P hP hu hr hk).m (sigOf (R P hP hu hr hk)) (((R P hP hu hr hk).S (R P hP hu hr hk).m : ℚ) : ℝ)
      ((R P hP hu hr hk).I (R P hP hu hr hk).m) ((R P hP hu hr hk).O (R P hP hu hr hk).m)

/-- **Certificate row `k`, `d ≥ dmin`, code cell model.** -/
theorem boyd_of_FRowG {θ : ℝ} (hθ : θ ^ 3 = θ + 1) {k dmin : ℕ} (F : FRowGInputs θ k dmin)
    (Hnu : NoUnimodularInput) {P : ℤ[X]} (hP : Admissible P)
    (hunit : IsUnit (P.coeff 0)) (hnr : ¬ Reciprocal P) (hk : kIn P = k) (hd : dmin ≤ P.natDegree) :
    BoydIneq θ P := by
  obtain ⟨st, hst, hlo, hhi⟩ := F.cover _ hd
  obtain ⟨hnum, hstk⟩ := F.numerics st hst
  exact boyd_of_stage hθ hP hunit (Hnu P hP hnr) (F.R P hP hunit hnr hk) _ (st.numerics_any hnum)
    (hstk.trans hk.symm) hlo hhi (F.cells st hst P hP hunit hnr hk hlo hhi)

/-- The old bundle plus the index bound for a chosen datum gives the new one (take `B i j m sig := Bfun i j`),
so `FRowGInputs` is never stronger than `FRowInputs`. -/
def FRowGInputs.ofFRow {θ : ℝ} {k dmin : ℕ} (F : FRowInputs θ k dmin)
    (R : ∀ P : ℤ[X], Admissible P → IsUnit (P.coeff 0) → ¬ Reciprocal P → kIn P = k → ReductionData P)
    (Hidx : ∀ P hP hu hr hk, (R P hP hu hr hk).m ≤ k) : FRowGInputs θ k dmin where
  R := R
  index := Hidx
  stages := F.stages.map (fun st =>
    StageG.mk st.k st.slo st.shi st.ns st.nx st.L0 st.p2 (fun i j _ _ => st.Bfun i j) st.sh)
  numerics := by
    intro st' hst'
    obtain ⟨st, hst, rfl⟩ := List.mem_map.mp hst'
    obtain ⟨h, hk⟩ := F.numerics st hst
    exact ⟨⟨h.hns, h.hnx, h.hL0, h.hp2, h.hp2c, h.hexp, h.hshv⟩, hk⟩
  cover := by
    intro d hd
    obtain ⟨st, hst, h1, h2⟩ := F.cover d hd
    exact ⟨_, List.mem_map.mpr ⟨st, hst, rfl⟩, h1, h2⟩
  cells := by
    intro st' hst' P hP hu hr hk hlo hhi hB
    obtain ⟨st, hst, rfl⟩ := List.mem_map.mp hst'
    exact F.cells st hst P hP hu hr hk hlo hhi _ hB

end

end BoydTeam.T10

#print axioms BoydTeam.T10.boyd_of_FRowG
