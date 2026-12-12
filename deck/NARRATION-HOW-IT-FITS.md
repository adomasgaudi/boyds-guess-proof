# Narration: "How it fits, tonight" deck

Kokoro af_heart, speed 0.95, spoken-math wording and the name lexicon of deck/voiceover/MATH-TTS.md, plus `fit-lexicon.json` below. Rewritten 9 Dec 2026, evening (Vilnius), to match RESULTS.md of 9 Dec: shorter, no numbers spoken (numbers and formulas stay on the slides), history and word origins, no metaphors. The "running" slide was removed; slide "needs" became "what comes next".

Pronunciation extras (fit-lexicon.json): Qijun, shou, Eubulides, Pritsker; "He's" is written [He's](/hˈɜːz/) so it is said as the surname, not "he is".

## 1 · cover

This deck shows how the project fits together, as it stands this evening. It began with a question about Gödel. It now centres on a constant in number theory. First the path. Then where the lead stands. Then what is ours, and what comes next.

## 2 · path

Here is the path. First, the Gödel question. It is closed. Next, self-reference in the complex plane. It gave true results, but known ones. Then, outside targets that others had already taken. Last, the constant in Dimitrov's theorem. That is the live lead, drawn large and blue.

## 3 · godel

Kurt Gödel showed, in Vienna between the wars, that any consistent system strong enough for arithmetic leaves some true statements unprovable. The word incompleteness names exactly that gap. We asked whether the gap comes only from truth having just the values true and false. It does not. No scheme of truth values escapes it, not even truth on a circle. That is a known result, in our own wording. So we moved on.

## 4 · liar

The liar sentence says of itself that it is false. Greek philosophers argued over it, and it is credited to Eubulides of Miletus. We gave a doubled liar probabilities of being true. Its update rule became the quadratic rule behind the Mandelbrot set, named after Benoit Mandelbrot. The classical liar sits at the centre of the round bulb on the set's left. We checked this in Lean. But Patrick Grim had described it already, in other words. True, but not new.

## 5 · targets

Next we asked what outside mathematicians would notice. The obvious targets were already taken. A first Lean proof of Dimitrov's theorem had been done by others. A bound built on the machine-checked Riemann hypothesis work had its hard step already public. What survived was the constant inside Dimitrov's theorem.

## 6 · lead

An algebraic integer is a root of a polynomial with whole-number coefficients, whose leading term has no coefficient in front. Its conjugates are the other roots of that polynomial. The word comes from the Latin for yoked together. The house is the largest of their absolute values, named for the box-shaped symbol drawn over the number. Schinzel and Zassenhaus conjectured that the house can never sit too close to the unit circle, unless the number is a root of unity. Dimitrov proved it, with the constant on the slide. Our question: can that constant go up?

## 7 · overtaken

It did go up, but not by us in the end. Our own proofs raised the constant a little. Then we found preprints from November, by He Qijun and by shou. A preprint is a paper posted before peer review. Together they double Dimitrov's constant, for every algebraic integer, and they beat ours. Our AI check found no error in either. No human has refereed them yet.

## 8 · plan

So we stopped racing and started checking, in Lean. Lean is a proof assistant begun by Leonardo de Moura at Microsoft Research. It accepts a proof only when every step checks. The doubled constant splits by case. Numbers that are not units are easy. Non-reciprocal numbers use [He's](/hˈɜːz/) inequality, and our Lean check of that leg is complete. Reciprocal numbers, whose roots come paired with their inverses, use our Theorem J. Theorem J itself is checked in Lean. But joining the legs into a single theorem stopped part-way. So the doubled constant is not yet machine-checked.

## 9 · dubinin

Our sharp guess, Conjecture A, is about stars of segments. Russian geometers call such a star a hedgehog. Take a star with long and short spikes. Is the cross, long opposite long, the largest in capacity? The word capacity comes from electrostatics: how much charge a conductor holds at a given potential. Vladimir Dubinin's book asks exactly this, as an exercise, with no answer. Our proof attempts so far have failed. It is still open.

## 10 · ours

Here is what is ours on the live lead. Theorem J lets every spike's own length count, not just the longest. It is checked in Lean. From it comes a bound for reciprocal numbers, slightly above shou's, by an unrelated method. Theorem K gives more when most conjugates sit on the circle. Hedgehog capacity is convex in the logarithms of the lengths, though a specialist may know that already. No human mathematician has checked any of it.

## 11 · needs

What would make this solid? A specialist should read Theorem J: Dubinin, Pritsker or Dimitrov. That is your call, and nothing is sent without you. And the Lean legs should be joined. Then the doubled constant would be machine-checked from end to end. That would be the strongest single claim.

## 12 · links

To go deeper, open the board. It holds the map and every frame. The Theorem J deck explains our result simply. The results deck walks through the results so far. The Mandelbrot liar deck shows the liar in the complex plane.
