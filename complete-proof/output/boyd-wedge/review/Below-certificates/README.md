# Below-nine Lean certificates

This is the L5 generator for the 65 frozen columns in [columns.json](../../below-nine/proximity/columns.json). It reads the shared [Lean interface](../Below-integration/INTERFACES.lean) and stages objects only in this directory.

## Final native result

Guarded Lean published `BoydClean.boyd_nonreciprocal_units_native` at 20:10:27 Vilnius time on December 19, 2026. All 65 row theorems and all 4,160 circle caps have matching passing receipts. The final check took 124.72 s in Lean and 124.88 s including guard admission.

The final theorem and `BoydClean.Below.frozenRowProofsNative` each depend on 393 distinct axioms: `propext`, `Classical.choice`, `Quot.sound`, and 390 generated `native_decide` axioms. The final build used Lean's built-in native evaluator. Its log contains the complete qualified axiom names, the exact theorem type, and the source and artifact hashes.

The final object SHA-256 is `30452fb114d882c63b9da00c37638c19244bbe34fc0c3eabe7fe02c3c509fbde`. [Theorem source](generated/BelowCertificatesNative.lean) · [Final audit](rows-native/assembly.log) · [Hash-bound receipt](objects-native/BelowCertificatesNative.audit.json) · [Status](status.json).

## Reproduce

From this directory, run:

```powershell
python -B data.py
python -B factors.py
python -B scalars.py 1 65
python -B emit_scalar.py 1 65
python -B emit_inward.py 1 65
python -B emit_factors.py 1 65
python -B batch.py --rows 1 65 --prepare-only
python -B batch.py --rows 1 65 --sample
```

[batch.py](batch.py) checks deep caps first within each row. Its default schedule puts rows 1 and 65 in the first phase and rows 2 through 64 in the next, with up to two concurrent rows. Workers with assigned ranges should pass --rows explicitly. Each row has a log under [rows](rows). The dispatcher reports elapsed time and ETA every ten completed rows. A failed cap records the row, the ratio interval, the cap depth and the cap bound. Dense circle partitions split at dyadic tree nodes into modules with at most 256 leaves.

Use [stage.py](stage.py) for all shared and generated Lean modules. It sets the review LEAN_PATH before entering the project compiler guard, which handles the five shared slots. Calling check.py directly replaces the import path and can miss the review objects. A guarded exit of 75 delays and retries admission. Objects are published only after a successful compiler run and audit.

## Arithmetic and factor witnesses

[generate.py](generate.py) works over fixed-point integer intervals at scale 2^48. The partition uses the rational angular coordinate tan(φ/2) for the right semicircle and its reflected chart for the left semicircle. Conjugation supplies the lower semicircle. The checker sums the weighted affine log slopes before evaluating the displacement from each cell midpoint. Each circle radius is the exact frozen exponential. Its rational Taylor enclosure is valid on both sides, so the interpolation theorem retains the original depths.

[scalars.py](scalars.py) emits exact rational interval witnesses for the head, both scalar margins, the outward price, the tangent slope, the inward strips, and the infinite tail. The first strip uses the monotone lower bound on its diagonal term to cover depths approaching zero. [emit_scalar.py](emit_scalar.py) and [emit_inward.py](emit_inward.py) turn these witnesses into Lean source candidates.

[factors.py](factors.py) emits the exact integer factorizations, modular Frobenius and Bézout witnesses, and row-specific trace, degree and Schur exclusions in [factors.json](generated/factors.json). The 114 integer factorizations are singleton products. One degree-eight polynomial needs the Kronecker supplement to its modular witnesses. The 1,650 row exclusions include 949 Schur witnesses. The only open degree exclusion is on row 65, whose circle and scalar checks use the closed endpoint 1/3. The [Lean irreducibility modules](factors/README.md) supply the proofs used by the unconditional `rowNN_factors` theorems emitted by [emit_factors.py](emit_factors.py).

## Progress

| Row | Interval | Circle witnesses | Circle generation | Head cells | Scalar cells | Inward cells |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| 1 | [1/9, 59/500] | 64 caps, 41,308 cells | 791.92 s | 46 | 32 | 2,040 |
| 65 | [329/1000, 1/3] | 64 caps, 52,100 cells | 356.83 s | 341 | 4 | 289 |

The generation times are wall-clock times from [prepare.log](prepare.log). The endpoint preparations ran sequentially. The endpoint circle source and arithmetic candidates are in [generated](generated). Lean has compiled [BelowCertArithmetic.lean](BelowCertArithmetic.lean), [BelowCertCircle.lean](BelowCertCircle.lean), and [BelowCertBridge.lean](BelowCertBridge.lean). A complete row requires the separate circle, scalar, inward and factor proofs and their axiom audits.



## Shared checker fixes

- Each cap now imports one generated row-data module. The former monolithic file made every cap pilot wait on the entire table.
- The factor exclusion wrappers now match the grouped disjunction in INTERFACES.lean. The singleton adapter supplies IsPrimitive and the strict house witness in the expected fields.
- The module BelowCertPrimitivity exports auxNNN_primitive_coeffs in the BoydClean.BelowCert namespace. The factor worker supplies BelowCertFactorIrreducibility and auxNNN_certificate. See the [factor integration notes](factors/README.md).
- The compiler wrapper preserves Unicode diagnostics, records compiler time separately from guard wait time, and rejects unexpected audit axioms.
- Factor witnesses now use rowNNWitnessK namespaces, following the rows 47–55 convention. Different row modules can be imported together without redeclaring witness names.

## Kernel pilot and queue

| Checked theorem | Cells | Lean compiler time | Axioms |
| --- | ---: | ---: | --- |
| row01_circle63_raw | 17 | 54.75 s | propext, Classical.choice, Quot.sound |
| row65_circle63_raw | 7 | 19.44 s | propext, Classical.choice, Quot.sound |

These theorems check the innermost circles of the first and last rows at their exact frozen radii. The integrated row proofs are still pending, and there is no measured full-row Lean time yet.

The shared inward, Schur, exclusion, and primitivity checks passed through the compiler guard. The endpoint run is checking rows 1 and 65 through the normal lane in [endpoint-packs.log](endpoint-packs.log). The guard currently requires at least 4 GiB available RAM and 3 GiB commit headroom. The seven assigned worker ranges own rows 2 through 64 and use their row logs and [blockers](blockers) for handoff.
- The scalar emitter now gives the spectral certificate four explicit subgoals. This fixes the parser error reported by rows 29, 30, 38, 48, and 56.
- [status.py](status.py) refreshes [status.json](status.json) from exact source intervals, guarded row logs, and published Lean objects. It counts only completed cap modules in circles_done. The axioms_clean flag requires a clean audit of the full row theorem. The raw endpoint pilots do not increment the integrated cap count.
- Status recognizes the shared BelowCertRNNPacks.json manifest and both rowNN_packs.json formats. For the rows 38–46 list format, only a published root-pack object credits its listed caps. An individual cap such as cap 63 is counted independently.
- The [status monitor](status-monitor.log) refreshes the site file every two minutes. It records each endpoint closure with its Lean timings and prints the total closed-row count every 30 minutes until all rows pass their audits.
- Shared checker checks now opt into the priority lane through stage.py. Row modules, including the endpoint rows, use the normal lane. The priority checks have their own [inward log](shared-inward.log) and [factor log](shared-factors.log).
- The shared inward, Schur, exclusion, and primitivity modules have passed the guarded compiler and are staged under objects.
- The site status accepts the plain BelowCertRNN row module and its rowNN_certificate audit. It recognizes individual cap modules and audited pack modules.

## Circle packs

[pack_circles.py](pack_circles.py) groups up to eight caps and 512 cells per Lean module. Files are named BelowCertRNNPackPPP, where NN is the row and PPP is a one-based pack number. Each pack proves the row harmonic identity once and audits its individual cap theorems. Existing checked caps and individual caps above the pack budget retain the per-cap path. A large cap uses dyadic shards of at most 256 leaves, so it can also resume from checked objects. The manifest BelowCertRNNPacks.json records which module supplies each audited cap. Row workers can regenerate the plan after preparing a row by running python -B pack_circles.py N, or use batch.py to prepare and check the row.

For the frozen endpoints, the plan groups 54 row-one caps into 30 packs and 45 row-65 caps into 18 packs. The [empty-module probe](startup-probe.log) with the raw pilots' imports took 20.27 s in the compiler and 560.08 s including guard admission. The 17-cell and 7-cell raw checks took 54.75 s and 19.44 s in separate runs under different load. The two endpoint rows are queued in [endpoint-packs.log](endpoint-packs.log). The canonical final row module is BelowCertRNN and exports rowNN_certificate.


The integrated innermost caps passed in 34.22 s of compiler time for row 1 and 43.31 s for row 65 after their raw proofs were reused. Both audits list propext, Classical.choice, and Quot.sound. The shared factor irreducibility object has been staged. No endpoint row has a complete RowCertificates audit yet. The endpoint batch stays active and retries normal-lane admission.

The scalar emitter now proves the final cap-order goal with norm_num on the frozen row. This avoids the stuck rational comparison reported for row 21.
The progress monitor refreshes the site file independently of Lean admissions. A 30-minute check on this workspace is also recorded in [progress-schedule.json](progress-schedule.json) so monitoring can resume when this chat is idle.

## Circle throughput measurements

Row 65's first eight-cap pack passed with all eight standard axiom audits. It took 1248.73 s of Lean compiler time for 285 cells, or 4.38 s per cell including imports and theorem assembly. The empty import probe took 20.27 s. The pack took 1608.92 s including compiler guard admission. The endpoint batch continues on the existing checker while the parallel comparisons run through the guard.

[emit_profile.py](emit_profile.py) emits the row 1 unit cap's positive-sign cell at `[117922622078976, 118060061032448]/2^48` for timing the complete kernel test, the power table, polynomial norms, rational logarithms, and `decide_cbv`. It also emits two full-cap comparisons on the same 17-cell innermost chart witness. The first puts all checks in one Boolean literal proof. The second uses that layout with the common-denominator integer logarithm from [BelowCertFastLog.lean](BelowCertFastLog.lean). The probes and the shared checker are awaiting guarded checks.

[throughput_experiments.py](throughput_experiments.py) reproduced these exact-arithmetic candidate counts in Python. The experiments leave the frozen grids and accepted Lean objects intact.

| Row | Outer cap cells with mixed bounds | Unit cap cells with mixed bounds | Candidate caps after joining radial strips | Circle cells on that grid before angular coarsening |
| --- | ---: | ---: | ---: | ---: |
| 1 | 24,064 to 22,681 | 983 to 371 | 64 to 4 | 41,308 to 25,096 |
| 65 | 27,073 to 26,511 | 1,470 to 938 | 64 to 6 | 52,100 to 29,859 |

The tested joins retain caps 0, 1, 61 and 63 for row 1 and caps 0, 1, 12, 27, 42 and 63 for row 65. The frozen interface asks for every original cap. Using the smaller grids would require proving the discarded caps by interpolation or updating the certificate bundle and its row proof.

## Native certificate track

The native track uses every frozen cap and its existing dyadic witnesses. Scalar, head and factor proofs remain kernel-checked. Missing kernel dependencies build into `objects-native/kernel`, and `objects-native` holds the Native-suffixed modules. The kernel stage's import path excludes both directories.

Build the linked checker with `python -B precompile_native.py`. The guarded stage emits C for a pure Lean extraction of the circle arithmetic. The pinned Lean toolchain links it into `native-code/BelowCertNativeRuntime.dll`. The `checkLinked` declaration and the DLL export have the same Lean body. `BelowCertNativeRuntimeSoundNative` proves that this arithmetic implements the existing dyadic cell decision and passed with `propext`, `Classical.choice`, and `Quot.sound`.

Run the guarded circle batch from this directory with `python -B native_batch.py --compiled --circle-only --jobs 5`. It starts the ready rows first and detects newly completed witness sets while it runs. The current plan uses up to 3,000 cells per pack or dyadic shard, preserves already audited packs, and reads all existing witness files without rewriting them. Each row has a compiler transcript and final axiom list in `rows-native/NN.log`.

The circle batch hands off at `BelowCertRNNCirclesNative`. The inward and per-row assembly worker supplies `BelowCertRNNNative` separately. `python -B native_batch.py --assembly-only` waits for all 65 row objects, stages the canonical frozen table for the native proof, and audits the integrated export in `rows-native/assembly.log`.

- `BelowCertRNNPackPPPNative` checks a pack. `BelowCertRNNCccNsssNative` and `BelowCertRNNCccPsssNative` supply negative and positive dyadic shards when a cap exceeds the pack budget. The root for cap `cc` is `BelowCertRNNCccNative`.
- `BelowCertRNNCirclesNative` exports `BoydClean.BelowCert.rowNN_circles_native : Below.LogCircleCertificates rowNN`. `BelowCertRNNInwardNative` checks the frozen ratio and depth subdivision trees with one `native_decide` per row. [BelowCertInwardCheck.lean](BelowCertInwardCheck.lean) connects the check to `InwardArithmetic` and proves that clearing the auxiliary polynomial field preserves the inward proof.
- `BelowCertRNNNative` exports `BoydClean.BelowCert.rowNN_certificate_native`. `BelowCertificatesNative` builds `BoydClean.Below.FrozenRowProofsNative` from the exact 65 rows and exports `BoydClean.boyd_nonreciprocal_units_native` through `Integrated.lean`.
- [axiom_audit.py](axiom_audit.py) accepts the three standard axioms and, on this track, `Lean.ofReduceBool`, `Lean.trustCompiler`, and Lean's generated `_native.native_decide.ax` constants, including their numeric suffixes. The stage requires a complete printed audit before it publishes each audited module.
- [status.json](status.json) refreshes at two-minute intervals with `native_circles_done`, `native_inward`, and `native_theorem` alongside the existing kernel fields.

The component runner stages missing dependencies and skips published objects. Run `native` to check inward and assembly in one compiler slot as their imports become available. The `inward` and `assembly` commands can check either component on its own. Each command accepts a list of row indices and `--ready-only`.

```powershell
python -B stage.py BelowCertInwardCheck --retry
python -B native_components.py manifest
python -B native_components.py kernel
python -B native_components.py native
```

Component checks write guarded transcripts to `rows-native/NN-kernel.log`, `rows-native/NN-inward.log`, and `rows-native/NN-assembly.log`.

The manifest command prepares the four components for all 65 rows. [components-manifest.json](generated/components-manifest.json) lists their module names, types, row indices, and direct Lean imports. The guarded compiler samples working set and private commit for these checks.

| Row 65 pilot, 285 cells | Lean compiler | Sampled peak working set |
| --- | ---: | ---: |
| Kernel decision per cell | 1248.73 s | — |
| Interpreted native decision per cell | 44.23 s | 2131 MiB |
| Interpreted native decision per chart tree | 31.64 s | 1949 MiB |
| Explicitly linked native decision per cap, with full cap proofs | 37.74 s | 2116 MiB |
| Pure arithmetic proof with the interpreted evaluator | 18.89 s | 857 MiB |
| Pure arithmetic proof with the explicitly linked evaluator | 6.75 s | 845 MiB |

The paired pure arithmetic commands spent 10.196 s interpreted and 3.649 s linked in the timed proof command. The full linked pack and the grouped interpreted pack ran with different competing workloads. The linked arithmetic timing projects to approximately 80 minutes for three million cells with eight perfectly utilized slots, before analytic assembly, kernel components, or queue delays. A concurrent production pilot checked 2,798 cells and 35 caps in 465.11 s of compiler wall time while using the interpreted grouped checker and peaking at 2114 MiB. The guard still gates admission by available RAM and commit headroom.

The linked production pack `BelowCertR65Pack002Native` checked 2,704 cells and eight caps in 85.69 s of compiler wall time with a 2140 MiB sampled working-set peak. The row 65 inward pilot passed with one native-decision axiom and the three standard axioms in 286.31 s of compiler wall time. Both results preserved the original mathematical bounds.

The Taylor-native continuation runs with `python -B native_batch.py --circle-only --taylor --jobs 5 --max-cells 1000`. It generates exact Taylor partitions for the remaining frozen caps and reuses valid previously published cap objects. On row 65's outer cap, [emit_taylor_native.py](emit_taylor_native.py) supplied 184 cells for the same radius and threshold that used 27,073 cells in the original partition. The arithmetic module passed in 11.38 s of compiler time with an 870 MiB sampled working-set peak. The analytic cap passed in 18.08 s of compiler time. Its audit lists the three standard axioms and the native arithmetic decision constants. The staged outer-cap proof is `BelowCertR65PilotTaylorC00Native`.

### Native throughput at 17:23:07 local time

The site status recorded 313 of 4,160 audited native caps, two complete circle bundles for rows 2 and 65, and zero complete native row audits. From the first production batch admission at 16:30:22 to this snapshot, the observed rate was 356 caps per wall-clock hour, including guard waits and the changes to the checker. Row 65's final circle-bundle pass took 121.69 s wall time and 76.70 s of compiler time for the four remaining caps and bundle assembly.

The scoped Taylor batch owns rows 1–33 and 65. It uses `python -B native_batch.py --circle-only --taylor --jobs 5 --max-cells 1000 --rows 65 1 2 ... 33`, with the indices expanded when launching. The separate throughput worker owns rows 34–64. Taylor generation reads the frozen cap parameters and current numerical data directly. Existing dense-grid cap objects can still be reused by the native bundle emitter.

Row 65 was the first closed native certificate. Its final guard check took 51.06 s, including 13.61 s in Lean. The [row 65 axiom audit](rows-native/65-assembly.log) lists the three standard axioms and 121 generated native decision axioms. Row 1 passed at 17:24 with 26.83 s in Lean and 26.92 s of guarded time. Its [axiom audit](rows-native/01-assembly.log) lists the same standard axioms and 95 generated native decision axioms. Rows 1, 2 and 65 had complete native certificates by 17:25:09 local time. At 17:24:56 the status counted 313 audited caps, an observed average of 344 caps per hour over the 54 minutes and 34 seconds since the first production batch started.

At 17:43:45 local time, rows 1, 2, 3 and 65 had complete audited native theorems. The status listed 453 of 4,160 audited caps. Since the first production launch at 16:30:22, the observed average was 3.27 closed rows and 370 audited caps per wall hour, including guard waits and the emitter changes.

The original global `native-code/hold-circle-dispatch` marker was cleared at 17:43. A restart now writes `native-code/hold-circle-dispatch-<batch PID>` to pause new circle checks from that specific batch while its running Lean processes finish. Other batches can keep admitting checks. The restart removes its marker when the drain ends.

### Native build evidence

The guarded compiler writes `objects-native/<module>.audit.json` on a successful native check. The receipt contains the complete axiom lists and a `Native audit PASS <module> sha256=<object hash>` line, also printed in the guarded transcript. It records SHA-256 for the emitted Lean source, the frozen columns, the pinned toolchain specification and the resolved direct imports. Native cache reuse, status, component readiness and final assembly require a matching receipt. Native imports must also have matching passing receipts. The row and final assembly receipts require the exact fully qualified theorem name.

A linked checker built by [precompile_native.py](precompile_native.py) has a `.dll.build.json` record with the DLL, Lean and generated C source hashes. The stage compares those inputs with the build record and passes a verified, content-addressed copy of the binary to Lean under its original library filename. The transcript lists the binary hash and the build source hashes. A changed or unrecorded library is rejected. Rebuild historical DLLs without `--reuse-c` to produce the initial build record. Reusing generated C requires a matching guarded C-generation record.

The regenerated base evaluator passed the linked pilot in 5.27 s of compiler time and 134.05 s including guard admission. Its loaded DLL SHA-256 was `cab9a534f4ba034e81ece9439b5f9930e9c7d7fc925588677c2f9db793ed5271`. The stage also rejected a test DLL whose bytes differed from its build record before starting Lean. [Build record](native-code/BelowCertNativeRuntime.dll.build.json) · [Linked pilot audit](native-linked-provenance-pilot.log).

The first native rows were compiled before these receipts existed. The strict status counts them again after rechecking with the new stage. The batch rebuilds their circle certificates with Taylor arithmetic, and the component runner must recheck the inward and row exports. The 65-row release remains in the normal compiler lane.

The stage replaces an unaudited legacy native object only after its new guarded check and axiom audit succeed. At 18:07 the row 65 retry reused its freshly audited arithmetic packs and resumed at the circle wrapper. A valid canonical circle receipt makes that bundle eligible for reuse by either batch mode.

At 18:19, the strict status counted row 3 closed and 878 of 4,160 caps audited. Row 3's final theorem took 13.39 s in Lean and 30.55 s including guard admission. Its receipt records the three standard axioms and six generated native-decision axioms. [Row 3 audit](rows-native/03-assembly.log) · [Progress table](status.json).

The endpoint rechecks closed by 18:43. Row 1 took 35.53 s in Lean and 70.81 s including guard admission. Row 65 took 12.12 s in Lean and 12.36 s including guard admission. Both receipts list the three standard axioms and six generated native-decision axioms. [Row 1 recheck](rows-native/01-assembly.log) · [Row 65 recheck](rows-native/65-assembly.log).

The revised throughput pilot published row 58's 64-cap bundle at 17:56:10 with a passing hash-bound receipt. It took 97.47 s wall time and 86.57 s summed compiler time, with 8,566 MiB of sampled concurrent Lean private commit for the row. The scoped handoff uses the same packs of up to 16 caps or 768 cells and the coefficientwise harmonic proof. Set `BOYD_NORMAL_NATIVE_QUEUE=1` for the scoped batch to use the normal guard for its core arithmetic and row wrappers while the 29-row run has priority.

```powershell
$env:BOYD_NORMAL_NATIVE_QUEUE = '1'
$env:BOYD_LEAN_SLOTS = '5'
python -B native_batch.py --taylor --throughput --circle-only --rows 65 (1..33) --jobs 4 --row-jobs 3
```

### Circle batch handoff at 18:38

The throughput queue finished rows 34–64 with 1,984 audited caps. Its measured rate was 3,729 caps/hour for the run after the pilots. It now owns circle dispatch for row 2 and rows 4–33. Rows 1, 3 and 65 already have circle receipts. At the handoff the previous queue had Lean checking the row 2 circle wrapper and one row 5 arithmetic pack. Row 4's wrapper was waiting for admission. Hold rows 2 and 5 until [the drain log](native-circle-handoff-stop.log) records completion, then resume any row whose circle receipt is still pending. The drain removes its scoped admission marker.

The drain ended at 18:39. Row 2 published its audited circle bundle, and row 5 can reuse its completed arithmetic packs. At 18:41 the invalid canonical circle objects for rows 4 and 8 and row 8's receipt moved to the [legacy archive](archive-native-legacy/20261219-184129). The separate component runs held `BelowCertR22Scalar`, `BelowCertR02Native`, and `BelowCertR47InwardNative` at the handoff snapshot. The assembly process was waiting for the canonical `BelowCertRowData26` shard.

### Incremental final assembly

`python -B native_batch.py --assembly-only` waits for the component and circle queues to publish the row-data shards. It then stages the canonical 65-row table, coverage theorem, `Integrated.lean` chain, and a kernel-checked assembly plan parameterized by the 65 row proofs. It combines audited row theorems into blocks of eight as they become available. On the last row receipt it imports the ready blocks and the remaining row theorems directly, applies the staged plan, and checks the exact `BoydClean.boyd_nonreciprocal_units_native` export. The final transcript includes its type, full axiom lists, source and object fingerprints, and the linked-library closure with the library and build source hashes. [Assembly transcript](rows-native/assembly.log).

At 18:54 the idle assembly-owned row 26 stage exited, and the assembly watcher switched to passive row-data readiness. The throughput queue can stage the remaining row-data shards directly.

The manifest dispatcher took over component and per-row assembly checks at 18:55. At 18:56 the row-data shards were ready, and the global assembly watcher advanced to `BelowCertRows`. Rows 4 and 8 both have newly audited circle bundles. [Component handoff](blockers/native-assembly.md).

At 18:58, all 4,160 native circle caps had audited receipts. The closed row theorems were rows 1–6, 11, 12, 51, and 65. [Live progress](status.json).

At 19:07, the canonical integration chain and the first native assembly block, rows 1–8, passed. The assembly stage includes the checked worker caches from the integration launcher, including the Nine circle objects needed by `ProofChain`. The first block took 15.53 s in Lean and 15.62 s including guard admission.

At 19:09, the kernel checked the 65-argument assembly plan in 22.53 s. Its axiom list is `propext`, `Classical.choice`, and `Quot.sound`. The final export applies that staged plan to the audited row proofs. [Assembly plan](generated-native-kernel/BelowCertAssemblyPlan.lean) · [Final source](generated/BelowCertificatesNative.lean).

The status table counts scalar and factor objects in the native build's kernel dependency directory when their guarded transcripts audit the corresponding closed theorem. The watcher repairs regressed component totals from older status writers within a polling cycle. The kernel row runner now reloads the status reader before publishing. [Row 56 factor handoff](blockers/row56-factor-certificate.md).

## Kernel Taylor certificates

The Taylor checker uses degree-five models in the cosine coordinate. It bounds the omitted polynomial terms and the logarithm remainder, rounds at scale \(2^{112}\), and adds each positive weight before bounding the sum. The cosine conversion carries radius uncertainty using \(|T_j(x)| \le 1\) on \([-1,1]\). Lean checks the coefficients, the consecutive cell coverage, and the complete arithmetic test. The [Cell adapter](BelowCertTaylorCell.lean) connects the cosine partition to the existing Cayley charts and `circle_from_cells`. If a 48-bit radius box is too wide, the [radius checker](BelowCertTaylorRadius.lean) supplies a 112-bit ball for the same frozen exponential and proves the same `LogCircleCap`.

Row 65 uses all 64 frozen caps. The exact rational chord between any two nonconsecutive frozen caps exceeds an intervening cap bound, so the emitter generates an angular witness for each cap. Row 65 has 2,070 candidate cells, including 184 for the outer cap, 46 for the unit cap, and one for the innermost cap. The [generation sweep](taylor-all-rows-candidates.log) produced 154,213 candidate cells across all 65 rows. The outer caps of rows 6, 29, 30 and 33 use 112-bit radius balls.

The [binary exponent search](BelowCertTaylorFastCompute.lean) is proved equivalent to the original integer checker. On two outer-cap cells in the same Lean invocation, it took 7.61 s compared with 9.54 s for the original arithmetic. The signed natural-number probe and the integer checker took 1.87 s and 0.94 s respectively on the same innermost cell in separate invocations.

The [innermost cap](generated/BelowCertTaylorR65C63.lean) passed end to end. In the split check, the single cell took 1.04 s to evaluate. The arithmetic module and cap wrapper took 34.68 s of compiler time together. The original, combined integer check took 81.74 s under different load. Both axiom audits list `propext`, `Classical.choice`, and `Quot.sound`. The [split timing log](taylor-split-probe.log) also records guard admission delays.

The two-cell outer sample gives a provisional budget of about 163 compiler hours for the 154,213 arithmetic checks with this integer evaluator. That calculation excludes proof assembly and guard admission. The cap 62 run exposed a Boolean equality left open in the generated append proof. The emitter now closes that equality by reflexivity. Cap 62 passed both guarded stages in 22.40 compiler seconds. Its single cell took 0.861 s and the audit lists `propext`, `Classical.choice`, and `Quot.sound`. See the [cap 62 verification log](taylor-direct-cap62.log) and the combined TK timing below for the separate signed-Nat run.

Generate and stage a row from this directory. The Taylor source files, objects, and bundle have separate names.

```powershell
python -B stage.py BelowCertTaylorCompute BelowCertTaylor BelowCertTaylorLog BelowCertTaylorCap BelowCertTaylorDataCompute BelowCertTaylorData BelowCertTaylorCell BelowCertTaylorRadius BelowCertTaylorFastCompute --retry
python -B emit_circles.py 65 --taylor
python -B emit_circle_bundle.py 65 --taylor
python -B stage.py BelowCertTaylorR65Harmonic --retry
$manifest = Get-Content -Raw generated/BelowCertTaylorR65Packs.json | ConvertFrom-Json
$modules = $manifest.caps.PSObject.Properties.Value | Select-Object -Unique
foreach ($module in $modules) {
    $arithmetic = $manifest.arithmetic.PSObject.Properties[$module].Value
    python -B stage.py $arithmetic $module --retry
    if ($LASTEXITCODE -ne 0) { throw "Taylor check failed for $module" }
}
python -B stage.py BelowCertTaylorR65Circles --retry
```

Use `--circle 63` with the circle emitter to generate a single cap. Stage `BelowCertTaylorR65C63Arithmetic` before `BelowCertTaylorR65C63`. Arithmetic modules import the computable checker, and the cap modules import the analysis proofs and print their axiom dependencies. The final bundle theorem has type `LogCircleCertificates row65`.

## Combined kernel Taylor checker

The checker evaluates the degree-five cosine Taylor models with signed natural numbers. The logarithm series reuses even powers of its denominator. One radius power table supplies the harmonic and all auxiliary polynomials in a cap. Short arithmetic blocks limit the kernel reduction cache. The soundness theorem transfers the Boolean result to the Taylor checker and derives `LogCircleCap`. The row bundle has type `LogCircleCertificates row65`. [Arithmetic](BelowCertTKCompute.lean), [radius data](BelowCertTKData.lean), [soundness](BelowCertTKSound.lean).

Run from this directory. The emitter reads the frozen rows and writes `BelowCertTK*` source files. The runner uses Python with `psutil` and stages one module at a time through the compiler guard and records compiler wall time, elapsed time including guard waits, and the maximum Lean peak working set sampled every 250 ms. [Emitter](emit_tk.py), [timing runner](run_tk.py).

```powershell
python -B stage.py BelowCertTKCompute BelowCertTKSound BelowCertTKData --retry
python -B emit_tk.py 65 --benchmark
python -B stage.py BelowCertTKR65C63Benchmark BelowCertTKR65C00Benchmark --retry
python -B emit_tk.py 65
python -B run_tk.py 65
```

Use `--resume` after a stopped row run to retain timings for successful modules whose objects are still staged. `python -B emit_tk.py --count-candidate` counts Taylor cells in the 29-row candidate without emitting or checking candidate Lean proofs. The sweep found 15,394 cells across 332 caps. The frozen sweep found 154,213 cells across 4,160 caps.

## Throughput

Run the Taylor circle batch from this directory.

```powershell
python -B native_batch.py --taylor --throughput --circle-only --rows (34..64) --jobs 8 --row-jobs 5
```

[The emitter](emit_taylor_throughput.py) puts up to 16 caps or 768 cells in an arithmetic pack. A cap over the cell target gets its own pack. Each pack checks the cell coverage and the Taylor bound in one native decision. The array stores cap records so Lean can select a cap proof without evaluating the entire decision during elaboration. The checker derives the harmonic and weight polynomials from the frozen row coefficients. Its imports are `BelowCertTaylorFastCompute` and `BelowCertTaylorDataCompute`. Both import `BelowCertTaylorCompute`, which imports Lean core. Taylor witness files are read when their radius precision is recorded and generated in memory otherwise.

One Mathlib wrapper per row proves the radius enclosures, connects the arithmetic results to the frozen caps, and exports `BoydClean.BelowCert.rowNN_circles_native : Below.LogCircleCertificates rowNN`. The wrapper checks the harmonic identity coefficient by coefficient and supplies the radius ball explicitly to the soundness theorem. The stage requires a complete axiom audit before publishing the standard `objects-native/BelowCertRNNCirclesNative.olean`. The existing inward and assembly commands consume that object. The batch resumes with the published bundles and completed arithmetic packs. It dispatches rows with staged row data first. Sources for the throughput path live under `generated-throughput`.

`stage.py --native --light-arithmetic` admits only the generated core arithmetic profile. On Windows it can use eight additional slots and requires 4 GiB available RAM and 2.75 GiB commit headroom. It borrows normal slots when the normal queue is empty. Row wrappers and shared row-data dependencies use the existing priority queue with the normal slot limits and the 4 GiB RAM and 3 GiB commit checks. Exit 75 retries through the guard. Row logs report per-process private commit, and the batch reports the sampled sum of concurrent Lean private bytes.

| Row 60 arithmetic probe | Cells | Lean compiler | Wall with admission | Peak private commit |
| --- | ---: | ---: | ---: | ---: |
| Import only | 0 | 2.38 s | 46.50 s | 2,116 MiB |
| 1 cap | 57 | 9.22 s | 13.45 s | 2,130 MiB |
| 4 caps | 208 | 6.49 s | 41.02 s | 2,136 MiB |
| 8 caps | 380 | 8.67 s | 79.66 s | 2,141 MiB |
| 16 caps | 694 | 13.94 s | 98.12 s | 2,175 MiB |
| 16 caps, linked experiment | 694 | 10.38 s | 83.44 s | 2,153 MiB |

The [pack probes](throughput-pack-probe.log) ran sequentially under changing machine load. The 16-cap pack used the least compiler time per cap among the production configurations and added 45 MiB over the one-cap pack. The [import probe](throughput-direct-probe.log) reached 809 MiB working set and 2,116 MiB private commit. The [linked experiment](throughput-linked-probe.log) used `precompile_native.py --taylor-throughput` to build the same checker as a DLL and ran the same 694 cells. Production uses the built-in evaluator.

The previous five-worker batch accepted 224 new caps across rows 4–8 in the 1,269 seconds ending with the first full bundle, or about 635 caps per hour. Row 4's full bundle took 1,268.66 s from dispatch. Its first arithmetic pack peaked at 3,546 MiB private commit and its first analytic pack peaked at 5,051 MiB. [Legacy row 4 log](rows-native/04.log)

| Audited throughput pilot | Caps | Wall from dispatch | Wrapper compiler | Wrapper peak private commit |
| --- | ---: | ---: | ---: | ---: |
| Row 58 | 64 | 97.47 s | 33.80 s | 5,063 MiB |
| Row 59 | 64 | about 648 s | 34.19 s | 5,066 MiB |

Both bundles passed with `propext`, `Classical.choice`, `Quot.sound`, and one generated native-decision axiom per pack. The pilots delivered about 711 bundle caps per hour across the full wall interval. This includes the wait and requeue before row 59's wrapper. Its resumed run used the already audited packs and took 65.83 s. The peak summed Lean private commit across both pilot runs was 8,606 MiB. [Pilot batch log](throughput-final-pilots.log), [row 58 audit](rows-native/58.log), [row 59 audit](rows-native/59.log)

When a frozen row-data object was missing, the guarded compile for row 36 took 21.05 s in Lean and peaked at 4,305 MiB private commit. It took 253.11 s including admission. The batch reuses staged row data when available. [Row 36 log](rows-native/36.log)

The rollout completed all 31 circle bundles for rows 34–64, covering 1,984 frozen caps. With the two pilots already staged, it published 1,856 new caps in 29 minutes 52 seconds from dispatch through the last audit, about 3,729 caps per hour. This interval includes both requeues for row-data admission. The final eight-row phase recorded a combined Lean peak private commit of 24,122 MiB. All 31 receipts validate the same three standard axioms and five generated native-decision axioms per bundle. [Production transcript](throughput-rows34-64.log)

The lower rollout published 1,920 caps for rows 4–33 in 18 minutes 31 seconds including the row 26 dependency wait, about 6,221 caps per hour. Row 2 already had an audited circle bundle and was reused. The receipts now cover all 4,160 frozen caps. [Circle handover and audit logs](blockers/throughput-handover.md)

Run the [component dispatcher](blockers/native-assembly.md) from this directory to check outstanding factors, scalar and head, and native inward modules from the manifest. It keeps the standard compiler guard and queues each row assembly as soon as its four parts are ready.

| Row 65 cell | Original Int | Int with binary exponent search | Combined TK | Speedup over original |
| --- | ---: | ---: | ---: | ---: |
| Innermost cap, only cell | 2.261 s | 1.550 s | 0.631 s | 3.58× |
| Outer cap, first cell | 2.142 s | 3.280 s | 0.396 s | 5.41× |

Each comparison times three `decide +kernel` commands on the same polynomial data, target, and interval within one Lean invocation. The cap theorem's audit lists `propext`, `Classical.choice`, and `Quot.sound`. [Benchmark and soundness log](tk-trusted.log).

Run `python -B kernel_rows.py` to stage the frozen rows in ascending Taylor cell count, or pass row numbers to select them explicitly. The queue runs one normal-lane check at a time and requires 6 GiB of commit headroom before starting Lean. It reuses audited TK packs, checks the grouped inward witness with `decide +kernel`, and exports `BelowCertRNNKernel` with `BoydClean.BelowCert.rowNN_certificate`. Per-row compiler transcripts and final axiom lists are in `rows/NN-kernel-taylor.log`. The status table recognizes both the original kernel proofs and the TK proofs.

### Row 65 timing

The run started with 128-cell packs. After repeated guard refusals, packs whose arithmetic had staged were retained and the rest were regrouped with `python -B emit_tk.py 65 --repack-unchecked --pack-cells 384`. Both layouts use the same cells and proof blocks of up to eight cells. [Row manifest](generated/BelowCertTKR65Packs.json).

The runner paused after `BelowCertTKR65Pack08Arithmetic` passed. It queued no subsequent module. Nine cap modules cover caps 14–63 and audit to `propext`, `Classical.choice`, and `Quot.sound`. Ten arithmetic modules cover 1,528 of 2,070 cells. The latest arithmetic module checked 357 cells in 316.75 s. Its cap proof module is the first pending stage.

| Completed work | Count | Lean compiler seconds |
| --- | ---: | ---: |
| Arithmetic | 1,528 cells | 1,543.67 |
| Cap proofs | 50 caps | 549.12 |
| Row harmonic identity | 1 | 38.41 |
| Total at pause | | 2,131.20 |

Elapsed wall time through the checkpoint was 6,134.25 s including guard waits. Peak Lean working set was 2,772.4 MiB. The full row theorem remains pending. [Timing report](tk-row65-timing.json), [row log](tk-row65.log).

| Input | Rows | Caps | Taylor cells | Projected serial compiler hours |
| --- | ---: | ---: | ---: | ---: |
| Frozen | 65 | 4,160 | 154,213 | 56.7 |
| Candidate | 29 | 332 | 15,394 | 5.6 |

The projection scales arithmetic by cell count, cap proof work by cap count, and the harmonic proof by row count. The current rate projects roughly 47 minutes of compiler work for the row 65 circle checks. Guard waits and final bundle assembly are outside this checkpoint projection. The staged results and timings are reusable with `python -B run_tk.py 65 --resume` after the pause ends.
