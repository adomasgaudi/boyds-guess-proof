# Narration script — “Gödel × Monodromy: the plan” (slide deck)

Deck: https://claude.ai/artifact/MFEsuC9LidXtp5AJcVe9pH · rewritten 2026-12-09 (Deck - Update Plan) from `RESULTS.md`, `ACHIEVEMENTS.md`, `HANDOFF.md`, `STRATEGY.md` and `board/surprise/grade.js`. Replaces the 2026-12-08 script (still readable in the artifact's version history).
Style: technical but plain, history and etymology, no metaphors, no numbers spoken (numbers stay on the slides). Each section is one slide's voiceover and its speaker notes. Kokoro `af_heart` through `voiceover/kokoro-lex-wav.mjs`; clips start by themselves in Present mode.

## 1 · cover — Is Gödel’s theorem an accident of true and false?

Kurt Gödel proved his incompleteness theorem in Vienna, between the world wars. This project asked whether that theorem is an accident of having only true and false. The short answer is no. The search then moved into number theory, and produced a new inequality, checked by the Lean proof assistant. One warning first. No human mathematician has checked any of this work.

## 2 · question — What if truth were a point on a circle?

Classical logic, from Aristotle to Boole, makes every sentence either true or false, and “not” swaps them. The proposal put truth values on a circle instead, with “not” as a half-turn. The idea came from the square root in the complex plane. Walk once round the origin, and the square root comes back with its sign flipped. The name for this is monodromy, from the Greek for “a single course”: what changes when you run once around a loop. The hope was that paradoxes might loop in the same way, instead of breaking.

## 3 · liar — The liar has no fixed value, only a rhythm

The test case is the liar: a sentence that says of itself that it is false. A fixed value for it would have to equal its own negation. With true and false, nothing works. On the circle, nothing works either, because a half-turn moves every point. If truth may change in stages instead, the liar flips back and forth forever. Logicians already study this. It is revision theory, built by Gupta, Belnap and Herzberger.

## 4 · twoq — True and provable are different questions

The plan kept two questions apart. The liar is about truth. Tarski showed that a classical theory cannot define its own truth, and new truth values can help there. Gödel’s sentence is about proof. It says “I am not provable”, and in the ordinary natural numbers it is simply true, and unprovable. That is a fact about what a proof system can derive. Changing the truth values cannot reach it.

## 5 · method — AI agents, one proof checker, and no human referee yet

One person ran the work through many AI agents, each with a single job: reading, mathematics, Lean, a ledger of assumptions, and hostile review. Lean is a proof assistant. A proof is written as a program, and a small trusted kernel checks every step. But Lean checks only the statement as written, not whether it says what was meant. And no human mathematician has yet read any result in this deck.

## 6 · spine — The plan: phases, check-ins, and what became of each

The plan had phases, with a check-in after each, and rules for every check-in written in advance. Setup and the core mathematics went as planned. The Lean phase was re-aimed at the results that carry a real claim. The bridge to Gödel was skipped, because its question was already answered. The write-up is still a draft.

## 7 · p0 — First: has someone already done it?

The first phase asked whether someone had already done this. The literature agent placed every relevant paper it found. Nobody had used circle-valued truth. But its core was already known, as revision theory, and as Kauffman’s imaginary logical values. Lean was installed, with a library that already contains Gödel’s theorems. The check-in said go.

## 8 · p1 — The circle adds divisibility, not geometry

The next phase asked what the circle really adds. Some of these self-referring equations have no solution among true and false, but do have one once you may halve a value, and halve it again. Halving is all they ever need. The smooth shape of the circle is never used. So the check-in found mostly a restatement of known work, now made precise. The plan had named that outcome in advance, and acted on it.

## 9 · godel — No logic escapes incompleteness

The Gödel question was settled by a short argument. Take any proof system, in any logic, whose theorems a computer can list, and which never proves a false statement of the simplest universal kind, such as “this program never halts”. The true statements of that kind cannot be listed by any computer, or else the halting problem, which Turing showed unsolvable, would be solved. So some true statement is always left out. This is known work of Kleene and Post, which is why it can be trusted.

## 10 · covering — A real covering, but a thin one

A review of the plan noticed it had lost its original picture. Take an equation on the circle that depends on a constant. It has a pair of solutions. Move the constant once round the circle, and the two solutions trade places, exactly like the branches of the square root. That is a genuine covering space, with monodromy. But it is thin. These covers never branch, and the theory is known, under the names of Nielsen and Reidemeister.

## 11 · o4 — No “for all” that only the circle has

Arithmetic needs quantifiers, words like “for all”. The last hope was a “for all” that works only on the circle. It got one deliberate attempt. The answer was no. Every reasonable circle quantifier unrolls into one on an interval, and with natural axioms it is Łukasiewicz’s quantifier from fuzzy logic. One side result is ours: a sharp threshold for when such quantifiers lose the standard model. Its novelty is unchecked.

## 12 · mandel — The doubled liar is the Mandelbrot map

Then the project left the circle. Take a liar that mentions itself twice, and let truth be a probability. One round of revision is then the quadratic map that defines the Mandelbrot set. Lean checked exactly where revision settles. The classical liar sits at the centre of the bulb where points flip back and forth. This is true and checked, but it is known. Patrick Grim described it, in other words, long ago.

## 13 · pivot — The search moved to a constant in number theory

The self-reference leads ran out, so a scout looked outside logic for a gap worth closing. It found one in number theory. Vesselin Dimitrov proved the Schinzel–Zassenhaus conjecture: an algebraic integer that is not a root of unity has a conjugate a little outside the unit circle. “Conjugate” is from the Latin for “yoked together”: the roots of one polynomial. How far outside depends on a constant. That constant comes from one inequality about a hedgehog, a star of straight segments from a centre. Its capacity, a word taken from electrostatics, measures its size through the electric potential far away.

## 14 · theoremj — Theorem J: each spike counts at its own length

The new result is Theorem J. Dubinin’s inequality charges every spike of the hedgehog at the length of the longest one. Theorem J lets each spike count at its own length. It refines a proof by the mathematician known online as fedja, built on Jensen’s formula. The literature we searched does not contain it, though some of Dubinin’s pages were not read. Lean checked the proof. The same session wrote the statement and the proof, so the statement still needs a human eye. On the board’s scale, it would surprise a specialist with a doctorate.

## 15 · race — The November preprints overtook most of our numbers

Then two preprints arrived in November, and they overtook most of our numbers. Our earlier bounds, from Theorem J and from a second route, are beaten. One bound survives. For reciprocal integers, ours sits a little above Shou’s, by an unrelated method. He Qijun’s preprint settles the other case, and we checked its proof in Lean. Together, these bounds double Dimitrov’s constant. Our Lean assembly of that doubled result stopped part-way.

## 16 · scoreboard — The honest scoreboard

Here is the whole scoreboard. Five results are ours and new, and Theorem J is the root of them. One more is ours, with its novelty unchecked. One is He Qijun’s, which we only checked. Two are known work in new words. And one, the doubled constant, is stated in Lean but not yet proved there. Machine checks are not expert review. No human mathematician has checked any row.

## 17 · changes — The goal was rewritten by each result

The goal was rewritten again and again, each time by a result. First: is incompleteness an accident of true and false? Then: what does the circle add? Then: what does its topology add? Then: find one small, checkable fact about self-reference. Each answer was: very little, or already known. The last rewrite left logic for Dimitrov’s constant. That is where the new mathematics came from.

## 18 · now — Where it stands

So where does it stand? Two proofs are machine-checked: Theorem J, and He Qijun’s bound. One is unfinished: the Lean proof of the doubled constant. The sharp hedgehog bound, called Conjecture A, is still open, and the proof attempts so far have failed. Nothing has had expert review. The next step is for a specialist, such as Dubinin, Pritsker or Dimitrov, to read Theorem J before anything is posted.
