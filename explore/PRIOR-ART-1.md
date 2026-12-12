# PRIOR-ART-1: are the three EXPLORE-1 directions already known?

> 2026-12-08 · novelty check for `explore/EXPLORE-1.md` §1–§3. Only this file (and new rows in `FINDINGS.md`) were written.
> Method: web search, then full-text reads where a text layer was available (Grim 1993 and Mar & Grim 1991 were read via `pdftotext` from the author-hosted PDFs). Every literature claim below carries a link. Where a source could not be read, this says so.
> **Limits.** I did not read *The Philosophical Computer* (1998) itself (no full text found). Its table of contents includes a chapter titled "The Chaotic and Logistic Liars" (from search snippets only, not verified). Search is not exhaustive. Absence of a hit is weak evidence.

## Verdicts at a glance

| # | Direction | Verdict | Confidence |
|---|---|---|---|
| 1 | Product-semantics liar = z² + c; liar = basilica centre; truth-teller's Julia set = circle | **Known in other words (core); the dictionary framing is partly new but thin** | high on "known", medium on what remains |
| 2 | Branch points and Galois monodromy of self-referential fixed-point equations | **Partly new** (as a statement about paradoxes); the mathematics is classical | medium |
| 3 | Spectral dictionary; revision entropy = log Mahler measure; least chaotic paradox = Lehmer | **Known in other words** (all mathematics); only the relabelling is new | high |

---

## Direction 1: the liar in the Mandelbrot set

### What is already published

1. **The exact p = 1 map is Grim's "Emphatic Liar" (1993).** Grim, *Self-reference and chaos in fuzzy logic*, IEEE Trans. Fuzzy Systems 1(4):237–253 (1993), [pgrim.org PDF](https://pgrim.org/articles/self-referenceandchaosinfuzzylogic.pdf), §III. The sentence "This sentence is very false" (with "very" modelled as squaring) has revision x ↦ (1 − x)². Grim states it converges to the classical 0/1 liar oscillation from every seed except one repeller, (3 − √5)/2. A footnote credits Hellerstein (*Isle of Paradox*, 1992; not read) for the golden-ratio connection: the repeller is 1 − 1/φ.
   - The EXPLORE-1 doubled liar at p = 1 is x ↦ 1 − x². Under y = 1 − x, Grim's map (1 − x)² becomes y ↦ 1 − y². **They are the same dynamical system.** EXPLORE-1's "fixed point 1/φ" is Grim's repeller (3 − √5)/2 = 1 − 1/φ in the flipped coordinate. So "the Boolean liar oscillation is the attracting 2-cycle of a quadratic map, with an unstable golden-ratio fixed point" is **published, 1993**. The only differences are the reading of the square ("very" in Grim, independent copies in EXPLORE-1) and the coordinate.
   - The same paper's "Modest Liar" (x ↦ √(1 − x), "fairly") is Hellerstein's "Golden Liar", with attractor 1/φ (same footnote).
2. **Grim 1993 also has an explicit logistic-map liar.** §V: the "Fuzzy Logistic" sentence ("It is very false that this sentence is true if it is false"). Grim writes that its revision "is an inverted form of the logistic or quadratic equation" and credits Hellerstein's private correspondence. He also notes that one more negation gives the logistic map without inversion. *Same PDF, §V and its footnotes.*
3. **Escape-time pictures of paradox, explicitly compared with Julia/Mandelbrot sets.** Mar & Grim, *Pattern and chaos: new images in the semantics of paradox*, Noûs 25(5):659–693 (1991), [pgrim.org PDF](https://pgrim.org/articles/patternandchaos.pdf), last section. They draw escape-time diagrams of fuzzy Dualist systems on the plane (x, y). Grim 1993 (§VI) says the method "should be familiar from standard graphing of the Julia and Mandelbrot sets". In both papers the plane is a pair of *real* truth values (two sentences), not a complex truth value or a parameter plane. Mar & Grim also have a parameter-dependent sentence: the Curry variant with a free value P, giving x ↦ 1 − |max{1 − x, P} − x| (§5). That is piecewise-linear, not quadratic.
4. **The complex-dynamics facts are textbook.**
   - The Julia set of z² is the unit circle: [Wikipedia, Julia set](https://en.wikipedia.org/wiki/Julia_set) ("For f(z)=z2 the Julia set is the unit circle").
   - The period-2 component of M is the disk of radius 1/4 centred at −1, attached to the cardioid at c = −3/4: [Wikipedia, Mandelbrot set](https://en.wikipedia.org/wiki/Mandelbrot_set). The same page says the real logistic family corresponds one-to-one with the real points of M. So "liar oscillation is born at p = ¾ (c = −¾)" and "p = 1 is the centre c = −1 of the period-2 bulb" are standard facts about z² + c.
   - "The Julia set of z² − 1 is called the basilica" could **not** be verified from a fetched source (the Wikipedia "Basilica (fractal)" page returned 404). The superattracting cycle 0 → −1 → 0 is a one-line computation.
   - The restriction of z² to the circle is the doubling map, which is the standard example. Grim 1993 already gives the Chaotic Liar as the tent map x ↦ 1 − |2x − 1| (§V), the doubling map's interval cousin.
5. **Product conjunction for self-referential sentences is in print.** Vezerides & Kehagias, *The Liar and Related Paradoxes: Fuzzy Truth Value Assignment for Collections of Self-Referential Sentences*, [arXiv cs/0309046](https://arxiv.org/abs/cs/0309046) (2003). Their Table 1 (§3.1) lists the "Algebraic" connectives (x∧y = xy, ¬x = 1 − x). A subagent read only the first ~40k characters verbatim; the claim that their appendix examples use the product and reach x₁ = x₁³ comes from a machine summary and is **not verified**. They solve for consistent values (root finding) and cite Grim's dynamics, but per the summary they have no bifurcation, Mandelbrot or Galois material.

### What does not seem to be published

- A **one-parameter liar family** (biased coin p) whose revision is exactly the real quadratic family, so that p ∈ [0,1] is the segment c ∈ [−1, 0] of M. Searches for liar/self-reference together with Mandelbrot, Julia or z² + c found nothing ([search notes](#search-log)). Grim has the endpoint p = 1 and the logistic map at its chaotic parameter, but not the family.
- The reading "**the truth-teller's Julia set is the circle**", i.e. that the project's circle of truth values is selected as the Julia set of the product truth-teller.
- The **"independent copies / no idempotence"** justification for the square, as opposed to Grim's "very = squaring" hedge.

### Strict assessment

A mathematician will see "liar = z² − 1" as the standard fact that the real quadratic family is the real slice of M, applied to a map Grim already wrote down in 1993. The golden-ratio fixed point and the "converges to the 0/1 oscillation" behaviour are Grim's (and Hellerstein's). The new content is a parametrisation and a slogan. It is a legitimate *observation*, not a result. Any post must cite Grim 1993 (Emphatic Liar, Fuzzy Logistic) and Mar & Grim 1991, and must not say "first to connect the liar to the logistic map / fractals".

**Verdict: known in other words.** The p-family / Mandelbrot-slice framing and the "circle = Julia set of the truth-teller" remark are apparently unpublished but mathematically trivial. Confidence: high that the core is known; medium that nobody has written the p-family down (the 1998 book, chapter "The Chaotic and Logistic Liars", was not read and is the main remaining risk).

---

## Direction 2: branch points and Galois monodromy in the modulus direction

### What is already published

1. **Monodromy = Galois group** for roots of a polynomial depending on a parameter is classical. Harris, *Galois groups of enumerative problems*, Duke Math. J. 46 (1979), reported via the survey by Sottile & Yahl, *Galois groups in enumerative geometry and applications*, [arXiv 2108.07905](https://arxiv.org/abs/2108.07905): "Galois equals monodromy" is "a celebrated theorem of Harris", and it goes back to Hermite. (Harris's paper itself not read.) That a generic cubic has group S₃ needs no citation.
2. **Fixed points colliding and disappearing as a parameter moves** is the saddle-node (fold) bifurcation: [Wikipedia, Saddle-node bifurcation](https://en.wikipedia.org/wiki/Saddle-node_bifurcation) ("two fixed points of a dynamical system collide and annihilate each other"). Over ℂ the pair continues as a complex-conjugate pair, which is the discriminant branch point EXPLORE-1 found at a = 8/9.
3. **Solving fuzzy self-referential systems as polynomial / nonlinear equations** is in Vezerides & Kehagias 2003 ([arXiv cs/0309046](https://arxiv.org/abs/cs/0309046)), with root-finding algorithms. Per the (machine) summary, they report complex eigenvalues only for their iteration's linearisation, not complex truth values, branch points or Galois groups.
4. **Complex values as the liar's "value"** go back to Spencer-Brown and Kauffman (LITMAP C1, C4, C5: the liar as i, with x = −1/x). These are static imaginary values for the plain liar, not branch points in a parameter.

### What does not seem to be published

Searches combining self-reference / liar / fuzzy or probabilistic truth with Galois group, monodromy or branch point returned nothing relevant ([search notes](#search-log)). Not found:
- the statement that, under independent-copy semantics, the **consistent truth values of a parameterised paradox form a branched cover of parameter space** whose monodromy is the Galois group of the fixed-point equation (S₃ for the tripled liar);
- the contrast with the circle semantics (unbranched, abelian; COVER Lemma 2.1);
- an **in-range** branch point (biased-majority truth-teller, a = 8/9) where the stable consistent value is lost to a complex pair ("truth dies at a branch point").

### Strict assessment

Every mathematical step is textbook: the discriminant, a fold bifurcation, Galois = monodromy. What is new is applying it to self-referential truth, plus the contrast with the circle's abelian, unbranched covers. That contrast is the most project-specific part. A mathematician will find "a cubic has S₃ monodromy" unremarkable. The interesting open item is EXPLORE-1's own question: *which formulas have branch points inside the probability range?* If that gets a clean characterisation it would be a genuine (small) result. As it stands it is an observation.

**Verdict: partly new.** Application and framing are apparently unpublished; the mathematics is classical. Confidence: medium (logic-side search was thin; the 1998 book was not read).

---

## Direction 3: spectral dictionary and Lehmer's problem

### What is already published

1. **Entropy of a toral automorphism = log Mahler measure.** Lind & Schmidt, *Mahler's work and algebraic dynamical systems*, [arXiv 1803.05862](https://arxiv.org/abs/1803.05862) (for the *Mahler Selecta*, Documenta Math.), §4, Example 4.2: the formula h(A) = Σ_{|λ|>1} log|λ| "was established by Sinai in 1959". Lind "observed this around 1970", that "entropy equals the logarithmic Mahler measure". Yuzvinskii's general formula is Thm 4.4.
2. **Periodic-point count.** Same source, §5: the number of points of period n is "well-known to be |det(Aⁿ − I)|" (shown for the 2×2 Fibonacci matrix [[0,1],[1,1]], i.e. EXPLORE-1's "Fibonacci liar").
3. **Lehmer ⟺ small entropy.** Same source, §4: "this question is equivalent to asking whether there are toral automorphisms of arbitrarily small positive entropy", attributed to Lind's infinite-torus paper (bibliographic details not read). See also Lind, *Lehmer's problem for compact abelian groups*, Proc. AMS 133(5):1411–1416 (2005), [arXiv math/0303279](https://arxiv.org/abs/math/0303279), and Everest & Ward, *Heights of Polynomials and Entropy in Algebraic Dynamics* (Springer 1999; cited there, not read).
4. **Kronecker (zero entropy ⟺ cyclotomic)**, the Lehmer value 1.17628… and Smyth's bound 1.3247 for non-reciprocal polynomials: [Wikipedia, Lehmer's conjecture](https://en.wikipedia.org/wiki/Lehmer%27s_conjecture). The Kronecker 1857 attribution is from Chervonyi, Gukov & Luong (below), §1.
5. **The "least chaotic" phrasing is already current.** Chervonyi, Gukov & Luong, *Breaking the high-degree barrier in Lehmer's problem with a human-AI discovery loop*, [arXiv 2610.30277](https://arxiv.org/abs/2610.30277) (Oct 2026), §1: "Lehmer's conjecture asserts that chaos is quantised". A toral map is "either not chaotic at all, or has entropy at least a universal constant", conjecturally attained in dimension 10. This is EXPLORE-1 §3 item 5 almost word for word, minus the word "paradox". (Keyword scan for paradox/logic/liar covered only the first ~40k characters verbatim.)
6. **Affine maps x ↦ Kx + c** have the same periodic-point counts and entropy as x ↦ Kx when I − Kᵖ is invertible (translation by c does not change the count). This is standard but I found no source stating it in one line; it should be proved in the write-up, not cited.
7. **Logic side.** Chaotic self-referential sentences with explicit chaos definitions (Devaney) are in Mar & Grim 1991 and Grim 1993 (links above). Grim's Chaotic Liar is the tent map, entropy log 2 (entropy is not computed there). Their systems are piecewise-linear on [0,1]ⁿ with absolute values, not toral endomorphisms. No paper found computes entropy of revision or mentions Mahler or Lehmer for paradoxes ([search notes](#search-log)).

### Strict assessment

Items 1–4 of the dictionary are textbook algebraic dynamics. Item 5 is how Lehmer's problem is *currently advertised* (a widely read Oct 2026 DeepMind/Caltech paper). The only new step is the translation "integer-affine circle-valued self-reference = toral endomorphism", which follows directly from CORE Obs 1.2 (every T-formula is integer-affine). A mathematician will read "the least chaotic paradox is Lehmer's problem" as a renaming. It is fine as a hook *if* stated as "this is Lind's theorem, read through a logic lens". It is wrong if presented as a discovery.

**Verdict: known in other words.** Confidence: high.

---

## What this means for a LinkedIn post

- Do **not** claim novelty for: liar ↔ quadratic/logistic map, golden-ratio fixed points, fractal images of paradox (Grim, Mar, Hellerstein, St Denis 1991–1998), or entropy = Mahler, or Lehmer ↔ minimal chaos (Sinai, Lind, Chervonyi–Gukov–Luong 2026).
- Defensible framing: *"Known pieces, new arrangement"*. Grim's 1993 Emphatic Liar is the centre of the Mandelbrot set's period-2 bulb. The circle of truth values is the Julia set of the product truth-teller. Branch points (not the circle) carry non-abelian monodromy. Each needs its citation attached.
- The one place a genuine small result could come from is Direction 2's open question (characterise formulas with in-range branch points). That is unproved.

## Search log

Queries run on 2026-12-08 (WebSearch; full text read where noted). Results with no relevant hit are listed so the absence claims can be checked.
- liar paradox Mandelbrot set fuzzy logic complex truth values Grim → Grim 1993, Kehagias–Vezerides; no Mandelbrot link.
- "liar" paradox "quadratic map" OR "logistic map" self-reference product t-norm revision → Grim 1993 (logistic); nothing on product t-norm families.
- self-referential sentence truth value "Mandelbrot set" OR "Julia set" paradox complex plane → nothing formal.
- self-referential sentences polynomial fixed point equations "Galois group" OR monodromy OR "branch point" fuzzy OR probabilistic truth values liar → nothing.
- paradox OR self-reference OR liar "Lehmer's conjecture" OR "Mahler measure" entropy → only Lehmer/dynamics sources; nothing on paradox.
- probabilistic truth self-reference independence liar iterated map chaos bifurcation … Leitgeb / Campbell-Moore → nothing relevant.
- Hellerstein "Golden Liar" → nothing beyond Grim's footnote.
- Full texts read: Grim 1993 (pgrim.org PDF, text layer), Mar & Grim 1991 (pgrim.org PDF, JSTOR scan with text layer), Lind & Schmidt 2018 (arXiv HTML), Lind 2005 (arXiv HTML), Chervonyi–Gukov–Luong 2026 (§1 verbatim, rest machine-summarised), Vezerides–Kehagias 2003 (first ~40k characters verbatim, rest machine-summarised).
- Could not read: philarchive copies (HTTP 403); *The Philosophical Computer* (1998) text; Hellerstein 1992; Harris 1979; Everest & Ward 1999.
