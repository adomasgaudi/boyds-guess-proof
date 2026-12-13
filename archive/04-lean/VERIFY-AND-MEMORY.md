> AI-only, unrefereed. Archive part 4 (Lean). Sources: `boyd-cowork/explore/f345_code/lean-team/VERIFY.md` (16.8 KB, version of 13 Dec 10:03), `HEAVY.txt` (45 KB, 990 lines, 12 Dec 23:50 – 13 Dec 10:44), `TOOLS.md` (17 KB), `TEAM-BRIEF.md`, `STATUS.md`, `T2.md`, `T5`/`T6.md`/`T7.md`/`T10.md`/`T10b.md`, `K45CERTS.md`, `TREES.md`, `phase2/*.md`; transcripts of the coordinator (`454a3a68-fa6a-4bc0-b79e-2849a30c0de7.jsonl`) and of T9 (`agent-a82c9e73126f2d0a7`); owner messages (`owner_lean2.md`).

**Summary.** (a) `VERIFY.md` is the integrator's (T10, then T10b) guide for an outside checker: one build command, a list of `#print axioms` lines that must all read `[propext, Classical.choice, Quot.sound]`, and a table of what is still trusted outside the kernel (Theorem T, search certificates for 10 ≤ d ≤ 31, region acceptance on the k = 3 adaptive stages and rows k = 4, 5, the certificate bounds still unchecked in Lean, k4 d 44–48 program claims). (b) The overnight Lean work ran on one 32 GB Windows laptop with up to ~10 agents; between 23:30 and 01:45 local the machine ran out of memory several times (1.0–1.3 GB free; an agent killed by an out-of-memory API error; an 11 GB and a 17.4 GB kernel check; a Mathlib `.olean` that vanished; watchers dying for lack of process slots). The response was a memory rule (one heavy job per agent, ≥ 4 GB free before starting, kill only your own processes), the shared log `HEAVY.txt` for staggering, per-agent memory-capped runners and watchdogs, and Lean-side lessons (`Elab.async false`, one cell per `decide +kernel` declaration, light data files linked by `rfl`). (c) `TOOLS.md` (13 Dec, ~08:51–09:00) surveyed outside provers and compute; its rank-1 recommendation, try Lean's built-in `grind`, was added to TEAM-BRIEF.md at ~09:05; the €20/month cloud machine and the paid/opt-out provers were left to the owner.

---

## 1. Sources

| File / id | Content used |
|---|---|
| [`VERIFY.md`](../../boyd-cowork/explore/f345_code/lean-team/VERIFY.md) | checker's guide, part (a) |
| [`HEAVY.txt`](../../boyd-cowork/explore/f345_code/lean-team/HEAVY.txt) | heavy-job log, part (b) |
| [`TOOLS.md`](../../boyd-cowork/explore/f345_code/lean-team/TOOLS.md) | tool survey, part (c) |
| [`TEAM-BRIEF.md`](../../boyd-cowork/explore/f345_code/lean-team/TEAM-BRIEF.md) | rules: memory limit, `grind`, computation re-approved |
| [`STATUS.md`](../../boyd-cowork/explore/f345_code/lean-team/STATUS.md) | Pi.olean repair, T10's staggering proposal |
| [`T6.md`](../../boyd-cowork/explore/f345_code/lean-team/T6.md), [`T7.md`](../../boyd-cowork/explore/f345_code/lean-team/T7.md), [`T10.md`](../../boyd-cowork/explore/f345_code/lean-team/T10.md), [`T10b.md`](../../boyd-cowork/explore/f345_code/lean-team/T10b.md), [`T2.md`](../../boyd-cowork/explore/f345_code/lean-team/T2.md), [`K45CERTS.md`](../../boyd-cowork/explore/f345_code/lean-team/K45CERTS.md) | per-agent memory incidents and runners |
| Coordinator transcript `454a3a68-…jsonl` | memory alert (12 Dec 21:46Z), restart (21:57Z), WizTree, T7 kill (23:45Z), RAM report (13 Dec 06:32Z), retrospective (05:59Z), TOOLS agent brief (06:51Z) |
| T9 transcript `agent-a82c9e73126f2d0a7` | watcher deaths ("out of process slots") |
| TOOLS agent `agent-ace1f507ca15eb92f` (first message 13 Dec 06:51:33Z = 08:51 local; not in the brief's id map, identified by start time and brief) | author of TOOLS.md |

Times: transcripts are UTC; everything below is **local time (UTC+2)** unless marked Z.

---

## Part (a). VERIFY.md as a checker's guide

`VERIFY.md` (status "LIVE (integrator T10b, after T10)", last update 13 Dec 10:03 for BoydAssembly2 v25) is written for "an outside mathematician". It states that Lean checks the logic; the reader must check that the statements say what is claimed and must judge the outside programs.

### a.1 What the final theorem says
`BoydAssembly2.boyd_on_proved_rows2` (`lean/GodelMonodromy/BoydAssembly2.lean`): if the hypotheses bundled in `RowInputs2 θ` hold, then `BoydIneq θ P` (some root β with |β|^d ≥ θ^{3/2}) for every `Admissible` P (monic, irreducible, P(0) ≠ 0, not cyclotomic) in one of the rows: P* = ±P; |P(0)| ≥ 2; d ≤ 31; d ≤ 3k; k ∈ {1, 2, 3}; k = 4 and d ≥ 44; k = 5 and d ≥ 75. θ is any real with θ³ = θ + 1 (the files prove 1 < θ < 3, so it is the plastic number).

Listed as **proved with no hypothesis**: row |P(0)| ≥ 2; row d ≤ 3k with Smyth (`T8.thmA_proved`); row k = 1 for d ≥ 9 (`T8.boyd_k1_proved`, `T8.dpTree_proved`); no unimodular root; Kronecker; the whole reduction (εP/P*, index bound, Schur's theorem for both Blaschke products, Schur-parameter algebra to m = 5); stage lists and covers; numeric constants of the region checks; acceptance of all 1,440 cells of both k = 2 stages (`T2.k2_doneA`); certificate bounds of stage k2 31–41 (`T6.S31.all_valid`, `T6.S31.obound`, bridged by `T10b.k2_31_obound`); region check of every uniform k = 3 stage (`T10b.k3_done`, file `T10b/K3Stages.lean`); the search for d ≤ 9 (`T5.searchClass_le9`).

### a.2 What a third party runs
From a clean checkout (installs Lean 4.36.0 via elan and the Mathlib cache, "about 25 min and 11 GB"; team kernel checks come on top; T5's d = 9 part files ~5 GB each must be built one at a time; "a full clean timing has not been measured yet"):

```
cd lean
lake exe cache get
LEAN_NUM_THREADS=1 lake build GodelMonodromy.BoydAssembly2
```

**Output that must appear:** one `#print axioms` line per declaration listed at the bottom of `BoydAssembly2.lean`, each reading `[propext, Classical.choice, Quot.sound]`, e.g. `'BoydAssembly2.boyd_on_proved_rows2' depends on axioms: [propext, Classical.choice, Quot.sound]`. Any other name, especially `sorryAx`, means failure. Re-check only: `lake env lean GodelMonodromy/BoydAssembly2.lean`. No-sorry check: `grep -rn "sorry\|^axiom" GodelMonodromy/BoydTeam` (hits must be in comments; `T7/Scratch.lean` is unimported). Design point: every remaining hypothesis is a `structure` field or `def`, never an `axiom`, so `#print axioms` stays clean and all conditionality is visible in the statement.

### a.3 What is trusted outside the kernel (fields of `RowInputs2`, v25)

| Field | Trusted content | Program / command / expected output (as given in VERIFY.md) |
|---|---|---|
| `thmT : T9.TheoremT` | Theorem T (BOYD-RECIP3 §4.4; Haliste 1989); cited, not formalised | — (audit C2) |
| `search` (10 ≤ d ≤ 31) | complete candidate lists with tags (`T5.CertOK`, `T5.SearchComplete`); certificate lists not yet imported | `node rigor_search.js <d> <outfile>`; logs BOYD-SEARCH-RIGOR.md (d ≤ 27), SEARCH-LOG.md (d = 28..31), verdict `PROVED` |
| `F2..F5.accepted` | only where not kernel-checked: k3 d = 32, 33, 34; rows k = 4 (d ≥ 49), 5 | `python spec_region.py <cert file> k d0 d1` in `unified/`, each ending `PROOF OK` (region.log); k = 2 also `fverify.py … region` (`acceptF_imp`) |
| `F2..F5.obound` | certificate bounds sg·Oout P n ≤ B(n, sg) except stage k2 31–41 | `python verify.py ../f_code/certs/k2_d41.json 3000` → `COMPLETE k2_d41.json proved 48 failed 0 of 48` (and `… 16 failed 0 of 16` for k2_d31); k = 3..5 flags from `fverify.py` |
| `fc4448 : T10b.CellsEP` (k4 d 44–48) | `acceptedLow`, `annValid` (Lemma B per annulus certificate, `T4.CertValidAnn`), `obound`, `top` (m = 4 at the configuration) | `python fc_region.py certs/k4_d44_44_M_L.json certs/fc_k4_d44_t.json 4 D D` for D = 44..48, each `PROOF OK`; `python fc_region.py verify certs/fc_k4_d44_t.json`; for a clean re-run delete `certs/fc_cache_*.json` and raise `FC_TMAX` |
| split trees | fixed for 9 adaptive stages (`TsK3`, `TsK4`), leaves kernel-checked equal to logged leaves; `F5.Ts` free; "no split" on k4 54–∞ and k5 rests on log lines | `tree_region.py`, `trees/trees_region.log`, TREES.md |

Cell model match (VERIFY §3): same grid (s = 1/d uniform in [slo, shi], x uniform in [0, L0(1 − k s1)], midpoint splits), same constants `L0 = 4218070/10⁷`, `p2 = 13247180/10⁷`, `sh = R(sinh_up(x2))` with `R(v) = (⌊10⁷ v⌋ + 1)/10⁷`, per-(m, sig) bounds, k = 2 test `K2Accept`.

"Not covered yet" (VERIFY §4): Theorem T; the Arb certificate checks, region checks and search run in Python/JavaScript (Lean checks their logical role); "no split" on k4 54–∞ and k5; the k4 44–48 field `top` is per-configuration, not derived from a box-level program claim.

VERIFY §5 summarises the audit (B1, C1–C10) and credits it to T9; see [AUDIT-TRAIL.md](AUDIT-TRAIL.md) for details and for the stale or doubled items in VERIFY §5 (B1 "vacuous" wording; C5 listed twice). Also stale at 10:03: §3.3 still says "T7 is building kernel checkers for `RemBound3`" (they were built by 01:27) and C11 progress after 10:05 (k4 54–∞ confirmed) is not in VERIFY.

---

## Part (b). HEAVY.txt, the staggering protocol and the memory incidents

### b.1 The machine and the load
One Windows laptop, 32 GB RAM (31.6 GB usable per the coordinator's 08:32 report), Lean 4.36 with Mathlib. Phase 1 started 12 Dec ~22:08 with ten Lean agents T1–T10; phase 2 (architect, rewriters, graders, explorers) started from ~00:00 on 13 Dec; from ~07:50 numerical jobs (exact search, Arb verification, float LPs, tree re-runs) joined. `decide +kernel` modules needed "5–17 GB each" (TOOLS.md §2.2).

### b.2 Chronology of memory incidents

| Local time | Who | What happened | Cause | Response |
|---|---|---|---|---|
| 12 Dec ~23:30–23:46 | gap-pattern agent (`a25bd5c93b3b3894a`) | terminated: "API Error: Out of memory" (notification 21:46:35Z) | machine out of RAM | none needed (its work was done hours earlier, coordinator) |
| ~23:45 and ~00:05 | T9 (auditor) | background watchers and a background wait died; "the machine ran out of process slots"; at 23:47 a broken snapshot caused a flood of false "changed" events | resource exhaustion (process slots) | T9 re-armed lighter watchers (5-minute poll, fewer process starts) |
| 23:46 | coordinator | measured **1.3 GB free of 32 GB, Lean ~11 GB**; appended "Memory limit (coordinator, ~00:00)" to TEAM-BRIEF.md and sent memory alerts to T5, T6, T7, T8, T10 | ~10 agents building at once | **memory rule**: ≤ 1 heavy job per agent; check `(Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory/1MB`; below 4 GB wait 10 min; kill only own processes |
| ~23:55 | T10 | killed its OWN kernel test: `decide +kernel` over a whole k = 2 stage (960 cells) reached **11 GB** | one declaration keeps the whole kernel cache | split per-stage checks into small theorems; T10 proposed staggering via `HEAVY.txt` (STATUS.md) |
| ~23:57 | coordinator session | restarted; two leftover Lean processes (PIDs 2296, 31988) held ~10 GB; **1.0 GB free**; WizTree used 2.9 GB | orphaned builds from before the restart | coordinator asked agents to check whether those PIDs were theirs; tried `Stop-Process WizTree64` at 23:59: "Access is denied" (runs as admin), asked the owner to close it; free memory recovered to ~10–14 GB |
| 23:59 | T10 | `Mathlib/CategoryTheory/Limits/Pi.olean` had **vanished**; every Mathlib import failed | "probably a build killed by OOM" (STATUS.md, T10.md) | rebuilt alone: `lake build Mathlib.CategoryTheory.Limits.Pi` (6 s); HEAVY.txt 23:59–00:00 |
| ~00:19 (report) | T6 | (C1) check as one 64-cell declaration hit the heartbeat limit, then grew past **5.7 GB**; T6 killed its own PID 2296 | whole whnf cache kept per declaration | 8 declarations of 8 cells: peak ~3.6 GB |
| 00:33, 00:41, 00:47, 00:50, 00:53 | T6 | five self-kills of `S22.Cert1` / `S22.Chk1` builds (HEAVY.txt: "killed own build: memory"; "fix Elab.async false"; "one decl >7.5GB"; "single decl 10GB; diagnosing") | `Elab.async` true by default on the command line, so successive kernel checks pile up; heavy files importing all of Mathlib start at ~3.1 GB; some single cells (C0 next to θ = π) are huge | `set_option Elab.async false`; light check files `S22/Chk<i>.lean` (program + verbatim certificate copy) and heavy bridge files `Cert<i>.lean` linked by `rfl`; one declaration per cell; memory guard `capbuild.ps1` (waits for 4 GB free, logs to HEAVY.txt, kills only its own lean.exe above 9 GB or when free < 1.5 GB). "Memory solved" by ~02:00 |
| 01:27 | coordinator | free memory 2.0 GB | concurrent builds | did not start R3 that round |
| **01:45** | coordinator → T7 | killed T7's `lake build …T7.Inst4` (lean PID 3896) at **17.4 GB**, machine at 1.3 GB free, "which was killing other agents' builds"; free back to 18.9 GB | the m = 4 box tree (1024 leaves) as one `decide +kernel` declaration; memory per leaf at m = 4 ≈ 10× m = 3 | T7 split the tree into ≤ 48-leaf subtrees (577 s, peak ~6 GB; "use ≤ 24-leaf pieces next time"); all T7 jobs from 01:47 run under a **6 GB watchdog** (HEAVY.txt) |
| 02:03 | T7 | stopped: "k3 stage parts too large, regenerating per-task"; first stage reruns exceeded 6.5 GB per file | several tasks per declaration | one kernel check per task; unattended loop: one module at a time, waits for ≥ 5 GB free, watchdog kills its own Lean > 6.5 GB |
| before 03:57 (report) | T5 | killed its own d = 6 and d = 7 enumeration runs when free memory got low; earlier, "one `decide` over the whole tree of degree 7 needed 14 GB" (T5.md) | one kernel decision over a whole search tree; parallel part-file builds (~5 GB each) | gated each build on ≥ 4 GB free; "part files must be built one at a time" (VERIFY §2) |
| 05:38 | T10b | could not follow "at most one other open job": HEAVY.txt "always shows several open jobs (T2, T6, T7, ROUCHE, R5c)" | the second staggering condition was unworkable | built under the ≥ 4 GB rule only (9.3 GB free); BoydAssembly2 rebuilds are light (~1 min) |
| 07:04–07:15 | T2 | `K3C/S35/Chk1` exceeded its 7 GB cap three times (peaks 7.56, 7.24, 9.03 GB, EXIT 1) | at the time: coarse declarations. T2.md (~09:50) later found that certificate #1 of k3_35 "failed under T6's natural-order program (precision loss)", needing ~19,000 failing tests against 354 leaves under K45's `ProgP`; the sources do not state explicitly that this caused the 07:04–07:15 exits, but `Chk1` is that certificate | regenerated with finer declarations; 07:11 "own cap raised to 9 GB (as T6), start only with ≥ 7 GB free" |
| 08:42 | T10b | built v24 with 4.98 GB free, "just above the 4 GB floor" | — | — |
| 09:33, 10:27, 10:31 | T2 | `S35/Chk7` EXIT 1 at 6.32 GB, `Chk8` EXIT 1 at 7.21 GB, then "stopped own T6-program run for k3_35 #8-11 (memory)" (EXIT 127) | cost of T6's certificate program on k = 3 certificates | switched those certificates to K45's program (`K3P`) |
| 09:26, 10:14 | K45 agent (`a7402415c594c5ed2`) | killed own builds: program change (permuted root tables); switching to 3 workers (coordinator-approved, jobs peak ~1.7 GB) | — | `run_k45w.sh` workers with lock directories, `capbuild.sh`: start only with ≥ 7 GB free, cap 9 GB, kill own lean.exe also when free < 1.5 GB; at 10:16 free memory was 2.8 GB so the third worker waited (K45CERTS.md) |
| 10:17–10:27 | K45 | `K4Ann.Chk2`, `Chk3` EXIT 1 at ~1.6 GB after 78–601 s | unclear in the sources (not a memory cap: peaks were ~1.6 GB) | rerun at 10:17/10:28 |

The coordinator's own assessment (13 Dec 07:59, to the owner): "Ten agents, then more, overnight caused repeated out-of-memory crashes, a corrupted Mathlib file and one 17 GB runaway build. That cost hours. This is partly my fault: I should have capped concurrency up front, not after the crashes." Its scheduled-check prompts from ~00:00 add "at most 8 agents total while memory is tight" and "keep it above about 3 GB"; from 07:59 "capped at 9 agents and 4 GB of free memory". At the owner's question "how's the RAM?" (08:32): 9.8 GB free of 31.6 GB; Lean 11.6 GB across 5 processes; search node workers 0.2 GB; Python Arb/float runs 0.2 GB.

### b.3 The staggering protocol (as it evolved)

1. **23:46–23:55 (TEAM-BRIEF "Memory limit", STATUS "MEMORY").** At most one heavy job per agent (a big `decide +kernel` or a module build over 5 minutes); check free memory first; below 4 GB wait 10 minutes; kill only your own processes. T10's proposal: append `<Tag> <start time> <what>` to `lean-team/HEAVY.txt` before a heavy job and `<Tag> done <time>` after; start only if at most one other job is open.
2. **00:00–02:00.** Agent-side runners: T6 `capbuild.ps1` (4 GB start gate, 9 GB / 1.5 GB kill); T7 watchdog 6 GB then 6.5 GB, loop gated at 5 GB; later T2 `capcheck.sh` (5 GB gate, 7 GB then 9 GB cap, start at ≥ 7 GB); K45 `capbuild.sh` (7 GB gate, 9 GB cap). Phase-2 agents built "light" modules with `-j1` / `LEAN_NUM_THREADS=1` and logged them.
3. **05:38.** The "at most one other open job" condition was dropped in practice (T10b); the free-memory gate became the operative rule.
4. **~07:50.** Owner re-approved computation; TEAM-BRIEF "Computation re-approved": numerical jobs allowed "under the memory rule and logged in HEAVY.txt"; coordinator briefs set ≥ 5 GB free and ≤ 2–3 cores per numerical agent. Numerical jobs appear in HEAVY.txt as TREES, SEARCH, OPUC, K4T, K4R, REF-K4OPUC.
5. **~08:15.** K45 allowed 3 parallel workers because each job peaks at ~1.7 GB, each gated at 7 GB free.

### b.4 Who ran which heavy job when (from HEAVY.txt)

| Agent tag | Window (local) | Jobs | Durations / peaks |
|---|---|---|---|
| T10 | 23:50–00:19 | k2 one-row kernel test (23:50–23:57); Pi.olean rebuild (23:59–00:00); `T10.RowsP` (00:04–00:07); BoydAssembly2 v10, v11 (00:08–00:19) | minutes |
| T10b | 00:28–10:01 | BoydAssembly2 v12 … v25 (v12 00:28, v13 00:31, v14 00:36, v15 01:14, v16 01:24, v17 03:03, v18 03:58, v19 04:55, v20 05:37, v21 05:54, v22 06:47, v23 07:43, v24 08:40, v25 09:58) | 1–3 min each |
| T6 | 00:31–10:33+ | k2_d22 certificates (S22) until 01:27 ("stopped stage 22-24 job: retarget"); root tables 01:33–01:48; S31 Chk/Cert 0–15 01:58–05:23, `Stage31` 05:23–05:24; S41 Chk/Cert from 05:24, at Chk14 by 10:33 | S31: 16 certificates in ~3 h 25 min (T6.md: Chk 12–14 min per certificate, peak 6.3 GB; Cert ~40 s); S41: ~15 of 48 in ~5 h (T6.md: 13 of 48 valid at its last note) |
| T7 | 01:47–10:44+ | `Inst4` (watchdog 6 GB) 01:47–02:00; k = 3 stages K3S04 (02:00–02:41), K3S05 (–03:11), K3S06 (–03:38), K3S07 (–04:03), K3S08 (–04:26), K3S09 (–04:47), K3S11 (37 parts, –05:58), K3S12 (–06:38), K3S13 (–07:16), K3S14 (–07:40), K3S15 (–08:23); `Inst4CF` 08:33–08:34; `K4Probe` 08:58; k4 stage K4S06 (d 54–55) from 09:22 (P3_00…P3_23, P4_00…) | ~25–70 min per k = 3 stage; ~2–4 min per part file |
| T2 | 05:34–10:37+ | K2A row checks 05:35–05:53 (peaks 3.6–5.95 GB); K3C S35 Chk/Cert from 06:51 (peaks 2.75–9.03 GB, several EXIT 1), then `K3P/S35` | see b.2 |
| R1–R5d, BEAUTY, ROUCHE, THMT | 00:42–09:31 | BoydClean builds and CrossCheck, all "light" (logged free memory 8–17 GB) | minutes |
| TREES | 07:51–10:03+ | `tree_region.py` re-runs (k3 32–34 f7; chain A: k4 49–53, fc 46, fc 44; chain B: fc 48, 47, 45), Lean `T10b.Trees` builds; chain2 (k4 ≥ 54, k5) from 10:03 | fc runs 1060–2604 s (TREES.md); chain A done 08:56, chain B 09:53 |
| SEARCH | 07:59– | exact search resume d = 32 (3 node workers, ~60 MB each); d = 32 PROVED 08:30, d = 33 running | — |
| OPUC, K4T, K4R, REF-K4OPUC | 07:53–10:44 | float LP tests, Arb verification, coupled-certificate designs for k = 4 d = 41–43, referee re-runs | 1–3 cores, < 1.5 GB each |
| K45 | 09:00– | `K45.K4S44.Chk0` (612 s, 1.64 GB), `K45.K4Ann.Chk0` (1946 s, 1.68 GB), Chk1–4 | whole queue estimated ~860 h single-core (K45CERTS.md, coordinator) |

### b.5 Lessons recorded by the agents
- One `decide +kernel` declaration keeps its whole kernel (whnf) cache: split into small declarations (T6: 8 cells, then 1–4, then 1 cell; T7: ≤ 48 then ≤ 24 leaves at m = 4; one task per declaration for k = 3 stages).
- `set_option Elab.async false` in files with many heavy declarations (T6).
- Light data files with a verbatim copy of the data, linked to the Mathlib-importing files by `rfl` (T6, later T2 and K45).
- `maxHeartbeats 0` for kernel decisions (the kernel honours the heartbeat limit).
- Int arithmetic in the kernel ~100× slower than Nat (T6); literal tables rather than computed ones (T6 `RootTabLit`, checked by `rootTab_eq`).
- Gate every heavy job on free memory and log it; kill only your own PIDs (the coordinator's 01:45 kill of T7's build is the one recorded exception, and was done by the coordinator).
- TOOLS.md §2.2 points to the same lesson from the literature (structural recursion on big structures reduces badly in the kernel).

---

## Part (c). TOOLS.md

**Origin.** At 13 Dec 08:51 the owner asked: "have another opus agent investigate how we could utilise laya (or any other free jev cousin (or even paid if its worth it … anything below 20eur/mon is a no brainer if its good and anything above 20 ask me)". The coordinator briefed a survey agent (`ace1f507ca15eb92f`, 06:51:33Z) on four bottlenecks: (1) proof search for hard lemmas (Theorem T's potential theory), (2) kernel time and RAM for big `decide +kernel` checks (5–17 GB per module on a 30 GB laptop), (3) heavy numerics, (4) new ideas for the k = 4 / k = 5 gaps. The report is research only: "Nothing was bought, signed up for, installed or uploaded. No project content was sent to any outside service."

**Reading of "laya" / "jev cousin".** No AI math tool called "Laya" was found; the agent read it as "an AI Lean prover or assistant such as Lea, Leanstral or Aristotle, or any similar tool"; "jev cousin" is "unclear".

**Ranked recommendations** (TOOLS.md §1):
1. **Free Lean automation not in use: `grind` (core Lean v4.36), LeanHammer, `canonical`, `lean-lsp-mcp` with local Loogle** — recommend; "0 of 966 `.lean` files use it today"; LeanHammer/canonical not confirmed to build on v4.36.0; lean-lsp-mcp needs the owner's pending OK (needs `uv`).
2. **Hourly Linux cloud machine capped at €20/month** (Hetzner CCX53 32 vCPU/128 GB at €0.73/h, about 23 h per €20; OVH r2-120 at €0.46/h) — recommend with a hard cap; the owner must create the account; a stopped server still bills, so a script must delete it. This targets bottleneck 2 directly: 6–7 heavy modules side by side.
3. **Harmonic Aristotle** — ask owner (terms allow training on inputs unless opted out; prices not published).
4. Leanstral 1.5 — only after opting out of training. 5. OpenEvolve / ShinkaEvolve locally — small pilot. 6. Gemini Deep Think / ChatGPT Pro — above €20, ask owner. 7. AXLE — skip. 8. Gauss, AlphaProof, Aleph, Aletheia — watch. 9. Local open prover models, Lean Copilot, LLMLean, Lea — skip. 10. Vast.ai, Lambda, auction boxes — skip.

**Bottom line:** "No tool closes Theorem T's potential theory. Provers help with the leaves." In-house first: the memory problem is reduced by avoiding structural recursion over big structures and by one-cell declarations (what T6 already did).

**What was adopted.** At ~09:05 the coordinator appended "Free automation" to TEAM-BRIEF.md: "Lean v4.36 ships the `grind` tactic and none of our files use it. Try `grind` (and `grind?`) before hand-writing long algebraic or case-split proofs; keep it only if it builds fast and stays within the memory rule." The cloud machine was put to the owner ("should I set up a Hetzner box capped at €20/month", coordinator to owner, 13 Dec 10:17 local) and is still open in the sources read; whether any later file uses `grind` was not checked here.

**Unverified (stated by TOOLS.md itself):** Aristotle's prices and Lean version; LeanHammer and canonical on v4.36.0; Goedel-Prover-V3 weights; EUR prices for Google AI plans; per-core speed of OVH vs Hetzner for Lean.

---

## Final state (memory and verification)

- The checker's procedure is one `lake build` plus inspection of the axiom lines; no full clean-build timing exists yet (VERIFY §2).
- After the 23:46–01:45 crises no further machine-wide OOM is recorded; the remaining failures (T2 cap exits, K45 EXIT 1) were contained by per-agent caps.
- Memory, not logic, set the pace of the night: the k = 2 stage 41–∞ certificates (T6, ~6 min to ~20 min per certificate) and the k = 4/5 certificate queue (~860 h single-core) are compute-bound; TOOLS.md's cloud recommendation addresses exactly this.

## Open questions / unclear points

- The exact time the free memory first collapsed is not recorded; the earliest evidence is the out-of-memory death notified at 23:46:35 local, and TEAM-BRIEF labels the rule "~00:00" although the coordinator appended it at 23:46.
- HEAVY.txt's first line ("T10 23:50 kernel test k2 one row (160 cells)", done 23:57) and T10.md ("23:55 killed my own 11 GB kernel test (whole k = 2 stage)") overlap in time; which test ran when is unclear in the sources.
- The coordinator's attempt to stop WizTree (a program not started by any agent) contradicts the "kill only your own processes" rule it had just issued; it failed with "Access is denied".
- Causes of the K45 `K4Ann.Chk2`/`Chk3` EXIT 1 (10:17–10:27) and T2's `Chk7` EXIT 1 at 6.32 GB (below the 9 GB cap) are not given in the sources.
- PID 2296 appears both as T6's killed (C1) build and as one of the two leftover processes after the coordinator restart; the sources do not say whether these are the same process.
