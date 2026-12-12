# Narration: "Truth with more than two values"

Spoken text for the deck, one section per slide. Updated 2026-12-09 (task "Deck - Update Many-valued Truth") to match `RESULTS.md` rows 8–10: a new slide for the Gödel answer (known, Kleene and Post), shorter findings, honest labels. Sections 1–3 are unchanged from the 2026-12-08 version (archived in `archive/deck-many-valued-2026-12-08/`), so their clips were kept. No numbers are spoken; formulas stay on the slides.

## 1 · cover — The liar

The story starts in ancient Greece. A philosopher named Eubulides asked about one short sentence: "this sentence is false." If it is true, then it is false. If it is false, then it is true. The Greeks called such a thing a paradox, from the Greek words for "against" and "opinion".

## 2 · tarski — Tarski

For a long time this was treated as a curiosity. Then, much later, the Polish logician Tarski proved something serious. A language rich enough to do arithmetic cannot define its own truth, as long as truth has only the values true and false. The liar sentence is exactly what gets in the way.

## 3 · values — More values

So logicians tried giving truth more values. Łukasiewicz, also Polish, allowed a middle value, and later a whole range between false and true. An American, Emil Post, arranged the values in a cycle, so that negating repeatedly brings you back to the start. A rule that gives every sentence a value is called a valuation, from the Latin word for "to be worth".

## 4 · godel — The Gödel question

Now the main question. Can more truth values get around Gödel's incompleteness? No, and this is known. Gödel proved incompleteness for classical logic. Kleene and Post later gave a form that needs no logic at all. Suppose a machine can list every theorem of a system. Suppose also that the system never wrongly claims that a program runs forever. Then some true claim of that kind is missing from the list. Otherwise the list would solve Turing's halting problem. The argument never looks at the values of sentences. So ranges, cycles and circles all leave incompleteness in place. The word incomplete comes from the Latin for "not filled up".

## 5 · stretch — The distance threshold

Next, a result of our own. Take values in the whole range from false to true. Ask that "A is true" always has the same value as A. Such an assignment is a fixed point: recomputing leaves it unchanged. We proved that a fixed point always exists when every operation keeps distances between values the same or smaller. This is the condition named after the German mathematician Rudolf Lipschitz. If one quantifier stretches distances, by however little, a fixed point can fail to exist. So keeping distances is an exact threshold. The proof is on paper. A first search found the stretching argument in Restall's work on Łukasiewicz logic, but not the threshold itself. Whether it is new is still unchecked.

## 6 · circle — The circle

Next, values on a circle. True sits at one point, false directly opposite. Negation moves every point to the opposite side. The liar asks for a point that stays put after that move, and there is none. Other sentences do have answers, midway between true and false, or at finer divisions of the circle. We proved exactly when answers exist: when the sentences cannot combine into a pure move to the opposite side. Only the arithmetic of division matters, not the shape. This is our own proof on paper, a minor result in the style of Post.

## 7 · iterate — Iteration

Next, a paradox as a process. To iterate comes from the Latin for "to repeat". Guess a value, recompute, and repeat. The plain liar alternates between true and false. Combine the liar with itself by multiplying values, and the process becomes the one that draws the Mandelbrot set. Depending on one setting, it settles, cycles, or never repeats. Patrick Grim noticed this decades ago, so it is known. We checked it with the Lean proof assistant.

## 8 · sphere — Not the loop

Last, a correction to our own starting idea. We first thought the liar fails because the circle has a loop. The technical word is monodromy, Greek for "a single run". That was wrong. A sphere has no such loop, and the same contradiction appears there. The real cause is Lawvere's theorem, which extends Cantor's diagonal argument. In a language that can talk about its own sentences, every definable operation on values leaves some value unchanged. Negation leaves nothing unchanged. That alone is the contradiction, whatever the shape.

## 9 · ours — What is ours

To close, what is ours. The distance threshold is ours, proved on paper, with its novelty unchecked. The circle result is ours too, minor, on paper. The Gödel answer, the Mandelbrot link and Lawvere's theorem are known work. We checked the Mandelbrot link in Lean. No outside expert has reviewed any of this.
