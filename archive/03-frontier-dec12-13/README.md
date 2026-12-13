# Archive part 3 — The research frontier, 12–13 December 2026

**AI-only and unrefereed.** Every result, lemma and number in this folder was produced by AI agents (Claude Opus 5.5 and Fable 5.2) working for one human owner. No human mathematician has checked any of it. "Proved" below means a machine run printed a final line under the project's own rule, on AI-written code; where an AI referee checked it, that is said. This folder was written on 13 Dec 2026 (~10:45–11:05 local) by an archive session, from the project files and the saved session transcripts; it only adds files and changes nothing in the project.

**The problem.** Boyd's guess: house(P)^d ≥ θ^(3/2), θ the real root of x³ = x + 1, for every monic, irreducible, non-reciprocal P ∈ ℤ[x] of degree d with k roots inside the unit circle. Tight at x^(3k) + x^(2k) − 1.

**Scope of part 3.** The research frontier on 12–13 Dec: the exact search, the k = 4 and k = 5 gaps, the five k = 4 idea agents, the "why it's stuck" round, the night's insight and curiosity agents, the float tests, Fable A and Fable B (Theorem R), the OPUC coupled proof of k = 4 at d = 41, its referee, and tools research. Not in scope: the Lean formalisation (part 4, `archive/04-lean/`), the certificate pipeline itself (part 2), the origins (part 1).

## Where things stood

| | 12 Dec morning | 13 Dec 10:40 |
|---|---|---|
| all k (exact search) | d ≤ 27 | **d ≤ 32** (28–31 on 12 Dec, 32 at 08:30 on 13 Dec); 33 running |
| k = 4 | d ≥ 54 (from 11:47; `COORD 09:47Z`) | d ≥ 44 and **d = 41** (coupled bound, 10:20, AI-refereed sound with fixes) |
| k = 4 open | 28–53 | **33–40, 42–43** |
| k = 5 | nothing certified yet (`COORD 09:41Z`) | d ≥ 75 |
| k = 5 open | d ≥ 28 | **33–74** |

## Top findings

1. **k = 4, d = 41 is proved** by a new *coupled* certificate (Lemma C): when m = k = 4 the inside Blaschke product is fixed by three Schur parameters that the outside product shares, so one LP with the exact inside roots replaces "box + Schur remainder + separate certificates". 152 coupled certificates Arb-proved, 128,724 boxes, PROOF OK at 10:20; an adversarial AI referee found no soundness error (seven procedural fixes). → [04-OPUC-COUPLED-D41.md](04-OPUC-COUPLED-D41.md)
2. **The exact search proves every k at d = 32** (5.56 × 10⁹ nodes; every in-disc polynomial is a cyclotomic product), but costs ×1.6 per degree: k = 4 by search alone would take weeks to months, k = 5 is impossible (~3 × 10⁹ CPU h at d = 74), and a Lean kernel re-run of d = 10–31 is infeasible. A k-restricted search is *more* expensive, not less. → [01-SEARCH.md](01-SEARCH.md)
3. **The gaps are a law of the method, not of the problem**: the certificate front grows like 1.54k² + 5.67k because the cyclotomic loss decays only like 1/√(d/k) against a fixed margin 1 − θ^(−1/2); k = 3 has no gap only because its front (31.0) coincided with the search front. The analysis named the coupled LP as the single most effective change — which then produced finding 1. → [02-WHY-STUCK.md](02-WHY-STUCK.md)
4. **Theorem R (Fable B)** turns the binding row m = 4 from a 1 %-tight inequality into soft ones: accept a_4 = ±1 and show a_5 = a_6 = a_7 = 0 and m_0 = 1 (a "second quantum"), which forces a five-term family that a hand lemma excludes. Conditional on certificate inputs that pass in floats with ~20 % margins; an executor is running it for d = 33–43. Fable A showed why no degree-uniform analytic argument can work without a classification, and proposed the d-free **Strong Boyd** conjecture M·house^k ≥ θ^(3/2). → [06-FABLE-THEOREM-R.md](06-FABLE-THEOREM-R.md)
5. **Most "new mechanism" ideas died by a number**: equidistribution, log-gas, parity, counted splits, mass-gap branching each gave ≤ 0.0025 at the binding point; gains came only from coupling (≈0.013) and non-cyclotomic R(z⁴) keys (≈0.011). The night's analogy work (Langlands/Witt, homotopy/Krein, Ronkin) did not move the frontier but produced three Lean theorems (inertia via Jensen + homotopy, the Ronkin function, the q = 3 mass gap). → [DEAD-ENDS.md](DEAD-ENDS.md), [07-INSIGHT-CURIOSITY.md](07-INSIGHT-CURIOSITY.md)

## Reading order

1. [TIMELINE.md](TIMELINE.md) — one table, 12 Dec 07:16 → 13 Dec 10:39.
2. Threads (each traces how the idea arose, what was tried, what failed and why, and what was decided):
   - [01-SEARCH.md](01-SEARCH.md) — exact search with Toeplitz pruning, d = 28–32; cost analysis; k-restricted search; kernel infeasibility for d = 10–31.
   - [02-WHY-STUCK.md](02-WHY-STUCK.md) — the owner's stop at 21:15, the explain round, the gap-pattern law, the k = 5 explanation, the narrated decks.
   - [03-K4-K5-GAPS.md](03-K4-K5-GAPS.md) — the gaps on 12 Dec and the five k = 4 idea agents (OPUC, PICK, KEYS, EQUI, GAS); k = 5 row.
   - [04-OPUC-COUPLED-D41.md](04-OPUC-COUPLED-D41.md) — from a keyword to the d = 41 proof; Lemma C; three bugs; the referee report.
   - [05-FLOAT-TESTS.md](05-FLOAT-TESTS.md) — K4-TESTS: the night's predictions measured; the Theorem R float test.
   - [06-FABLE-THEOREM-R.md](06-FABLE-THEOREM-R.md) — Fable A, Fable B, Theorem R, the K4R executor.
   - [07-INSIGHT-CURIOSITY.md](07-INSIGHT-CURIOSITY.md) — echo identity, Langlands/Witt, QM, homotopy/Krein, inertia, Ronkin, mass gap.
   - [08-TOOLS.md](08-TOOLS.md) — outside provers and cloud compute (research only).
3. [RESULTS.md](RESULTS.md), [DEAD-ENDS.md](DEAD-ENDS.md), [DECISIONS.md](DECISIONS.md) (owner decisions marked **OWNER**), [OPEN.md](OPEN.md) (open ranges, live plans, contradictions).
4. [SOURCES.md](SOURCES.md) — citation conventions, transcript map, and the limits of the record (agents' private reasoning is redacted in the transcripts; the chain of thinking is reconstructed from what they wrote).

## Conventions

- Times are local (UTC+2); transcript citations `COORD …Z` are UTC.
- Links point into the repository (`../../boyd-cowork/explore/f345_code/…`); the transcripts are outside the repository, listed in [SOURCES.md](SOURCES.md).
- Labels follow the project: [P] proved on paper, [P-ref] proved in an earlier project file, [P-cite] relies on a classical theorem recalled from memory, [N] float, [C] conjecture, [H] heuristic, [A] analogy, [S] standard.
- Notation: x = log M(P); τ = log house(P); L_B = (3/2) log θ; x_top = L_B(1 − k/d); f = εP/P* = exp(Σ S_n zⁿ/n) ∈ ℤ⟦z⟧; S_n = I_n + O_n; m = first index with S_m ≠ 0; g_m = the bound on |S_m|/m that must be < 1; c_in, c_out the inside and outside Blaschke products with Schur (Verblunsky) parameters γ_j.
