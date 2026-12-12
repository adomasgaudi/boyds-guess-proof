# Narration — Truth on a circle: the results (updated 9 Dec 2026)

Voiceover for https://claude.ai/artifact/KhLuZir7p8e9FVxVk8Kj6j. Replaces `NARRATION-MATH.md` (kept as the old version). Rules: no numbers spoken (formulas, counts and years stay on the slides), short sentences, history and word origins, no metaphors. Labels follow `RESULTS.md`. Rendered with `voiceover/kokoro-lex-wav.mjs` (Kokoro af_heart, speed 0.95, name lexicon).

## 1 · cover — Truth on a circle: the results

This deck asks one question. What happens to the liar paradox, and to Gödel's theorem, if truth is a point on a circle instead of just true or false? The word paradox is Greek: against what is expected. The liar itself goes back to Eubulides, in ancient Greece. The short answer is no, Gödel does not change. At the end, we see where the question led. Every claim carries two labels: whose it is, and how it was checked.

## 2 · scoreboard — Mostly known work, renamed

Here is the circle record. Each square is one result written on paper. Most are proved; one guess was refuted; a few are still open. On the right are the labels used throughout. Known means someone else's result, in our words. Ours and new means nothing like it turned up in the literature searched. Then how it was checked: on paper, by an AI reviewer, or by the Lean proof checker. No human mathematician has checked any of this.

## 3 · circle — A truth value is a point on the circle

Complex numbers were first drawn as points in a plane by Wessel, Argand and Gauss. Here we use the circle of unit length. True is the point on the right. False is the point on the left. Every other point is a new truth value, for example the top point, called i. Only true counts as asserted. Angles add, so the connectives are built from addition.

## 4 · liar-eq — Self-reference turns a sentence into an equation

Gödel gave every sentence a code number. The diagonal lemma then builds a sentence that talks about its own code. The name comes from Cantor's diagonal argument. Add a truth predicate that is transparent: saying a sentence is true has the same value as the sentence. Then each self-referring sentence becomes an equation for its own value. The liar has no solution among true and false. The truth-teller has every value.

## 5 · two-negs — On the circle, “not” can mean two different maps

Negation comes from the Latin negare, to deny. With only true and false there is one way to deny: swap them. On the circle there are two. Rotation turns every point to the opposite side. Reflection flips the circle across its vertical axis. Both swap true and false. But rotation moves every point, while reflection keeps the top and bottom points fixed. This choice decides everything that follows.

## 6 · rot-liar — The rotation liar has no value, by design

Build the liar with rotation. Its value would have to equal its own opposite point. No point on the circle does that. So static truth breaks down, and the system proves a contradiction. Emil Post's cyclic negation, about a century ago, already had this property. Lawvere's fixed point theorem explains why it must happen. This is known work, and was planned as the foil. Its core step is checked in Lean.

## 7 · refl-liar — The reflection liar gets the value i

Now build the liar with reflection. Reflection fixes the top and bottom points, so the liar can take the value i. Every sentence whose chain of references never ends gets that value, and the theory stays consistent. This is Saul Kripke's construction, with i in place of his undefined value. Kleene's middle value on an interval would work just as well. Known, and proved on paper.

## 8 · two-curry — Two reflections make a rotation

Haskell Curry found a paradox that uses if, then, instead of not. On the circle a single Curry sentence is harmless. But two of them can point at each other. Each one is a reflection, about a different mirror line. Reflect in one mirror, then in the other, and the result is the rotation. So the rotation liar returns, and the language collapses. This is the symmetry group of the circle at work. Known.

## 9 · certificate — An exact test: does a system of sentences have values?

Any system of these sentences is a set of linear equations with whole-number coefficients. The test is exact. The system has no solution precisely when some whole-number combination of its equations cancels every unknown and leaves a false constant. That combination is a certificate of paradox. The proof rests on Reinhold Baer's criterion from algebra. Abramsky and colleagues use the same test in quantum physics. Known.

## 10 · refuted — Four points of the circle are not enough

An early guess said true, false and the two side points would always be enough. That is Belnap and Dunn's four-valued logic. The guess is false. A new connective gives a liar whose only values lie halfway between those four points. The replacement theorem says exactly when values exist: when the connectives can never combine into the rotation. The AI reviewer found the same counterexample on its own.

## 11 · no-topology — Statically, only the rational points ever matter

Topology comes from the Greek topos, place: the study of shape and nearness. You might expect the shape of the circle to matter. It does not. Every static result holds on the rational points alone. The only property used is that angles can be divided. A first draft blamed the hole in the circle. That was wrong, and it was struck out. As a logic, the circle is Meyer and Slaney's abelian logic.

## 12 · revision — Revision: “true” means “true at the previous stage”

The project's real proposal was truth that moves. Start with any guess. At each later stage, a sentence counts as true if it held at the stage before. Gupta, Belnap and Herzberger built this revision theory. Halbach proved it sound. On the circle it works the same way, and it stays consistent. The price is that the liar's own biconditional is never asserted. Known.

## 13 · period2 — The moving liar just flips, from any starting angle

Period comes from the Greek periodos, a going round. Run the rotation liar through the stages. Its value jumps to the opposite point, then back, forever. The only freedom is the starting angle. Kauffman and Varela described the same flipping as a waveform, with i as the oscillation itself. Known. The single revision step is checked in Lean.

## 14 · doubling — Doubled truth-teller: chaos only from unnameable seeds

Chaos is the Greek word for a gaping void. Take a truth-teller joined with itself. At each stage its angle doubles, and doubling on the circle is chaotic. But a sentence can only force rational starting values, and from those every path repeats. The chaos lives on starting points no sentence can name. Its shadow is Patrick Grim's Chaotic Liar. Known.

## 15 · sqrt — Give the liar a dial, and it behaves like √z

Monodromy is Greek: running once around. Riemann used it for functions like the square root, whose values swap as you go round a point. Give the reflection liar a dial. For each setting it has a pair of values. Turn the dial once round, and the pair swaps. So the rotation is the monodromy of the reflection liar. There is no branch point on the circle itself. Known in other terms, and not reviewed.

## 16 · orthogonal — Paradox and monodromy live in different parts of one group

Torsion comes from the Latin torquere, to twist. Write any system as a whole-number matrix. Its cokernel splits into a free part and a torsion part. Paradox certificates live in the free part. Monodromy lives in the torsion part. So monodromy never replaces a paradox. The rotation liar has paradox and no monodromy at all. This restates fixed point theory on tori. Not reviewed.

## 17 · flatten — Any “for all” on the circle has to flatten it

Arithmetic needs for all. The word quantifier comes from the Latin quantus, how much. A quantifier takes infinitely many values and returns one. Ask that it be continuous and ignore the order of its inputs. Then it cannot wind around the circle. It is really a function to the line. So the circle is flattened. Ours, but the novelty is unchecked; it is probably near known results in social choice.

## 18 · kleene-q — The only reasonable “for all” is Kleene's

Ask a for all to change by no more than its inputs do, and to be false when one instance is false. Then there is only one: Kleene's quantifier, which takes the largest distance from true. With it, a standard model of the numbers always exists. A quantifier that stretches distances can lose that model. The threshold is sharp. Ours, novelty unchecked, proved on paper.

## 19 · godel-apart — Gödel's sentence never touches the circle

Now the original question. Gödel's sentence does not say I am not true. It says I am not provable. Provability is an ordinary fact about numbers, with no truth predicate inside. So Gödel's sentence keeps its classical value, whatever the circle does with the liar. The project kept truth and provability on separate tracks for this reason.

## 20 · any-logic — Incompleteness holds in any logic

Here is the general version. Take any proof system, in any logic. Ask only that a computer can list its theorems, and that it never proves a false statement of the simplest universal kind. Then it misses a true one. The true ones cannot be listed, because that would solve the halting problem. The logic plays no role. This is Kleene and Post's work, restated, and proved on paper.

## 21 · led — Where the question led

So the circle question is answered: no. The project then left the circle for the complex plane. There the liar with probabilities becomes the map behind the Mandelbrot set, named for Benoit Mandelbrot. Patrick Grim had seen this before; our part is a Lean check. That path led to a problem in number theory: the constant in Dimitrov's proof of the Schinzel–Zassenhaus conjecture.

## 22 · today — Today's results, honestly labelled

Here is where things stand. Theorem J, a new inequality about the capacity of a hedgehog, a star of spikes, is ours and checked in Lean. From it comes a new bound for reciprocal numbers, only slightly above a recent preprint. Theorem K says how that bound grows. He Qijun's new inequality is not ours; we checked it in Lean. The doubled constant is not yet assembled. Some of our earlier constants were beaten by preprints from November. No human has checked any of this.

## 23 · adds-up — Six ideas behind the circle results

The circle part comes down to a few ideas. Rotation removes static truth. Reflection gives the liar the value i. Only division of angles is ever used. Monodromy never replaces paradox. Any reasonable for all flattens the circle. And Gödel is untouched. Most of this is known work under a new name. The new part came later, with Theorem J. A specialist should read it before anyone posts it.
