# POST-DRAFT-2 — LinkedIn draft for mathematicians (NOT POSTED)

> Status: complete draft, version 3 (v2: evidence range corrected to what has finished, cost filled in, ceiling sentence softened; v3: partial proofs, obstruction and (S_n) from explore/TWO-LENGTH-PROOF.md). Not posted anywhere. Shown on the progress board, page "5 · LinkedIn post draft (not posted)", as the second draft next to draft 1 (the liar in the Mandelbrot set), which stays in place for comparison.
> Last updated: 2026-12-08 18:18 (Vilnius time).
> Proof attempt: `explore/TWO-LENGTH-PROOF.md`, verdict "Stuck": Conjecture A not proved; special cases and an obstruction proved on paper by one agent, unchecked.
> Visual: `post/dimitrov-figure.svg`, made by `post/dimitrov-figure.js` from the project's solvers in `explore/` (numbers in `post/dimitrov-figure.facts.json`).

## Why this lead replaces the Mandelbrot liar

The Mandelbrot liar is known mathematics in new words (Grim 1993, textbook z² + c). This one is a precise, checkable conjecture that, if true, would improve a recent Annals theorem. Nobody we could read states it. It is also more fragile: it is unproved, and the two sources most likely to contain it were not read.

---

## The post

**A conjectured two-length hedgehog inequality would raise the constant in Dimitrov's Schinzel–Zassenhaus theorem from (log 2)/4 to ½·log((√17 − 1)/2). Is it known?**

Where this came from: my first prompt to Claude was to prove Gödel's incompleteness theorem false using "the looping, rotational aspect of imaginary numbers". That was wrong, and the agents said so. But following what *was* true (self-reference as dynamics on the circle, then Mahler measure and Lehmer's problem) led, a few steps later, to Dimitrov's theorem, and to a concrete question about it.

The theorem. Dimitrov (2019, Annals) proved the Schinzel–Zassenhaus conjecture: if α is an algebraic integer of degree n and not a root of unity, its house (the largest modulus of a conjugate) satisfies house(α) ≥ 2^(1/(4n)), i.e. n·log house(α) ≥ (log 2)/4 ≈ 0.1733.

Where the constant comes from. The series √(P₂P₄) (P_m has the roots αᵢ^m) has integer coefficients in 1/X, because P₄ ≡ P₂ mod 4. It is single-valued off a hedgehog K: 2n radial spikes [0, αᵢ²] and [0, αᵢ⁴]. By Bertrandias's criterion, if the transfinite diameter d(K) < 1 the series is rational, and then α is a root of unity. Dubinin's theorem bounds the hedgehog: d(K) ≤ (max|spike|^(2n)/4)^(1/(2n)) ≤ R⁴·4^(−1/(2n)), with R = house(α). That is < 1 exactly when R < 2^(1/(4n)).

The one lossy step. Dubinin's bound charges every spike at the longest length R⁴. But n of the 2n spikes go to αᵢ² and have length at most R².

Conjecture A (two-length Dubinin). A hedgehog with n spikes of length ≤ a and n spikes of length ≤ b, in arbitrary directions, has d(K) ≤ ((aⁿ + bⁿ)/4)^(1/n), with equality for the alternating regular 2n-star.

What it would imply. With a = R⁴ and b = R², d(K) < 1 iff t² + t < 4, where t = R^(2n). So every non-root-of-unity would have house(α) ≥ ((√17 − 1)/2)^(1/(2n)): c = 0.2228 instead of 0.1733 (+28.6%). For odd n, points of modulus R can be placed so that K is exactly the alternating star, so no argument that uses only |αᵢ| ≤ R can do better (those points need not be the conjugates of an actual algebraic integer). The same inequality would also give 0.4457 for reciprocal α with no conjugates on the unit circle, slightly above Pritsker's 0.4407 (2021). The constant only binds for reciprocal α with conjugates on |z| = 1; Smyth already covers the non-reciprocal case.

The evidence.
• Proved: equality for the alternating star (z ↦ zⁿ maps it onto the segment [−bⁿ, aⁿ], capacity (aⁿ + bⁿ)/4), and the chain from Conjecture A to the constant has no other gap (checked against the paper by a second agent).
• Proved on paper by one AI agent, not yet checked by anyone else: Conjecture A for n = 1; for every configuration whose 2n directions form a regular 2n-gon, with any choice of which n spikes are long; and for a wider family of "profile path" configurations, all via Dubinin's dissymmetrization. The same write-up proves an obstruction: dissymmetrizing the alternating star can only produce configurations in which every long spike is at least π/n from every short spike, so neither that method nor polarization reaches the configurations near the extremal star, which are exactly the ones Dimitrov's constant needs. None of this improves the constant.
• Computed, two independent solvers: a boundary-element solver (n = 2, 3, and two length ratios at n = 4) and an exact conformal-map solver for radial-slit hedgehogs. The exact search has finished for n = 1 to 3 (six length ratios, every cyclic order of long and short spikes): worst ratio of best capacity found to the formula 1 + 6.7·10⁻¹³, i.e. none above it. n = 4 to 6 are still running. Where the search has run, the maximiser is the alternating star and clustered orders stay strictly below.
• Not established: Conjecture A in general, and so any improvement of the constant. The numerics are local searches, finished up to n = 3. Nothing here is in Lean.

The open question, exactly. Through the exterior Schwarz–Christoffel map, Conjecture A is equivalent to a circle inequality (S_n). Take 2n points z_j on the unit circle with weights q_j > 0 summing to 2n, and H(u) = ∏|e^(iu) − z_j|^(q_j). The points cut the circle into 2n arcs. Claim: for every split of these arcs into two groups of n, (max of H over the first group) + (max of H over the second group) ≥ 4. With a single group this is the Konyagin–Lev inequality max H ≥ 2, which a public Lean proof of Dimitrov's theorem uses; n = 1 is proved. What is missing is a comparison that lets short spikes slide towards long ones.

Is it known? We did not find Conjecture A or (S_n) in Dimitrov, Pritsker, van Ittersum–Ringeling–Zudilin (2022), Betsakos–Solynin–Vuorinen, Dubinin's 1984 paper, his 1994 survey, or Akhmedzyanova–Dubinin (1999), and no improvement of (log 2)/4 since 2019 turned up. Still unread: Dubinin's 2014 book (§4.4) and his 2018 chapter "Some unsolved problems about condenser capacities on the plane". If you know Dubinin's work, or recognise (S_n): is it known, an exercise, or false? I would genuinely like to know.

Cost so far, approximately: about 2.7 million output tokens (about 550 million counting cached re-reads), from the session logs. On my €200-a-month subscription that was about 5% of one week's usage limit at 17:10 Vilnius time, when the project stood at 1.9 million output tokens; it has grown since.

---

## Visual (below the text)

`post/dimitrov-figure.svg` (1600 × 2120): A, the hedgehog K(αᵢ², αᵢ⁴) of the root of Lehmer's polynomial (n = 10, house 1.17628, 8 conjugates on |z| = 1), with computed d(K) = 1.049 against the Dubinin bound 1.786 and the Conjecture A bound 1.673; B, the alternating 5-star (b = 0.72a) and its image under z ↦ z⁵; C, the best capacity found over all directions for n = 2, 3 against the formula (alternating order on the curve; clustered order below it, worst 0.9925 of the formula); D, the known and conditional constants. Date stamp 2026-12-08; counters: 36 maximisations, a 17-ray capacity solve, worst best-found/formula 1.000000.

## Sources for every claim

| Claim | Where |
|---|---|
| Derivation of (log 2)/4; the lossy step; Conjecture A; t² + t < 4; ceiling for odd n; where the constant binds | `explore/DIMITROV-CONSTANT.md` Verdict, §1–§2; checked in `explore/DIMITROV-CONSTANT-CHECK.md` Verdict (1)–(3), §1, §3 |
| 0.4457 for reciprocal α without circle conjugates; Pritsker 0.4407 | `DIMITROV-CONSTANT-CHECK.md` Verdict (3), §3 "Reciprocal bonus"; `PRIOR-ART-2.md` Q2 |
| Exact search finished for n = 1–3, worst ratio 1 + 6.7·10⁻¹³; n = 4–6 still running | The orchestrator's report of the running jobs (2026-12-08, about 18:10); `DIMITROV-CONSTANT-CHECK.md` §2 still had its placeholders when re-read at 18:10. Update when the rest lands. |
| Ceiling for odd n (the points need not be actual conjugates) | `DIMITROV-CONSTANT.md` §2 ("a conjugation-closed version exists up to one doubled spike"); `DIMITROV-CONSTANT-CHECK.md` §3 "Ceiling" |
| Cost | `cost/SUBSCRIPTION.md` (snapshot 17:10: 1.9 M output tokens, about 5% of one weekly window); `node cost/count-tokens.js` rerun at 18:10: 2,703,174 output tokens, about 553 M in all |
| Partial cases (n = 1, regular 2n-gon with any assignment, profile paths), obstruction (Thm 5), polarization, (S_n) equivalence, Konyagin–Lev, sources read | `explore/TWO-LENGTH-PROOF.md` Verdict, Lemma 1.4, Thms 1–5, §6–§7 (one agent, not independently checked) |
| No proof of Conjecture A; no Lean | `TWO-LENGTH-PROOF.md` Verdict; `DIMITROV-CONSTANT-CHECK.md` Verdict (4) |
| Not found in print; unread Dubinin sources; no improvement since 2019 | `explore/PRIOR-ART-2.md` Verdict, Q1, Q2; `TWO-LENGTH-PROOF.md` header (Dubinin 1984, 1994 survey, Akhmedzyanova–Dubinin 1999 read; 2014 book §4.4 not read) |
| Dimitrov 2019, Annals | `explore/TARGETS-1.md` §1 (arXiv 1912.12545, Annals link) |
| Origin: first prompt; Lehmer link; path to Dimitrov | `post/ORIGIN.md` item 1; `explore/EXPLORE-1.md` §3; `explore/TARGETS-1.md`, `TARGETS-2.md` |
| Figure numbers | `post/dimitrov-figure.facts.json` (this session's run of the project's solvers) |

## Weakest claim

"Nobody we could read states it": the two sources most likely to contain Conjecture A (Dubinin's 2014 book §4.4 and his 2018 unsolved-problems chapter) are behind a login and unread, and Akhmedzyanova–Dubinin 1999 was read only with damaged text extraction. The conjecture itself could also fail for an asymmetric configuration at larger n.

## What would make it stronger

1. Someone with library access reads Dubinin 2014 §4.4 and the 2018 chapter (or asks Dubinin or Solynin directly).
2. A proof or counterexample of (S_n); and a second, independent check of the partial proofs in `explore/TWO-LENGTH-PROOF.md`.
3. The exact search for n = 4 to 6 finishing, and the check file's worst-ratio number and table filled in.
4. Refresh the cost and the weekly-window share just before posting.
