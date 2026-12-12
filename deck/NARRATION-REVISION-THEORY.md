# Narration: Revision theory: truth as a rule you repeat

Deck: https://claude.ai/artifact/9sfieAFaG5we2diS2jNLzF · slides in `deck/revision-theory/` · voice Kokoro af_heart with `deck/revision-theory/extra-lex.json`. No numbers, formulas or years are spoken; they are on the slides only.

## 1 · cover — Revision theory: truth as a rule you repeat

This deck is about revision theory. It treats truth as a rule that you apply again and again. You guess which sentences are true. You apply the rule for truth. Then you repeat. Most sentences settle down. The liar never does. We will draw each rule as a function, and watch what happens when it is iterated.

## 2 · hook — This sentence is false

Here is the oldest form of the problem. A sentence says of itself that it is false. If it is true, then what it says holds, so it is false. If it is false, then what it says fails, so it is true. The puzzle is credited to Eubulides of Miletus, a Greek philosopher of the Megarian school. Take a moment. Which value would you give it?

## 3 · history — Truth as a rule you revise: a short history

The modern story has a few names. Alfred Tarski, in Warsaw, showed that a language like arithmetic cannot define its own truth. Saul Kripke later built a truth predicate that leaves the liar without a value, a gap. Then Anil Gupta and Hans Herzberger, working separately, published the revision idea in the same issue of the Journal of Philosophical Logic. Nuel Belnap replied in the next article. Gupta and Belnap later wrote the book, The Revision Theory of Truth. The word revision comes from the Latin revidere, to see again. Paradox comes from the Greek para, against, and doxa, opinion.

## 4 · rule — One revision step: guess, evaluate, repeat

The revision rule is a procedure. First, guess a truth value for every sentence. That guess is called a hypothesis, from the Greek for a placing under. Second, evaluate each sentence, reading the words "is true" by the guess. Third, the results become the new guess. Then repeat. The table shows one step. The sentence about snow ignores the guess. The liar reverses it. The truth-teller, a sentence that says it is true, copies it.

## 5 · stages — Settle, flip forever, or keep the guess

Now run the procedure for several stages. Each row is one sentence. Each column is one stage. The sentence about snow starts with a wrong guess, is corrected at once, and stays true. Gupta and Belnap call that stably true. The liar flips at every stage. It never settles, so it is paradoxical. The truth-teller is stable, but only on what you guessed. Start it true, and it stays true. Start it false, and it stays false. A sentence is called categorical when every revision sequence ends with the same value for it. Neither of these is.

## 6 · limits — After all finite stages: what is the guess at omega?

This is the hardest step, so we go slowly. A revision sequence can run past every finite stage. The first stage after all of them is a limit stage. It is marked with the Greek letter omega, the symbol Georg Cantor chose for the first infinite ordinal. At a limit there is no previous stage to apply the rule to. So a separate rule is needed. A sentence that was stably true by then is true there. A stably false one is false. The liar is neither. Herzberger made such sentences false at limits. Gupta and Belnap allow every choice, and keep only what holds under all of them.

## 7 · liar-fn — The liar's rule as a function

Now turn the rule into a function. The liar takes a value and returns its opposite. On the classical values, the orbit flips forever, and there is no fixed point. The picture is a cobweb diagram. Go up to the graph, then across to the diagonal, and repeat. The liar's cobweb is a square that never closes in. If values between false and true are allowed, the graph crosses the diagonal at the midpoint. That is the value Łukasiewicz logic gives the liar. It has a cost. The midpoint attracts nothing. Every other start keeps flipping. The word orbit comes from the Latin orbita, the track of a wheel.

## 8 · teller-fn — The truth-teller, once and twice

The truth-teller's function returns its input unchanged. Its graph is the diagonal itself. Every value is a fixed point, so revision keeps whatever you guessed. Now write the truth-teller twice, joined by "and", and read "and" as a product. One step squares the value. The cobweb on the right slides down toward false. False attracts. True is still fixed, but every start near it moves away. This squaring map is where this project started.

## 9 · chaotic — Mar and Grim: a liar whose revision is chaotic

Gary Mar and Patrick Grim let truth come in degrees, and iterated self-referential sentences as maps. Grim names one of these sentences the Chaotic Liar. Its revision map is the tent map shown here. Its orbit never settles, and starts that are close together drift apart. So the idea that a paradox can behave like chaos is not new. One caution. The exact form of the map comes from this project's notes, not from a reading of the paper itself.

## 10 · circle — On the circle, true and true doubles the angle

This project put truth values on a circle. True sits on the right. A value is an angle. With complex multiplication, true and true squares the point, and squaring doubles the angle. That is the doubling map on the right. Now fold the circle by the distance to true. The doubling map then becomes the tent map. So each point of the Chaotic Liar has a pair of points above it on the circle. This is proved on paper. It is a small remark, and its novelty has not been fully checked.

## 11 · mandel — The doubled liar is the Mandelbrot family

Now write the liar twice, with a constant strength, and read "and" as a product. One revision step becomes the map on the screen. A change of variable turns it into the family that defines the Mandelbrot set. Below a threshold, the orbit settles on one value. Above it, the orbit alternates between a pair of values. At full strength the pair is false and true: the classical liar. It sits at the centre of the bulb where orbits alternate. This is known; Grim found it in other words. Our version is checked in Lean. And the picture comes from a choice. The product drops contraction, so writing a sentence twice changes its value. Under the minimum, or under probability, there is no Mandelbrot set.

## 12 · honest — What is known, and what this project adds

Here is where each claim stands. The liar flipping under revision is due to Gupta and Herzberger. The circle version of the liar is revision theory with a free starting phase: a restatement. The Chaotic Liar is due to Mar and Grim. The lift from the tent map to the circle is ours. It is proved on paper, and its novelty is unchecked. The Mandelbrot liar is known, and our version is checked in Lean. And no choice of truth values escapes incompleteness. No human mathematician has checked any of this.

## 13 · recap — The liar gets no value. It gets an orbit.

To sum up. Revision theory does not give the liar a value. It gives it an orbit. Guess, apply, repeat. Grounded sentences settle. The liar flips forever. The truth-teller keeps whatever you guessed. At limit stages, a rule decides. Written as functions, these rules become maps you can iterate and draw. With degrees of truth, the maps can be chaotic. On the circle, the truth-teller doubles angles. Written twice, the liar lands in the Mandelbrot set. One question stays open. What does the shape of a truth value add, beyond these known maps?
