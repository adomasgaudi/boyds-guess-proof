# Did we prove what Boyd asked?

[Watch the film](boyd-evidence.mp4) · [English captions](boyd-evidence.vtt) · [Check records](../lean/evidence/README.md)

**The local theorem covers the reciprocal part of Boyd’s proposed sharp bound.** The full conjecture has unresolved cases. The project claims neither Boyd’s endorsement nor priority for this result.

## Check the attribution

In [David W. Boyd’s 1985 paper](https://doi.org/10.2307/2008062), find (SZ) on p. 243. Schinzel and Zassenhaus ask for a positive constant. The following paragraph explicitly asks for the best one and proposes its value. On [p. 245](https://electronicsandbooks.com/edt/manual/Magazine/M/Mathematics%20of%20Computation/1960-2002/pdf/1985_v045_n171/2008062.pdf#page=3), Boyd returns to that value below Table 2. That table treats reciprocal numbers. Its first row gives the coefficients 1, −3, 1. The film retypesets its first three rows. Boyd’s other conjectures on p. 244 concern which polynomials minimize the house.

The film counts **three later accounts**, one per author group or set of notes. This is a sample of explicit attributions, not a census of citations.

- [Dragan Stankov, p. 1](https://arxiv.org/pdf/1806.06424#page=1), immediately after Conjecture 1.1, attributes the constant to Boyd.
- [V. Flammang and P. Voutier, §1.3, p. 3](https://arxiv.org/pdf/2108.03393#page=3) identify Boyd’s constant and the example behind it.
- [Utrecht lecture notes, printed p. 59](https://webspace.science.uu.nl/~koyma001/DA/dio3.pdf#page=21) attribute the logarithmic minimum for algebraic units to Boyd. Nonunits already satisfy the bound since the product of root moduli is at least 2.

## Compare the claims

Write R for the farthest root’s distance from zero, d for the degree and θ for the real root greater than 1 of θ³ = θ + 1. Boyd proposed c = (3/2) log θ ≈ 0.421799 in R ≥ 1 + c/d. Across **all degrees and all eligible numbers**, this is equivalent to d log R ≥ c, hence Rᵈ ≥ θ^(3/2).

For the forward implication, take an nth root β of α. It solves the monic integer equation P(xⁿ) = 0, where P is the minimal polynomial of α. Its degree is at most nd. It is nonzero and cannot be a root of unity. Every conjugate of β raised to n is a root of P. Applying the proposed universal inequality to β gives R(α) ≥ (1 + c/(nd))ⁿ. Let n tend to infinity. The converse follows from exp(x) ≥ 1 + x. Only then restrict the power bound to reciprocal numbers, since taking nth roots can lose reciprocity. This is a comparison of questions, with no assumption that the conjecture is true.

[Dimitrov, Theorem 1](https://arxiv.org/pdf/1912.12545#page=1) gives log(2)/4 ≈ 0.1733 on this scale. [Pritsker, Theorem 1](https://arxiv.org/pdf/2101.06710#page=3) gives about 0.4407 for reciprocal numbers with no conjugate on the unit circle. The example x⁴ − x³ − x² − x + 1 has two roots on that circle. Dividing by x² and setting t = x + 1/x gives t² − t − 3 = 0, with one value between −2 and 2 and the other above 2. These comparisons establish the scope of those papers. They cannot rule out every earlier proof.

## Check the checks

[Local evidence](../lean/evidence/README.md) · 18 December 2026, Vilnius time

- **14:25:57** — The comparison question was frozen. This was a local check, without blind preregistration.
- **14:40:13** — The first structural comparison failed. Different implicit arguments supplied the domain property for complex roots. Only the connecting code changed.
- **14:55:31** — The comparison passed with the same question and rules. The combined check passed at **15:04:01**. The reciprocal proof used only `propext`, `Classical.choice` and `Quot.sound`.
- **15:15:11** — Lean accepted a deliberately narrower proof with one extra hypothesis, `(hd : 4 ≤ P.natDegree)`. At **15:17:31** the same comparison rejected the mismatch. Degree two had disappeared from the promise.

Lean checks a resolved formal statement in a particular environment. The two-way equivalence check and the structural comparison test that statement against alternative definitions and a saved question. They cannot decide what an author meant by English prose. The evidence for that comes from the papers. A clean sandbox build and multiple-kernel verification remain unchecked for the reciprocal result.

## Narration


### 00:00 · Two promises

Here are two promises. Which one would you accept? On the left, Boyd's bound holds for every eligible reciprocal polynomial. On the right, exactly the same promise, starting at degree 4. Try this example. The coefficients read the same in both directions. The highest power is 2. So which promise covers it? Only the first. The second could be perfectly true and still skip it. Why pick this particular example?

### 00:27 · Boyd’s first row

Because it's the first entry in David Boyd's own table. In 1985, Boyd listed minimum houses for reciprocal numbers. Read across that first row. Degree 2. Then, at the end, 1, −3, 1. Those are the coefficients we just used. The house is simply the distance from zero to the farthest root. Boyd wanted to know how small that distance could get.

### 00:50 · The proposed constant

So we have the subject. Where does the precise target come from? Two pages earlier, Boyd records a question from Schinzel and Zassenhaus. They asked whether some positive constant would work in every degree. Look at the very next paragraph. One word tells us what Boyd added. He asks for the best constant, and proposes a specific value. Just below the table we started with, he gives that value again. This is different from asking which polynomial wins at each degree.

### 01:19 · Later readers

Did other mathematicians read it this way? Here’s Dragan Stankov in 2018. He names Boyd and gives the number. Flammang and Voutier do the same in 2021. Utrecht lecture notes express the same target as a minimum, for algebraic units. Three separate accounts. Each credits Boyd.

### 01:37 · Earlier results

But what if someone had already proved it? Dimitrov proved that a positive constant works. His general theorem guarantees a smaller number. Then there's this paper by Igor Pritsker. His abstract says he confirms a conjecture of Boyd. Read the first theorem. What's the condition right here? None of the roots can sit on the unit circle. For those reciprocal cases, his result actually beats Boyd's number. But look at this example. Two roots sit exactly on the circle. That theorem doesn't cover them. Does ours?

### 02:09 · Assumptions

To find out, we need to see what the computer checked. First, what did the proof take for granted? Lean lets you leave a gap while you're working. If a proof relies on that shortcut, it leaves a trace. The local check followed the proof's dependencies back to three allowed axioms. The shortcut wasn't among them.

### 02:28 · Definitions

Second, do the words in the question mean what we think they mean? Take the word house. Our example has two roots. Measuring the nearer one would give a completely different answer. The definition takes the largest distance. Here it’s about 2.62. Lean also checked a second formulation that starts with an algebraic integer. The audit proves both directions without using the bound as a premise.

### 02:51 · The exact theorem

Third, did the proof answer the exact question we wrote down? A separate program compared the saved question with the proof's conclusion. It even checked definitions behind the names. And the first comparison failed. The same words hid two different ways of supplying a detail about complex numbers. We changed the code connecting the proof to the question. The question and the comparison rules stayed fixed. This time the statements matched.

### 03:17 · The deliberate change

Would the same test catch the change we made at the start? We added the degree cutoff on the proof side only. The comparison rejected it. The narrower promise can be true. It just leaves out that first row of Boyd's table. The matching version has no degree cutoff and allows roots on the circle.

### 03:34 · Limits

So what can we trust? Three local checks passed for the reciprocal case. Two further checks remain unverified for this result. A clean build in isolation, and a replay using different proof checkers. This is our formalization of the reciprocal part of Boyd's proposed bound. The full conjecture has cases left. And historical priority is a separate question.
