Superseded by POST-DRAFT-4.md

# POST-DRAFT-3: LinkedIn draft for mathematicians (NOT POSTED)

> Status: draft only. Not posted, not sent, not shared anywhere. Do not post before the checks in "Before posting" below.
> Last updated: 2026-12-08 19:15 (Vilnius time).
> Replaces draft 2 as the lead candidate: draft 2 asked about an open conjecture (Conjecture A); this one reports a claimed proved inequality (Theorem J). Draft 2 stays in place for comparison.
> Headline rule (from `rethink/RETHINK-2.md` §2, K1): the "+62% / 0.2812 for every α" figure is mostly Smyth's 1971 theorem and must not lead. What is ours: 0.378 for reciprocal α (new only where conjugates lie on the unit circle, previous best 0.1733) and 0.2114 from the hedgehog step alone.
> Prior art: `explore/PRIOR-ART-3.md` did not exist when this draft was written (19:05 Vilnius). The novelty paragraph uses `explore/REFEREE-SN.md` §6 and `explore/NOVELTY-QUICK.md`. If PRIOR-ART-3 reports prior art, the post must say so plainly, or not be posted.
> Visual: `post/dimitrov-figure-3.svg` (1600 × 1180), made by `post/dimitrov-figure-3.js`; numbers in `post/dimitrov-figure-3.facts.json`.

---

## The post

**A per-arc version of Dubinin's hedgehog inequality, and what it does to Dimitrov's Schinzel–Zassenhaus constant. Proved by AI agents, refereed by an AI agent, not yet checked by any human. Is it known?**

Where this came from: my first prompt to Claude was to prove Gödel's incompleteness theorem false using "the looping, rotational aspect of imaginary numbers". That was wrong, and the agents said so. Following what *was* true (self-reference as dynamics on the circle, then Mahler measure and Lehmer's problem) led, a few steps later, to Dimitrov's theorem. Last time I asked whether a two-length hedgehog conjecture was known. That conjecture is still open. But the attempt on it produced something weaker that the agents claim to have proved.

The theorem. Dimitrov (arXiv 2019, Annals) proved the Schinzel–Zassenhaus conjecture: an algebraic integer α of degree n that is not a root of unity has house(α) ≥ 2^(1/(4n)), i.e. n·log house(α) ≥ (log 2)/4 ≈ 0.1733. The constant comes from one step: Dubinin's bound on the transfinite diameter of a hedgehog (a star of radial segments), which charges every spike at the longest spike's length.

What is claimed (call it Theorem J). Write a capacity-1 hedgehog through its exterior Schwarz–Christoffel map, so that its spike lengths become the maxima h_k of a product H(u) = ∏|e^(iu) − z_j|^(q_j) on the arcs between the z_j. Then for every λ > max h_k,

 (1/n)·Σ_k m(h_k/λ) ≥ 2π·log(λ/(λ − 1)), with m(ρ) = 2∫₀^ρ (arcsin s)/s ds.

With all h_k equal this is Dubinin's bound again. With two spike lengths it is strictly better: n spikes of length ≤ a and n of length ≤ b ≤ a give d(K)ⁿ ≤ aⁿ·(1 − 2^(−1/2)·e^(−m(r)/(2π))), r = (b/a)ⁿ.

What it gives, stated so that the credit goes where it belongs:
• Reciprocal α whose conjugates include some on the unit circle (Salem-like numbers): n·log house(α) ≥ 0.378. Spikes from conjugates on |z| = 1 have length exactly 1, and the new inequality charges them at 1 instead of at the longest length. For this class the best bound we found in print was Dimitrov's 0.1733. This is the part that is ours. (For reciprocal α with no conjugates on the circle, Pritsker's 0.4407 from 2021 is already better.)
• From the hedgehog step alone, every α: 0.2114 instead of 0.1733 (+22%). The two-length conjecture from last time would give 0.2228; that is still open.
• Combined with Smyth's 1971 theorem (non-reciprocal α have n·log house ≥ log θ₀ ≈ 0.2812, θ₀ the plastic number), every α gets 0.2812. That number is Smyth's, not ours. The honest statement is: the hedgehog step is no longer the bottleneck in Dimitrov's argument; Smyth's bound is.

Whose ideas these are. The argument is fedja's 2011 MathOverflow proof of the one-length inequality, run with one maximum per arc instead of one global maximum. Its key lemma is already in the public Lean proof of Dimitrov's theorem (LayerCake.observation in mlgraham/lean-eval-dimitrov-submission). The chart is Eremenko's answer in the same MathOverflow thread. Dubinin's hedgehog theorem and Dimitrov's reduction are used unchanged. The new step is short: keep each arc's own maximum, and notice that unit-circle conjugates give spikes of length exactly 1. A specialist may well call that routine, or know it already.

How far it is checked:
• Two proofs by AI agents, by different routes. The second shares no step with Theorem J (convexity of log capacity in the log spike lengths, plus a Dubinin bound with a central disk). It gives 0.329 for reciprocal α, and so the same 0.2812 overall.
• One hostile AI referee, which checked Dimitrov's reduction (through a verbatim reading of the arXiv version), read fedja's and Eremenko's answers and the Lean lemma itself, and reproduced every constant independently. Verdict: "correct as far as I can tell", with attribution fixes and no change to any number.
• One numerical attack, written from scratch: 5,379 random hedgehogs, plus each step of the proof checked by quadrature on 400 more. No violation beyond rounding (≤ 3·10⁻¹⁵). On real algebraic integers the bounds hold with wide room: the smallest n·log house found is 0.4218 (x³ + x² − 1), and 1.18 for reciprocal ones.
• Not done: no human has checked any of it. Nothing is in Lean. All four checks are the same model family reading the same files, so their errors need not be independent.

Is it known? We found no improvement of (log 2)/4 since 2019 and no per-arc or two-length form of Dubinin's or Konyagin–Lev's inequality. We did not search zbMATH or Google Scholar's citations of Dimitrov, and Dubinin's 2014 book (Ch. 4) is unread. If you know this hedgehog literature: is Theorem J known, an exercise, or wrong? I would genuinely like to know.

Cost so far, approximately: about 4.3 million output tokens (about 0.9 billion counting cached re-reads), from the session logs at 19:05 Vilnius time. On my €200-a-month subscription the project had used about 5% of one week's usage limit at 17:10, at 1.9 million output tokens; it has grown since.

---

## Visual (below the text)

`post/dimitrov-figure-3.svg`: lower bounds c in n·log house(α) ≥ c, one row per class of α. Grey: published results (Dimitrov 2019 0.1733 and his Theorem 6 0.3466; Pritsker 2021 0.4407; Smyth 1971 0.2812). Blue: claimed here (0.2114 hedgehog-only; 0.378 and the second route's 0.329 for reciprocal α with circle conjugates; the combined 0.2812, labelled as set by Smyth's bound). Dashed: Conjecture A, 0.2228, open. Footer states how far it is checked and that no human has checked it.

## Sources for every claim

| Claim | Where |
|---|---|
| Honest headline; +62% must not lead; what is ours | `rethink/RETHINK-2.md` §2 K1; `explore/REFEREE-SN.md` §2, Theorem R ("What the honest headline is") |
| Theorem J statement, m(ρ), Corollary J2 formula | `explore/SN-ATTEMPT.md` Verdict item 2 |
| 0.211427 (x\* = 2.3296276), +22.0%; 0.378072; 0.281200 | `SN-ATTEMPT.md` Verdict item 3; reproduced in `explore/referee-sn-verify.log` line 4; recomputed in `post/dimitrov-figure-3.facts.json` |
| Unit-circle spikes charged at length 1; 0.378 binding at the no-circle case | `REFEREE-SN.md` §2, Theorem R |
| Previous best for reciprocal α with circle conjugates was (log 2)/4 | `REFEREE-SN.md` §5 item 7 and §6; `explore/PROVABLE-GAIN.md` Verdict ("Which α this is new for") |
| Dimitrov Thm 6 (log 2)/2; Pritsker 0.4407 no-circle only | `PROVABLE-GAIN.md` Verdict; `explore/NOVELTY-QUICK.md`; `REFEREE-SN.md` §6 |
| Smyth: non-reciprocal M(α) ≥ θ₀, so n·log house ≥ log θ₀ for every n | `REFEREE-SN.md` §1.3; `PROVABLE-GAIN.md` Corollary G′ |
| Conjecture A, 0.2228, open | `SN-ATTEMPT.md` Verdict ("(S_n) itself: still stuck"); `post/POST-DRAFT-2.md` |
| fedja 2011, Eremenko's chart, LayerCake.observation = Lemma L, "two-line refinement", "routine" risk | `REFEREE-SN.md` Verdict, §1.2, §5 items 1–2 |
| Second route, 0.329, no shared step | `PROVABLE-GAIN.md` Verdict, Theorem R′ |
| Referee read sources itself; constants reproduced; verdict quote | `REFEREE-SN.md` header and Verdict |
| 5,379 random hedgehogs; ≤ 3·10⁻¹⁵; 0.421799; 1.18 | `explore/STRESS-SN.md` Verdict, §2.1, §2.4, §3.1 |
| Correlated checkers | `RETHINK-2.md` §2 K5 |
| Novelty search and what was not searched | `REFEREE-SN.md` §6; `NOVELTY-QUICK.md` |
| Dimitrov arXiv 2019, Annals | `explore/TARGETS-1.md` §1; `REFEREE-SN.md` header |
| Origin story | `post/ORIGIN.md` item 1; `post/POST-DRAFT-2.md` |
| Cost | `node cost/count-tokens.js` run at 19:05 Vilnius: 4,317,564 output tokens, 911,492,106 in all; weekly share `cost/SUBSCRIPTION.md` (17:10 snapshot) |

## Weakest claims

1. Novelty. The new step is short, the argument it refines is public and formalised, and prior-art checks so far are AI searches with zbMATH, Scholar citations and Dubinin's book unread. `explore/PRIOR-ART-3.md` was still running.
2. Correctness rests on AI checks only, all from one model family.

## Before posting (the user's decision; `RETHINK-2.md` §3–§4)

1. Read `explore/PRIOR-ART-3.md`; if it finds Theorem J or the 0.378 bound, rewrite or drop the post.
2. At least one human specialist read (candidates named in RETHINK-2: Pritsker, Dimitrov, Dubinin), or a Lean check of the per-arc lemma on top of the public Lean proof.
3. RETHINK-2 recommends LinkedIn last, pointing to a preprint and a Lean proof, not to markdown files.
4. Refresh the cost and the weekly-window share.
