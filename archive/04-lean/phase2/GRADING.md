> AI-only, unrefereed. Archive part 4 (Lean). Sources: `boyd-cowork/explore/f345_code/lean-team/phase2/GRADES.md` (289 KB, all 17 grading sections), transcripts of grader G1 (`agent-a42d10a25cd738986`) and grader G2 (`agent-a7ca8cda1dbb75524`), the coordinator's dispatch messages (`454a3a68-….jsonl`, SendMessage/Agent calls only), `owner_lean2.md`, `phase2/BEAUTY.md`.

**Summary.** Phase 2 rewrote the working Lean proof (`BoydTeam/**`, `BoydAssembly2.lean`) into a clean tree `lean/GodelMonodromy/BoydClean/**`. Its quality was measured by two *cold-read* graders, G1 and G2, who read **only Lean files** (no reports, no design docs, no explain md) and reconstructed the mathematics from the code, scored every file 0–5 on four axes, and listed code-only fixes (adding comments was never allowed as a fix). Only after scoring did they read the author's `phase2/explain/*.md` and list every mismatch as a "clarity defect". Between 13 Dec 00:31 and 08:35 local there were **17 grading rounds** (G1: 10, G2: 7). The coordinator relayed each round's fixes to the rewriter (R1, R2, R3b, R4b, R5–R5d, ROUCHE, BEAUTY) and then asked for a re-grade. Every chapter in scope converged to "done" (every score ≥ 4): Schur in G1 round 4, Certificate in G1 round 7, rows in G2 round 5. The assembly ended at 13 of 18 files ≥ 4, and the promoted inertia files at 7 of 9. The **final cold read of the whole strict tree** (G1 round 10, 08:32–08:35 local) gave **4 / 5 overall**: one story from `mainTheorem` down 5/5, one name per concept 3/5, referee readiness 3/5. BEAUTY then applied 9 of its 10 top fixes (09:46 local). **No grading round was run after those fixes**, so the final grade on record is for the tree before them.

---

## 1. Sources

| source | what it gave |
|---|---|
| [`lean-team/phase2/GRADES.md`](../../../boyd-cowork/explore/f345_code/lean-team/phase2/GRADES.md) | every round's cold reading, score tables, fixes and md comparison (4,610 lines) |
| G1 transcript `454a3a68…/subagents/agent-a42d10a25cd738986.jsonl` | brief, the 9 coordinator re-grade requests with times, final messages per round |
| G2 transcript `454a3a68…/subagents/agent-a7ca8cda1dbb75524.jsonl` | brief, the 6 re-grade requests, final messages |
| coordinator `454a3a68-fa6a-4bc0-b79e-2849a30c0de7.jsonl` (SendMessage calls, grep only) | which fixes and curiosity items went to which rewriter |
| `scratchpad/owner_lean2.md` | the owner's instructions that created the cold-read method |
| [`phase2/BEAUTY.md`](../../../boyd-cowork/explore/f345_code/lean-team/phase2/BEAUTY.md) | what was done with the final round's fixes ([BEAUTY.md](BEAUTY.md) in this archive) |
| [`phase2/R1.md` … `R5d.md`](../../../boyd-cowork/explore/f345_code/lean-team/phase2/) | rewriter side (not re-read in full here; see the rewriter archive files) |

Times: transcripts are UTC; everything below is **local time (UTC+2)** unless marked Z. The grading times are the transcript times of the coordinator's request and of the grader's closing message. Some rounds took only 2–6 minutes by these timestamps (for example G1 round 1: request 22:31:34Z, report 22:37:07Z). That is what the logs show. Whether the grader read every line it lists in that time cannot be checked from the sources. The graders themselves say when they read only statements (see G1 round 10, "Method, stated honestly").

---

## 2. Why cold reading: origin of the method

- **12 Dec 23:38** (owner, 21:38Z): "…organising the code, decomplecting it, making it beautiful clean code to read, have separate grader agents … if you can't intuitively explain in lean you won't in the paper."
- **13 Dec 00:09** (owner, 22:09Z): "And no coments in code whatsoever and dont explain code too to new agents. If code is unclear we need to see that by leting agents fihmgure out how it works."

This second message is the source of the cold-read rule. Because the code may carry no comments, and graders may not be told what it means, a grader's failure to understand a file counts as a defect of the code. The coordinator's overnight checklist then fixed the shape: "2 graders (never grading their own code; grade both tracks, the exploratory one on insight rather than polish)", and "when graders report scores, pass their fixes back to the rewriters".

## 3. The method and rubric (as given in the briefs)

From G1's brief (22:31:34Z), repeated for G2 (23:08:08Z):
1. Read only the listed Lean files. "Do NOT read any md file, report, design doc or explanation; the code must speak for itself." Mathlib names may be looked up.
2. For each file, write in plain mathematics what each definition and theorem says and sketch each proof, marking every guess (**[GUESS]**) and every point that could not be settled (**[?]**).
3. Score 0–5 on four axes, with a one-line reason each:
   - **Readability**;
   - **Decomplection**: one idea per file, mathematics separate from bookkeeping;
   - **Naming**: names match the mathematics;
   - **Paper-readiness**: could the statement list become a paper section?
   For exploratory files the fourth axis is **insight** instead ("does the code reveal a real mathematical idea?").
4. List concrete code fixes: rename, restate, reorder, split, merge. "Adding comments is never allowed as a fix."
5. Only after all files: read the author's explain md and list every mismatch between the cold reading and the intent as a **clarity defect**.
6. Read-only: no builds, no Lean edits, no numerical programs.

Added along the way:
- **"Done" criterion** (coordinator, G1 round 2 request, 00:59): "A module is done when every score is at least 4."
- **Graders' own tools.** Both graders grepped `lean/` (Lean files only) for consumers of each name, to find dead or orphan exports, and checked line lengths with a character-count `awk` (not bytes).
- **Insight rubric for Explore** (G1 round 8, 05:26): four columns: *New view* (1 = repetition, 5 = a genuinely different explanation), *Depth*, *Paper value*, *Readiness* (how close to STRICT quality). Questions: what idea does the code reveal on its own, is it a different view from the strict chapters, would it make a paper section or figure, and which file should be promoted to STRICT first.
- **Calibration example** suggested by CURIOSITY (round 3, N14): `shared_layers_le_depth` ("two perfect mirrors at different depths"), "the cleanest cold-read statement of the project". CURIOSITY round 2 also proposed a probe for every metaphor name: "which theorem in this file states what the name means?" (see [INSIGHT-CURIOSITY-ROUCHE.md](INSIGHT-CURIOSITY-ROUCHE.md)).
- **Key questions** set by the coordinator for some rounds: "does CertValid read cold as three pointwise budgets, then weak duality?" (G1 rounds 5–7); "can an outsider see exactly what is trusted, and that no trusted field mentions P?" (G2 rounds 5–7); "is every remaining working-tree dependency a kernel-checked leaf?" (G2 round 7); "does it read as one story from `mainTheorem` down?" (G1 round 10).

Division of labour. G1 graded R1's chapters (Schur, Certificate), the Explore track and the whole book. G2 graded R2's chapters (Statement, Basic, Arith, Reduction, the rows) and the assembly (R5–R5d). Neither graded its own code (graders wrote none).

---

## 4. Chronology of the grading rounds

### G1 round 1: Schur chapter (00:31–00:37)
- **Files:** `BoydClean/Schur.lean`, `Schur/*.lean` (Contraction, Algorithm, Locality, LogCoeff, Affine, SchurCohn, Blaschke, ComplexFactors, Toeplitz), `Basic/Reverse.lean`. G1 created GRADES.md.
- **Scores** (R/D/N/P): Contraction 4/4/4/4; Algorithm 3/3/3/3; Locality 4/3/4/4; LogCoeff 4/4/3/5; Affine 4/4/3/4; SchurCohn 4/3/3/4; Blaschke 4/4/3/4; ComplexFactors 4/3/3/3; **Toeplitz 2/3/2/3** (lowest); Basic/Reverse 4/3/4/3.
- **Main complaints:**
  - two vocabularies for one triple (`schurStep/schurParam/schurSeq` against `polyStep/polyParam/polyChain`);
  - the junk value of `⁻¹` (a series with zero constant term maps to 0) carries real weight in `schurStep_dvd` but is never stated;
  - dead or consumer-less exports (`corner_entry`, `coeff_succ_layer`, `rePart_intMul`, …);
  - `Basic/Reverse` is listed as part of the chapter but no Schur file imports it.
- **Part B (md mismatches), 16 items.** The most consequential: (1) "layer", "transmission" and "transfer matrix" are a physical metaphor that is invisible in the code; (2) `layer_identity` is misnamed (it serves `mobius`, not `layer`); (13) the one-root identity |z − a|² − |1 − z̄a|² = (|z|² − 1)(1 − |a|²) is hidden inside an `nlinarith`. G1's summary: "The code speaks for itself on the mathematics. It is silent on the *motivation*."
- **Effect.** CURIOSITY round 2 turned item (1) into the **metaphor rule**: a metaphor may appear in a STRICT name only if a theorem in the same file states its defining property. The coordinator relayed it to R1 at 00:51, and R1 renamed `layer` → `inverseSchurStep`, `stackLayers` → `schurOfParams`, `transmission` → `schurRadius`.

### G2 round 1: configuration of P, R2's files (01:08–01:12)
- **Files (18):** `Statement`, `Basic/{ComplexEval, RealRootPoly, Roots, Theta, UnitCircle}`, `Arith/*` (4), `Reduction/*` (6), `Explore/Induced`, `Explore/InducedSeries`.
- **Scores:** lowest were Statement 4/3/**2**/**2**, Reduction/LemmaS0 3/3/**2**/3 and Explore/InducedSeries 3/**2**/4/3 (insight). Highest: Arith/LogCoeffDetermines 5/5/4/5 and Reduction/IndexBound 5/5/4/5. By my count from the table, 5 of 18 files had every score ≥ 4.
- **Main complaints:**
  - `logCoeff` is misnamed for the whole tree: it is [zⁿ](z g′/g) = n·[zⁿ] log g, "exactly the factor the quantisation is about" (fix: `logDerivCoeff`);
  - no hypothesis bundle: `(hm : P.Monic) (hu : IsUnit (P.coeff 0)) (hc : …)` is repeated in about 25 signatures;
  - `Statement.lean` states no theorem and leaves θ free;
  - generic calculus sits in Arith and Explore;
  - eleven dead names, three of them headline results.
- **Part B:** 17 mismatches. The md overclaimed the Explore result (m "is a covering degree"; induced P for k = 4, 5 "covered by the proved rows"), while the code proves only equivariance. G2 marked these as overclaims.

### G1 round 2 (00:59–01:01): R1's revision
- **Scores:** 11 of 15 modules done. Not done: Basic/Reverse (3/3/4/3), BlaschkeFactor and RealPart (P3: orphan exports, `IsSchurC` duplicates `IsSchur`), Explore/TransferLink (4/3/3/I3).
- **TransferLink on insight (I3).** It proves the right bridge (`transfer_act`: the recursion is the Möbius action of a matrix product). But it stops before the determinant, "the whole point of the transfer picture": *why* the slope is ∏(1 − γ_j²). The `claim_det_*` Props were still unproved.
- **md mismatch.** The md said one step loses "exactly" one order of agreement, but only "at least" is proved (and "exactly" is false in general). "The md overclaims; the code is right."
- **Fixes passed back (9):** re-wrap the mechanically broken lines; `isSchur_one`; prove the determinant claims; move the `Quad` facts to Transfer; split Reverse into Reverse + ComplexEval; generalise `IsSchur` to `RCLike` or move BlaschkeFactor/RealPart next to Smyth; and others.

### G1 round 3 (01:24–01:26)
- **What R1 had done** (coordinator's request): TransferLink determinants proved; Reverse split (new `Basic/ComplexEval`); BlaschkeFactor/RealPart moved to `Rows/Smyth`; `logCoeff` → `logDerivCoeff`.
- **Scores:** 13 of 16 done. Not done: the new grab-bag `Schur/LogDerivCalculus` (3/3/4/3), Explore/Transfer (4/3/3/I4), Explore/TransferLink (4/3/3/I4).
- **Key finding.** `transfer_route : claim_transfer_route` was proved by `fun _ _ _ _ _ _ _ => ⟨…⟩`: it ignored all seven premises, so it was **vacuously true**. "Nothing derives the chapter's affine law from [the determinant]." Every fact also existed under two or three names (`det_layerQuad` and `det_layerQuad'`, …).
- **Fixes:** merge the two files and delete the 12 `claim_*` defs; "make the route real" by deriving `coeff_eq_centre_add_schurRadius_mul` from the determinant without citing Affine's induction; name the transfer quotient; split LogDerivCalculus.

### G1 round 4 (01:41–01:42): Schur chapter done
- **Changes:** Transfer and TransferLink merged into one `Explore/Transfer.lean` with no `claim_*`; uniqueness `eq_of_logDerivCoeff_eq` moved into `Schur/LogDerivCoeff`; new `Arith/EulerDerivFactors`.
- **Verification.** G1 checked cold that `coeff_eq_coeff_centreSeries_of_lt_by_det` and `coeff_eq_centre_add_schurRadius_mul_by_det` use only the determinant chain, never Affine's `schurOfParams_sub`: "**The route is now real.**"
- **Scores:** all 15 modules done; Transfer insight **5**.
- **Optional polish:** name `detQuotient`; decide whether to promote Transfer into `Schur/` (it was moved to `Schur/Transfer.lean` before round 5); move `eulerDeriv` to Basic; two renames.

### G2 round 2 (01:59–02:02): R2's fixes
- **Score movement** (round 1 → 2): LemmaS0 3/3/2/3 → 4/4/4/4; InsideOutside 4/4/4/4 → 4/5/5/5; Statement N2/P2 → 3/3. Explore/Induced stayed at I3, and Explore/InducedSeries rose only from D2 to D3. New files Basic/EulerDeriv (5/5/5/5), Arith/ResultantLog and Reduction/LayerDifference (4s). By my count, 14 of 20 files ≥ 4.
- **Open after round 2:**
  - `BoydOnProvedRows` is a `def … : Prop` with no proof anywhere;
  - `house` is still not used in statements (the `β₀`/`hmax` pattern);
  - `rts`/`kIn` naming;
  - RootSums' long proof;
  - stale md names.
- **md mismatch.** Statement-Basic.md claimed the rows assemble a proof of `BoydOnProvedRows`; no Lean file did.

### G1 round 5: Certificate (02:11–02:13)
- **Files:** R1's new `Certificate/*` (10 files), `Schur/SchurCohnTest`, `Basic/EulerDeriv`, `Arith/ResultantLog`, the moved `Schur/Transfer`.
- **Key question,** "does CertValid read cold as three pointwise budgets, then weak duality?": **"Partly. The argument reads that way; the structure does not."** The three circle budgets were 3 of 15 fields, placed after 12 mixed side conditions. The argument actually has four stages (circle budgets → maximum principle on two annuli → per-root budget → weak duality), and the word "pointwise" means "for each θ" in one stage and "for each root β" in another.
- **Scores:** 7 of 14 done. Worst: CertData 3/3/**2**/3 (13 cryptic fields, `lam` vs `Lam`); CertLemma 3/3/4/4 (a 90-line proof containing four separable lemmas); AnnulusMax R3 (hand-split exponentials); Annulus D3/N3/P3 (its only theorem has no consumer).
- **Fixes:** split `CertValid`, `CertSums`, `CellEvidence`; move Annulus to `Schur/Confinement`; `SchurCohnConverse`; `AnnulusMax`/`SinhRatio`; and others (the coordinator's round-6 request lists them as applied).

### G2 round 3: Rows (02:17–02:19)
- **Files:** R2's rows chapter (R4 was written by R2, "cold read of R4 (written by R2)"): `Rows/{NonUnit, Smyth/*, Pisot/*, Reciprocal/*, Search/*}`, `Reduction/Remainder`, and the new `MainTheoremStatement`/`plastic` (21 files, about 2,100 lines).
- **Scores:** 7 of 21 files ≥ 4 (my count). Worst: Smyth/BlaschkeFactor + RealPart 4/2/3/**1**; Smyth/Core **2**/3/3/3 (278 lines under a heartbeat override); Pisot/Row and Reciprocal/Row N2; Smyth/Inequalities N2.
- **Main complaint.** "The three external inputs need visible status." `DPTree`, `TheoremT` and `SearchComplete` enter as hypotheses with label names, so the code cannot tell which input is proved elsewhere, which is cited, and which is a program claim.
- **Other cross-file fixes:** one θ API; use `house`; use the bundle; no assembly yet.
- **G2's overall verdict:** "The mathematics is clear and well chosen … The weaknesses are packaging."

### G1 round 6 (02:37–02:39)
- **Key question again:** "Yes for the structure, with two blemishes". `CertValid` did not yet *extend* `OuterValid` (the outer budget was written twice), and the budget numbers existed twice in `CertData`.
- **Scores:** 13 of 16 done. Not done: AnnulusMax (3/4/3/4), CertSums (4/3/3/4), Explore/GroundState (4/3/4/I3).
- **GroundState complaint.** The claimed insight ("energy is quantised, 0 or ≥ log 2", "the ground state") was not in the code: only "energy = 0 ⇔ resultant is a unit" was proved.

### G2 round 4 (02:52–02:54): R4b's fixes
- **Changes:** Smyth split into Triple and Core (no heartbeat override); inputs renamed by status (`CitedTheoremT`, `SearchProgramOutput`, `DufresnoyPisotDepthBound`); rows conclude for `plastic`; `house` used; `OneInsideRoot`; `RemainderBound`.
- **Scores:** Smyth/Core 2/3/3/3 → 4/5/4/4 ("the largest gain"); Smyth/Triple 5/5/5/5; 20 of 25 files ≥ 4.
- **Fixes:** move `schurTriple_of_unit` out of `Rows/Smyth/Row` so OneInsideRoot does not import the Smyth row; delete unused hypotheses in CrudeRemainder; and others.

### G1 round 7 (02:56–02:57): Certificate done
- **Changes (R3b):** `CertValid` extends `OuterValid` and `InnerValid`; new `CertBound`, `SmallHouse`; GroundState reuses ResultantLog and proves the quantisation.
- **Key question, final answer:** `CertValid` "reads cold as the argument … Nothing in the types contradicts the slogan any more."
- **Scores:** all 17 modules done; CertData 5/5/5/5; GroundState 5/5/5/I4.
- **Optional polish:** `sig` → `sign` in CellBound; split `log_house_facts`; extract `mul_le_outerWeight`; and others.

### G2 round 5 (03:24–03:26): rows final, assembly first read
- **Job 1, rows.** "The rows chapter is done". Theta went to 5/5/5/5, Smyth/Core to 5/5/4/5, Reciprocal/Row to 5/5/4/5, and the new `Appendix/DufresnoyPisotTree` scored 5/3/5/4.
  - **Layering defect:** that Appendix file imported `CrossCheck.R1`, so the clean main theorem depended on a cross-check.
  - **Inconsistency in the source:** by the round-4 table, Smyth/Inequalities (R3) and Statement (D3) were not re-scored and stayed below 4, yet the chapter was declared done.
- **Job 2, assembly** (R5): MainTheorem 4/3/4/3, TrustedInputs 3/3/4/**2**, ProgramRowInputs 3/3/3/**2**, KernelCertificates P2; 2 of 7 files ≥ 4.
- **Key question,** "what is trusted, and does any trusted field mention P?":
  - **Partly visible.** One structure with 8 named fields, but 5 of the 8 unfold to working-tree definitions (`T10.LeafAccept`, `T10.AccMS`, `T3.In1..In4`, `T4.scOK`, `T2.CertRaw`, …). Reading them exactly means opening about ten working-tree files.
  - **"No trusted field mentions P": true only in a weaker sense.** No field depends on the theorem's P. But two fields (`searchOutput`, `citedTheoremT`) quantify over *all* integer polynomials.
- **Fixes:**
  - clean counterparts with an `iff` for every working definition a field uses;
  - name the stage cuts;
  - separate data from claims;
  - wire or delete the orphan `KernelCertificates`, `Region` and `Cell`;
  - relate `regionL0` and `programL0`;
  - the layering fix.

### G2 round 6 (04:16–04:19): R5b's clean-vocabulary assembly
- **Scores:** 9 of 16 files ≥ 4. MainTheorem 5/5/4/4; `Rows/CertRow/Row` 5/5/5/5; LayerBox + CentreTable 3/4/3/**2**; WorkingIdentities P2; ProgramRowInputs 3/3/3/2.
- **Q1: what is trusted?** "Much better than round 5". The logical form of every field except one is in clean vocabulary, and `leafAccept_iff_cellAccepted` proves it is exactly the program's test. Still opaque: the numbers fed into the fields (`T10.progBQ`, `T2.Rup ∘ sinhUpQ`) and `ConfinedToAnnulus` (T4's `scOK`/`PQ`).
- **Q2: does the clean route avoid the working tree?** It avoids the working *assembly* but not the working tree. G2 walked the proof row by row. The k = 4, d = 44..48 annulus row was "the remaining working island" (`toCellsEP` → `T10.CellsE` → `BoydF345Chain.Mode`).
- **Fixes:**
  - restate `StageGroup.outsideTrace_le_cellBound` cleanly;
  - split ProgramVerdict into `CertRowRoute` (clean) and `AnnulusRoute` (working);
  - port the grid geometry into StageCover;
  - state `ConfinedToAnnulus` as a clean Schur–Cohn condition;
  - and others.

### G1 round 8: Explore, graded on insight (05:26–05:29)
- **Files:** `Explore/{RoucheJensen, AnnulusCount, SplitConfinement, Ronkin, Inertia, MassGap, CountedConfinement, GroundState}`.
- **Insight scores** (New view / Depth / Paper value / Readiness):

| file | NV | D | PV | R |
|---|---|---|---|---|
| Inertia + RoucheJensen | 5 | 5 | 5 | 3 |
| Ronkin | 5 | 4 | 5 | 4 |
| MassGap | 4 | 3 | 3 | 3 |
| SplitConfinement | 3 | 3 | 3 | 3 |
| GroundState | 3 | 2 | 2 | 5 |
| AnnulusCount | 2 | 3 | 3 | 4 |
| CountedConfinement | 1 | 1 | 1 | 4 |

- **Readings:**
  - Inertia + RoucheJensen: "Rouché's theorem with Jensen's formula as the counting device … I understood the whole proof from the code alone, and it is the most striking idea in the track."
  - Ronkin: "The best figure in the project."
- **Recommendation:** promote Inertia + RoucheJensen + AnnulusCount to STRICT first, Ronkin second; SplitConfinement and MassGap "not yet"; fold CountedConfinement into Inertia.
- **Promotion work listed:**
  - remove the `claim_` scaffolding;
  - refute the naive count in Lean;
  - prove `claim_index_bound_from_inertia`;
  - move generic lemmas to Basic.
- **Effect.** The coordinator passed this to ROUCHE at 05:29, verbatim in substance (see [INSIGHT-CURIOSITY-ROUCHE.md](INSIGHT-CURIOSITY-ROUCHE.md)).

### G1 round 9 (05:44–05:46): the promoted inertia files
- **Files:** `Basic/MahlerRadius`, `Schur/{RootCount, SchurCohnRecursion, ContractiveStep, Inertia, SchurCohnConverse, CountedConfinement}`, `Basic/Ronkin`, `CrossCheck/Inertia`.
- **Scores:** 7 of 9 done. Not done:
  - Schur/Inertia (D3): public generic sign lemmas, a public induction exposing n, and an unrelated lemma `noRootOnCircle_of_abs_schurCohnParam_lt`;
  - Schur/SchurCohnConverse (D3): two public proofs of the converse, with duplicated base cases.
- **Fixes:** make the induction private; move the sign lemmas; give the elementary proof its own file.
- **Effect.** ROUCHE's "Follow-up 5" applied these: `Schur/SchurCohnElementary.lean`, private helpers. G1 round 10 confirms "my round-9 fix 2 has been applied".

### G2 round 7 (06:14–06:17): final assembly read
- **Files:** MainTheorem, `Appendix/*` (TrustedInputs, CellBoundTable, CertRowRoute, AnnulusRoute, KernelCertificates, StageGrid, StageCover, CentreTable, the Dufresnoy–Pisot files, ConfinementTest …), `Rows/CertRow/*`, `Certificate/InsideConfinement`.
- **Scores:** 13 of 18 rows ≥ 4. MainTheorem 5/5/4/5; DufresnoyPisotTree, InsideConfinement and CertRow/Box 5/5/5/5. Below 4: CentreTable (R3/P3), LayerBox + ProgramVocabulary (P3), CoefficientLists (P3), DufresnoyPisotCheck (R3/P3), ConfinementTest (off-route, P2).
- **Q1, what is trusted:** "Yes, with a short glossary of working definitions." What remains from the working tree inside the fields is definitions only, each one to four lines of rational arithmetic or list manipulation.
- **Q2, is every field independent of P:** "Yes". Two fields quantify over the whole class, not over the unknown counterexample.
- **Q3, is every working dependency a kernel-checked leaf:** "Yes, to the extent a read-only grep can show, with one qualification". The working theorems on the route are `T5.searchClass_le9`, `T2.k2_doneA`, `T10b.k3_done`, `T6.S31.all_valid`, `T8.DPT.chk1..chk8` (kernel decisions) and `T6.Raw.qR_eq` (a short proved converter lemma, the qualification). G2 could not walk constants read-only, so the answer rests on grepping references.
- **Fixes:** move off-route bridges out of Appendix; add `Appendix/ProgramDefinitions.lean` with clean `rfl` copies of `qv`, `Rup`, `sinhUpQ`, `progMem`, `certsOf`, `annCands`; replace `T6.Raw.qR_eq`; factor the CentreTable cascade; replace the nine-way `rcases`.

### G1 round 10: the whole book (08:32–08:35); the final cold-read grade
- **Context.** BEAUTY's first pass (07:49–08:32) had written the umbrella `BoydClean.lean` (110 strict files in reading order) and `explain/BOOK.md`.
- **Method, stated honestly by G1.** About 25 files were read in full (Statement, MainTheorem, TrustedInputs, the six row files, and the chapters of rounds 1–9). For the rest of the 110 files (10,408 lines) G1 read definitions, statements and the import graph only. It checked for `sorry`/`axiom` (none).
- **Findings:**
  - **One story (5/5):** a 15-line `mainTheorem` case split, six short rows, one shared Schur triple, textbook chapters, one trusted hypothesis.
  - **One name per concept (3/5), "the book's main weakness":** a table of ten concepts with two to five names each. The worst is the inside-root count: `kIn`, `insideCount`, `countInDisc · 1`, `chainInside`, with the bridge in the certificate chapter. Also "layer" against `schurParam`, four sign types, and five names for L0.
  - **Narrative breaks:** `mainTheorem`'s first line uses working types (`StageSpec`, `SplitTree`); the layer/parameter rename at the Reduction → Schur seam; three project files (LowOrderCentre, CrudeRemainder, LayeredTrace) inside the Schur textbook; off-route files in the umbrella.
  - **First stumble for a referee:** `Appendix/TrustedInputs.lean`, "exactly the file a referee *must* audit … and the least clean file in the book".
- **Overall table:**

| criterion | score |
|---|---|
| one story from `mainTheorem` down | 5 |
| one name per concept | 3 |
| narrative continuity | 4 |
| referee readiness | 3 |
| chapter quality (rounds 1–9) | 4.5 |
| **overall** | **4 / 5** |

- **Top 10 fixes:**
  1. TrustedInputs in clean vocabulary;
  2. no working types in `mainTheorem`'s signature;
  3. clean `CertRaw` accessors;
  4. one inside count, `NoCircleRoot`/`NoRootOnCircle`, `rts`/`complexRoots`;
  5. "layer" or "Schur parameter", once;
  6. one sign type;
  7. one L0;
  8. move the three project files into Reduction;
  9. umbrella = proof (split into Proof and Extras), and move `Basic/Expand` out;
  10. one power-sum family and a line-break sweep.
- **What happened next.** The coordinator sent these to BEAUTY at 08:35. BEAUTY applied 1–5 and 7–10. It deliberately left fix 6 (one sign type) because changing it would change the types of the trusted fields, and it kept the power-sum names (different objects). See [BEAUTY.md](BEAUTY.md). **There is no G1 round 11**: the final cold-read grade in the sources is this 4/5, for the tree *before* BEAUTY round 2.

---

## 5. How scores moved (summary tables)

"Done" = every score ≥ 4. Where the source gives no "done" count, the count is mine, from the round's score table (marked *).

**G1 (R1's chapters, Explore, book)**

| round | local time | scope | done / graded | lowest scores | headline |
|---|---|---|---|---|---|
| 1 | 00:31–00:37 | Schur (10 files) | 1 / 10* | Toeplitz 2/3/2/3; Algorithm 3/3/3/3 | metaphor invisible; two vocabularies |
| 2 | 00:59–01:01 | Schur + TransferLink | 11 / 15 | Reverse 3/3/4/3; TransferLink I3 | TransferLink stops before the determinant |
| 3 | 01:24–01:26 | Schur + Transfer(Link) | 13 / 16 | LogDerivCalculus 3/3/4/3 | vacuous `transfer_route` |
| 4 | 01:41–01:42 | Schur (done) | 15 / 15 | none below 4 | Transfer insight 5: the route is real |
| 5 | 02:11–02:13 | Certificate | 7 / 14 | CertData 3/3/2/3 | CertValid: "partly" |
| 6 | 02:37–02:39 | Certificate | 13 / 16 | AnnulusMax R3/N3; GroundState I3 | "yes for the structure, with two blemishes" |
| 7 | 02:56–02:57 | Certificate (done) | 17 / 17 | none below 4 | CertValid reads as the argument |
| 8 | 05:26–05:29 | Explore (insight) | n/a | CountedConfinement 1/1/1/4 | promote Inertia + RoucheJensen first |
| 9 | 05:44–05:46 | promoted inertia | 7 / 9 | Inertia D3; SchurCohnConverse D3 | reorganise, no new mathematics |
| 10 | 08:32–08:35 | whole book | overall 4/5 | names 3/5; referee readiness 3/5 | TrustedInputs is the first stumble |

**G2 (R2's chapters and the assembly)**

| round | local time | scope | files ≥ 4 / graded | lowest scores | headline |
|---|---|---|---|---|---|
| 1 | 01:08–01:12 | Statement, Basic, Arith, Reduction, Explore/Induced* | 5 / 18* | Statement N2/P2; LemmaS0 N2 | `logCoeff` misnamed by the factor n |
| 2 | 01:59–02:02 | same + new files | 14 / 20* | InducedSeries R3/D3; RootSums R3 | `BoydOnProvedRows` unproved |
| 3 | 02:17–02:19 | Rows (R4) | 7 / 21* | Smyth/BlaschkeFactor P1; Core R2 | inputs' status invisible |
| 4 | 02:52–02:54 | Rows | 20 / 25* | Bounds R3; Inequalities R3 | Smyth/Core the largest gain |
| 5 | 03:24–03:26 | Rows (done); assembly | rows "done"; assembly 2 / 7* | TrustedInputs P2 | trust partly visible |
| 6 | 04:16–04:19 | assembly (R5b) | 9 / 16* | LayerBox + CentreTable P2 | k = 4, d = 44..48 working island |
| 7 | 06:14–06:17 | assembly (R5c, R5d) | 13 / 18* | ConfinementTest P2 (off-route) | trust: yes, with a glossary |

**Selected single-module trajectories** (R/D/N/P; I = insight):
- Schur/Toeplitz: 2/3/2/3 (r1) → 4/4/4/4 (r2).
- Schur/Algorithm: 3/3/3/3 → 4/4/4/4 → 4/5/4/4.
- Explore/TransferLink → Transfer: I3 (r2) → I4 (r3) → I5 (r4, merged; promoted to `Schur/Transfer`, scored 4/4/5/5 in r5).
- Certificate/CertData: 3/3/2/3 (r5) → 4/4/4/4 (r6) → 5/5/5/5 (r7).
- Explore/GroundState: I3 (r6) → I4 (r7).
- Reduction/LemmaS0: 3/3/2/3 → 4/4/4/4.
- Rows/Smyth/Core: 2/3/3/3 → 4/5/4/4 → 5/5/4/5.
- Appendix/TrustedInputs: 3/3/4/2 (G2 r5) → 4/4/4/3 (r6) → 4/4/5/4 (r7, with CellBoundTable) → "least clean file in the book" (G1 r10, whole-book lens).

---

## 6. Recurring complaint types and how they were fixed

| complaint (first seen) | example | fix that landed |
|---|---|---|
| physical metaphor invisible cold (G1 r1) | `layer`, `transmission` | metaphor rule: STRICT names mathematical (`inverseSchurStep`, `schurRadius`); the metaphor lives in Transfer with its dictionary theorem; at the end BEAUTY removed "layer" from BoydClean entirely (`schurParamIn`, `paramTrace`, …) |
| name off by a factor (G2 r1) | `logCoeff` = n·[zⁿ] log g | `logDerivCoeff` (R1, round 3) |
| vacuous or unused claims (G1 r3) | `transfer_route` ignoring its premises | all `claim_*` removed from STRICT; Explore claims replaced by theorems |
| duplicates with no linking theorem (G1 r2–3) | `Explore.centreSeries` vs `BoydClean.centreSeries` | merged; deliberate second proofs carry `_by_det` / `_by_induction` / `_by_convexity` suffixes |
| hypothesis bags (G2 r1) | `(hm hu hc)` ×25; `β₀`/`hmax` for the house | bundles (`NonReciprocalUnit`, in `BoydClean/Statement.lean`); BEAUTY made every statement use `house P` |
| invisible trust status (G2 r3) | `DPTree`, `TheoremT` as hypotheses | inputs renamed by status; `TrustedInputs` structure; clean vocabulary (rounds 5–7, BEAUTY) |
| structure not matching the slogan (G1 r5) | `CertValid` with 15 flat fields | `CertValid` extends `OuterValid`, `InnerValid` (R3b) |
| mechanical line breaks inside terms (G1 r2) | `(h0 : P.coeff\n 0 ≠ 0)` | re-wrapped; "break before `:=` or after `:`, never inside a term" |
| md overclaims (G1 r2, G2 r1) | "exactly one order"; "covering degree" | md corrected; G2: "Equivariance, not more" |
| project files in a textbook chapter (G1 r10) | LowOrderCentre in `Schur/` | moved to `Reduction/` (BEAUTY) |


---

## 7. Final state

- **Final cold-read grade of the whole tree:** G1 round 10, **4 / 5** (08:35 local, 13 Dec), on the 110-file strict umbrella `lean/GodelMonodromy/BoydClean.lean`. Story 5/5, names 3/5, continuity 4/5, referee readiness 3/5, chapters 4.5/5.
- **Per-chapter end states:**
  - Schur (G1 r4) and Certificate (G1 r7): all modules ≥ 4.
  - Rows: "done" (G2 r5), with the inconsistency noted in §4.
  - Assembly: 13 of 18 ≥ 4 (G2 r7).
  - Promoted inertia files: 7 of 9 ≥ 4 (G1 r9); the round-9 fixes were applied but not re-graded.
- **After the final grade, not re-graded:** BEAUTY round 2 (09:46) applied fixes 1–5 and 7–10; build exit 0; axioms of `mainTheorem` [propext, Classical.choice, Quot.sound], as BEAUTY reports.
- **Lessons recorded by the agents:**
  - Cold reading found real mathematical defects, not only style. Examples: a vacuously proved route, an md overclaim ("exactly"), the false-looking `claim_naive_count_params_gt_one`, the `logCoeff` factor.
  - Two independent readers converging was taken as evidence. CURIOSITY R2.1: the `layer_identity` defect "found independently" by G1 and by the curiosity test.
  - Grading per chapter left seams *between* chapters (R10-B); only a whole-book read exposed them.

## 8. Open questions / unclear points

- **Rounds after G1 r10.** No round graded the tree after BEAUTY round 2 (TrustedInputs rewrite, `schurParam` rename, Proof/Extras split). Whether "names 3/5" became higher is not measured in the sources.
- **Speed of the reads.** Several rounds took 2–6 minutes between the request and the report, by transcript time. How much of each file was read in full is stated by the grader only in round 10.
- **Rows "done" with scores below 4.** G2 round 5 declares the rows chapter done, but by its own round-4 table Smyth/Inequalities (R3) and Statement (D3) were not re-scored above 3. Unclear in the sources whether they were re-read.
- **Who applied each fix.** This file takes the fix lists from GRADES.md and the "what changed" summaries from the coordinator's re-grade requests. The rewriter side (R1–R5d reports) is archived separately; I did not verify each fix in the Lean tree.
