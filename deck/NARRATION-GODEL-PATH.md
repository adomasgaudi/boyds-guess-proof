# Narration: From Gödel to theorems: the path

Deck: https://claude.ai/artifact/JE1XEtRWtXkbYExtELtPTU (Slides type). Voice: Kokoro af_heart, speed 0.95, with the pronunciation lexicon (`voiceover/kokoro-lex-wav.mjs`, `voiceover/math-test/lexicon.json` plus `godel-path/extra-lex.json`). One clip per slide; it starts by itself in Present mode.

Written 2026-12-09 from 20:24 Vilnius by the session "Deck - From Gödel to Theorems". Rules: no numbers spoken (they are on the slides), short sentences, history and etymology, no metaphors. Every link is sourced in `deck/PATH-CHECK.md`.

## 1 · cover — From Gödel to theorems
This deck follows the path of the project, step by step. It starts with a question about Gödel and truth. It ends with theorems about the roots of polynomials. Each step shows the mathematical reason the next question came up. Where the path jumped, the deck says so plainly.

## 2 · question — Is incompleteness an artefact of two-valued truth?
The project began with your question. Is Gödel's incompleteness theorem an artefact of truth being only true or false, fixed for good? The proposal put truth values on the unit circle in the complex plane. Negation would be a rotation. Then the liar sentence would turn around the circle, instead of contradicting itself. The word monodromy comes from Greek. It names what happens to a value when you carry it around a loop.

## 3 · godel — The Gödel question was answered: no
The answer on the Gödel side came within an hour, and it was no. Gödel's sentence talks about provability, not about truth. It never uses a truth predicate. So whatever values truth is given, the Gödel sentence keeps a plain true or false value. The circle semantics also turned out to restate known work, such as revision theory. This was a dead end, and the files record that plainly.

## 4 · iterate — The liar as a rule you repeat
Then you set the stance. We are not trying to prove anything. Goals should keep updating. So the question changed. What does the shape of the truth value add to self-reference? Revision theory, from Hans Herzberger and Anil Gupta, treats the liar as a rule. Guess a value, apply the sentence, and repeat. The liar flips between true and false, forever. A sentence that says "I am true, and I am true" squares its value. On the circle, squaring is the doubling map. The word iterate comes from the Latin for "again".

## 5 · plane — Off the circle, the doubled liar is z squared plus c
The exploration then left the circle for the whole complex plane. Read the doubled liar with probabilities, where each copy of the sentence counts as an independent coin. Then the revision rule becomes z squared plus c. That is the rule that draws the Mandelbrot set. The classical liar sits at the centre of the bulb where values cycle between true and false. The unit circle itself is the Julia set of plain squaring, named after Gaston Julia. We checked the liar result in Lean. Patrick Grim had found it already, so it is known.

## 6 · poly — Many sentences: a polynomial decides
The same exploration had another direction, alongside the Mandelbrot result. Stay on the circle, but take many sentences that refer to each other. Then revision is a matrix of integers acting on many circles together. Everything about the system can be read off its characteristic polynomial. Its fixed points, its cycles, and how fast its histories branch apart. That rate is the logarithm of the Mahler measure, named after Kurt Mahler. It vanishes exactly when every root of the polynomial is a root of unity. Leopold Kronecker proved that. The word cyclotomic is Greek for circle cutting: roots of unity cut the circle into equal arcs.

## 7 · lehmer — The least chaotic paradox is Lehmer's problem
So a natural question followed. If the rate does not vanish, how small can it be? For integer polynomials, that is exactly Lehmer's question. Derrick Henry Lehmer asked it while studying numbers used to find large primes. It is still open. Among small paradox systems, the least chaotic ones reach the plastic number, and at larger sizes Lehmer’s number. A check found that this is known dynamics on the torus, relabelled. Only the reading as paradoxes was new.

## 8 · search — A jump: a search for a target
Here the path jumped. By this point, the self-reference leads were true but known. Their own authors rated them low. Your aim was something mathematicians would notice, in the spirit of Levent Alpöge. So a scout session searched for targets this setup could reach. This step did not follow from the mathematics alone. The scout picked Dimitrov's theorem, because it is the nearest well-known result to Lehmer's problem. That closeness is the real link.

## 9 · sz — Schinzel and Zassenhaus: how far outside the circle?
Kronecker's theorem says more. If every conjugate of an algebraic integer lies on or inside the unit circle, it is a root of unity. Andrzej Schinzel and Hans Zassenhaus asked how far outside the circle the largest conjugate must reach otherwise. They guessed a bound that shrinks like the reciprocal of the degree. Vesselin Dimitrov proved it, with the constant on the slide. Lehmer's question is about the product of all the large roots. Schinzel’s question is about the largest root alone. The scout's plan, a Lean proof of Dimitrov's theorem, died: others had done it. The plan to raise his constant survived.

## 10 · hedgehog — Where Dimitrov's constant comes from
A close reading of Dimitrov's proof found where the constant comes from. The proof draws a hedgehog: straight spikes from the origin to powers of the conjugates. If the capacity of the hedgehog is small enough, the number must be a root of unity. Capacity measures how much electric charge a set can hold. Michael Fekete called it the transfinite diameter. Dubinin's bound on that capacity counts every spike at the length of the longest spike. Short spikes are overcharged. A sharp bound for spikes of different lengths was conjectured. The direct proof attempt failed.

## 11 · theoremj — Theorem J
The next attempt changed tools. It started from a proof of the equal-length bound that uses Jensen's formula, posted by the mathematician known as fedja. Johan Jensen's formula links the zeros of a function to its averages on circles. The new step bounds each arc of the circle on its own. The result is Theorem J: a hedgehog inequality that uses each spike's own length. It is weaker than the conjecture, but it holds for all directions. Later that night it was checked in Lean.

## 12 · preprints — Then the preprints
That evening, a literature search found something unexpected. November preprints by He Qijun and by shou had already doubled Dimitrov's constant for all algebraic integers. Our general constants were beaten. What stayed ours was Theorem J, and a bound for reciprocal numbers, slightly above shou's, by an unrelated method. A reciprocal polynomial reads the same forwards and backwards. He Qijun's bound and our reciprocal bound, put together, give the doubled constant by another route.

## 13 · path — The whole path
Here is the whole path. From truth that is only true or false, to truth on a circle. From the circle to a rule you repeat. From repeated rules to polynomials and their roots on the unit circle. From there to Kronecker and Lehmer. Then the jump: a search for a target, which landed next to Lehmer, on Schinzel and Zassenhaus. Then the hedgehog, its capacity, and Theorem J. Solid arrows are mathematical steps. Orange arrows are jumps.

## 14 · status — Where each result stands
Here is where each result stands, with the labels of the results file. Theorem J is ours, new as far as we searched, and checked in Lean. The reciprocal bound is ours and new, proved given Theorem J, and refereed only by AI. The doubled constant is known; ours is another route, and its Lean assembly stopped part-way. The Mandelbrot liar is known, and checked in Lean. The Gödel question was answered no. No human mathematician has checked any of this.
