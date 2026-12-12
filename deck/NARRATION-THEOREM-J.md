# Narration: Theorem J, simply

Deck: https://claude.ai/artifact/BQSUc6fDTo1PM2AeeGtqaU (Slides type, 15 slides). Voice: Kokoro af_heart, speed 0.95, with the pronunciation lexicon (`voiceover/kokoro-lex-wav.mjs`, `voiceover/math-test/lexicon.json` plus `voiceover/theorem-j-lexicon.json`), one clip per slide, starts by itself in Present mode.

First written 2026-12-08 (Vilnius time). **Updated 2026-12-09, from 19:43 Vilnius**, by the session "Deck - Update Theorem J", to the state in `RESULTS.md`: Theorem J is now checked in Lean; the reciprocal bound is 0.3794 (shou: 0.3723); Theorem K added. Rules applied: no numbers spoken (they are on the slides), short sentences, history and etymology, no metaphors.

Clips re-rendered on 2026-12-09: cover, capacity, dubinin, theoremj, lean (new), twolength, dimitrov, circle, numbers, kappa (new), honest. Unchanged clips: hedgehog, waste, unroll, arcs.

## 1 · cover — Theorem J, simply
This deck explains Theorem J, an inequality found in this project. It is about hedgehogs: stars of straight spikes in the plane. The older bound, by Dubinin, looks only at the longest spike. Theorem J lets every spike count with its own length. Its proof is now checked by Lean, a computer proof checker. No human expert has read it yet.

## 2 · hedgehog — A hedgehog is a star of spikes
A hedgehog is a set made of straight line segments that all start at the origin. Each segment is a spike. The spikes can point in any direction and have any length. In this picture, two spikes are long and the others are short. That is the whole object.

## 3 · capacity — Capacity: how big a set looks from far away
Every compact set in the plane has a size called its logarithmic capacity. The word comes from electrostatics. The capacity of a conductor is how much charge it holds at a given potential, from the Latin capax, able to hold. Michael Fekete reached the same quantity a century ago, by spreading points on the set as far apart as possible. He called it the transfinite diameter. A disc has capacity equal to its radius. A segment has much less, a fixed fraction of its length, because it is thin.

## 4 · dubinin — Dubinin's bound: the longest spike decides
Vladimir Dubinin, a Russian specialist in geometric function theory, proved a sharp bound for hedgehogs. The formula is on the slide. It limits the capacity using only the longest spike. Equality holds only for the regular star, with equal spikes at equal angles.

## 5 · waste — The waste: short spikes are counted as long ones
So if most spikes are short, Dubinin's bound still treats every one of them as if it were as long as the longest. The dashed lines show the length the bound pretends each spike has. That is wasted information, and it is exactly what Theorem J recovers.

## 6 · theoremj — Theorem J: every spike's own length counts
Here is Theorem J. Scale the hedgehog so that its capacity is the unit. Each spike then contributes a term, the function m of its own length. The sum of these terms must reach a fixed amount. The function m is built from the arcsine, the inverse of the sine. The name says what it returns: the arc, that is, the angle. When all the spikes are equal, the inequality gives back Dubinin's bound exactly.

## 7 · unroll — Proof idea 1: unroll the hedgehog onto a circle
Now the idea of the proof. There is a conformal map from the outside of the unit circle onto the outside of the hedgehog. Each arc of the circle wraps onto one spike, out to its tip and back. So along each arc, a height function rises to a peak, and that peak is the spike's length.

## 8 · arcs — Proof idea 2: each arc gets its own ceiling
Jensen's formula fixes one average around the whole circle. The older proof, posted by fedja on MathOverflow in 2011, measures every arc against one ceiling: the highest peak. Theorem J measures each arc against its own peak instead. A layer-cake lemma bounds what each arc can lose by m of its own peak. Adding up the arcs gives Theorem J.

## 9 · lean — The proof is checked by Lean
The proof is now checked by Lean. Lean is a proof assistant, begun by Leonardo de Moura at Microsoft Research. Its kernel, a small program, accepts a proof only if every step follows from the axioms. The kernel accepted Theorem J, with no gaps and only the standard axioms. The work builds on a public Lean proof of Dimitrov's theorem. Lean checks the theorem in its circle form, with arcs. Three limits remain. The same session wrote the statement and the proof. Only one kernel has checked it. And no human expert has read it.

## 10 · twolength — Two lengths: the bound drops below Dubinin's
The simplest corollary uses two lengths: some spikes long, and as many short. The chart shows the bound on capacity as the short spikes shrink. Dubinin's bound stays flat. Theorem J's bound falls below it. The dashed line is the sharp answer people expect, still unproved. This corollary is checked by AI referees, not yet in Lean.

## 11 · dimitrov — Dimitrov's theorem: a small house means a root of unity
Now the application. An algebraic integer is a root of a monic polynomial with integer coefficients. Its conjugates are the other roots of its minimal polynomial. Its house is the largest absolute value among them; the name comes from the box-shaped symbol drawn over the alpha. Schinzel and Zassenhaus asked whether a small house forces a root of unity. Dimitrov proved it. His proof draws a hedgehog with spikes to powers of the conjugates, and Dubinin's bound controls its capacity.

## 12 · circle — Roots on the unit circle give spikes of length 1
Now take a reciprocal alpha, one whose inverse is also a conjugate. Many of its conjugates can lie on the unit circle, as for Lehmer's polynomial shown here. Their powers stay on the circle, so their spikes have unit length. Dubinin's bound counts them as long as the longest spike. Theorem J counts their true length. The bound on the slide follows, for every reciprocal alpha that is not a root of unity. It is proved given Theorem J, and checked by AI referees, not yet in Lean.

## 13 · numbers — Reciprocal numbers: where the bound stands
Here is how the bound compares. Dimitrov's constant is the first bar. A November preprint by shou, by a different method, comes close to ours. Ours is ahead by a small margin, and shou's preprint is not refereed. When no conjugate lies on the circle, an older result by Pritsker is better than both.

## 14 · kappa — Theorem K: fewer roots off the circle, a larger bound
Theorem K asks what happens when only a small share of the conjugates leave the unit circle. The Greek letter kappa names that share. The smaller the share, the larger the bound, and it grows like a logarithm. Theorem K is proved given Theorem J, with numerical checks. No AI referee has read it.

## 15 · honest — What is ours, what is not, how far it is checked
To sum up. Ours: Theorem J and its corollaries. Not ours: Dubinin's bound, Dimitrov's method, fedja's Jensen argument, and the layer-cake lemma. Checked: Theorem J by Lean, the corollaries by AI referees. Beaten: our earlier constants for all algebraic integers are overtaken by two November preprints, by He Qijun and by shou. We checked He Qijun's part in Lean; joining the pieces in Lean is unfinished. No human expert has read any of this.
