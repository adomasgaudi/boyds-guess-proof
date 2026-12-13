# Thread 1 — The exact search with Toeplitz pruning (d = 28 → 32 proved, 33 running), and why brute force cannot go much further

AI-only, unrefereed. Times local (UTC+2). Sources in [SOURCES.md](SOURCES.md).

## 1. What the search proves, and why it mattered on 12–13 Dec

The search is the only tool that proves Boyd's bound **for every k at once** in a given degree. Statement for each PROVED degree d ([SEARCH-LOG.md](../../boyd-cowork/explore/f345_code/search/SEARCH-LOG.md), header):

> every monic P in Z[x] of degree d with all roots in |z| ≤ θ^(3/(2d)) is a product of cyclotomic polynomials or (3 | d) a family member ±Q(±x^(d/3)); hence every non-cyclotomic algebraic integer of degree d has house^d ≥ θ^(3/2).

On 12 Dec the certificate method proved k = 3 from d = 31, k = 4 from 44 and k = 5 from 75 (see [03-K4-K5-GAPS.md](03-K4-K5-GAPS.md)). Degrees 1–27 were already proved by the earlier search (BOYD-SEARCH-RIGOR.md, archive part 2). So every degree the search adds removes one degree from the k = 4 gap and one from the k = 5 gap.

## 2. The algorithm (as run)

From [explain/SEARCH.md](../../boyd-cowork/explore/f345_code/explain/SEARCH.md) §2 (written by the search fork at the owner's stop, 12 Dec ~21:14):

- **Tree.** Coefficients a_1, a_2, … are fixed one at a time; a node is a prefix. The power sums s_1..s_j are exact integers (Newton).
- **Exact Toeplitz pruning.** If all roots lie in |z| ≤ R_d, then for a dyadic ρ ≤ 1/R_d the numbers c_k = s_k ρ^k are Fourier coefficients of a positive measure, so every Toeplitz matrix [c_|i−j|] is PSD. With an integer test vector U this gives `−Q − REST ≤ U_0² s_m ρ^m ≤ Q − REST`, checked in BigInt (floats only choose U). Plus a_1 ≥ 0, a_d = ±1, and a leaf test up to s_(3d).
- **Classification.** Every survivor is factored; each factor is cyclotomic, a family member, or certified (Arb balls) to have a root outside the disc. The in-disc set is compared with an independently generated list of cyclotomic products + family members; they must be equal.
- Code: [search/rigor_search.js](../../boyd-cowork/explore/f345_code/search/rigor_search.js) (a copy of rigor_code/), drivers `run_chunk6.sh`, `drive6.sh`, `drive6n.sh`, checker `rigor_certify6.py`.

Later insight (13 Dec, [INSIGHTS.md](../../boyd-cowork/explore/f345_code/lean-team/phase2/INSIGHTS.md) v2.6 and CURIOSITY R2.3, "N11"): the search's Toeplitz positivity *is* the Schur property via the Cayley transform. INSIGHTS v2.11 later corrected one consequence: "The search's Toeplitz test is **not** a corollary [of inertia]: Cayley concerns a different function."

## 3. Results

| d | nodes | worker-seconds | survivors | in disc | other factors (all certified outside) | verdict | when |
|---|---|---|---|---|---|---|---|
| 28 | 816,951,691 | 6,436 | 219,283 | 219,281 | 2 | PROVED | 12 Dec, by ~15:45 |
| 29 | 1,330,616,071 | 10,552 | 282,273 | 282,265 | 2 | PROVED | same |
| 30 | 2,154,928,969 | 13,557 | 395,010 | 395,010 (incl. x³⁰ + x²⁰ − 1) | 0 | PROVED | same |
| 31 | 3,471,022,927 | 20,103 | 505,364 | 505,362 | 2 | PROVED | 12 Dec evening |
| 32 | 5,562,043,708 | 49,854 | 699,728 | 699,720 | 2 | **PROVED 13 Dec 08:30** | |
| 33 | — | — | — | — | — | running since 08:39 | |

Sources: [SEARCH-LOG.md](../../boyd-cowork/explore/f345_code/search/SEARCH-LOG.md); [handoff/search-28-33.md](../../boyd-cowork/explore/f345_code/handoff/search-28-33.md); search fork report relayed at `COORD 2026-12-13T06:30Z`: "the 699,720 polynomials inside the disc are exactly the products of cyclotomic polynomials, and no family member appears. The search never fell back to floating point." Flags for every degree: fallback 0, negQ 0.

The "worker-seconds" column is summed wall time per worker, not CPU time (SEARCH-LOG.md note; the d = 32 figure includes hours when another session starved the workers). Node counts are the reliable cost measure.

## 4. How the run actually went (chain of events and decisions)

1. **12 Dec 11:16 — launched.** Fork S was approved "by the owner's main session" for d = 28–36, then limited to 28–33 with 34–36 deferred (`COORD 09:16Z`). W = 3 workers on 3 slots, resumable 550-second chunks.
2. **15:04 — app restart killed the driver** ("Background jobs belong to the session that started them"). Resumed 15:21 from consistent checkpoints (line count of each `runs/boyd-<d>.w<w>.jsonl` = `leafPass` in its state file). Loss ~15 min. ([search-28-33.md](../../boyd-cowork/explore/f345_code/handoff/search-28-33.md), "Problems")
3. **~15:45 — lessons applied.** The fork's own "What I would do differently" became the new driver: W = 6 workers per degree on 3 slots (no idle slot at the end of a degree), queueing the next degree into freed slots, and **started through WMI (Win32_Process Create) so its parent is not the Claude app**. The W = 6 split was validated at d = 12, 13 (identical survivor sets, 813 and 1127 polynomials, to the W = 3 runs).
4. **~18:15 — scope change**: d = 34 added through a second detached driver `drive6n.sh 34` (the owner had said to focus on k = 4/5).
5. **19:43–20:52 — contention.** Another session took ~8 cores; d = 32 ran ~10× slower ("at this rate 32, 33 and 34 would take days", `COORD 18:31Z`). **Owner: "Raise search priority"** (20:38). The fork raised only its own workers to AboveNormal through `prio_watch.ps1`; rate back to ~120k nodes/s per worker (`COORD 18:52Z`).
6. **~21:15 — stopped by the owner's "no more numerical number crunching"** (see [02-WHY-STUCK.md](02-WHY-STUCK.md)). All processes of this search were killed by their own PIDs; d = 32 was ~90 % done (≈5.18 × 10⁹ nodes; per-worker checkpoints in SEARCH-LOG.md); 33, 34 not started.
7. **13 Dec ~08:00 — restarted** after "Continue don't wait" (`COORD 05:59Z`, 06:03Z), normal priority, from the d = 32 checkpoints. d = 32 finished at 08:27 and was certified at 08:30 ([drive6.log](../../boyd-cowork/explore/f345_code/search/drive6.log)); node count 1.60 × d = 31, as predicted. d = 33 started 08:39; estimate "about 16 CPU hours, roughly half a day with 3 workers" (`COORD 06:30Z`).

## 5. Cost analysis: why brute force stops near 40–45

### 5.1 Measured growth

Node ratios 1.629 (28→29), 1.619 (29→30), 1.611 (30→31), 1.60 (31→32). The fork noted the ratio is close to φ but "I know no reason for that, so treat it as coincidence [C]" ([explain/SEARCH.md](../../boyd-cowork/explore/f345_code/explain/SEARCH.md) §3).

**Mechanism (explanation, not a proof):** the tree pays for prefixes that look feasible but have no completion. Survivors grow only ~1.3× per degree (219k, 282k, 395k, 505k, 700k). Because R_d^d = θ^(3/2) is fixed, the disc is barely larger than the unit disc; every near-cyclotomic polynomial has prefixes that pass all Toeplitz tests of order ≤ j; the contradiction appears only near full depth. Fork 7's float profile ([f7_KSEARCH.md](../../boyd-cowork/explore/f345_code/f7_KSEARCH.md) §2) measured that ~85 % of nodes sit beyond depth d/2, where branching is already ~1.

### 5.2 Extrapolations given to the owner

Two tables exist; they use different bases and disagree by a factor of a few at d = 43. Both are extrapolations.

| up to d | coordinator, `COORD 18:44Z` (CPU h for that degree; wall on 5 cores) | explain/SEARCH.md §3 (core time) |
|---|---|---|
| 32 | — | ~10 h |
| 35 | ~37 h; ~7 h wall | — |
| 36 | — | ~3 days |
| 40 | ~385 h; ~3 days | ~3 weeks |
| 43 | ~1,600 h; ~2 weeks (~1 month all degrees) | ~3 months |
| 50 | ~42,000 h; ~1 year | — |
| 70 | ~5 × 10⁸ h | — |
| 74 | ~3 × 10⁹ h; ~70,000 years | 3.5 × 10¹⁸ nodes, "impossible" |
| 100 / 200 / 300 | ~7 × 10¹⁴ / 2 × 10³⁵ / 5 × 10⁵⁵ h | — |

The owner's question (20:44, 12 Dec) was "how much time would it take to just brute force search to get to calculations to 35 40 50 70 100 200 300?". The coordinator's conclusions: k = 4 by search alone is feasible in principle (~a month on 5 cores, days on a 50–100-core cloud machine); **k = 5 by search is impossible**; d ≥ 44 (k = 4) and d ≥ 75 (k = 5) never need search because certificates cover them to infinity.

### 5.3 The kernel version is far worse: Lean cannot re-run d = 10–31

On 13 Dec 08:28 the owner asked: "Get all the partial lean proofs to be full lean". The coordinator answered (`COORD 06:29Z`):

> "The kernel search costs about 1.6× per degree: d = 9 took 3 hours, d = 10 is about 10 hours, and d = 31 would take hundreds of thousands of hours. Honestly, d ≤ 12 or 13 is the practical limit."

So the d = 10–31 search output stays a **trusted input** in the Lean proof (segment table at `COORD 06:26Z`: "all k, 10–31: partly in Lean; search output trusted; d = 10 alone would be about 10 h of kernel time"). The coordinator added that the search is only *needed* for 2 ≤ k < d/3 at d = 10–31 (k = 1 and k ≥ d/3 are fully Lean), and suggested k = 2 certificates (which work from d = 22) as a mathematical way to shrink that, rather than "pretend brute force will finish". This suggestion was not acted on before this archive was written.

## 6. Smarter searches considered

| Idea | Outcome | Source |
|---|---|---|
| **k-restricted search** (only polynomials with exactly k roots inside) | **DEAD END, measured.** The top-down tree sees only positive moments; k needs negative moments (low coefficients, fixed last). Radius-1 Toeplitz cannot count outside roots (one root at \|w\| > 1 already gives N − 1 negative eigenvalues). A bidirectional tree with an exact Krein–Langer/Pick inertia test was 51×, 186×, 536× *worse* than the full search at d = 6, 7, 8 (ratio growing ~3× per degree) because the bottom side has no thin disc. | [f7_KSEARCH.md](../../boyd-cowork/explore/f345_code/f7_KSEARCH.md) §2–3 |
| Case m = k only (P − εP* = ±z^k E, E cyclotomic) | gains "a factor of a few at most"; enumerating E first is worse (~10⁶ cyclotomic products of degree 32–40) | f7_KSEARCH.md §4 |
| More test vectors U per node | not tried; pruning is "already near the PSD limit" | explain/SEARCH.md §4 |
| Search only irreducible non-cyclotomic P (Rhin–Wu style auxiliary functions, Res(P, Φ_q) ≠ 0, Smyth window) | **not tried**; "expected gain: the factor 1.62 per degree should drop, maybe to about 1.3" [C] | explain/SEARCH.md §5.1 |
| Enumerate (m, E) then S for P = (S + T)/2 | not tried; "about 1 agent-day of thinking before any code" | explain/SEARCH.md §5.2 |
| Plain CPU / cloud | Hetzner hourly machine proposed for *Lean kernel* checks (see [08-TOOLS.md](08-TOOLS.md)); owner has not answered | TOOLS.md |

## 7. Risks recorded by the agents

- The search proof rests on unrefereed JavaScript (BigInt pruning) and Python (classification). No fallback cases occurred.
- The W = 6 split was validated only at d = 12, 13.
- **Contradiction in the sources:** [explain/K5.md](../../boyd-cowork/explore/f345_code/explain/K5.md) §6 says "d ≤ 31 rests on a float-pruned search", while SEARCH-LOG.md and explain/SEARCH.md say pruning is exact BigInt with floats only choosing U. The latter is the search fork's own description; K5.md's phrase looks like a loose wording, but this archive did not re-check the code.
