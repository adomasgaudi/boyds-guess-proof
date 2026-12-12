# POST-DRAFT-1 — LinkedIn draft (NOT POSTED)

> Status: complete draft, version 3 (2026-12-08: v2 Lean result added, semantics wording corrected, board figure fixed; v3 origin story from post/ORIGIN.md). Not posted anywhere. Shown on the progress board, page "5 · Post draft (not posted)".
> Date: 2026-12-08. Visual: `post/liar-mandelbrot.svg` (labels + raster) / `post/liar-mandelbrot.png` (raster), made by `post/liar-mandelbrot.js`.

## Why this discovery

**Chosen:** "the liar paradox is the centre of the Mandelbrot set's period-2 bulb" (EXPLORE-1 §1).
**Why over the runners-up:** it is the one a non-specialist can *see* and a mathematician can check in three lines. Its prior-art status is now known exactly, so the caveat can be precise. The runners-up are less showable or less safe: branch points with S₃ monodromy (EXPLORE-1 §2) is the most likely to be partly new, but it is an observation with no picture that stops a scroll. The winding-collapse theorem (O4 Thm 2) is the strongest proof, but it is a negative, abstract result. The Lehmer link (EXPLORE-1 §3) is a relabelling of known work (Lind; Chervonyi–Gukov–Luong 2026).

---

## The post

**The liar paradox sits at the exact centre of the Mandelbrot set's period-2 bulb.**

This started with a wrong idea. My first prompt to Claude, typos and all: "lets try to prove that godel incompleteness theorem is false by showing that godels coded mathematics is missing the looping, rotational aspect of imaginary numbers".

Claude pushed back: incompleteness is a proven theorem, and the serious version of my hunch asks what a "rotational" notion of truth gives up. I added two demands: check everything in Lean 4, and stay sceptical of proofs, including our own. That became a project run by a team of Claude agents: what happens to self-referential sentences like the liar ("This sentence is false": if it is true it is false, and if it is false it is true) when truth values live on a circle or in the complex plane instead of being just true/false?

Where it led. The Gödel side is a clear no: the Gödel sentence never mentions truth, so changing what truth values are cannot touch it. Most of the circle results turned out to be known work in new words. But following the "imaginary numbers" thread off the circle and into the complex plane turned up one thing worth showing:

Give the liar a degree of truth x between 0 and 1, and read "and" as multiplication (product fuzzy logic, so "A and A" has value x², not x). Let σ say "it is not the case that (c and σ is true and σ is true)", where the constant c has value p. Revising σ's value step by step gives x ↦ 1 − p·x². Substitute z = −p·x and this becomes z ↦ z² + c with c = −p, the map that defines the Mandelbrot set.

So the values p from 0 to 1 are the real segment c from 0 to −1 of the Mandelbrot set, and the story of the liar can be read straight off it:
→ For p below ¾ there is one stable, consistent "degree of truth".
→ At p = ¾ (c = −¾, where the main cardioid meets the period-2 bulb) that value loses stability and the sentence starts to flip.
→ At p = 1, the classical liar, the flip true → false → true is the cycle {0, −1} of z² − 1: the superattracting centre of the period-2 bulb, the most stable kind of cycle there is. Its unstable "consistent" value is 1/φ ≈ 0.618.
→ The truth-teller ("σ is true and σ is true") is z ↦ z², and its Julia set is exactly the unit circle, the circle of truth values the project started from.

What is checked, and how:
• Machine-checked in Lean 4 with Mathlib (no sorry; one file, ProductLiar.lean): the change of variables, and, for every p from 0 to 1 and every starting value from 0 to 1, where the revision goes. For p ≤ ¾ it converges to the one consistent value. For ¾ < p ≤ 1 it ends in a 2-cycle, unless it starts exactly on the consistent value. At p = 1 that cycle is 0, 1, 0, 1, …: false, true, false, true; which phase you land in depends only on whether you start below or above 1/φ.
• Proved on paper: that the p = 1 cycle is superattracting (its derivative is 0), and that the truth-teller is z ↦ z².
• Computed: 200 starting values × 13 values of p, no disagreement with the theorems. Bisection puts the next doubling at p ≈ 1.2496 (theory 1.25), where values have left [0, 1]. For z ↦ z², 20,000 random starting points: 10,022 fall to 0 ("false"), 9,978 escape, none stay off the circle.

The honest caveat: this is not new mathematics. Our own prior-art check found that the p = 1 map is, after flipping x to 1 − x, exactly Patrick Grim's "Emphatic Liar" (1993), golden-ratio point included (he credits Hellerstein). Mar & Grim drew escape-time fractals of paradoxes in 1991, and everything about z² + c is textbook. What we did not find written down is the arrangement: the doubled-liar family as the real slice of the Mandelbrot set, and the circle as the truth-teller's Julia set. Our search was not exhaustive, and Grim's 1998 book was not read. And the picture comes from a modelling choice, not from the liar itself: if "A and A" means just "A" (ordinary probability, or min/max fuzzy logic), the doubled liar is the plain liar again, and there is no Mandelbrot set.

Why it matters to me: the idea I started with was wrong, and taking it seriously, with a machine checking the steps, still led somewhere worth showing. A paradox stops looking like a dead end and starts looking like dynamics; the classical liar is the most stable oscillation in its family.

Total cost of the project so far: [COST: to fill in]

---

## Visual (below the text)

`post/liar-mandelbrot.svg`: top, the Mandelbrot set with the liar segment c ∈ [−1, 0] in vermillion and squares at c = 0, −¾, −1; insets, the filled Julia sets of z² − 1 (liar 2-cycle marked) and z² (unit circle); bottom, the attractor of z ↦ z² + c on the same c axis, with p ∈ [0, 1] shaded. Date stamp 2026-12-08; counters: 1,110,150,175 iterations · 1,728,000 orbit points (from `post/liar-mandelbrot.facts.json`).

## Sources for every claim

| Claim | Where |
|---|---|
| Conjugacy, p = ¾ threshold, superattracting 2-cycle, 1/φ, truth-teller z², 20,000-seed count, bisection values | `explore/EXPLORE-1.md` §1; `explore/quadratic.js` |
| Grim 1993 Emphatic Liar = same system; Hellerstein credit; Mar & Grim 1991 escape-time fractals; "not found" items; 1998 book unread | `explore/PRIOR-ART-1.md` Direction 1; FINDINGS F136–F138 |
| "Most of what we found so far is negative" | `HANDOFF.md` §1 (G1 draft NO); `math/O4.md` verdict; FINDINGS F037, F090, F115 |
| Lean theorems conj, two_step, boolean_cycle, even_converge, below_threshold, above_threshold, classical_liar_low/high; semantics is a choice (ŁΠ product, not probability) | `lean/GodelMonodromy/ProductLiar.lean`; `explore/MANDELBROT-LIAR.md` Verdict (build exit 0 reported by the orchestrator, not rerun here) |
| Origin story, first prompt quoted verbatim | `post/ORIGIN.md` items 1–4 |
| "The Gödel sentence never mentions truth" | FINDINGS F001; `math/CORE.md` §1.1 |

## Weakest claim

"What we did not find written down is the arrangement…": it rests on a non-exhaustive web search, and the likeliest source (Grim, Mar & St Denis, *The Philosophical Computer*, 1998, chapter "The Chaotic and Logistic Liars") was not read.

## What would make it stronger

1. Read the 1998 book chapter; drop or keep the "not found written down" sentence accordingly.
2. Run ProductLiar.lean through the verification standard (statement frozen by someone else, second kernel).
3. A real expert's caveat, asked for and quoted with permission, instead of only our own.
4. Fill in the cost (and, if wanted, agent hours) from real records.
5. Swap the headline when a newer result beats it: the in-range branch point ("truth dies at a branch point", a = 8/9) is the best candidate if it gets a clean characterisation.
