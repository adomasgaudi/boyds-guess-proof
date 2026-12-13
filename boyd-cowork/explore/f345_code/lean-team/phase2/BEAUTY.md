Status: DONE, round 2 (BEAUTY agent, AI-only, 13 Dec 2026). G1 round-10 fixes 1–5 and 7–10 applied (6, one sign type, deliberately left), Theorem T wired as `potentialTheory : PotentialTheoryInput`, BOOK.md fixed. Build round 10: the BoydClean umbrella (Proof + Extras), all 12 CrossCheck and all 13 Explore modules, exit 0; axioms [propext, Classical.choice, Quot.sound]; no sorry, no comments, lines ≤ 100; no "layer" left in the tree.

# BEAUTY: the clean tree as one book

## What was done

### 1. One name per concept: `house`
The house was a `def`, but most statements still carried a root of maximal modulus
(`{β₀} (hβ₀ : β₀ ∈ rts P) (hmax : ∀ β ∈ rts P, ‖β‖ ≤ ‖β₀‖)`), three hypotheses standing for one
number. Now every STRICT statement is about `house P`:
- Basic/Roots: `norm_le_house` (no hypothesis), `exists_root_norm_eq_house`, `house_pos`,
  `house_le`, `abs_coeff_zero_le_house_pow`, `one_le_house` (now for every admissible P: P(0) is a
  non-zero integer, so no unit hypothesis), `one_lt_house` (no circle root),
  `logMahler_le_mul_log_house` (no `1 ≤ house` hypothesis). Removed: `exists_house`, `logMahler_le`
  (β₀ form), `one_le_house_of_isUnit`. `house_eq_norm` stays, for the cross-checks.
- Certificate chapter: `cert_lemma`, `cert_lemma_core` (was `cert_lemma_of_inside_budget`, G1 R6
  optional 10), `cert_lemma_annulus`, `cert_lemma_confined`, `abs_outsideTrace_le`,
  `outsideTrace_le_cell_bound` take `hL : d * log (house P) < L0` and nothing else about the house.
  SmallHouse: `log_house_facts` split into `log_house_lt_div` and `logMahler_lt_of_log_house` (G1 R7-D
  item 2); `one_lt_house` moved to Basic.
- Callers updated: Appendix/CertRowRoute, AnnulusRoute, ProgramCellBound (they no longer destructure a
  root at all), Explore/SplitConfinement, Basic/Ronkin, Rows/NonUnit. The β₀ pattern survives only in
  CrossCheck, where the working statements use it; `house_eq_norm hβ0 hmax ▸ hL` converts.
- Side effect, a shorter row: `row_reciprocal` no longer splits on |P(0)| (house ≥ 1 for every
  admissible P), so Rows/Reciprocal/Row no longer imports Rows/NonUnit.

### 2. Chapter boundaries and file order
- MainTheorem.lean now holds only the case split (`ProvedRow.certificateRow`, `mainTheorem`,
  `mainTheorem_of_exists`). The two dispatchers `TrustedInputs.searchClass` and
  `TrustedInputs.cellCertificate` moved, unchanged, to the new Appendix/RowInputs.lean (bookkeeping
  belongs in the appendix); `CertificateRow` moved to Rows/CertRow/Row.lean, beside
  `row_certificate`.
- Chapter umbrellas completed: Schur.lean (was missing LowOrderCentre, CrudeRemainder, LayeredTrace,
  Complex/*; no longer imports Basic files), Reduction.lean (was missing SignedBlaschke, RootPolys,
  SchurTriple), Certificate.lean (was missing InsideConfinement). Each lists its files in reading
  order.
- `countInDisc_map_eq_insideCount` moved from ContractiveStep to RootCount (G1 R9-C item 5);
  `aeval_insidePoly_eq_zero` from Certificate/AnnulusCert to Reduction/RootPolys (G1 R7-D item 6).
- `four_sinh_eq` moved from Reduction/LemmaS0 to Basic/Hyperbolic (G2 R2-C item 8).

### 3. Duplicates and imprecision removed
- Certificate/SinhRatio re-proved Basic/Hyperbolic's monotonicity of y·cosh y − sinh y under another
  name (`mul_cosh_sub_sinh_monotoneOn`). Deleted; SinhRatio imports Basic/Hyperbolic.
- `one_le_firstIndex'` (a primed bridge between hypothesis styles, G2 R2-C item 7) replaced by
  `NonReciprocalUnit.one_le_firstIndex`, used as `hP.one_le_firstIndex` everywhere.
- `coeff_firstIndex_ne_zero` renamed `firstCoeff_ne_zero` (its statement is `firstCoeff P ≠ 0`).
- `exists_units_eq_of_sign` (unused, G2 R5-A) deleted.

### 4. Names made consistent
- Second proofs carry a `_by_…` suffix, as Transfer's `_by_det` already did:
  `rootsInDisc_of_abs_schurCohnParam_lt_by_induction` (was `_elementary`),
  `logMahler_le_mul_log_house_by_convexity` (was `phaseTriangle_of_ronkin`; it states exactly
  `logMahler_le_mul_log_house`).
- `no_root_on_circle` renamed `noCircleRoot_of_not_reciprocal` (it concludes `NoCircleRoot P` from
  `¬ Reciprocal P`).
- The Algorithm stutter (G1 R3/R4 optional): `IsSchur.isSchur_schurStep`, `…_inverseSchurStep`,
  `…_schurSeq` are now `IsSchur.schurStep`, `IsSchur.inverseSchurStep`, `IsSchur.schurSeq`
  (`hg.schurStep : IsSchur (schurStep g)`). Inside `IsSchur.*` proofs the definitions are written
  `BoydClean.schurStep` where Lean would otherwise resolve to the lemma (Algorithm, Rigidity).
- New bridge `kIn_eq_insideCount` (Certificate/InsideConfinement): the integer count `kIn P` is the
  real-polynomial count `insideCount` of P, so the two chapters' counts are one concept.

### 5. Umbrella and book
- lean/GodelMonodromy/BoydClean.lean imports the 110 STRICT files in reading order (no Explore, no
  CrossCheck).
- phase2/explain/BOOK.md: the table of contents, one line per file.

### 6. Hygiene
- Lines over 100 characters fixed in CrossCheck/R1, R1Affine, R3, R3Cells, Explore/MassGap, Window
  (R5d handover item 3). Checked by character count, not bytes.
- explain md files updated for every rename (Certificate, Statement-Basic, Rows, Remainder, Schur,
  Schur.ContractiveStep, Explore.Inertia, Explore.Ronkin, Explore.SplitConfinement).

## Considered and not done (with reasons)
- CellBound `sig` → `sign` (G1 R7-D 1): the rows and appendix all say `sig`; renaming one chapter would
  break the one-name rule. Kept `sig`.
- `rts`, `kIn`: kept (used in hundreds of places, and `kIn` is the paper's k); the bridge
  `kIn_eq_insideCount` makes the relation explicit instead.
- Bundling the certificate chapter's `(hP : Admissible P) (hu) (hc : NoCircleRoot P)`: the chapter
  is true for every admissible unit with no circle root, more generally than `NonReciprocalUnit`;
  kept.
- `Cell` structure for CellBound, CountingRadius bundle, Corner's max-affine lemmas to Basic, Mathlib
  replacements for ResultantLog/Ronkin helpers: optional, low value against a full rebuild of the
  appendix; left for a later pass.
- CentreTable heartbeat override: R5d judged infeasible; unchanged.

## Build and checks
- `cd lean && LEAN_NUM_THREADS=1 lake build GodelMonodromy.BoydClean` plus every module of
  `BoydClean/CrossCheck/` (12) and `BoydClean/Explore/` (12), in one command: exit 0 (round 4).
  Logged in HEAVY.txt.
- `#print axioms` of `BoydClean.mainTheorem`, `CrossCheck.R5.clean_inputs_give_working`,
  `cert_lemma`, `kIn_eq_insideCount`, `row_reciprocal`: [propext, Classical.choice, Quot.sound].
- Lint over the whole BoydClean tree (character count): no line over 100, no `--`, `/-`, `sorry` or
  `axiom`.

## Coordination
- R5d was notified in phase2/R5d.md before the Appendix edits. Touched Appendix files: CertRowRoute,
  AnnulusRoute, ProgramCellBound (house signatures, `hP.one_le_firstIndex`), new RowInputs. Not
  touched: TrustedInputs, KernelCertificates (R5d's item 3, k2 41–∞, is unaffected; when it lands,
  nothing in RowInputs changes).

## For the next agent
- BOOK.md is the paper skeleton; regenerate it if files move (BoydClean.lean has the same order).
- Open optional polish: `Cell` structure in CellBound, CountingRadius bundle, generic max-affine
  lemmas of Corner to Basic, Mathlib forms of `sum_log_eq_log_prod` and `sum_map_filter_eq`.

## Round 2: G1 round 10 fixes (coordinator, ~10:00) and Theorem T wiring

1. **TrustedInputs in clean vocabulary.** It now uses `ratioValue`, `roundUp7`/`sinhUpper9` (through
   `cellSinhUpper`), `GridLeaf` with `stageLowS`/`stageHighS`, `stageCertificates`,
   `annulusCandidates`. The inline helpers moved and were renamed: `realBound` → `toRealTable`,
   `threshold` → `verdictThreshold`, `cellSinhBound` → `cellSinhUpper` (ProgramDefinitions),
   `annulusBound` → `annulusCornerBound` (CellBoundTable, beside `cornerBound`). CellBoundTable and
   StageGrid (`lt_programRound` → `lt_roundUp7`) use the clean copies too. The only working names
   left in TrustedInputs are the data lists and data types. `StageGroup.leaf_of_progMem` bridges the
   working `progMem` produced by the grid lemmas.
2. **No working types in the headline.** `abbrev SplitTrees`. `mainTheorem (H : ∃ trees,
   TrustedInputs trees) : MainTheoremStatement` is the headline; the version for given trees is
   `mainTheorem_of_trustedInputs`.
3. **Clean accessors for raw certificates** (ProgramDefinitions): `c.sign`, `c.minDegree`,
   `c.annulusRadii`, `c.outerLevelQ`…`c.innerSlopeQ`, `c.budget : BudgetCoeffs`.
   `RealisesCertificate c C` is `C.n = c.n ∧ C.sign = c.sign ∧ C.minDegree = c.minDegree ∧
   C.toBudgetCoeffs = c.budget`; `budget_eq_iff` unpacks it. The ProgramCellBound helper `rawBudget`
   is gone (it is `c.budget`).
4. **One count, one circle condition, one root set.** Schur/RootCount (now importing Basic/Roots)
   holds `rts_eq_complexRoots`, `kIn_eq_insideCount` (moved from Certificate) and
   `noCircleRoot_iff_noRootOnCircle`.
5. **"Schur parameter", not "layer".** `layerIn/Out` → `schurParamIn/Out`, `layeredTrace` →
   `paramTrace`, `LayerVerdict` → `ParamVerdict`, `LayerBoxBound` → `ParamBoxBound`, `layerFraction`
   → `paramFraction`, `layerNumerator` → `paramNumerator`, `layerQuad` → `paramQuad`,
   `quantumCapBound` → `paramRadiusCap`, CentreTable's `layers` → `paramList`, and the lemma names
   containing them. Files: Reduction/Layers → SchurParams, Reduction/LayerDifference →
   ParamDifference, Schur/LayerFraction → ParamFraction, Appendix/LayerBox → ParamBox. The word
   "layer" no longer occurs in BoydClean. The explain md files were updated by the same map.
6. **One sign: NOT done.** Changing `sig : ℤ` with `sig = 1 ∨ sig = -1` to `ℤˣ` everywhere changes
   the statements of Accept, Box, CellBound, CertData and every appendix route, and the trusted
   fields' types. That is a semantic change of the trust interface, so I left it for a dedicated
   pass. The certificate side now reads `c.sign` instead of `c.sig`.
7. **One L0.** `certL0q : ℚ := 4218070 / 10^7` and `certL0 : ℝ := certL0q` (Rows/CertRow/Region);
   `regionL0` and `programL0` are gone; `certL0_eq_cast` is `rfl`; `certL0q_eq` and `certL0_eq_T6` are
   the only links to `L0q` and `L0R`.
8. **Textbook without project files.** Schur/LowOrderCentre, Schur/CrudeRemainder,
   Schur/LayeredTrace moved to Reduction/ (LayeredTrace as Reduction/ParamTrace); `quantumCapBound`
   renamed `paramRadiusCap`.
9. **Umbrella = proof.** `BoydClean/Proof.lean` imports exactly the import closure of `MainTheorem`
   (109 files, computed, in reading order); `BoydClean/Extras.lean` the 6 STRICT files off that route
   (Transfer, CountedConfinement, Complex/BlaschkeFactor, Complex/RealPart, CyclotomicCert, Ronkin);
   `BoydClean.lean` imports both. Basic/Expand moved to Explore/Expand, except `reverse_expand`, which
   moved to Basic/Reverse (the strict Rows/Reciprocal/EvenReduction uses it). Note: SchurCohnElementary
   and ParamDifference are on the route (imported by SchurCohnConverse and Remainder), so they stay in
   Proof although they are second views.
10. **Traces and line breaks.** Mid-term breaks fixed (Reduction/SchurParams, LemmaS0, UnitCircle,
    RootPolys); all lines ≤ 100. The power-sum names were not merged: `powerSum`/`intPowerSum` are the
    search row's ordinary Newton sums and `skewPowerSum` the skew sums of the reduction, different
    objects; BOOK.md's vocabulary now says so. `powerSumRe` (Toeplitz) was left.

**Theorem T (coordinator).** `TrustedInputs` has the field `potentialTheory : PotentialTheoryInput`
instead of `citedTheoremT`; `TrustedInputs.citedTheoremT` is now a theorem
(`citedTheoremT_of_potentialTheory`). The six new Rows/Reciprocal files are in Proof.lean and
BOOK.md. CrossCheck/R5 still uses `H.citedTheoremT`.

**BOOK.md** rewritten where G1 R10-G found mismatches: trust boundary paragraph, vocabulary as one
name per concept (with the bridges), Part I includes the three moved files, "extra" markers match
Extras.lean, Region says what `certL0` is, Expand listed under Explore.

**R5d** notified (R5d.md): accessors, `RealisesCertificate`, `certL0`, and the one-line 41–∞ addition
(still fits; the hypothesis reads `c.annulusRadii = none`).
