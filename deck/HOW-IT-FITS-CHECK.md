# Check: "How it fits, tonight" deck

Deck: https://claude.ai/artifact/AeRL22MH57i4dcVdypBmGP (Slides type, 13 slides, version 1796758982-4000, published 21:43 Vilnius, 8 Dec 2026). Narration: `deck/NARRATION-HOW-IT-FITS.md`. Generator, clips and scripts: session scratchpad `fit/` (gen.js, render-fit.mjs = math-test/render.mjs lexicon path, check.js).

## 1. Facts against sources
| Slide | Claim (slide and narration) | Source checked | Result |
|---|---|---|---|
| path | Four stops: Gödel closed; self-reference true but known; two outside targets taken; Dimitrov constant live | board/gen3-plan/map.js (the map), HANDOFF.md §1 items 2–5 | PASS |
| godel | No truth-value scheme escapes incompleteness; circle-valued truth restates known work (revision theory) | AGENT-ONBOARDING §2; HANDOFF §1.2 (CORE Thm 6.1; revision theory, Post, Lawvere) | PASS |
| liar | Doubled liar with probabilities is z² + c; classical liar = centre of period-2 bulb (c = −1); checked in Lean; known in other words, Grim 1993 | AGENT-ONBOARDING §2; HANDOFF §1.3; ProductLiar.lean | PASS (period-2 bulb is the disc of radius 1/4 centred at −1: drawn so) |
| targets | First Lean proof of Dimitrov already done by others; Weyl bound from machine-checked GRH: hard step public; constant survived | dimitrov/STATUS.md; explore/WEYL-FEASIBILITY.md verdict 1; HANDOFF §1.4 | PASS ("12 times" in HANDOFF not repeated: STATUS.md does not show the count) |
| lead | n·log house(α) ≥ (log 2)/4 ≈ 0.173, Dimitrov 2019, α algebraic integer, not a root of unity | HANDOFF §2 background; (log 2)/4 = 0.17329 recomputed | PASS |
| overtaken | Ours 0.211 (hedgehog only) and 0.281 (with Smyth), now superseded; He + shou give (log 2)/2 = 0.347; AI check no error; no human | PREPRINTS-CHECK Verdict 1–2; FINDINGS-AUDIT F271/F273; (log 2)/2 = 0.34657 recomputed | PASS |
| plan | Three legs; non-units and non-reciprocal (He) proved in Lean, no sorry, standard axioms; reciprocal: Theorem J itself compiles in Lean (theorem_J, standard axioms; freezer = prover), rest of leg not done; all-α house ≥ 2^(1/(2n)) not yet | lean/HE-LEG.md (three frozen statements incl. house_ge_of_not_unit proved; house_ge_doubled not); lean/THEOREM-J-LEG.md status IN PROGRESS; NEXT-TARGET §1 | PASS |
| dubinin | Dubinin's 2014 book Exercise 4.4(7), pp. 120–121, asks Conjecture A with n = 2 (four spikes, two lengths, cross); no answer given; two attacks running | explore/DUBININ-SOURCES-2.md Verdict 1; session list: "Proof - Dubinin Exercise" and "(Fable)" working | PASS |
| ours | Theorem J, 0.379 reciprocal (shou 0.372), Theorem K, convexity, Ruzsa extension; check dots per row; no human | FINDINGS-AUDIT top view (F269, F272 0.3794, F305, F282); KAPPA-BOUND (0.37942); THEOREM-J-USES verdict 1 (F334); REFEREE-RUZSA verdict (correct, one fixable gap) | PASS |
| running | Six working: Proof - Dubinin exercise, Proof - Dubinin (Fable), Video - Hedgehog chalk, Video - Hedgehog cosmic, Post - Video format, Board - Design system; finished: Lean - Theorem J leg, Referee - Ruzsa corollary | list_sessions at 21:37 Vilnius; lean/THEOREM-J-LEG.md; explore/REFEREE-RUZSA.md | PASS (as of 21:40) |
| needs | Human expert for Theorem J; post draft 4 not posted; Fable referee waiting for yes | HANDOFF §4 item 2; post/POST-DRAFT-4.md header; BRIEFS-WAITING-MATH | PASS (Fable *attempt* already running, so not listed) |
| links | Board, Theorem J deck, results deck, Mandelbrot deck URLs | AGENT-ONBOARDING §6; deck-theorem-j hand-over note | PASS |

## 2. Clips, autoplay, crowding (check.js on the live files read back after publishing)

| Test | Result |
|---|---|
| Live slide files byte-identical to local; deck.css and deck.json identical | PASS |
| Exactly one tile per slide, pointing at this deck's uploaded MP4 and PNG | PASS 13/13 |
| Autoplay attributes: `data-video-sound="on"`, `data-video-loop="off"`, no `data-video-start` | PASS 13/13 |
| Speaker notes = narration text | PASS 13/13 |
| Kokoro af_heart 0.95, spoken-math wording, lexicon (Dimitrov, Dubinin, He Qijun, shou, Ruzsa) checked in phoneme files | PASS; clips 15–44 s |
| Each MP4 has one audio track (MediaClip.EmbeddedAudioTracks) | PASS 13/13 |
| Not crowded: ≤ 75 words per slide incl. drawing labels, no font under 24 px | PASS (max 68, "running") |
| Nothing past y 920 except the footer; nothing in the narration-tile corner; nothing past the right margin (local preview, Chromium) | PASS |
| Sticky controls: each slide's narration tile is pinned at the same spot (bottom right) on a fixed 1920×1080 slide, so it never scrolls away | PASS by construction |

## 3. Not checked
- The live deck by eye: the built-in browser is not signed in to claude.ai. Layout was checked in a local Chromium preview with the same CSS.
- Present-mode audio: not played (project rule). Autoplay depends on the Slides viewer honouring the attributes, as on the other decks.
- "LiMA Marketing Data" design system: not found in the artifact list (only "Marks & Channels" and "Orchestration prompts"), so the deck uses Marks & Channels tokens like the Theorem J deck.
