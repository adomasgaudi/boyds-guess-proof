# Narration: "Truth with more than two values: what we found"

Spoken text for the deck, one section per slide. Based on the approved "written for the ear" text in `NONBINARY-TRUTH-SOURCE.md`. Edits from that text, all to keep numbers out of the voice: "two words" → "the Greek words"; "about a century ago" → "much later"; "only two values, true and false" → "only the values true and false"; "half turn" / "quarter turns" → "the point directly opposite" / "the points midway between true and false"; "some thirty years ago" → "decades ago". Slide 8 is new, in the same register.

## 1 · cover — The liar

The story starts in ancient Greece. A philosopher named Eubulides asked about one short sentence: "this sentence is false." If it is true, then it is false. If it is false, then it is true. The Greeks called such a thing a paradox, from the Greek words for "against" and "opinion".

## 2 · tarski — Tarski

For a long time this was treated as a curiosity. Then, much later, the Polish logician Tarski proved something serious. A language rich enough to do arithmetic cannot define its own truth, as long as truth has only the values true and false. The liar sentence is exactly what gets in the way.

## 3 · values — More values

So logicians tried giving truth more values. Łukasiewicz, also Polish, allowed a middle value, and later a whole range between false and true. An American, Emil Post, arranged the values in a cycle, so that negating repeatedly brings you back to the start. A rule that gives every sentence a value is called a valuation, from the Latin word for "to be worth".

## 4 · stretch — Finding one: the range

Our first finding concerns the range between false and true. We ask for one thing: the sentence "A is true" must always have the same value as A itself. Sentences can refer to each other, so the valuation has to agree with itself when everything is recomputed. Mathematicians call that a fixed point, because recomputing leaves it fixed. We proved that such a valuation always exists when the logical operations never push values further apart than they started. And as soon as one operation does push values apart, even slightly, it can fail. This explains an older result. Łukasiewicz's own logic was known to fail, and its addition does push values apart.

## 5 · circle — Finding two: the circle

The second finding concerns values on a circle. True sits at one point, false sits directly opposite, and negation moves every point to the point directly opposite. Each self-referential sentence then becomes a small equation about positions on the circle. The liar asks for a point that stays the same after it is moved to the opposite side, and no such point exists. Other sentences do have answers, sometimes at the points midway between true and false, sometimes only at finer divisions of the circle. We proved exactly when answers exist: precisely when the sentences cannot be combined into a pure move to the opposite side. The surprise is that only the arithmetic of division matters. The smoothness of the circle plays no part.

## 6 · iterate — Finding three: iteration

The third finding treats a paradox as a process. Instead of demanding one value, you guess a value, recompute, and recompute again. To iterate comes from the Latin for "to repeat". The plain liar simply alternates, true, false, true, false. But combine the liar with itself by multiplying values, and the process becomes the same one that produces the Mandelbrot set. Depending on one setting it settles down, or cycles, or never repeats at all. A philosopher named Patrick Grim noticed this decades ago, so it is not new, but we confirmed it with a proof checker.

## 7 · sphere — Finding four: not the loop

The fourth finding corrects our own starting idea. The original thought was that the liar fails because a circle has a loop, and going around the loop changes you. The technical word is monodromy, Greek for "a single run". That explanation is wrong. A sphere has no such loop, and the same contradiction appears there. The true cause was found by the American mathematician Lawvere, building on Cantor. In any language that can talk about its own sentences, every operation you can define must leave some value unchanged. Negation leaves nothing unchanged. That alone is the contradiction, whatever shape the values have.

## 8 · ours — What is ours

To close, here is what is ours and what is not. The first finding and the second are our own proofs, written on paper. Nobody outside this project has checked them yet, and we have not yet searched the literature thoroughly for them. The third is older work by others, which we confirmed with a proof checker. The fourth corrects our own idea, using a known theorem. The sources are linked on this slide.
