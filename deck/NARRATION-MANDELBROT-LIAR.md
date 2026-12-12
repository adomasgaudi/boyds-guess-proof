# Narration: "The liar in the Mandelbrot set" (update of 9 Dec 2026)

Deck: https://claude.ai/artifact/4HGVJrApRp8up4vDSGpw6K (Slides type, 20 slides). Replaces `NARRATION-POST.md` for this deck. Kokoro af_heart, speed 0.95, lexicon of `voiceover/MATH-TTS.md` (via `kokoro-lex-wav.mjs`). No numbers spoken: values, years and formulas stay on the slides. Labels from `RESULTS.md` row 8: known (Grim 1993, in other words) · Lean (`ProductLiar.lean`, single kernel) · no expert review. Local source and clips: `deck/mandelbrot-liar/`.

## 1 · cover — The liar in the Mandelbrot set

This deck follows a single idea. Take the liar, the sentence that calls itself false. Give it a degree of truth instead of plain true or false, and let it mention itself twice. Then revising its value is the map z goes to z squared plus c, the map behind the Mandelbrot set. Here are the labels. The result is known: the philosopher Patrick Grim published it in other words. Our part is a check in the Lean proof assistant, on a single kernel. No expert has reviewed it.

## 2 · origin — It started with a wrong idea

The project began with a request that was wrong. It asked to prove Gödel's incompleteness theorem false, using the rotation of imaginary numbers. Incompleteness is a proven theorem, so the request became a sharper question: what would a rotating notion of truth give up? We added rules: check everything in Lean, and distrust every proof, our own included. The Gödel side ended in a clear no. The liar side led to this picture.

## 3 · liar — The liar has no stable value

The liar goes back to Eubulides, a Greek philosopher. The word paradox comes from the Greek for against opinion. The sentence sigma says: sigma is false. Revision theory, developed by the logician Anil Gupta and others, studies it by updating. Guess a value, read what the sentence then says, and use that as the next guess. Revision comes from the Latin for seeing again. For the liar, true leads to false, and false leads to true. The process never settles.

## 4 · degrees — Give truth a degree

Now give truth a degree, a number on a scale from false to true. Negation flips the scale. For the word and, we multiply the degrees. This is product logic, a branch of fuzzy logic, the field that Lotfi Zadeh started with his fuzzy sets. A consequence matters for everything that follows. A and A gets the square of A's degree, so saying something twice makes it weaker. That is a choice, and we return to it at the end.

## 5 · map — The doubled liar becomes a map

Here is the sentence. Sigma says: it is not the case that c, and sigma is true, and sigma is true. The constant c has a fixed degree, called p. Sigma mentions its own truth twice. Apply the rules. The inside multiplies p by the square of sigma's degree. The not in front subtracts that from full truth. So each round of revision applies the map on the slide. The curves show it for several values of p.

## 6 · fixed — A consistent value is a fixed point

The sentence is consistent when what it says has the same degree as itself. The map leaves that value unchanged, so it is called a fixed point. The condition is a quadratic equation, and exactly a single root lies between false and true. The curve shows that root as p grows. For the classical liar, the root is the reciprocal of the golden ratio. So the doubled liar always has a consistent value. The question is whether revision finds it.

## 7 · settle — Below the threshold, revision settles

Run the revision for a small bias. The table and the picture show the same run. The picture is a cobweb plot, the standard way to draw iteration: from the curve across to the diagonal, then back to the curve. Iterate comes from the Latin for again. The values swing above and below the consistent value, and each swing is smaller. The proof assistant confirms this for every starting value, as long as p stays at or below the threshold.

## 8 · threshold — At the threshold the fixed point stops attracting

Why does it settle, and when does that stop? Near a fixed point, each step multiplies the error by the slope of the map there. If the slope is gentler than the diagonal, errors shrink. The curve shows that slope as p grows. At the threshold, the slope is exactly as steep as the diagonal, but pointing down. Beyond it, errors grow and change sign at each step. The fixed point is still there, but revision can no longer reach it. This is called a period-doubling bifurcation, from the Latin for forked.

## 9 · flip — Above the threshold the value flips

Past the threshold, start right next to the consistent value. The cobweb now spirals outward and lands on a square. A square means the value alternates between a low degree and a high degree, each mapping to the other. It is the liar's old pattern, false then true, now with degrees. Both values are the roots of another quadratic, given on the slide.

## 10 · classical — At full bias the classical liar returns

At full bias, the doubled liar is the classical liar written twice. The chart shows only the even stages, so the phase is easy to see. Almost every start ends in the plain alternation: false, true, false, true. Starts below the reciprocal of the golden ratio, in blue, go to false at even stages. Starts above it, in orange, go to true. The only exception is the golden value itself, which stays put but pushes its neighbours away. Both cases are theorems in the Lean file.

## 11 · conj — Change of variables

This slide is the bridge. Multiply the degree by minus p, and call the result z. A short computation turns the revision map into z goes to z squared plus c, with c equal to minus p. Whenever p is positive, this is only a rescaling, so both maps behave the same at every step. Mathematicians call this a conjugacy, from the Latin for yoked together. The Lean theorem called conj checks it. The bias runs along the real axis, and c runs the same way, reversed.

## 12 · mandel — The Mandelbrot set

The Mandelbrot set is named after Benoit Mandelbrot, who drew it with early computers at IBM. For each complex number c, start at the origin and keep applying z squared plus c. If the values stay bounded, c is in the set, drawn in black. If they run off, c is outside, and the shading shows how fast. The examples on the slide show both cases. The classical liar sits in the middle of the round disc on the left.

## 13 · segment — The liar family is a segment of the real axis

This is the project's figure. The liar family runs along the real axis, drawn in vermillion. Below it is the orbit diagram: for each c, the values the map keeps visiting in the long run. Read it from right to left. At the right end the constant is false, and the sentence is simply true. Across the main cardioid, from the Greek for heart, there is a single stable value. Where the cardioid meets the round bulb, the line splits: the flip is born. At the left end sits the classical liar, at the bulb's centre.

## 14 · centre — The classical liar is the bulb's centre

Why the centre? For the classical liar, the cycle is the pair of points that mean false and true. A cycle's stability is its multiplier, the slope of the map taken around the whole cycle. Here the slope vanishes at false, so the multiplier vanishes. Such a cycle is called superattracting: errors shrink faster than at any steady rate. Every bulb of the Mandelbrot set has exactly a single parameter like this, its centre. The picture is a filled Julia set, named after Gaston Julia, who studied these maps during the Great War.

## 15 · teller — The truth-teller's Julia set is the unit circle

A cousin of the liar is the truth-teller. Tau says: tau is true and tau is true. Its map is z goes to z squared, with no constant added. Inside the unit circle, squaring shrinks values toward false. Outside, they grow without bound. On the circle, they stay on the circle. That boundary is the Julia set, and here it is the unit circle itself. The project started by putting truth values on a circle, and the circle comes back here.

## 16 · identity — One identity drives the proof

How is convergence proved for every start? The Lean proof rests on a single polynomial identity. Apply the map, apply it again, and subtract the starting value. The result factors into A times B, with a minus sign. A vanishes at the consistent value. B vanishes at the alternating pair. Below the threshold, completing the square shows that B is never negative, so the even stages can only stop at the consistent value. And a decreasing map applied again is increasing, so the even stages move steadily toward a limit.

## 17 · proved — What is proved, and how it was checked

Here is the evidence, by strength. The strongest is Lean, a proof assistant started by Leonardo de Moura at Microsoft Research. Its kernel, the small core that checks each step, accepted the file Product Liar. That covers the change of variables, the key identity, and the full convergence picture, for every bias and every start. It was checked on a single kernel; the replay on independent kernels was not run. The superattraction and the truth-teller's circle are proved on paper only. The same session wrote the statements and the proofs, and no expert has reviewed any of it.

## 18 · prior — Known result: Grim's Emphatic Liar

This result is known. The philosopher Patrick Grim published the Emphatic Liar, a sentence that says it is very false, with very read as squaring. Flip the scale, and it is our map at full bias. Grim already showed the fall into the false and true alternation, and the golden repelling value, which he credits to Hellerstein. Mar and Grim had drawn escape-time pictures of paradoxes even earlier. Everything about z squared plus c is textbook. So the label is: known result, in other words. Our part is the Lean check and this picture.

## 19 · choice — The picture rests on a modelling choice

The picture rests on a single choice. Reading A and A as the square drops a rule that logicians call contraction: saying something twice is the same as saying it once. Under ordinary probability, or with minimum and maximum as the connectives, A and A is just A. Then the doubled liar collapses to the plain liar, and every start keeps its own cycle, as on the left. With the product reading, on the right, every start is pulled onto false and true. So the choice produces the picture. It is a standard logic, Łukasiewicz product logic, but any write-up must state it up front.

## 20 · takeaway — A paradox, read as dynamics

To sum up. Give the liar a degree of truth, a bias, and a repeated mention, and revision becomes z squared plus c along the real axis of the Mandelbrot set. Below the threshold it settles. Above it, it flips. The classical liar is the most stable flip in its family, the centre of its bulb. This is known work, Grim's, in other words. Our addition is a Lean check on a single kernel. It depends on a modelling choice, and no expert has reviewed it.
