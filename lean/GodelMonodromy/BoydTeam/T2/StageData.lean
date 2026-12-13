import GodelMonodromy.BoydTeam.T2.Adaptive
import GodelMonodromy.BoydTeam.T10.Rows

/-!
# T2: the stage lists of the certificate rows as Lean data; `numerics` and `cover` proved
(AI-only, unrefereed, 13 Dec 2026)

For rows k = 2, 3, 4, 5 the programs ran one region check per stage "degrees d0 ≤ d ≤ d1" (`d1 = ∞` allowed),
on the grid `s ∈ [1/d1, 1/d0]` (`1/∞ = 0`) cut into `ns` s-cells and `nx` x-cells, with `L0 = 4218070/10^7`,
`p2 = 13247180/10^7`, `sh = R(sinh_up(x2))`.  The stage list of each row is written below as data (`StageSpec`),
read from the "PROOF OK ... (Arb-proved only)" lines of the logs:

* k = 2: `unified/region.log` (spec_region.py, 16:39 and 15:44): 22-24, 24-27, 27-31, 31-41, 41-∞.
* k = 3: `f345_code/region.log` (f7_region.py, adaptive): 31 (17:13), 32 (16:02), 33 (15:56), 34 (15:51);
  `unified/region.log` (spec_region.py, 16:20-16:21): 35, 36, 37, 38, 39, 40, 41-44, 44-50, 50-60, 60-80, 80-120,
  120-∞.
* k = 4: `f345_code/region.log` (fc_region.py, confinement, adaptive): 44 (18:59), 45 (18:41), 46 (18:10),
  47 (17:37), 48 (17:04); `unified/region.log`: 49-53 (adaptive, 16:28), 54-55, 56-60, 60-66, 66-76, 76-95, 95-130,
  130-∞ (16:29-16:38).
* k = 5: `f345_code/region.log` (f3_region.py, nx = 480, ns = 1): 75 (18:57), 76-77 (18:28); `unified/region.log`:
  78-80 (20:28), 81-84 (20:32), 85-90 (20:32), 91-100 (20:28), 121-160 (20:28); `f345_code/region.log`
  (pipe.py region): 101-120 (17:20), 161-∞ (15:50).

Grid sizes: spec_region.py, f7_region.py, fc_region.py and pipe.py all use `nx = 160` and
`ns = 1` (single degree), `6` (`d1 = ∞`), `3` (otherwise) (`progSpec`); f3_region.py runs used `nx = 480, ns = 1`
as logged.  Stages marked adaptive (k = 3 d 31-34, k = 4 d 44-53) refine x-cells; for those the `cells` field is
true in the adaptive model of `Adaptive.lean`, not in the uniform `StageG` model (numerics and cover are the same).
k = 4 d 44-48 additionally use the confinement-annulus certificates of fc_region.py inside their cell bounds.

Proved here (kernel: `decide` on the lists, `norm_num`-free): every stage is well formed (`wfB`), every row's list
covers all `d ≥ dmin` (`coverB`), hence `FRowRest.numerics`/`.cover` and `K2Rest.numerics`/`.cover` for stage
lists built from these specs with ANY cell bounds `B` (the bounds belong to the `cells`/`accepted` fields).
-/

namespace BoydTeam.T2

open Polynomial BoydAssembly BoydF345Chain

noncomputable section

/-- A stage: degrees `d0 ≤ d ≤ d1` (`d1 = none`: `∞`), grid `ns × nx`. -/
structure StageSpec where
  d0 : ℕ
  d1 : Option ℕ
  ns : ℕ
  nx : ℕ

/-- The programs' default grid (`nx = 160`; `ns = 1, 6, 3`). -/
def progSpec (d0 : ℕ) (d1 : Option ℕ) : StageSpec :=
  ⟨d0, d1, (match d1 with | none => 6 | some e => if e = d0 then 1 else 3), 160⟩

/-- `s_lo = 1/d1` (`0` for `∞`). -/
def StageSpec.slo (sp : StageSpec) : ℚ := match sp.d1 with | none => 0 | some e => 1 / (e : ℚ)
/-- `s_hi = 1/d0`. -/
def StageSpec.shi (sp : StageSpec) : ℚ := 1 / (sp.d0 : ℚ)

/-- Does the stage contain degree `d`? -/
def StageSpec.contains (sp : StageSpec) (d : ℕ) : Bool :=
  decide (sp.d0 ≤ d) && (match sp.d1 with | none => true | some e => decide (d ≤ e))

/-- Well formed for row `k`: `ns, nx > 0`, `0 < d0`, `k ≤ d0`, `d0 ≤ d1`. -/
def StageSpec.wfB (k : ℕ) (sp : StageSpec) : Bool :=
  decide (0 < sp.ns) && decide (0 < sp.nx) && decide (0 < sp.d0) && decide (k ≤ sp.d0) &&
    (match sp.d1 with | none => true | some e => decide (sp.d0 ≤ e))

/-- Finite cover check: every `dmin ≤ d ≤ D` is in some stage, and some `∞` stage starts at `≤ D`. -/
def coverB (specs : List StageSpec) (dmin D : ℕ) : Bool :=
  (List.range (D + 1)).all (fun d => decide (d < dmin) || specs.any (fun sp => sp.contains d)) &&
    specs.any (fun sp => sp.d1.isNone && decide (sp.d0 ≤ D))

theorem StageSpec.wf_props {k : ℕ} {sp : StageSpec} (h : sp.wfB k = true) :
    0 < sp.ns ∧ 0 < sp.nx ∧ 0 ≤ sp.slo ∧ sp.slo ≤ sp.shi ∧ (k : ℚ) * sp.shi ≤ 1 := by
  obtain ⟨d0, d1, ns, nx⟩ := sp
  simp only [StageSpec.wfB, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨hns, hnx⟩, hd0⟩, hk⟩, h1⟩ := h
  have hd0' : (0 : ℚ) < d0 := by exact_mod_cast hd0
  have hk' : (k : ℚ) ≤ d0 := by exact_mod_cast hk
  refine ⟨hns, hnx, ?_, ?_, ?_⟩
  · cases d1 <;> simp [StageSpec.slo]
  · cases d1 with
    | none => simp only [StageSpec.slo, StageSpec.shi]; positivity
    | some e =>
      simp only [decide_eq_true_eq] at h1
      have he : (d0 : ℚ) ≤ e := by exact_mod_cast h1
      simp only [StageSpec.slo, StageSpec.shi]
      exact one_div_le_one_div_of_le hd0' he
  · simp only [StageSpec.shi]
    rw [mul_one_div, div_le_one hd0']; exact hk'

theorem StageSpec.contains_bounds {sp : StageSpec} {d : ℕ} (hd0 : 0 < sp.d0) (h : sp.contains d = true) :
    ((sp.slo : ℚ) : ℝ) ≤ 1 / (d : ℝ) ∧ 1 / (d : ℝ) ≤ ((sp.shi : ℚ) : ℝ) := by
  obtain ⟨d0, d1, ns, nx⟩ := sp
  simp only [StageSpec.contains, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨h0, h1⟩ := h
  simp only at hd0 h0
  have hd0' : (0 : ℝ) < d0 := by exact_mod_cast hd0
  have hle : (d0 : ℝ) ≤ d := by exact_mod_cast h0
  refine ⟨?_, ?_⟩
  · cases d1 with
    | none => simp only [StageSpec.slo]; push_cast; positivity
    | some e =>
      simp only [decide_eq_true_eq] at h1
      have he : (d : ℝ) ≤ e := by exact_mod_cast h1
      simp only [StageSpec.slo]; push_cast
      exact one_div_le_one_div_of_le (lt_of_lt_of_le hd0' hle) he
  · simp only [StageSpec.shi]; push_cast
    exact one_div_le_one_div_of_le hd0' hle

/-- **Cover from the finite check.** -/
theorem cover_of_coverB {k : ℕ} {specs : List StageSpec} {dmin D : ℕ}
    (hwf : specs.all (StageSpec.wfB k) = true) (hc : coverB specs dmin D = true) :
    ∀ d : ℕ, dmin ≤ d → ∃ sp ∈ specs,
      ((sp.slo : ℚ) : ℝ) ≤ 1 / (d : ℝ) ∧ 1 / (d : ℝ) ≤ ((sp.shi : ℚ) : ℝ) := by
  simp only [coverB, Bool.and_eq_true, List.all_eq_true, List.mem_range, Bool.or_eq_true,
    decide_eq_true_eq, List.any_eq_true] at hc
  obtain ⟨hfin, ⟨spi, hspi, hinf⟩⟩ := hc
  have hd0 : ∀ sp ∈ specs, 0 < sp.d0 := by
    intro sp hsp
    have := List.all_eq_true.mp hwf sp hsp
    simp only [StageSpec.wfB, Bool.and_eq_true, decide_eq_true_eq] at this
    exact this.1.1.2
  intro d hd
  rcases Nat.lt_or_ge D d with hD | hD
  · simp only [Option.isNone_iff_eq_none] at hinf
    refine ⟨spi, hspi, StageSpec.contains_bounds (hd0 spi hspi) ?_⟩
    simp only [StageSpec.contains, hinf.1, Bool.and_true, decide_eq_true_eq]
    omega
  · rcases hfin d (by omega) with h | ⟨sp, hsp, hcs⟩
    · omega
    · exact ⟨sp, hsp, StageSpec.contains_bounds (hd0 sp hsp) hcs⟩

/-! ## The stage lists (data) -/

def specsK2 : List StageSpec :=
  [progSpec 22 (some 24), progSpec 24 (some 27), progSpec 27 (some 31), progSpec 31 (some 41), progSpec 41 none]

def specsK3 : List StageSpec :=
  [progSpec 31 (some 31), progSpec 32 (some 32), progSpec 33 (some 33), progSpec 34 (some 34),
   progSpec 35 (some 35), progSpec 36 (some 36), progSpec 37 (some 37), progSpec 38 (some 38),
   progSpec 39 (some 39), progSpec 40 (some 40), progSpec 41 (some 44), progSpec 44 (some 50),
   progSpec 50 (some 60), progSpec 60 (some 80), progSpec 80 (some 120), progSpec 120 none]

def specsK4 : List StageSpec :=
  [progSpec 44 (some 44), progSpec 45 (some 45), progSpec 46 (some 46), progSpec 47 (some 47),
   progSpec 48 (some 48), progSpec 49 (some 53), progSpec 54 (some 55), progSpec 56 (some 60),
   progSpec 60 (some 66), progSpec 66 (some 76), progSpec 76 (some 95), progSpec 95 (some 130),
   progSpec 130 none]

def specsK5 : List StageSpec :=
  [⟨75, some 75, 1, 480⟩, ⟨76, some 77, 1, 480⟩, progSpec 78 (some 80), progSpec 81 (some 84),
   progSpec 85 (some 90), progSpec 91 (some 100), progSpec 101 (some 120), progSpec 121 (some 160),
   progSpec 161 none]

theorem wf_K2 : specsK2.all (StageSpec.wfB 2) = true := by decide
theorem wf_K3 : specsK3.all (StageSpec.wfB 3) = true := by decide
theorem wf_K4 : specsK4.all (StageSpec.wfB 4) = true := by decide
theorem wf_K5 : specsK5.all (StageSpec.wfB 5) = true := by decide

theorem cover_K2 : coverB specsK2 22 41 = true := by decide
theorem cover_K3 : coverB specsK3 31 120 = true := by decide
theorem cover_K4 : coverB specsK4 44 130 = true := by decide
theorem cover_K5 : coverB specsK5 75 161 = true := by decide

/-! ## Stages in T10's models, with any cell bounds -/

/-- T10's `StageG` for a spec (program constants, program `sh`), with cell bounds `B`. -/
def StageSpec.toG (k : ℕ) (sp : StageSpec) (B : ℕ → ℕ → ℕ → ℝ → ℝ) : BoydTeam.T10.StageG :=
  ⟨k, (sp.slo : ℝ), (sp.shi : ℝ), sp.ns, sp.nx, (L0q : ℝ), (p2q : ℝ), B,
    padSh k sp.slo sp.shi sp.ns sp.nx⟩

/-- T10's `K2Stage` for a spec, with cell bounds `B`. -/
def StageSpec.toK2 (sp : StageSpec) (B : ℕ → ℕ → ℕ → ℝ → ℝ) : BoydTeam.T10.K2Stage :=
  ⟨(sp.slo : ℝ), (sp.shi : ℝ), sp.ns, sp.nx, (L0q : ℝ), (p2q : ℝ), B, padSh 2 sp.slo sp.shi sp.ns sp.nx⟩

/-- Stage list of row `k` in T10's model, cell bounds chosen per spec. -/
def stagesG (k : ℕ) (specs : List StageSpec) (Bs : StageSpec → ℕ → ℕ → ℕ → ℝ → ℝ) :
    List BoydTeam.T10.StageG :=
  specs.map (fun sp => sp.toG k (Bs sp))

def stagesK2 (specs : List StageSpec) (Bs : StageSpec → ℕ → ℕ → ℕ → ℝ → ℝ) : List BoydTeam.T10.K2Stage :=
  specs.map (fun sp => sp.toK2 (Bs sp))

/-- Field `numerics` of `T10.FRowRest θ k dmin R`. -/
theorem stagesG_numerics {k : ℕ} {specs : List StageSpec} (hwf : specs.all (StageSpec.wfB k) = true)
    (Bs : StageSpec → ℕ → ℕ → ℕ → ℝ → ℝ) :
    ∀ st ∈ stagesG k specs Bs, StageNumerics (st.toStage 0 0) ∧ st.k = k := by
  intro st hst
  obtain ⟨sp, hsp, rfl⟩ := List.mem_map.mp hst
  obtain ⟨hns, hnx, h0, h1, hk⟩ := StageSpec.wf_props (List.all_eq_true.mp hwf sp hsp)
  exact ⟨stageNumerics_of_code _ sp.slo sp.shi rfl rfl rfl rfl rfl hns hnx h0 h1 hk, rfl⟩

/-- Field `cover` of `T10.FRowRest θ k dmin R`. -/
theorem stagesG_cover {k dmin D : ℕ} {specs : List StageSpec} (hwf : specs.all (StageSpec.wfB k) = true)
    (hc : coverB specs dmin D = true) (Bs : StageSpec → ℕ → ℕ → ℕ → ℝ → ℝ) :
    ∀ d : ℕ, dmin ≤ d → ∃ st ∈ stagesG k specs Bs, st.slo ≤ 1 / (d : ℝ) ∧ 1 / (d : ℝ) ≤ st.shi := by
  intro d hd
  obtain ⟨sp, hsp, h1, h2⟩ := cover_of_coverB hwf hc d hd
  exact ⟨sp.toG k (Bs sp), List.mem_map.mpr ⟨sp, hsp, rfl⟩, h1, h2⟩

/-- Field `numerics` of `T10.K2Rest θ dmin R`. -/
theorem stagesK2_numerics {specs : List StageSpec} (hwf : specs.all (StageSpec.wfB 2) = true)
    (Bs : StageSpec → ℕ → ℕ → ℕ → ℝ → ℝ) :
    ∀ st ∈ stagesK2 specs Bs, StageNumerics (st.toStage 0 0) := by
  intro st hst
  obtain ⟨sp, hsp, rfl⟩ := List.mem_map.mp hst
  obtain ⟨hns, hnx, h0, h1, hk⟩ := StageSpec.wf_props (List.all_eq_true.mp hwf sp hsp)
  exact stageNumerics_of_code _ sp.slo sp.shi rfl rfl rfl rfl rfl hns hnx h0 h1 hk

/-- Field `cover` of `T10.K2Rest θ dmin R`. -/
theorem stagesK2_cover {dmin D : ℕ} {specs : List StageSpec} (hwf : specs.all (StageSpec.wfB 2) = true)
    (hc : coverB specs dmin D = true) (Bs : StageSpec → ℕ → ℕ → ℕ → ℝ → ℝ) :
    ∀ d : ℕ, dmin ≤ d → ∃ st ∈ stagesK2 specs Bs, st.slo ≤ 1 / (d : ℝ) ∧ 1 / (d : ℝ) ≤ st.shi := by
  intro d hd
  obtain ⟨sp, hsp, h1, h2⟩ := cover_of_coverB hwf hc d hd
  exact ⟨sp.toK2 (Bs sp), List.mem_map.mpr ⟨sp, hsp, rfl⟩, h1, h2⟩

/-- Ready-made instances: rows k = 2 (d ≥ 22), 3 (d ≥ 31), 4 (d ≥ 44), 5 (d ≥ 75). -/
theorem numerics_K2 (Bs : StageSpec → ℕ → ℕ → ℕ → ℝ → ℝ) :
    ∀ st ∈ stagesK2 specsK2 Bs, StageNumerics (st.toStage 0 0) := stagesK2_numerics wf_K2 Bs
theorem cover_stages_K2 (Bs : StageSpec → ℕ → ℕ → ℕ → ℝ → ℝ) :
    ∀ d : ℕ, 22 ≤ d → ∃ st ∈ stagesK2 specsK2 Bs, st.slo ≤ 1 / (d : ℝ) ∧ 1 / (d : ℝ) ≤ st.shi :=
  stagesK2_cover wf_K2 cover_K2 Bs
theorem numerics_K3 (Bs : StageSpec → ℕ → ℕ → ℕ → ℝ → ℝ) :
    ∀ st ∈ stagesG 3 specsK3 Bs, StageNumerics (st.toStage 0 0) ∧ st.k = 3 := stagesG_numerics wf_K3 Bs
theorem cover_stages_K3 (Bs : StageSpec → ℕ → ℕ → ℕ → ℝ → ℝ) :
    ∀ d : ℕ, 31 ≤ d → ∃ st ∈ stagesG 3 specsK3 Bs, st.slo ≤ 1 / (d : ℝ) ∧ 1 / (d : ℝ) ≤ st.shi :=
  stagesG_cover wf_K3 cover_K3 Bs
theorem numerics_K4 (Bs : StageSpec → ℕ → ℕ → ℕ → ℝ → ℝ) :
    ∀ st ∈ stagesG 4 specsK4 Bs, StageNumerics (st.toStage 0 0) ∧ st.k = 4 := stagesG_numerics wf_K4 Bs
theorem cover_stages_K4 (Bs : StageSpec → ℕ → ℕ → ℕ → ℝ → ℝ) :
    ∀ d : ℕ, 44 ≤ d → ∃ st ∈ stagesG 4 specsK4 Bs, st.slo ≤ 1 / (d : ℝ) ∧ 1 / (d : ℝ) ≤ st.shi :=
  stagesG_cover wf_K4 cover_K4 Bs
theorem numerics_K5 (Bs : StageSpec → ℕ → ℕ → ℕ → ℝ → ℝ) :
    ∀ st ∈ stagesG 5 specsK5 Bs, StageNumerics (st.toStage 0 0) ∧ st.k = 5 := stagesG_numerics wf_K5 Bs
theorem cover_stages_K5 (Bs : StageSpec → ℕ → ℕ → ℕ → ℝ → ℝ) :
    ∀ d : ℕ, 75 ≤ d → ∃ st ∈ stagesG 5 specsK5 Bs, st.slo ≤ 1 / (d : ℝ) ∧ 1 / (d : ℝ) ≤ st.shi :=
  stagesG_cover wf_K5 cover_K5 Bs

/-! ## Adaptive model (`Adaptive.lean`): `wf` and `cover` of `AFRowInputs` from the same specs -/

/-- Stage tuples of `AFRowInputs` from specs, split trees `Ts` and leaf bounds `Bs`. -/
def stagesA (specs : List StageSpec) (Ts : StageSpec → ℕ → ℕ → SplitTree)
    (Bs : StageSpec → CellQ → ℕ → ℝ → ℝ) :
    List (ℚ × ℚ × ℕ × ℕ × (ℕ → ℕ → SplitTree) × (CellQ → ℕ → ℝ → ℝ)) :=
  specs.map (fun sp => (sp.slo, sp.shi, sp.ns, sp.nx, Ts sp, Bs sp))

theorem stagesA_wf {k : ℕ} {specs : List StageSpec} (hwf : specs.all (StageSpec.wfB k) = true) Ts Bs :
    ∀ st ∈ stagesA specs Ts Bs,
      0 < st.2.2.1 ∧ 0 < st.2.2.2.1 ∧ 0 ≤ st.1 ∧ st.1 ≤ st.2.1 ∧ (k : ℚ) * st.2.1 ≤ 1 := by
  intro st hst
  obtain ⟨sp, hsp, rfl⟩ := List.mem_map.mp hst
  exact StageSpec.wf_props (List.all_eq_true.mp hwf sp hsp)

theorem stagesA_cover {k dmin D : ℕ} {specs : List StageSpec} (hwf : specs.all (StageSpec.wfB k) = true)
    (hc : coverB specs dmin D = true) Ts Bs :
    ∀ d : ℕ, dmin ≤ d → ∃ st ∈ stagesA specs Ts Bs, (st.1 : ℝ) ≤ 1 / (d : ℝ) ∧ 1 / (d : ℝ) ≤ (st.2.1 : ℝ) := by
  intro d hd
  obtain ⟨sp, hsp, h1, h2⟩ := cover_of_coverB hwf hc d hd
  exact ⟨_, List.mem_map.mpr ⟨sp, hsp, rfl⟩, h1, h2⟩

end

end BoydTeam.T2

#print axioms BoydTeam.T2.cover_of_coverB
#print axioms BoydTeam.T2.numerics_K3
#print axioms BoydTeam.T2.cover_stages_K5
#print axioms BoydTeam.T2.cover_stages_K2
#print axioms BoydTeam.T2.stagesA_cover
