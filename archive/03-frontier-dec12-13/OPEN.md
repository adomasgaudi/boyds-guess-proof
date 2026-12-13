# What remains open, and the live plans (state at 13 Dec 2026, 10:40)

AI-only. Times local (UTC+2). "Running" means the transcripts or logs show the job active at the time this archive was written; nothing here reports a result that had not appeared.

## 1. Open ranges

| Row | Open degrees | Why |
|---|---|---|
| k = 4 | **33–40, 42–43** | certificates reach 44 (41 by the coupled bound); the search reaches 32 |
| k = 5 | **33–74** | certificates reach 75; 73 and 74 only pass probes |
| 6 ≤ k < d/3 | 33–223 (per the coordinator's segment table) | outside this part's scope; listed for completeness (`COORD 06:26Z`) |

## 2. Live plans (running at 10:40)

| Plan | Owner of the work | State | What would close what | Source |
|---|---|---|---|---|
| **Exact search d = 33, then 34** | search fork (detached drivers `drive6.sh`, `drive6n.sh 34`) | d = 33 started 08:39; ~16 CPU h ≈ half a day on 3 workers, longer under Lean load | each degree closes that degree for every k | [drive6.log](../../boyd-cowork/explore/f345_code/search/drive6.log); `COORD 06:30Z` |
| **Coupled bound at d = 42, 43** (fixed code, hash 9ce57490d6b19e09) | OPUC agent | certificates designed (42: 40 std + 84/61 coupled; 43: 40 std + 78/51 coupled); d = 42 standard 30/30 Arb-proved; others verifying | k = 4 at 42, 43 | [K4-OPUC.md](../../boyd-cowork/explore/f345_code/K4-OPUC.md) §7.5; [k4OPUC_chain4243.log](../../boyd-cowork/explore/f345_code/k4OPUC_chain4243.log); `OPUC 08:39Z` |
| Coupled bound at d = 40, 39 | OPUC agent | "queued" | k = 4 at 40, 39 | `COORD 08:21Z` |
| **Theorem R route for k = 4, d = 33–43** | K4R executor | started 09:40; 88 m = 4 certificates designed at d_0 = 33; REG B&B written; float runs pass; K4R.log has only "(ALL, incl. unproved)" lines for rows m ≤ 3 at d = 33, 34, 41, 42, 43. Plan cost ~20–25 CPU h | all of k = 4, 33–43, if CERT, REG and the m ≤ 3 rows are Arb-proved | [K4R.md](../../boyd-cowork/explore/f345_code/K4R.md); [K4R.log](../../boyd-cowork/explore/f345_code/K4R.log); [FABLE-B.md](../../boyd-cowork/explore/f345_code/lean-team/phase2/FABLE-B.md) §6 |

## 3. Known risks of the live plans (from the agents' own notes)

- **Row m = 3 at d = 33–36** is the binding risk for both routes: float margin ~1 % at d = 33–34 before staging loss; Theorem R does not touch it; K4R's sanity test passes at +0.01 but fails at +0.03 on the certificates' a ([K4R.md](../../boyd-cowork/explore/f345_code/K4R.md)). Needed tools: Lemma A for the pencil m = k − 1 (t free), written as `k4R_schur3t.py`/`k4R_region3c.py`; the 3 + 1 counted split is optional (+0.002) and its counted Lemma B is unproved.
- Theorem R uses **one design degree d_0 = 33 for all d = 33–43**: "my proposal, not a tested fact" (FABLE-B §9); K4R measured a ~0.02 loss in B_4/4 at d = 43 from this choice.
- Fable B's region inputs must be **x-dependent** (fixed ω fail below 0.96 top).
- Theorem R relies on cited project lemmas (BOYD-WEDGE R2(b), BOYD-JK Theorems 1, 2, 2″) that must be refereed with it.
- The k = 4 coupled route projects ~0.993 at d = 36 and does not reach 32–35 alone (K4-OPUC §2, GAP-PATTERN §6).
- The d = 41 proof depends on unrefereed new code checked only by an AI referee, on python-flint/Arb, and on the earlier AI referee of the m ≤ 3 machinery (f8).

## 4. Not running, but proposed (with cost where the sources give one)

| Item | Cost / kill rule | Source |
|---|---|---|
| k = 5 downward campaign 72 → ~67 (resume commands recorded) | ~3 CPU h per degree, ~25 CPU h total; stuck cell at nx = 960 before 69 kills it | [explain/K5.md](../../boyd-cowork/explore/f345_code/explain/K5.md) §5, §7 |
| Finish Arb verification of k = 5, d = 74 (4/79 done) and d = 73 (0/80) | ~2.3 h per degree | K5.md §7 |
| k = 5 via Theorem R (m = 5) + coupled bound → front near 48 | untested; Lemma 6 must be redone for k = 5 | FABLE-B §6.5; GAP-PATTERN §6 |
| Coupled m = 3 check `k4OPUC_m3c.py` | written, never run | K4-OPUC.md §6 |
| Parity atom + coupled cover at d = 33–35 | ~30 min per degree | K4-TESTS.md "not run" |
| Smarter search (only irreducible non-cyclotomic P; Rhin–Wu style) | ~1 agent-day of design; might lower ×1.62 to ~×1.3 [C] | explain/SEARCH.md §5 |
| Degree-free index-4 Schur tree (Fable A Route B / CURIOSITY N9) | cheapest test: symmetric sector γ = 0, then depth 60 near γ = 0; kill if node growth > 1.3 per level | FABLE-A §4 |
| Lever A3 (individual integrality of power sums) | worth ~0.002 at d = 32 | FABLE-A §5 |
| k = 2 certificates for d = 22–31 to shrink the trusted search range in Lean | idea only | `COORD 06:29Z` |
| Proofs of Strong Boyd, J∞, signed rigidity, PB | open research | [RESULTS.md](RESULTS.md) §5 |

## 5. Contradictions and unclear points found while archiving

1. **Search pruning "float" vs "exact".** [explain/K5.md](../../boyd-cowork/explore/f345_code/explain/K5.md) §6: "d ≤ 31 rests on a float-pruned search"; [SEARCH-LOG.md](../../boyd-cowork/explore/f345_code/search/SEARCH-LOG.md) and [explain/SEARCH.md](../../boyd-cowork/explore/f345_code/explain/SEARCH.md): pruning exact in BigInt, floats only choose U. Not re-checked here.
2. **Brute-force cost at d = 43**: ~1,600 CPU h (coordinator, `COORD 18:44Z`) vs ~3 core-months ≈ 2,200 h (explain/SEARCH.md §3). Same order of magnitude, different bases.
3. **"Theorem R"** names two different results (Fable B's rigidity theorem vs the project's earlier sup-norm "Theorem R"); see [06](06-FABLE-THEOREM-R.md).
4. **Key count** in K4-OPUC §7 first said "84 keys"; the referee corrected it to 55 entries, 41 distinct (F5).
5. **k = 4 border before 44**: COORDINATOR.md says "46–48 standard certificates; 44–45 use the unrefereed confinement lemma", GAP-PATTERN says "46 standard; 44 with the confinement lemma". Consistent; the confinement lemma was later formally checked in Lean (`COORD 05:59Z`: "the unrefereed confinement lemma, now formally checked").
6. **Exact minute of the owner's stop messages** is not in the stream-read user lines; the times come from the coordinator's actions (21:11) and explain/BRIEF.md (21:15).
7. The owner's answer to "does compiled Lean break 'brains only'?" and to the Hetzner question is not recorded.

## 6. Pending owner questions

- Hetzner hourly cloud machine for Lean kernel checks, capped at €20/month (account to be created by the owner).
- k = 1 as a certificate row (INSIGHTS A5).
- Aristotle / Leanstral use (training opt-out, which lemmas may be sent).
