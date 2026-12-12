# Check: "Gödel, misread" deck

Task "Deck - Gödel Misread". Deck: https://claude.ai/artifact/D4UxnxY7x1yDgGrAFaCbWj (Slides type, 13 slides, slug `61aa209c-5fd6-4b12-a632-908c81dd92cc`, version `1796766627-3a63`, published 23:32 Vilnius, 8 Dec 2026 (first publish attempt accepted; check-loop fix 23:33; YouTube examples added to slide 3 at 23:50). Narration: `deck/NARRATION-GODEL-MISREAD.md`. Source conversation: `deck/GODEL-MISREADING-SOURCE.md`.
Build folder (scratch, rebuildable): `C:\Users\fresh prince\AppData\Local\Temp\claude\s\433136510764\scratchpad\gm\` (gen.js = slides + narration, render.mjs = Kokoro with lexicon, encode.ps1, check.js, preview.html).

## Per-slide table

Legend for the last five columns, each checked on the LIVE files (list_files sha256 of all 16 deck files = local sha256, so the live slides are byte-identical to what check.js passed):
- **Clip**: Kokoro af_heart, speed 0.95, phoneme-level lexicon (MATH-TTS path C); MP4 has 1 audio track (MediaClip.EmbeddedAudioTracks = 1); uploaded asset sha256 = local file.
- **Autoplay**: `data-video-sound="on"`, `data-video-loop="off"`, no `data-video-start` (check.js).
- **Sticky**: the narration tile is pinned (`.vo { position:absolute }`, bottom right, 1536,808) on the fixed 1920×1080 slide, so it never scrolls away; nothing overlaps it (local Chromium preview check).

| # | Slide | Claim on slide and in narration | Source | Visual | Clip | Autoplay | Sticky | Result |
|---|---|---|---|---|---|---|---|---|
| 1 | cover | Popular reading ≠ theorem; difference = order of words | SOURCE.md (last answer: "Swapping the order is the common mistake") | the two phrases, one ticked, one struck through | 21.6 s ✓ | ✓ | ✓ | PASS |
| 2 | objection | User's words: reality not unprovable; unprovable ⇒ incomplete axioms; "incomplete" means that | SOURCE.md, user turn 4 (quoted lightly shortened, labelled "your words") and the answer to it | grid of axioms with one missing piece | 21.6 s ✓ | ✓ | ✓ | PASS |
| 3 | misread | Theorem never gives a statement unprovable forever; each is provable one level up. Round 3 (23:50): where people hear the misreading: Veritasium 0:09 (31M views, no caveat), Big Think 4:50 (no caveat), Numberphile 3:57 (fixed at 9:27); most explainers right, e.g. TED-Ed 3:17 | SOURCE.md last answer; SEP (link); video rows from deck/GODEL-VIDEO-CLAIMS.md (session "Research - Gödel Video Claims", captions checked word for word; read here, links to timestamps on the slide; no quotes copied, paraphrased) | struck "forever" box → "in this system" box, plus four linked video lines, pill "not ours" | 17.7 s ✓ | ✓ | ✓ | PASS |
| 4 | order | ∀ system ∃ statement it can't prove (proved) vs ∃ statement ∀ systems (never proved) | SOURCE.md; SEP (link); Gödel 1931 (DOI link) | two diagrams: own gap per system vs one shared gap | 21.7 s ✓ | ✓ | ✓ | PASS |
| 5 | system | Three conditions (arithmetic, computer-checkable, consistent); Hilbert 1920s; Gödel 1931, Vienna; *axiom* from Greek *axíōma* "thought fit" | SOURCE.md answer 2; SEP Hilbert's program (link); Wiktionary "axiom" (link, read 23:20: "that which is thought to fit"). Loop round 2: "Gödel, 25" removed from the slide (born April 1906, so 24 or 25 in 1931 depending on the month: not verifiable here), fixed live with edit_version | three cards + history line | 32.5 s ✓ | ✓ | ✓ | PASS |
| 6 | goodstein | Sequence from 4: 4, 26, 41, … 519 (computed here); reaches 0 when base = 3·2^402,653,211 − 1; true (Goodstein 1944); not provable in PA (Kirby–Paris 1982); provable in set theory | Terms recomputed with BigInt in this session and match Wikipedia; Wikipedia "Goodstein's theorem" read 23:20 (base value, Kirby–Paris, "provable in … ZF"); DOIs for Goodstein 1944 (resolves) and Kirby–Paris 1982 (resolves to Wiley; 403 to bots) | bar chart of the 15 real terms | 37.4 s ✓ | ✓ | ✓ | PASS |
| 7 | ch | No size between ℵ₀ and 2^ℵ₀; ZFC can't refute (Gödel 1940) nor prove (Cohen 1963); other methods than the incompleteness proof; disputed whether it has an answer | SOURCE.md answer 3 + 4 caveat; SEP "The continuum hypothesis" (link); Cohen 1963 PNAS (DOI link) | line of infinite sizes with "?" between | 26.7 s ✓ | ✓ | ✓ | PASS |
| 8 | consistency | Arithmetic can't prove its own consistency unless inconsistent (2nd theorem); Gentzen 1936 proved it with induction up to ε₀ | SOURCE.md answer 3; SEP (link); Wikipedia "Gentzen's consistency proof" (link) | self-loop "cannot prove" vs stronger box "proves it" | 25.7 s ✓ | ✓ | ✓ | PASS |
| 9 | ladder | Add the gap as axiom → new gap, forever; all truths form a complete set no program can list | SOURCE.md answer 4; SEP (link) | staircase, a new dashed gap on each step | 29.0 s ✓ | ✓ | ✓ | PASS |
| 10 | fit | Popular vs proved (3 rows); user's view and Gödel's fit; overused, artificial sentences; Franzén's book | SOURCE.md answers 2 and 4; Wikipedia "Torkel Franzén" (link; lists *Gödel's Theorem: An Incomplete Guide to its Use and Abuse*, 2005) | two-column table, misreadings struck through | 27.4 s ✓ | ✓ | ✓ | PASS |
| 11 | ours | Changing truth values (circle etc.) doesn't escape; only trivial escapes (proves 0 = 1, or not checkable); ours, restates Kleene and Post | math/CORE.md §6 Thm 6.1 (label "restatement of Kleene 1936/1943 and Post 1944"), Cor 6.2; SOURCE.md answer 2; AGENT-ONBOARDING §2. Label "ours · restates Kleene and Post" (green pill) | circle of truth values, negation as rotation, three outcome rows | 31.0 s ✓ | ✓ | ✓ | PASS |
| 12 | open | Gödel 1951 Gibbs lecture disjunction; he believed the first disjunct; CH the main candidate; nobody knows | SEP "Gödel's incompleteness theorems" read 23:21: disjunction quoted, "Gödel believed in the first disjunct"; SOURCE.md last answer | fork: mind outruns machines / absolutely unsolvable problems | 29.2 s ✓ | ✓ | ✓ | PASS |
| 13 | sources | Four big links + more in footer | all links HTTP-checked 23:19 (SEP ×4, Wikipedia ×3, Wiktionary 200; DOIs resolve to publishers, 2 publishers answer 403 to scripts) | link cards | 21.6 s ✓ | ✓ | ✓ | PASS |

## Deck-wide tests

| Test | Result |
|---|---|
| Round 3 (version 1796766627-3a63): live misread.html read back = local (d612107d…); check.js ALL PASS (misread 61 words) | PASS |
| Live files = local files (sha256 of deck.json, deck.css, tokens.json, 13 slides from list_files) | PASS 16/16 (round 1, version 1796765556-e0d8); round 2 (version 1796765602-f586): all 16 again equal, system.html 522339e2… = local |
| check.js: one tile per slide with this deck's asset ids, autoplay attrs, notes = narration, ≤ 75 words per slide incl. drawing labels, no font under 24 px | ALL PASS (first run failed: system 84 and goodstein 79 words; trimmed, re-run passed) |
| Narration speaks no digits (user: "no numbers") | PASS: `grep [0-9]` on all 13 .tts.txt = 0 |
| Names said right (phoneme files): Peano, Gentzen, Kleene, Franzén, Torkel, Goodstein, axíōma via lexicon; Gödel, Hilbert, Vienna, Cohen via espeak | PASS (read in .phonemes.txt, not by ear) |
| Not Windows voices: encode.ps1 refuses to run without the Kokoro WAV | PASS (an early mis-quoted run created an empty stray `.wav`; deleted, no SAPI audio used in any clip) |
| Ours vs not ours: every content slide has a pill (green "ours", grey "not ours · cited", orange "your words") | PASS |
| Layout: nothing past y 930 or right margin, nothing in the tile corner (local Chromium preview, fallback fonts) | PASS |

## Not checked
- The live deck by eye and Present-mode audio: not played (project rule); the built-in browser has no claude.ai sign-in. Autoplay relies on the Slides viewer honouring the attributes, as on the other decks.
- Clips not listened to; pronunciation judged from phoneme strings only.
- Kirby–Paris and Cohen publisher pages refused scripted access (403); citations rest on Wikipedia and SEP pages that were read.
