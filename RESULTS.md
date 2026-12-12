# Gödel × Monodromy: results

As of 9 Dec 2026, from the files on disk; Boyd section added 10 Dec 2026, 08:50 Vilnius, updated 09:45 (effective Theorem F, m(37), AI referee). Results only.

**Labels.** Novelty: *ours, new* (prior-art search done, nothing found) · *ours, novelty unchecked* · *ours, beaten* (a newer outside result is better) · *known* (our wording of known work). Checking: *Lean* (compiled, no `sorry`, standard axioms only) · *AI-refereed* (proof checked by AI agents only) · *computed*. **No human mathematician has checked any of this.**

## Theorems

| # | Result | Novelty | Checking | Source |
|---|---|---|---|---|
| 1 | **Theorem J**: a multi-length form of Dubinin's hedgehog capacity inequality (refines fedja's Jensen-formula proof): 2π·log(λ/(λ−1)) ≤ (1/n)·Σₖ m(Mₖ/λ), where m(ρ) = ∫₀^ρ (2/s)·arcsin s ds | ours, new: not in the literature searched, nor in either Nov 2026 preprint; some Dubinin pages unread | **Lean**: `theorem_J`, comparator PASS. The same session wrote the statement and the proof | `explore/SN-ATTEMPT.md` §3; `lean/THEOREM-J-LEG.md` |
| 2 | **Reciprocal Schinzel–Zassenhaus bound**: n·log house(α) ≥ **0.3794** for every reciprocal non-cyclotomic algebraic integer α (Dimitrov 2019: 0.1733) | ours, new, but only about 2% above shou's unrefereed 0.3723 (Nov 2026), by an unrelated method | proved given Theorem J; AI-refereed; certificates recomputed | `explore/KAPPA-BOUND.md` §3 |
| 3 | **Theorem K**: if only a share κ of the conjugates leave the unit circle, the bound grows like ¼·log(1/κ), e.g. 0.629 at κ = 0.1 and 1.170 at κ = 0.01 | ours, new (web search only; zbMATH and MathSciNet not reached) | proved given Theorem J; numerical checks; no AI referee | `explore/KAPPA-BOUND.md` §2–3 |
| 4 | The **two-length Dubinin inequality**, sharp at equal lengths (a corollary of Theorem J) | ours, new | AI-refereed with Theorem J | `explore/SN-ATTEMPT.md` §3.3 |
| 5 | Hedgehog **log capacity is convex** in the logs of the spike lengths | ours, new (a specialist may know it) | AI-refereed | `explore/PROVABLE-GAIN.md` Thm 2.2 |
| 6 | **He Qijun's product inequality** and the non-reciprocal bound house(α) ≥ 2^{1/(2n)} (that is 0.3466) | not ours (He, Nov 2026, unrefereed) | **Lean**: our machine check, 618 lines, no `sorry`, comparator PASS | `lean/HE-LEG.md` |
| 7 | **Doubled Dimitrov constant** (log 2)/2 for all α, assembled from 2 and 6 | known: the same theorem is in He + shou (Nov 2026); ours is a second route | proved on paper (2 + 6, AI-refereed); **not proved in Lean**: statement frozen, assembly stopped part-way (44 of 76 ported files build) | `lean/ASSEMBLY.md`; FINDINGS F371 |
| 8 | **Mandelbrot liar**: the doubled liar with probabilities is z² + c; the classical liar sits at the centre of the period-2 bulb | known (Grim 1993, in other words) | **Lean** (`ProductLiar.lean`) | `explore/MANDELBROT-LIAR.md` |
| 9 | **No truth-value scheme escapes incompleteness** (circle-valued truth included) | known (Kleene/Post restatement) | proved on paper | `math/CORE.md` Thm 6.1 |
| 10 | Sharp **Lipschitz threshold** for expanding quantifiers with no ω-model | ours, novelty unchecked | proved on paper | `math/O4.md` §6 |

Beaten by the Nov 2026 preprints: our all-α constants 0.2114 and 0.2812, and the second-route 0.329.
Open: Conjecture A (constant 0.2228 from the hedgehog alone) and Dubinin's Exercise 4.4(7). Two proof attempts failed. A third attempt on Conjecture A began on the night of 9–10 Dec and was stopped when you redirected the night to Boyd's guess (below); no result file from it is in `explore/`.

## Boyd's guess, night of 9–10 Dec 2026 (overnight goal: "try to prove Boyd's guess")

Boyd's guess: n·log house(α) ≥ (3/2)·log θ₀ = **0.4218** for every non-cyclotomic algebraic integer α of degree n (θ₀ = 1.3247, the smallest Pisot number); x³ + x² − 1 attains it. **Not proved.** The best constant for all α is still (log 2)/2 = 0.3466 (row 7). Labels as above; *computed* here means an exhaustive search with floating-point pruning (generous margins, not interval arithmetic), exact factorisation and certified root enclosures.

| # | Result | Novelty | Checking | Source |
|---|---|---|---|---|
| B1 | **Boyd's bound verified by computer for every degree n ≤ 40** (literature: n ≤ 28, Rhin–Wu 2007) | ours, novelty unchecked (Rhin–Wu read only through Stankov's reprint; no later extension found) | computed; brute-force cross-checks for n ≤ 6; all 28 Rhin–Wu minima reproduced; AI referee found a gap in the degree-37–39 runs and re-ran the missed subtrees (restored), and its own rigorous search to n ≤ 13 agrees | `explore/BOYD-VERIFY.md` §3; `explore/BOYD-REFEREE.md` |
| B2 | **New exact smallest houses m(29)–m(37) and m(39)**; surprise: **m(31) = 2^{1/31} and m(37) = 2^{1/37}, attained only by x³¹ ∓ 2 and x³⁷ ∓ 2**, the first degrees where no unit beats xⁿ − 2 (answers a question in Stankov 2018) | ours, novelty unchecked (Rhin–Wu 2007, Wu 2010 not read first-hand) | computed; AI referee checked the degree-31 run is complete but did not re-search it | `explore/BOYD-VERIFY.md` §4 |
| B3 | **Theorem F**: for each fixed number j of conjugates inside the unit circle, non-reciprocal α satisfy Boyd's bound once the degree is large enough (liminf n·log house ≥ ½·log 3 = 0.5493); **made effective** the same morning: N(1) = 967, N(2) = 9 353, so with two conjugates inside only 41 ≤ n ≤ 9 352 is open | ours, novelty unchecked (one web search; may be folklore) | proved on paper; AI referee: no error in the non-effective proof; the effective version (computer-assisted certificates) is not yet refereed | `explore/BOYD-S-J2.md` §3; `explore/BOYD-F-EFFECTIVE.md` |
| B4 | Boyd's bound for non-reciprocal α with **at most 2/3 of the conjugates outside** the unit circle (one line from Smyth), and with **at most one conjugate inside** (via the Pisot classification); hence for every α of degree ≤ 6 | first part: known in spirit; second part: ours, novelty unchecked | proved on paper; AI referee: correct (second part given the classification, cited second-hand) | `explore/BOYD-REDUCTION.md` §2–3 |
| B5 | **Smyth classes**: Smyth's method rebuilt; if the first non-zero coefficient of P/P* has size ≥ 2, n·log house ≥ 0.4812; in class S2 (b ∈ {−1, 2}) n·log house ≥ **0.3822**, above He's 0.3466, for every k | ours, novelty unchecked (Smyth 1971 not reached) | proved on paper + exact-arithmetic check; AI referee re-derived the constants: correct | `explore/BOYD-S-SMYTH.md` §2–3 |
| B6 | Limits (negative): He's method cannot pass 0.3466 (explicit configuration; He's inequality is 43% loose at the extremal cubic); no argument using finitely many Taylor coefficients of P/P* can prove Conjecture S | ours | argument + computation; AI referee: correct | `explore/BOYD-HE-PUSH.md`; `explore/BOYD-S-SMYTH.md` §5 |

Left open after tonight: non-reciprocal units with 2 ≤ j < n/3 conjugates inside the circle (outside the S1/S2 classes and below the M-threshold), and reciprocal α of degree ≥ 36 with conjugates on the circle, 0.3518 < κ < ½ and M < 1.2348 (`explore/BOYD-REDUCTION.md` §6). The AI referee (`explore/BOYD-REFEREE.md`) found no wrong proof; the computer check still rests on floating-point pruning with margins, not interval arithmetic. Nothing here is in Lean. **No human mathematician has checked any of it.**

## Show off

1. **Theorem J, checked in Lean.** It is a new inequality in potential theory with a machine-checked proof, which is rare for a fresh result. Link: `lean/THEOREM-J-LEG.md`, deck *Theorem J, simply*, https://claude.ai/artifact/BQSUc6fDTo1PM2AeeGtqaU
2. **A Lean check of He Qijun's Nov 2026 preprint.** It machine-verifies half of the newly doubled Schinzel–Zassenhaus constant, a recent and checkable claim. Link: `lean/HE-LEG.md`
3. **Reciprocal bound 0.3794 and Theorem K.** It is a concrete number that improves the best public bound by an independent route, with a growth law in κ. It needs a specialist's look before posting. Link: `explore/KAPPA-BOUND.md`
4. **The liar in the Mandelbrot set.** It is a known fact, but it is in Lean and explains well. Link: deck https://claude.ai/artifact/4HGVJrApRp8up4vDSGpw6K

Before posting anything: a specialist (Dubinin, Pritsker or Dimitrov) should read Theorem J. Finishing the Lean assembly (row 7) would give the strongest single claim: the doubled constant, machine-checked end to end.
