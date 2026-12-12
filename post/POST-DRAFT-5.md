# POST-DRAFT-5: LinkedIn draft as a short video with voiceover (NOT POSTED)

> Status: draft only. Not posted, not sent, not shared anywhere. Only the user posts.
> Written 2026-12-08, about 21:40–22:15 Vilnius time, for the user's request (verbatim): "linkedin posts should have video with voiceover not images and shorter text + more resources link for detail (can be marked unfinished)".
> **Correction applied (relayed by the orchestrator, the user's words verbatim):** "and remove the info about me and claude from it and tokens, should just state the math". So the video, its captions, its on-screen text and the post text state only the mathematics: nothing about the user, Claude or AI agents, no token or cost figures. The origin story (`post/ORIGIN.md`) is no longer in the post; the resources page points to the Mandelbrot-liar deck, where it is told.
> Replaces `post/POST-DRAFT-4.md` (same facts, long text, no video). Drafts 1–4 stay in place for comparison.
> Pieces: the video `post/post-draft-5-video.mp4`, the text below, and the resources page https://claude.ai/artifact/6aujgWe8SRsvznFdf3RGH9 (source `post/resources.html`). Video build: `post/video/` (`narration.json` → `tts.mjs` Kokoro af_heart → `anim.html` frames → `capture.mjs` headless Chrome + ffmpeg; `check.mjs` = the check loop).

---

## The post

[video: post-draft-5-video.mp4, about 1:16, Kokoro voiceover, burnt-in captions]

Dimitrov (2019) proved that an algebraic integer α of degree n, not a root of unity, has house(α) ≥ 2^(1/(4n)), i.e. n·log house(α) ≥ ¼·log 2.

Two November 2026 preprints (He Qijun; "shou") appear to double the constant, to ½·log 2. Their result, unrefereed.

Added here: a line-by-line check of both that found no error, and a claimed multi-length hedgehog bound (Theorem J) giving 0.378 for reciprocal α by an independent route. He's bound is verified in Lean; Theorem J is not yet checked by a specialist or in Lean.

More detail, some of it unfinished: https://claude.ai/artifact/6aujgWe8SRsvznFdf3RGH9

---

## Narration facts (every claim in the video and the text, with its source)

| Claim | Label | Source |
|---|---|---|
| Dimitrov 2019 proved Schinzel–Zassenhaus: house(α) ≥ 2^(1/(4n)), i.e. n·log house(α) ≥ ¼·log 2 ≈ 0.173 | cited | `HANDOFF.md` §2; `paper/refs.bib` (arXiv 1912.12545) |
| Lehmer's polynomial on screen: n = 10, house 1.17628, 8 of 10 conjugates on the unit circle | computed (roots in `anim.html`) | `post/dimitrov-figure.svg` panel A |
| The constant comes from Dubinin's hedgehog bound, every spike charged at the longest length | cited | `HANDOFF.md` §2; `explore/DIMITROV-CONSTANT.md` §1 |
| He Qijun, Zenodo 24225091, 14 Nov 2026, five pages: house(α) ≥ 2^(1/(2n)) for non-reciprocal α | theirs, unrefereed | `explore/PREPRINTS-CHECK.md` L62–79 |
| shou, Zenodo 24143384, v2 12 Nov 2026, L2-height bound: 0.372 for reciprocal α | theirs, unrefereed | `explore/PREPRINTS-CHECK.md` L21–32; `POST-DRAFT-4.md` |
| Together ½·log 2 ≈ 0.347, twice Dimitrov's constant | theirs | `explore/PREPRINTS-CHECK.md` Verdict 2 |
| Two weaker bounds claimed here earlier (0.2114, 0.2812 for all α) are superseded and withdrawn | ours, superseded | `explore/PREPRINTS-CHECK.md` Verdict 2; `board/FINDINGS-AUDIT.md` (F271, F273) |
| A line-by-line check of both proofs with numerical tests found no error; not a referee report | ours (it was done by AI referees; the post no longer says who, per the user's correction) | `explore/PREPRINTS-CHECK.md` Verdict 1 |
| Theorem J: claimed multi-length Dubinin hedgehog bound; 0.378 for reciprocal α; route shares no step with shou's | ours, claim | `explore/PREPRINTS-CHECK.md` Verdict 3, L120–125; `explore/SN-ATTEMPT.md` L33 (0.378072) |
| He's inequality and his non-reciprocal bound formally verified in Lean (Mathlib), no sorry, standard axioms; comparator passes against statements frozen by another session (no-sandbox mode) | ours (a check of their theorem), Lean | `lean/HE-LEG.md`; `lean/RUNLOG.md` rows "He leg" and comparator |
| Theorem J's Lean proof unfinished; no specialist has checked it | ours, not done | `lean/THEOREM-J-LEG.md` "IN PROGRESS"; `explore/PREPRINTS-CHECK.md` Verdict 1 |

**Honesty note on the correction.** The user asked that the post say nothing about Claude or AI agents. Every check of the preprints and of Theorem J was in fact done by AI agents, and no human has checked them. The post keeps that honest without naming who: it says "claimed", "not a referee report", "not yet checked by a specialist", and the resources page states plainly that the checks were done by AI agents only.

## Check loop

Filled in from `node post/video/check.mjs` after each run; see the end of this file.

## Before posting (the user's decision)

1. **Links are private.** The resources page, board, decks and paper open only for you now. Share each from its page on claude.ai (or move the material somewhere public) before posting, or the link fails for readers.
2. The Lean files are on this PC only. If the post should point to them, publish the `lean/` folder first (for example as a public repository).
3. Refresh the preprints: any new version, withdrawal or public comment on Zenodo 24225091 or 24143384.
4. Ideally one human specialist reads Theorem J first (candidates in `rethink/RETHINK-2.md` §3).
5. Consider telling He and shou before posting, so they are not surprised by a public check of their work (opinion).
6. Listen to the video once yourself: nobody has heard it (the project never plays audio aloud). Check the names: He Qijun is voiced "huh chee-JOON", shou "show", Dimitrov "di-MEE-trov", Dubinin "doo-BEE-nin".
7. If the Theorem J Lean proof finishes before posting, change "unfinished" in the text, the video (`narration.json`, scene "checked") and the resources page.

## Check loop results (2026-12-08 21:55 Vilnius). The first render was stopped unchecked when the mathematics-only correction arrived; frame stills were inspected and fixed (strike-through position, caption wording, label timing) before this full run, in which every row passes

| Result | Check | Detail |
|---|---|---|
| PASS | Video and audio streams | h264 1280x720 30/1; aac 48000 Hz 1 ch |
| PASS | Length 60–90 s | 75.87 s |
| PASS | Audio and video end together | video 75.87 s, audio 75.87 s |
| PASS | Decodes to the end, no errors | exit 0; 2276 video frames decoded (expected ≈ 2276) |
| PASS | Has sound (levels) | mean -19.5 dB, max -0.4 dB |
| PASS | No silence ≥ 1.5 s inside any narration line | silences ≥ 1.5 s: 72.4–75.9; open tail from – s (closing card) |
| PASS | Narration carries every honesty phrase | theirs · refereed yet · not a referee report · claim · no specialist has checked it · unfinished · withdrawn · Lean · 0.378 · double |
| PASS | Numbers in the narration all in the fact table | numbers: 2019, 2, 1, 4, 0.378 |
| PASS | No superseded constant presented in the narration | 0.2114, 0.2812, 0.2228 absent from the voice and captions |
| PASS | Mathematics only: voice | no user, Claude, AI, agents, prompt, tokens or cost |
| PASS | Mathematics only: captions | no user, Claude, AI, agents, prompt, tokens or cost |
| PASS | Mathematics only: on-screen text | no user, Claude, AI, agents, prompt, tokens or cost |
| PASS | Mathematics only: post text | no user, Claude, AI, agents, prompt, tokens or cost |
| PASS | Post text short (≤ 100 words, ≤ 5 lines) | 97 words in 4 lines |
| PASS | Post text has exactly one link | https://claude.ai/artifact/6aujgWe8SRsvznFdf3RGH9 |
| PASS | Resources link works | get_artifact resolves https://claude.ai/artifact/6aujgWe8SRsvznFdf3RGH9 (version 1796758571-b37b, title "More detail: resources"); private: opens for the owner only until shared |
| PASS | Links on the resources page | 6 claude.ai artifacts all exist (list_artifacts); arXiv 1912.12545, Zenodo 24225091 and 24143384 answer HTTP 200 |

Not checked: nobody has listened to the audio (project rule: never play audio aloud); the frame on the live canvas waits for the layout session to place it (request in `board/LAYOUT-REQUESTS.md`).
