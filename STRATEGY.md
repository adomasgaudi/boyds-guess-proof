# STRATEGY — 20,000-mile view (exploration, not a fixed claim)

> Rewritten 2026-12-08 about 19:00 Vilnius time, from the files named below. Project state in detail: `HANDOFF.md`. Live work: `board/STATUS.md`.

**Goal (2026-12-08 evening, provisional, will change):** find out whether the constant (log 2)/4 in Dimitrov's Schinzel–Zassenhaus theorem can honestly be raised, and if so, get the improvement checked well enough (independent referees, a counterexample hunt, prior art, ideally a specialist) to be worth mathematicians' attention. The user's aim, in his words: "something worthy of mathematicians' attention to post on LinkedIn, something that Levent Alpöge would conceivably do, not Riemann level but close to newsworthy". A checked improvement would come near that aim (rated S1 I2 in `FINDINGS.md`: a note for specialists), short of newsworthy by a little. Not met yet: what we have is a **claimed** proof.

Stance: we work from cool ideas towards what is true, and from true facts towards new ideas. Leads are bets, and each one can die. A dead lead is a result: log it in `FINDINGS.md`. Never bend a finding to fit this goal.

## Leads, ranked by what is still open

| Lead | Where it stands | Source |
|---|---|---|
| **Claimed improvement of Dimitrov's constant.** Theorem J (a multi-length hedgehog inequality) gives n·log house(α) ≥ 0.2114 for all α from Dimitrov's argument alone, 0.3781 for reciprocal α, and with Smyth's theorem **log θ₀ ≈ 0.2812 for every non-cyclotomic algebraic integer** (+62% over 0.1733). A second route sharing no step (convexity of log capacity in log spike lengths) reaches the same 0.2812. | **Claimed, not a result.** Two AI re-derivations of Theorem J found no error; no human has checked; the second route has no referee yet. Line-by-line referee (`explore/REFEREE-SN.md`) and counterexample hunt (`explore/STRESS-SN.md`) are being written. | `explore/SN-ATTEMPT.md`, `explore/PROVABLE-GAIN.md` |
| **Conjecture A (sharp two-length hedgehog bound), equivalently the circle inequality (S_n).** Would give ½·log((√17 − 1)/2) ≈ 0.2228 from Dimitrov's argument (its ceiling), and ≈ 0.4457 for reciprocal α without circle conjugates (just above Pritsker). | **Open conjecture.** Proved in special cases (n = 1, regular directions, profile paths); an obstruction shows dissymmetrization cannot reach the cases that matter; no counterexample numerically. | `explore/DIMITROV-CONSTANT.md`, `explore/DIMITROV-CONSTANT-CHECK.md`, `explore/TWO-LENGTH-PROOF.md` |
| **Novelty.** No improvement of (log 2)/4 since 2019 found; no multi-length hedgehog bound found in print. | Dubinin's 2014 book and 2018 problems chapter seen only through snippets (~25 pages unread). No specialist asked. | `explore/PRIOR-ART-2.md`, `explore/DUBININ-SOURCES.md` |
| **Cheap upgrade:** if Dubickas's non-reciprocal bound 0.3096 holds for all n, both routes give a general constant 0.3096 (+79%). | Original paper not read (paywalled); three secondary sources say so. | `explore/PROVABLE-GAIN.md` §7 |
| Earlier leads (Mandelbrot liar, hidden-liar theorem and Lehmer identity, in-range branch points, Berry phase, O-4 residue). | Checked and mostly known in other words; Lean-checked pieces exist. Low priority, kept as material for the origin story. | `explore/MANDELBROT-LIAR.md`, `explore/LEHMER-PARADOX.md`, `explore/EXPLORE-1.md`, `explore/PRIOR-ART-1.md` |

## Where we are now

| | |
|---|---|
| **Settled** | Gödel question answered, no escape (`math/CORE.md` Thm 6.1). Circle-valued truth is restatement (`math/`, `review/`). Mandelbrot liar: true, Lean-checked, known (Grim 1993). Dead targets: first Lean proof of Dimitrov (solved 12 times), Weyl from GRH (hard step public). |
| **Claimed, under check** | The improved constants above. Until the referee and stress checks pass, no post, deck, board frame or paper states them as results. |
| **Running** | Referee and stress agents on the claimed proof; paper rebuilt around it (draft, must carry the "claimed" label); board and deck agents (`board/STATUS.md`). |
| **Next** | 1. Read the checks; kill or downgrade on any gap. 2. If they pass: the user decides on a specialist's read and on Fable referees; read Dubickas; then update post draft 2, decks and board, labelled honestly. 3. Keep attacking (S_n) for the sharp 0.2228. 4. A Lean version is far off (needs a new two-length construction). |

## Goal history (newest last; kept so the changes of direction stay visible)
- **Proposal (P0):** is Gödelian incompleteness an artifact of bivalent, static semantics? Test with circle-valued truth and monodromy, machine-checked in Lean. (`PROPOSAL.md`)
- **After P0 (2026-12-08):** pin down, machine-checked, what circle-valued/monodromic truth adds over ℤ/2, Kripke and revision theory, and show it cannot remove Gödel incompleteness, unless O-4 gives a new theorem.
- **After RETHINK-1 (2026-12-08):** P-track closed as "answered: no escape"; live question: what does the topology of the truth value add to self-reference? O-4 gets one try. (`PLAN.md` §5)
- **After O-4, EXPLORE-1 and PRIOR-ART-1 (2026-12-08 afternoon):** find one small, true, checkable fact about self-reference that a mathematician would stop for; look at self-reference in the complex plane (deck groups, entropy, branch points, Galois monodromy); check every lead against the paradox-dynamics literature (Grim, Mar, Hellerstein, Lind).
- **After TARGETS-2, DIMITROV-CONSTANT and the proof attempts (2026-12-08 evening):** the goal line at the top. The self-reference leads turned out known; the outside-target scout found the Dimitrov constant as a concrete, checkable gap.
