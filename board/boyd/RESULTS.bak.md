# Gödel × Monodromy: results

As of 9 Dec 2026, from the files on disk. Results only.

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
Open: Conjecture A (constant 0.2228 from the hedgehog alone) and Dubinin's Exercise 4.4(7). Two proof attempts failed.

## Show off

1. **Theorem J, checked in Lean.** It is a new inequality in potential theory with a machine-checked proof, which is rare for a fresh result. Link: `lean/THEOREM-J-LEG.md`, deck *Theorem J, simply*, https://claude.ai/artifact/BQSUc6fDTo1PM2AeeGtqaU
2. **A Lean check of He Qijun's Nov 2026 preprint.** It machine-verifies half of the newly doubled Schinzel–Zassenhaus constant, a recent and checkable claim. Link: `lean/HE-LEG.md`
3. **Reciprocal bound 0.3794 and Theorem K.** It is a concrete number that improves the best public bound by an independent route, with a growth law in κ. It needs a specialist's look before posting. Link: `explore/KAPPA-BOUND.md`
4. **The liar in the Mandelbrot set.** It is a known fact, but it is in Lean and explains well. Link: deck https://claude.ai/artifact/4HGVJrApRp8up4vDSGpw6K

Before posting anything: a specialist (Dubinin, Pritsker or Dimitrov) should read Theorem J. Finishing the Lean assembly (row 7) would give the strongest single claim: the doubled constant, machine-checked end to end.
