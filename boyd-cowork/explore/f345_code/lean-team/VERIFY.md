Status: LIVE (integrator T10b, after T10; AI-only, unrefereed). Last update: 13 Dec 2026 10:03, for BoydAssembly2 v25. A checker's guide for an outside mathematician.

# How to check the Lean side of the Boyd project yourself

Everything here was written by AI agents and has not been refereed. Lean checks the logic. What you should check
yourself: that the Lean statements say what is claimed (sections 1 and 3), and the outside programs (section 3).

## 1. The final theorem, in plain mathematics

Let `θ ≈ 1.3247` be the real root of `x³ = x + 1`. (In Lean, `θ` is any real with `θ³ = θ + 1`. The files prove
`1 < θ < 3`, and the cubic has only one real root, so this is that `θ`.)

Let `P ∈ ℤ[X]` be monic and irreducible, with `P(0) ≠ 0`, and not cyclotomic (`BoydAssembly.Admissible`). Write
`d = deg P`, `k` for the number of complex roots with `|β| < 1` (`kIn P`), and `house(P)` for the largest `|β|`.
Boyd's inequality is `house(P)^d ≥ θ^{3/2}`. In Lean it is `BoydIneq θ P`: some root `β` has `|β|^d ≥ θ^{3/2}`.

**`BoydAssembly2.boyd_on_proved_rows2`** (file `lean/GodelMonodromy/BoydAssembly2.lean`) says: if the hypotheses
bundled in `RowInputs2 θ` hold, then Boyd's inequality holds for every such `P` in one of the claimed rows. The
rows are:
- `P* = ±P` (reciprocal or anti-reciprocal);
- `|P(0)| ≥ 2`;
- `d ≤ 31`;
- `d ≤ 3k`;
- `k ∈ {1, 2, 3}` (for `d ≥ 32`; smaller `d` is the search row);
- `k = 4` and `d ≥ 44`;
- `k = 5` and `d ≥ 75`.

Proved with no hypothesis at all:
- the row `|P(0)| ≥ 2`;
- the row `d ≤ 3k`, including Smyth's theorem `M(P) ≥ θ` for non-reciprocal `P` (`T8.thmA_proved`);
- the row `k = 1` for `d ≥ 9` (`T8.boyd_k1_proved`): Schur's algorithm on the Blaschke product of `P`, and the
  finiteness at depth 8 of the Dufresnoy–Pisot tree below 61/40, checked by the kernel (`T8.dpTree_proved`);
- no root of a non-reciprocal admissible `P` lies on the unit circle;
- Kronecker's theorem (an admissible `P` has a root off the circle);
- the whole reduction of the certificate rows: the series `εP/P*`, the index bound, Schur's theorem for the two
  Blaschke products of `P`, and the Schur-parameter algebra up to `m = 5`;
- the logged stage lists of every row and the cover of all degrees by them; the cover of each region by the
  programs' cells, and every numerical constant of the region checks (`θ < p2`,
  `exp(2 L0) > p2³`, `sinh(x2) ≤ sh`);
- the program's acceptance of every cell of both k = 2 stages (31–41 and 41–∞, 1,440 cells), checked by the kernel
  (T2 `k2_doneA`); together with the next item, row k = 2 trusts only the certificate bounds of stage 41–∞;
- the certificate bounds of stage k = 2, d = 31..41: the 16 certificates of `k2_d31.json` satisfy (C0)–(C2),
  checked by the kernel (T6 `S31.all_valid`), hence the program's cell bound bounds `sg · Oout P n` for the actual
  `P` (`T6.S31.obound`, bridged by `T10b.k2_31_obound`);
- the region check of the k = 3 stages listed in `T10b.k3Done` (v24: every uniform stage, d = 35..40 and 41..∞; not d = 32, 33, 34): every cell of the program's grid passes the program's test, with
  every branch-and-bound claim `RemBound3` it uses, checked by the kernel (T7 `K3Snn.stage_ok`, bridged by
  `T10b.k3_done`, file `T10b/K3Stages.lean`);
- the start-up check of the search, and the whole search for `d ≤ 9`: T5 re-did the enumeration of
  `rigor_search.js` in the Lean kernel (`T5.searchClass_le9`; `decide +kernel`, soundness `T5/Enum.lean`);
- all the logical glue.

Every remaining hypothesis is a Lean `structure` field or `def`, never an `axiom`. So `#print axioms` stays clean,
and all conditionality is visible in the statement. They are listed in section 3.

## 2. Build and axiom check

From a clean checkout, the first time (installs Lean 4.36.0 through elan and fetches the Mathlib cache; about
25 min and 11 GB, see `lean/README.md`; the kernel checks of the team modules come on top: T5 reports 3.5 min for d = 7 and 20 min for d = 8 of its
enumerator (d = 9 more; T5's part files must be built one at a time, about 5 GB each); a full clean timing has not been measured yet; up to 5 GB of memory per module):

```
cd lean
lake exe cache get
LEAN_NUM_THREADS=1 lake build GodelMonodromy.BoydAssembly2
```

At its end, the build log prints one `#print axioms` line per declaration listed at the bottom of
`BoydAssembly2.lean`. Every line must read `[propext, Classical.choice, Quot.sound]` (Lean's three standard
axioms), for example:

```
'BoydAssembly2.boyd_on_proved_rows2' depends on axioms: [propext, Classical.choice, Quot.sound]
```

Any other name, in particular `sorryAx`, means the check failed. To rerun only the check after a build, use
`lake env lean GodelMonodromy/BoydAssembly2.lean`. To confirm there is no `sorry` or `axiom` in the team files,
run `grep -rn "sorry\|^axiom" GodelMonodromy/BoydTeam`. Every hit should be inside a comment. `T7/Scratch.lean` is a
scratch file that nothing imports.

## 3. Remaining hypotheses (the fields of `RowInputs2 θ`)

### 3.1 Cited theorems (not formalised)

| Field | Plain statement | Source |
|---|---|---|
| `thmT : T9.TheoremT` | for reciprocal admissible `P` with a share `s > 0` of roots off the circle and `c = d log house(P)`: if `s < 1`, then `3sc ≥ π` or `cos((π − 3sc)/4) ≥ exp(−(5/8)s(2−s)c²)`; if `s = 1`, then `3c ≥ π` or `cos((π − 3c)/2) ≥ exp(−(5/4)c²)` | BOYD-RECIP3.md §4.4 (cites Haliste 1989) |

### 3.2 Reduction data: no longer a hypothesis

Since v6 the reduction datum of each certificate row is built from `P` in Lean (`T10.datum k`, from T4's explicit
Schur chains `T4.schurChains`). Proved from `P`, with no hypothesis:
- the integer series `εP/P*`, its log coefficients `S_n = Σ_β (βⁿ − β⁻ⁿ)`, and `S_n = I_n + O_n`;
- the first index `m` and `|S_m| ≥ m`;
- the index bound `m ≤ min(k, d − k)`;
- Schur's theorem for the inside and outside Blaschke products (parameters in `[−1, 1]`) and the shared
  parameters;
- the affine formula for `m ≤ 5` and Lemma S0.

The sanity theorems `T10.datum_I`, `T10.datum_O`, `T10.datum_S` and `T10.datum_m` show that the datum's `I n`,
`O n`, `S n` and `m` are the actual inside sums, outside sums, log coefficients and first index of `P`, for every
`n`. So the per-cell hypotheses in 3.3 are statements about `P` itself. In particular, `T10.k2_obound_iff` says
that the k = 2 field `obound` is exactly "the program's cell bounds bound `±Oout P 1` and `±Oout P 2`", which is
what the certificate lemma gives for `P` (audit bug B1, fixed; see section 5).

### 3.3 Program outputs that are trusted

| Field | What Lean needs | Program, command, expected output |
|---|---|---|
| `search` (10 ≤ d ≤ 31; d ≤ 9 is PROVED in the kernel, v18) | per `d`: a list of candidates with tags. Lean checks the tags by evaluation (`T5.CertOK`). The list must be complete (`T5.SearchComplete`): every monic `P` of degree `d` with `a₁ ≥ 0`, `a_d = ±1` whose Newton sums pass the exact pruning test is in the list | `boyd-cowork/explore/rigor_code/rigor_search.js` (`node rigor_search.js <d> <outfile>`). Logs: BOYD-SEARCH-RIGOR.md for `d ≤ 27`, `f345_code/search/SEARCH-LOG.md` for `d = 28..31` (verdict `PROVED` per row). The certificate lists are not yet imported into Lean |
| (scope of `F2..F5`) | `F2` covers only the k = 2 stages 31–41 and 41–∞, `F3` the k = 3 stages from 32 on, `F4` the k = 4 stages from 49 on, `F5` all k = 5 stages (from 75): every `d ≤ 31` is handled by the search row. That these stages cover every degree of the row is kernel-checked (`BoydAssembly2.cover_K2_32`, `cover_K3_32`, `cover_K4_49`, `T2.cover_K5`) | — |
| `F2..F5.accepted` (k = 2: PROVED in the kernel on both stages, v21; k = 3: the stages in `T10b.k3Done` are PROVED in the kernel; v24: every uniform stage, d = 35..40 and 41..∞; d = 32, 33, 34 still use the program's output) | each leaf `[s1,s2]×[x1,x2]` of each logged stage passes the program's own test `T10.LeafAccept k` with the program's rationals (`sh = R(sinh_up(x2))`, `B = cell_B` from the stage's standard certificates, `T10.progBQ`): skip (`4 sh < 1`), or for every `m ≤ k` and sign: the closed-form test (m ≤ 2), the crude remainder `qrem Bmax m < T`, or the Schur box branch and bound `RemBound_m` (T7 `RemBound3`, T3 `RemBound4/5`). From this plus `obound`, the chain's mode is PROVED (`T10.leaf_mode`) | in `boyd-cowork/explore/unified/`: `python spec_region.py <cert file> k d0 d1` per stage (the stage list is `run.py`'s K2, A, B lists); each must end with `PROOF OK` (logged in `unified/region.log` and `f345_code/region.log`). The k = 2 test also has an independent implementation, `f_code/fverify.py ... region`, whose test Lean proves implies it (`acceptF_imp`). T7 is building kernel checkers for `RemBound3` |
| `F2..F5.obound` (k = 2, stage 31–41: PROVED in the kernel, v20) | `sg · Oout P n ≤ B(n, sg)` (`n ≤ k`, both signs) for the ACTUAL outside sums of `P` on the leaf containing a counterexample: the certificate lemma, i.e. Arb proofs of (C0)–(C2) for each certificate plus the maximum principle (proved in strip form in `BoydF345A/CertOutside`, `CertInside`) | `python verify.py ../f_code/certs/k2_d41.json 3000` (and the same for `k2_d31.json`). Expected: `COMPLETE k2_d41.json proved 48 failed 0 of 48` and `... proved 16 failed 0 of 16`. For k = 3, 4, 5 the flags come from `fverify.py`; `unified/sample.py` re-proved 20 of them. T6 is building a kernel-checked version |
| `fc4448` (k = 4, d = 44..48), `T10b.CellsEP` | (a) `acceptedLow`: each leaf passes the program's test `AccMS` for `m < 4` (or skips), with the program's rationals (as `F2..F5.accepted`). (b) `annValid`: each annulus certificate of `certsK4.take 5` satisfies Lemma B (fc_NOTE.md) for its annulus `(ρ_out, ρ_in)` = its field `ann` (`T4.CertValidAnn`: (C0), (C1) outside, (C2') on the two circles). (c) `obound`: as for `F2..F5`. (d) `top`, for `m = 4` at the configuration of a counterexample: the program's `AccMS` with the standard bound, or a mode with the standard bound, or a mode with the bound `annBQ a = R(corner max of a)` of an annulus certificate `a` of the stage (`n = 4`, same sign, `s2·d0 ≤ 1`) whose exact Schur–Cohn confinement test passes at the configuration (`T10b.AnnConfirmed`). The bound is never an arbitrary real (audit C10); that a confirmed annulus bound bounds `sg · Oout P 4` is PROVED (`T10b.ann_bound`, from T4's formalised confinement lemma `annulus_obound`) | in `boyd-cowork/explore/f345_code/`: `python fc_region.py certs/k4_d44_44_M_L.json certs/fc_k4_d44_t.json 4 D D` for D = 44..48; each must end with `PROOF OK` (logged in `f345_code/region.log`, 12 Dec 17:04-18:59, "annulus certs 10 of 10 (Arb-proved only)"). Lemma B checks: `python fc_region.py verify certs/fc_k4_d44_t.json`. For a clean re-run delete `certs/fc_cache_*.json` first (otherwise proved top-level cells are reused from the cache; the logged runs reused 11 to 15 cells each), and set `FC_TMAX` large (default 540 s; otherwise the run stops with `INCOMPLETE` and must be repeated). What `top` adds over the program: Arb soundness of `annulus_ok` on boxes (T4 is asked to derive `top` from a box-level claim) |
| split trees (`Ts`) | FIXED in v25 for rows k = 3, 4: `T10b.Trees.TsK3`, `TsK4` = the trees of the 9 adaptive stages (k3 d = 32, 33, 34; k4 d = 44..48, 49..53), no split elsewhere; the leaves of each tree are kernel-checked equal to the logged accepted leaves (`kXdY_leaves_eq`, `kXdY_cover`). k = 2: no tree needed (acceptance kernel-checked on the uniform grid). k = 5: `F5.Ts` is still a free field (the runs logged no split) | `boyd-cowork/explore/f345_code/tree_region.py` (wraps the original programs' `check`, no cache, no time limit); outputs `lean-team/trees/<tag>.json` and `lean-team/trees/trees_region.log`, each run must read "(Arb-proved only) ... PROOF OK"; Lean files generated by `lean-team/trees/gen_trees.py`. See lean-team/TREES.md for the commands. Caveat: "no split" for k4 54–∞ and k5 rests on "splits 0" log lines, some from cache-resumed runs |

How the Lean cell model matches the programs:
- The grid is the same: s-cells uniform in `[slo, shi]` with `s = 1/d`, x-cells uniform in `[0, L0(1 − k s1)]`,
  and each x-cell is optionally split at midpoints (T2 `progStage`).
- The constants are the same: `L0 = 4218070/10⁷`, `p2 = 13247180/10⁷`, `sh = R(sinh_up(x2))` with
  `R(v) = (⌊10⁷ v⌋ + 1)/10⁷`.
- Each bound `B(m, sig)` is per cell and per `(m, sig)`.
- The k = 2 test is `K2Accept`.

## 4. Not covered yet

- Theorem T is cited, not formalised. (Dufresnoy–Pisot is no longer needed: the k = 1 row is proved, v14.)
- The Arb certificate checks, the region checks and the search run in Python or JavaScript. In Lean only their
  logical role is checked, and only the search tags are checked by Lean.
- Split trees: recorded and fixed for the 9 adaptive stages (v25); "no split" on k4 54–∞ and k5 rests on log lines.
- k = 4, d = 44..48 (v12): the confinement lemma is wired in (`T10b.ann_bound`); the field `top` is still a
  per-configuration statement (a mode at the actual Schur parameters), not yet derived from a box-level program
  claim.

## 5. Statement audit (lean-team/AUDIT.md, by T9) and what was done

- **B1 (bug, FIXED in v6).** The k = 2 hypothesis `obound` (and the branch-and-bound boxes of k = 3..5) used
  values `O_n`, `I_n` (`n ≠ m`) of a datum chosen by `Classical.choice` and not tied to `P`. The hypothesis could
  then be false, making the bundle unsatisfiable and the final theorem vacuous. Fix: the datum is now built from
  `P` (section 3.2). Non-vacuity check: `T10.k2_obound_iff` (proved) shows the field asks exactly the certificate
  bounds for the actual outside sums of `P`.
- **C1 (wording).** The theorem is about the minimal polynomial `P` of a non-zero algebraic integer that is not a
  root of unity: monic, irreducible, non-cyclotomic, `P ≠ X`. It includes reciprocal `P`. Summaries should say so,
  not "non-reciprocal monic integer polynomial".
- **C2 (`thmT`).** Theorem T is not a literature theorem. It is an AI-only project result (BOYD-RECIP3.md),
  refereed once by an AI, and rests on Haliste 1989 (read second hand), Robinson 1968 and Dimitrov 2019.
- **C3 (`thmA`), RESOLVED in v7.** The field is gone: T8's `thmA_proved` proves the row, Smyth's theorem included.
- **C4 (`search`).** The tag certificates for `d ≤ 31` have not been generated or checked yet. Their existence is
  asserted, supported by the program-side classification (SEARCH-LOG.md, BOYD-SEARCH-RIGOR.md).
- **C5 (adaptive stages).** The split trees of k = 3, d = 32..34 and k = 4, d = 44..53 were not logged (the
  fc_region runs for d = 44..48 also split 5 to 8 cells each, region.log 17:04-18:59). These parts
  of `F3` and `F4` are not yet backed by recorded program output (a re-run with logging is needed).
- **C6 (confinement lemma), mathematics FORMALISED.** For k = 4, d = 44..48 the bounds use the confinement-annulus
  certificates. The confinement lemma (fc_NOTE.md) is now proved in Lean by T4. The field `fc4448` (v11) has the
  per-configuration bound shape that this needs (`T10.CellsE`).
- **C8 (annulus certificates in the cell bound), FIXED (i) in v10 / restructured (ii) in v11.** (i) The cell bound
  uses the standard certificates only (`cellBQstd`), as `fc_region.cell_B` does. (ii) d = 44..48 is the separate
  field `fc4448` with an existential per-configuration bound. Rows k = 4, d ≥ 49 use `F4` over the remaining
  stages.
- **C10 (`fc4448` bound unrestricted), FIXED in v12.** v11's `CellsE` allowed any real `B'`, so the field said only
  "no counterexample in this leaf". Now (`T10b.CellsEP`) the bound is the program's standard `cell_B` or the
  `R(corner max)` of a transcribed annulus certificate with a passing confinement test, and the validity of that
  bound is proved in Lean; `CellsEP.toE` (PROVED) recovers v11's field.
- **C9 (`DPTree`), CLOSED in v14.** The hypothesis is proved (`T8.dpTree_proved`, kernel `decide`, no
  `native_decide`), and the field `dp` is removed; the k = 1 row has no hypothesis left.
- **C5 (split trees), CLOSED in v25.** The trees of the 9 adaptive stages were recorded by no-cache re-runs of the
  original programs (lean-team/TREES.md) and are fixed in `RowInputs2` (`Trees.TsK3`, `TsK4`); their leaves are
  kernel-checked equal to the logged leaves. Remaining caveat: "no split" on k4 54–∞ and k5 rests on "splits 0" log
  lines, some from cache-resumed runs.
