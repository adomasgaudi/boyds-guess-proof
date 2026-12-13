# Thread 2 — "Why it's stuck": the stop of 12 Dec 21:15, the explain round, the gap-pattern law, and the narrated decks

AI-only, unrefereed. Times local (UTC+2).

## 1. How the question arose

On the evening of 12 Dec the owner pushed on three points within half an hour (all quoted from `COORD` and its 13 Dec summary):

1. 20:41 — "what are we making progress on? what can we have more hope to finishup?" The coordinator's honest ranking (`COORD 18:41Z`): (1) search for d = 32–34, mechanical; (2) k = 5 at 73–74, routine Arb verification; (3) k = 4 at 41–43 via OPUC, "the one real research bet". "Little hope with current tools: k = 4 at 35–40 … k = 5 at 35–~65 … That needs new mathematics."
2. 20:43 — the owner looked at the certificate borders 22, 31, 44, 75 (k = 2…5) and asked whether this "pattern … of what we couldn't proove" is a coincidence; "have an agent analyse this coincidence". → gap-pattern agent (`GAP`).
3. 21:08 — "k4 done ?" … "but it says numberical for that gap". The coordinator: "'Numerical' on the board means **not proved**."

Then (summary list, `COORD 2026-12-13T08:06Z`): "okay so what is the strategy stop all agents and have them create diagrams and visual and explanations in detail why they are failing and what strategies they've tried and plan to try", "no more numerical number crunching", "brains only from now on". This is an **owner decision** ([DECISIONS.md](DECISIONS.md) D-O6).

## 2. The stop, executed (21:11–21:15)

The coordinator wrote [explain/BRIEF.md](../../boyd-cowork/explore/f345_code/explain/BRIEF.md) ("Explain brief (all agents, 12 Dec 21:15)") and messaged every running agent (`COORD 19:11Z`):
- kill only your own processes; "No new runs of any kind, not even small float checks; use only numbers already in logs and md files";
- write `explain/<NAME>.md` + at least one hand-made SVG (white background, one accent #2563eb, one warning #dc2626; label [N]/[P]/[C]);
- sections: goal, why it fails (the exact quantity, its value, the number needed, the mechanism), strategies tried (table), plan (ranked, with cost and kill rule), honest risk. Cap 40 minutes.

What was stopped, with resume points recorded:
- **Search** at d = 32 ≈ 90 % (per-worker checkpoints in [SEARCH-LOG.md](../../boyd-cowork/explore/f345_code/search/SEARCH-LOG.md)).
- **k = 5 fork 3**: d = 74 Arb verification 4 of 79; d = 73 0 of 80 verified (probe passed); d = 72 probe incomplete ([explain/K5.md](../../boyd-cowork/explore/f345_code/explain/K5.md) §7, with exact resume commands).
- **Confinement probe** for k = 4, d = 41 (PID 27552) killed with no verdict ([explain/CONFINEMENT.md](../../boyd-cowork/explore/f345_code/explain/CONFINEMENT.md) status line).
- **OPUC staged design at d = 41** killed "before it printed anything" ([K4-OPUC.md](../../boyd-cowork/explore/f345_code/K4-OPUC.md) §6).

Rule enforcement afterwards: a Lean helper agent ran exact-arithmetic Python; the coordinator called it a breach of "brains only" and told T8 to stop (`COORD 21:33Z`, 23:33 local). Whether *compiled Lean* used to generate certificates breaks the rule was put to the owner as a question (`COORD 22:35Z`); no answer is recorded in the transcript.

## 3. The explainers (12 Dec 21:11–21:24)

All in [explain/](../../boyd-cowork/explore/f345_code/explain/), each with SVG diagrams:

| File | Author agent | One-line verdict |
|---|---|---|
| [SEARCH.md](../../boyd-cowork/explore/f345_code/explain/SEARCH.md) + SEARCH-cost.svg | search fork | proved to 31, d = 32 at 90 %; cost ×1.62/degree; k-restricted search dead (see [01](01-SEARCH.md)) |
| [K5.md](../../boyd-cowork/explore/f345_code/explain/K5.md) + K5-value-vs-d.svg | fork 3 | 75 is a campaign position, not a wall; method limit ≈ 67; m = 4 wall ≈ 47.5 |
| [CONFINEMENT.md](../../boyd-cowork/explore/f345_code/explain/CONFINEMENT.md) + 2 SVGs | confinement fork | Schur–Cohn annulus moved k = 4 from 46 to 44; "the ring is global" caps the gain |
| [EQUI.md](../../boyd-cowork/explore/f345_code/explain/EQUI.md) + 2 SVGs | EQUI | error √(log d/d) ≈ 0.30–0.33 > scale 1/k = 0.25 at d = 32–43: dead |
| [GAS.md](../../boyd-cowork/explore/f345_code/explain/GAS.md) + 3 SVGs | GAS | extremal measure clusters on ~23 atoms; one-body arithmetic cannot see it |
| [OPUC-PICK-KEYS.md](../../boyd-cowork/explore/f345_code/explain/OPUC-PICK-KEYS.md) + 3 SVGs | OPUC | coupling + R(z⁴) keys is the live lead; m = k − 1 binds next ("staircase") |
| [GAP-PATTERN.md](../../boyd-cowork/explore/f345_code/explain/GAP-PATTERN.md) + 2 SVGs | GAP | the law below |

Also: a "Why it's stuck" board on the owner's Workspace v2 artifact, live at 21:16 (`COORD 19:16Z`; boards are archived by the boards-update session).

## 4. The gap-pattern law (GAP-PATTERN.md, 12 Dec ~21:09)

Question put to the agent (`COORD 18:43Z`): are 22, 31, 44, 75 "a coincidence or a law?"; fit d0(k); explain the jump at k = 5; compare with the search wall; relate to Boyd's extremal ratio d/k = 3.

Answer ([GAP-PATTERN.md](../../boyd-cowork/explore/f345_code/GAP-PATTERN.md), status line and §2, §6):
- **A law of the certificate method, not of the problem.** The method's own float limits are d*(k) = 7, 17.6, 31.0, 47.5, 66.9, 89.7, 113.6 for k = 1…7. Fit on k = 1…5: d* = 1.54 k² + 5.67 k (residuals < 0.4); it predicted k = 6 (89.7, observed 89.7) and k = 7 (115.4, observed 113.6) before those runs finished.
- **Mechanism.** In D = d/k, the condition m = k at the top reads Λ_k(D) := loss_k(D) + rem_k(D)/k < μ + ε/D, with μ = 1 − θ^(−1/2) (the d → ∞ margin) and ε = 2 L_B (cosh L_B − 1). The cyclotomic loss decays only like 1/√D (the certificate LP is an Erdős–Turán theorem at that rate), while μ is fixed; each extra inside root adds roughly a constant (~0.03) to the 1/√D coefficient λ_k. At every threshold the loss is 0.122–0.145.
- **The jump at k = 5 (75)** "is mostly campaign position": the method's float limit is ~67; fork 3 had worked downward from 80 and not yet hit the wall.
- **The gaps** are where this quadratic certificate front meets the search wall at d ≈ 31 (cost ×1.6/degree). k = 3 has no gap only because d0(3) = 31.0 happens to equal the search front: "a coincidence of two independent cost curves". Boyd's ratio d/k = 3 plays no role.
- **Single most effective change:** lower λ_k at m = k by removing the inside-root relaxation *and* the Schur remainder together — exactly the coupled Verblunsky LP of K4-OPUC. Projection: closes k = 4 to about 32–36 and k = 5 to about 48 (where the m = 4 wall binds). "All of these are float projections, not proofs." What would *not* help: a sharper remainder alone (≤ 4 degrees), more cyclotomic keys, more CPU.

This prediction was borne out in part the next morning: the coupled LP was the route that produced the first new k = 4 degree (d = 41; [04-OPUC-COUPLED-D41.md](04-OPUC-COUPLED-D41.md)).

## 5. The k = 5 explanation (explain/K5.md)

- Proved: every d ≥ 75 (75 at 18:57, 76–77 at 18:28, 78–80 at 14:54, plus the higher stages); 73 and 74 pass probes only.
- Practical reason for 75: per degree ~3 h (design 25 min, probe 6–15 min, Arb verification of ~80 certificates ~2.3 h, final check).
- Structural reason: float maxima of g_5 shrink ~0.0005 per degree (0.9927 at d = 80 … 0.9957 at 72) while the rigorous x-cell corner evaluation eats ~0.005 (slope lam ≈ −8 at nx = 160; nx = 480 cut it to ~0.002).
- Plan table: 67(69)–74 by continuing fork 3 (~25 CPU h); 48–67 needs confinement for m = 5 or the coupled LP; 32–47 needs an m < k analogue of the coupled LP or new arithmetic (equidistribution at scale 1/k, or the pull-back principle).
- On 13 Dec the k = 5 downward campaign was **not** restarted (the 07:59 restart covered only the search and OPUC, `COORD 05:59Z`).

## 6. The narrated presentations (12 Dec 21:16 → 22:22)

Owner: "use these new voices create presentations" (with an image of the voices). The `DECKS` agent built [boyd-stuck/](../../video/explainers2/boyd-stuck/index.html): eight self-contained HTML decks (overview + the seven explainers), each with a different local TTS voice (Phonon 31M, Ming-3.0-tts 0.5B, Qwen3-TTS 1.7B), MP4s, scripts in `scripts/*.json`, and an automatic Whisper check of each narration ([check/summary.json](../../video/explainers2/boyd-stuck/check/summary.json): WER 2.4–5.4 %; one technical term, "Schur" on slide 3 of the gap-pattern deck, scored as not clearly heard). Content was taken from the explainers; no new mathematics.
