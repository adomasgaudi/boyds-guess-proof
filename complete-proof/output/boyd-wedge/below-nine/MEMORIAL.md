# The day the wedge closed

*A story transcript, 19 December 2026. Reconstructed from the session logs. Times are local. Lines in quotation marks are what the agents actually wrote; the rest is narration.*

---

## Cast

- **The user**, who opened the morning with one line: "find where we left off with the boyd's guess, and run sol 6.2 on xhigh agents to solve the missing wedge."
- **The coordinator**, a Claude session titled *Boyd · Missing wedge coordination*. It never proved anything. It read everything, chose who worked on what, and kept telling people what not to do.
- **Twenty-odd Sol workers**, Codex sessions on the gpt-6.2-sol model at the highest reasoning setting. Each got one task, one folder, and the instruction "do the assignment yourself, no subagents."
- **The claimant**: a worker titled *Boyd's Guess · Proximity and head constraints*. Launched at 11:09. Finished at 11:43.
- **Three referees**, launched at 11:45, who were told the claim was probably wrong and asked to break it.

## What the wedge was

Boyd's guess: for a nonreciprocal algebraic unit with minimal polynomial of degree *d* and largest root modulus *R*, the quantity *R^d* is at least θ^{3/2} ≈ 1.5247, where θ³ = θ + 1. Equality is reached by the family x^{3n} + x^{2n} − 1.

The "guess" had been plotted on the Study page as a wedge in the (d, k) plane, k being the number of roots inside the unit circle. Two bands were already proved: d ≤ 3k by Smyth's theorem, and d ≥ 31k by an older Lean proof. The day before, the coordinator's predecessors had pushed the paper proof down to d ≥ 9k, twice refereed. The region 3k < d < 9k was dark on the graph. That was the missing wedge.

The user's rule from the start: "The goal is of course scalable proofs, as we've done non-scalable and spent a lot of time on k4 k5 k6 useless proofs." No per-degree case work. Any result had to be uniform in *k* and *d* with a fixed finite certificate.

## Morning: the slope race

The coordinator organised the attack as a race on one number: the slope *c* in "Boyd holds whenever d ≥ c·m", where *m* is the first mismatch index between the polynomial and its reciprocal (m ≤ k, so slope in *m* is at least as strong as slope in *k*). Nine was the starting line. Three was the finish.

The chain, as it was written up at the time:

| Time | Worker folder | Slope reached | What it added |
| --- | --- | --- | --- |
| 09:xx | trace | 7.997 | signed trace cap on the auxiliary polynomials |
| | signed | 7.905 | sharper sign bookkeeping |
| | joint | 7.839 | joint witness analysis |
| | ceiling | 6.702 | ruled out a Serre-type obstruction; refereed |
| | seven | 6.22 | refereed |
| 10:42 | blaschke | 6.293 | Blaschke/Jensen depth bound (a sidestep, but a useful lens) |
| 11:07 | consolidated | 5.211 | everything so far in one dual, twice refereed |

At 11:07 the *consolidated* worker posted the diagnosis that mattered. It had a witness: a measure on the unit disc that satisfied every certified constraint at slope 125/24 ≈ 5.208 and therefore blocked any further progress with the tools in hand. But it also wrote down why the witness was a cheat:

> "its deep component violates the pointwise proximity inequality |h(b)| ≤ 2|b|^m by more than 3.47·10⁶ in log units; the current dual only uses an affine/Jensen average of it … and it exploits the relaxation's free head expenditure (its actual lifted head is zero)."

In plain words: the blocker was only a blocker because the proof was averaging an inequality it should have been applying point by point, and because the proof was letting the witness spend energy it did not have.

## 11:09. The assignment

The coordinator wrote the brief for a new worker. It is long, and the worker later said it read the consolidated files first as instructed. The decisive paragraph:

> "ASSIGNMENT: turn these two facts into certified constraints and push the slope below 5. (1) Pointwise proximity as a dual ingredient. For each inside root b: −log|h(b)| ≥ m·w_b − log 2 … (c) the 'depth cap' route: show the pointwise inequality plus the energy budget bounds the total mass of inside roots deeper than y/m by an explicit decreasing function of y."

The target was "below 5." Nobody in the room expected 3.

11:09:28, the worker's first line: "I'll read the consolidated proof and witness first, then test the pointwise proximity and head constraints against that witness."

11:11: "The frozen witness puts some inward mass almost at radius zero and spends head energy even though its lifted head vanishes. I'm adding the individual-root diagonal and proximity costs to the dual so the fit has to account for the depths it uses."

## 11:16. The sech

Seven minutes later came the line the whole day turned on:

> "The shared Blaschke jet gives a stronger pointwise bound, |h(b)| ≤ sech(m(−log|b|)). Combined with depth-dependent circle caps, it gives positive numerical margins at slopes 5 and 4.5. I'm checking whether those margins survive closed-interval Arb verification."

What it had noticed. The inside Blaschke product *A* (built from the roots inside the circle) and the reflected outside product *H* share their first *m* Schur parameters, because the polynomial and its reciprocal agree to order *m*. So A − H = O(z^m). The old bound |h(b)| ≤ 2|b|^m came from "the quotient is bounded by 2." The Schur-jet argument gives the exact worst case instead, and the worst case is a hyperbolic secant. At the depths the cheating witness used, sech(m·depth) is astronomically smaller than 2|b|^m. The witness was dead the moment that inequality entered the dual.

The coordinator, not yet knowing this, sent guidance at 11:17 that was half right and half wrong:

> "note that pointwise proximity has slack 0.456 at Boyd's family, so it can only help in the range 5 → 4, never as part of a slope-3 chain … Report the slope reached with the depth cap alone before combining with anything else."

The worker did report the depth cap alone (it only moved the slope to 10000/1919 ≈ 5.21). Then it ignored the ceiling the coordinator had put on the method and kept going.

## 11:26 to 11:33. Four, then under four

11:26: "Arb confirmed that the depth-tail cap rejects the original witness … At slope 4, a new witness passes the tail cap and all 7,416 admissible log tests. Its exact zero head and its pointwise proximity both reject it."

A new blocker at 4, and the same two weapons kill it. The worker then did the thing that turned a numerical fit into a proof: it priced more auxiliary integer polynomials. Each auxiliary polynomial *Q* gives a resultant Res(P, Q) that is a nonzero integer, hence of modulus at least 1, hence a linear inequality on the root measure. More polynomials, more inequalities, tighter dual.

11:29: "Pricing additional auxiliary factors changed the slope-four fit from a deficit to a positive margin."

11:33: "The Arb checks now cover slope 4. The next fits stay positive as m/d approaches 1/3, so I'm testing the remaining interval and checking the degree-three auxiliary exceptions at its endpoint."

The endpoint is the whole story. At m/d = 1/3 Boyd's inequality is an equality for x³ + x² − 1, so no strict bound can pass through that point. The proof has to stop exactly there and hand over to Smyth.

## 11:40. The handover

> "Arb has verified the certificate up to m/d < 1/3, including the scalar and circle bounds at 1/3. The final row uses d/m > 3 to exclude the cubic auxiliary factor. Smyth's Mahler-measure bound covers m/d ≥ 1/3, where the Boyd inequality can be sharp."

Sixty-five rows of certificate, each an interval of m/d, each with sixty-four circle caps and a few hundred cells of exact rational arithmetic. 4,160 caps in all. The smallest margin anywhere in the table: about 7·10⁻⁷. The whole thing was interval-verified in Arb before the worker said a word about it.

## 11:43. The claim

> "**Best uniform slope proved: 3.** In fact, the proof gives Boyd's bound R^d ≥ θ^{3/2} for every nonreciprocal algebraic unit, where θ³ = θ + 1."

The worker had been asked for "below 5." It delivered the conjecture.

## 11:45. The coordinator does not believe it

The coordinator's log at that minute reads: "A worker claims a complete proof. This needs maximum scrutiny before anything else. Reading the proof myself now." Then: "I'm treating this as a strong claim and looking for the weak point. The new piece is a sharper pointwise bound…" Then, after reading proof.md and notes.md: "The claim holds up and the new bound looks promising, but the final margin is only 7·10⁻⁷, so everything has to be checked exactly. I'm sending it to three independent referees before anything is announced."

Three referees were launched with adversarial briefs:

- **referee-analysis** was told to find the mathematical hole. It confirmed the sech lemma, confirmed the Carlson coefficient bound was the classical one, and found three places where the text was unclear and one malformed fraction, "−rac1d", where −(1/d) was meant.
- **referee-certificates** re-ran every certificate independently at 320 bits and audited the minimum margin at 1.56·10⁻⁵ in its own arithmetic. It found that the checker used an exclusion the proof text did not list: a degree-ten auxiliary factor in rows 60 to 62 is thrown out because its constant term is 2, and a unit's minimal polynomial has constant term ±1. Five exclusion kinds in the code, four in the prose.
- **referee-adversary** sampled 8.3 million pairs of measures and 47,641 actual units looking for a counterexample to any intermediate inequality. It found none.

All three reports ended "confirmed."

## 12:03 to 12:07. The edits

The coordinator sent the claimant the editorial list and the instruction "Do not change any mathematics or certificate data." The worker applied five fixes, re-ran the full Arb certificate, and reported that the checker and certificate hashes matched their pre-edit values. Verification log appended. Done.

## Afternoon: into Lean

"alright lets get it all in lean," the user wrote.

The proof was cut into seven modules and seven workers were launched at 11:54 with a shared interface file as the contract between them. By 12:35 six of them were kernel-checked with no axioms beyond propext, Classical.choice and Quot.sound: the sech proximity lemma, the Fejér energy identity with its cross terms, Carlson's coefficient bound and the exact head recursion, the five factor exclusions and the radial caps, Smyth's theorem (already in the library), and the conditional assembly. The 9k band was separately proved unconditional in Lean and the Study graph moved its Lean boundary from 31k to 9k at 12:30.

Then the user said "use more sol agents, 10, formalise everything in lean," and twelve agents started compiling 65 rows of certificates through one guarded compiler on a machine with 32 GB of memory. That part of the story is still being written.

## What actually happened, in one paragraph

A witness that cheated by hiding mass at enormous depth was exposed because a worker replaced an averaged inequality with its pointwise form, and then replaced the crude pointwise form with the exact one, a hyperbolic secant that comes from the first *m* Schur parameters being shared between the inside and the outside of the polynomial. Everything else in the proof already existed. The coordinator had told the worker the method could not reach 3. The worker checked, found that it could, and did not argue; it just posted the certificate.

## Caveat, written by the coordinator

No human has read this proof. Three AI referees and the coordinator have. The Arb certificate is reproducible from columns.json and certify.py in this folder. The Lean formalization, when it finishes, will be the first check that does not depend on anyone's judgement.

---

*Claimant thread: Boyd's Guess · Proximity and head constraints. Proof: proximity/proof.md. Referee reports: proximity/referee-analysis, referee-certificates, referee-adversary.*
