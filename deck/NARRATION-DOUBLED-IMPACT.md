# Narration: The doubled constant: progress and reach

Deck: https://claude.ai/artifact/WpZFGgTfrnYaDWRr6mxiPd (Slides type). Voice: Kokoro af_heart, speed 0.95, with the pronunciation lexicon (`voiceover/kokoro-lex-wav.mjs`, `voiceover/math-test/lexicon.json` plus `doubled-impact/extra-lex.json`). One clip per slide; it starts by itself in Present mode.

Written 2026-12-09 from 20:09 Vilnius by the session "Deck - Doubled Constant Impact". Rules: no numbers spoken (they are on the slides), short sentences, history and etymology, no metaphors.

## 1 · cover — The doubled constant
This deck is about a row of our results board: the doubled constant in the Schinzel–Zassenhaus problem. The claim is a lower bound for how far an algebraic integer must reach outside the unit circle. It doubles the constant that Dimitrov proved. We have stated it in Lean, a computer proof checker. We have not yet proved it there.

## 2 · problem — How close to the unit circle can an algebraic integer sit?
An algebraic integer is a root of a monic polynomial with integer coefficients. The word integer comes from Latin, meaning whole, untouched. Its conjugates are the other roots of the same minimal polynomial. Leopold Kronecker showed that if every conjugate lies on the unit circle, the number is a root of unity. Andrzej Schinzel and Hans Zassenhaus asked how far outside the circle the largest conjugate must be otherwise. They guessed a bound that shrinks like the reciprocal of the degree. Vesselin Dimitrov proved that guess, with the constant on the slide.

## 3 · row7 — Double the constant, for every α
This row claims Dimitrov's constant, doubled, for every algebraic integer that is not a root of unity. The proof splits into cases. A polynomial is called reciprocal when reversing its coefficients gives it back. For the non-reciprocal case, the bound comes from an inequality of He Qijun, published as a preprint in November. We checked that part in Lean. For the reciprocal case, our own Theorem J gives more than is needed. Theorem J itself is checked in Lean. The step from Theorem J to the reciprocal bound is not. So the statement is frozen in Lean, and the proof is not yet assembled.

## 4 · before — A proof, a Lean check, two preprints
Here is what existed before we started. Dimitrov posted his proof some years ago. This summer, a programmer under the name mlgraham published a full Lean proof of Dimitrov's theorem. In November, new preprints appeared. The author shou proved a better bound for the reciprocal case, and says that AI systems wrote much of the argument. He Qijun proved the non-reciprocal bound that the doubled constant needs. Neither preprint has been refereed.

## 5 · evening — From a paper proof to a frozen Lean statement
On a December evening, much happened. Theorem J was written down, and an AI referee found no error in it. Soon after, a literature search found the preprints. AI referees then read each, step by step, and found no error. Before anyone wrote a proof, a separate session froze the statements in Lean. Freezing means fixing the exact wording, with a checksum, so that a proof cannot quietly change what it proves.

## 6 · legs — Both legs proved in Lean
That night, each case got its Lean proof. He Qijun's inequality and the non-reciprocal bound were proved with nothing left unproved. In Lean, an unproved step is marked with the word sorry, and there is none. Theorem J was proved on top of files ported from mlgraham's proof. A tool called the comparator then confirmed that each proof matches its frozen statement. Late that night, a new session began the assembly, and copied in the rest of mlgraham's files.

## 7 · stopped — The assembly stopped part-way
Early the next morning, the assembly session stopped and wrote a handoff. Many of the ported files build. The rest do not yet. The bar shows the share. These tasks are left. Finish the port and compile the assembly file. Prove a weighted version of the equalisation step that ends in Theorem J. Prove that hedgehogs with unequal arms fit inside the right region. Then run the comparator, a deliberate failing test, and the axiom check.

## 8 · fits — Row 7 is where the other results meet
This diagram shows how the pieces connect. Solid green boxes are ours. Dashed boxes are other people's work. Dimitrov's proof and mlgraham's Lean files sit under Theorem J. Theorem J gives our reciprocal bound. He Qijun's inequality gives the non-reciprocal bound. Together they give the doubled constant. The grey dashed box is shou's reciprocal bound. It could replace ours on paper, but it is not in Lean.

## 9 · matches — It matches the preprints; it does not beat them
Here is the honest comparison. The constant for every algebraic integer is the smaller of the case bounds. In each route, the smaller is He Qijun's. So our route reaches exactly the same constant as the preprints. Our reciprocal bound is a little higher than shou's, but that does not move the final number. What changes is the checking. The preprint route rests on AI referees. Our route, when finished, rests on a proof checker.

## 10 · impact — The value is the end-to-end machine check
So why is this row rated above the others? Theorem J alone is a new inequality for a small group of specialists. Our reciprocal bound beats shou's by only a little. This row, if finished, is a doubling of a well-known constant, checked by a small trusted program from the axioms up. The source preprints are unrefereed, and shou's says that AI wrote much of it. With a Lean proof, a reader needs to check only that the statement says what it should. That is why the board marks its impact as the whole field, and its difficulty as hard.

## 11 · area — Four strands this work builds on
The rest of this deck steps back to the area itself. It has these strands. Algebraic integers near the unit circle. Mahler measure and Lehmer's problem. Potential theory and capacity. And formal verification in Lean. On each slide, a blue label means a direct link: our result, or its exact objects, are used there. A grey dashed label means the link goes only through the general area, and our result changes nothing there.

## 12 · entropy — Dynamics: Mahler measure is entropy
The Mahler measure of a monic polynomial is the product of the sizes of its roots outside the unit circle. Derrick Lehmer used it early on. It is now named after Kurt Mahler, who studied it later. Entropy, from the Greek for turning, measures how fast a dynamical system creates new information. Yuzvinskii, and later Lind, Schmidt and Ward, showed that the entropy of an automorphism of a torus is the logarithm of a Mahler measure. So Lehmer's problem is a question about entropy. On our own reading, the house of alpha is the fastest stretching rate of such a map. The doubled constant would give a lower bound on that rate.

## 13 · othermaths — The same numbers turn up across mathematics
The same numbers appear in other parts of mathematics. In knot theory, Silver and Williams showed that the Mahler measure of the Alexander polynomial controls how homology grows in covering spaces. In the study of surfaces, Leininger found Lehmer's number as the stretch factor of a pseudo-Anosov map. McMullen found Salem numbers as growth rates of Coxeter groups. Boyd and Deninger found Mahler measures equal to special values of L-functions. Results about small Mahler measure therefore apply to all of these.

## 14 · factoring — From Mahler measure to factoring, to lattices
Here is a sequence of results that leads from this area to applied work. Zassenhaus, the same Zassenhaus, gave a method to factor integer polynomials by Hensel lifting. Maurice Mignotte bounded the coefficients of any factor by the Mahler measure. That bound tells the factoring method how far to lift. Then Arjen Lenstra, Hendrik Lenstra and László Lovász invented lattice reduction to factor polynomials quickly. Lattice reduction is now a standard tool for building and attacking lattice cryptography. The American standards institute, NIST, has published a lattice-based key exchange standard. That last step is indirect: it goes through the area, not through our result.

## 15 · stability — Roots inside the circle: stable filters and control
Engineers ask the reverse question. Do all roots of a polynomial lie inside the unit circle? If so, a digital filter or a discrete control system is stable. Schur, Cohn and Jury gave tests for this. He Qijun's lemma uses the same matrices. The Stein equation is the discrete form of the Lyapunov equation used in control. The Cauchy matrix in his proof is also the Pick matrix of interpolation theory, which underlies robust control. The tools are shared. No engineering result follows from the doubled constant.

## 16 · sequences — Flat polynomials: radar and communication codes
Take a sequence of plus and minus signs, and use them as polynomial coefficients. Such polynomials are named after John Littlewood. The polynomial is flat on the unit circle exactly when the sequence has low autocorrelation, meaning it looks unlike any shifted copy of itself. Radar uses such sequences to compress pulses. Barker codes and Golay's merit factor come from this need. Peter Borwein and Michael Mossinghoff studied these sequences through Mahler measure and flatness. This link is through the area only.

## 17 · roots — Roots crowd the circle: root-finding and rounding
Erdős and Turán proved that the roots of polynomials with small coefficients cluster near the unit circle, spread evenly in angle. James Wilkinson showed that clustered roots can move far under tiny changes in the coefficients. That is a problem for any computer that rounds numbers. Modern root-finders, such as MPSolve by Bini and Robol, use adjustable precision to certify roots in exactly this region. Again, the link is through the area, not through our result.

## 18 · capacity — Capacity: from electrostatics to iterative solvers
Capacity comes from electrostatics, from the Latin capax, able to hold. It measures how much charge a conductor holds. Michael Fekete and Gábor Szegő showed that it equals the transfinite diameter of a set. Pólya and Szegő used capacity bounds for problems in physics. Driscoll, Toh and Trefethen explained how capacity sets the speed of iterative solvers, such as GMRES and conjugate gradients. Dubinin's book on condenser capacities holds the bound that Theorem J refines. Theorem J is a new inequality of this kind. No applied use of it has been shown.

## 19 · quasi — Pisot numbers and quasicrystals
A Pisot number, after Charles Pisot, is an algebraic integer above the unit whose other conjugates all lie inside the circle. The golden ratio is the best known. Some tilings grow by inflating with such a number. Bombieri and Taylor showed that these tilings diffract waves into sharp peaks. Dan Shechtman saw such diffraction in real alloys, called quasicrystals, and received the Nobel Prize in Chemistry. The Schinzel–Zassenhaus problem asks how close to the circle numbers of this family can sit. Here too, the link is through the area.

## 20 · lean — Formal verification: checked by a kernel, not a referee
Formal verification is the strand our work uses directly. After a division error was found in Intel's processors, John Harrison proved floating-point routines correct in the proof checker HOL Light. Later, an operating-system microkernel built at NICTA in Sydney, and the CompCert C compiler, were proved correct. Thomas Hales and his team checked Kepler's sphere-packing proof in the Flyspeck project. Leonardo de Moura created Lean at Microsoft Research, and Mathlib is its shared library of mathematics. The doubled constant would bring this checking to a recent, unrefereed, partly AI-written claim.

## 21 · honest — What finishing row 7 would change
To sum up. Finishing this row would give the doubled constant, checked by machine from start to end. In dynamics, it would give a lower bound on stretching rates of torus maps, a fact already claimed on paper. In potential theory, Theorem J is new, but no applied use is known. In cryptography, filters, codes, root-finding and quasicrystals, nothing changes. Those fields are reached by the area, not by this result. And no human expert has checked any of this.
