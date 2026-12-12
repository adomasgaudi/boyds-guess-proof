# Declutter recommendations for frames owned by other sessions

Written 8 Dec 2026, 18:48 Vilnius time. Read-only review; no frame was edited.

The user asked (8 Dec, ~18:45) to move all explanation out of each board frame so the frame shows only its tool, while keeping every word in a notes frame beside it. The scheme (full rules: `board/declutter/RULES.md`):

- Each tool frame `X.dc.html` gets `X-notes.dc.html`, 440 px wide, 40 px to its right (placement via `board/LAYOUT-REQUESTS.md`).
- Build it only with `node declutter/notes.js specs/X.json out/X-notes.dc.html <height>` from a spec. Sections, in this order: "What it says", "How to read it", "Sources and method", "Caveats", "Links". Empty ones are dropped.
- Fragments move **verbatim** (links and inline styles kept); nothing rewritten or dropped.
- The frame's stamp line ends with ` · <b style="color: #1b1c20">notes ▶</b>`.
- Stays: title, stamp (time + file names), marks and their labels, compact swatch legends, controls, item-level list content, and the ours-vs-outside labels and styles.

Below, per frame: what to move (first ~10 words quoted, target section in brackets), generator line if any, and what stays.

---

## 1. Post draft 1: `project/PostDraft.dc.html` (artifact 19f537fd…, hand-written, no generator)

The post text inside the white card (headline, origin story, maths, "What is checked", the honest caveat, "Why it matters", cost line) is the content and **stays untouched**, as do the figure and its SVG labels.

Move (8 blocks):
1. Status-strip sub-lines, the four grey 13 px spans [Caveats]: "nothing on this page is loading or unfinished"; "for your review only"; "v3: origin story added (post/ORIGIN.md)"; "see “What would make it stronger”". The four labels and values (STATUS / Complete draft, version 3, etc.) stay.
2. Presentation link line [Links]: "▶ Presentation: The liar in the Mandelbrot set (slides; still being finished)" (the whole `<!--links-->…<!--/links-->` span).
3. WHY THIS DISCOVERY block [What it says]: "It is the one a non-specialist can see and…" + "Runners-up: branch points with S₃ monodromy (most likely partly new…".
4. HOW SURE EACH PART IS, the four grey descriptions [Sources and method]: "lean/GodelMonodromy/ProductLiar.lean, no sorry: conj, two_step, boolean_cycle…"; "Superattraction at p = 1; truth-teller = z². explore/EXPLORE-1.md…"; "200 seeds × 13 values of p; doubling at 1.2496…"; "Grim 1993 (Emphatic Liar), Mar & Grim 1991, textbook z² + c…". The swatch + bold label of each row stays (compact legend; it is the ours-vs-outside labelling).
5. WEAKEST CLAIM box [Caveats]: "“What we did not find written down is the arrangement…”" + "Rests on a non-exhaustive search. The likeliest source, Grim…".
6. WHAT WOULD MAKE IT STRONGER list [Caveats]: "Read the 1998 chapter; keep or drop the…" … "Swap the headline when a newer result beats it…" (5 items).
7. FILES block [Sources and method]: "post/POST-DRAFT-1.md / post/ORIGIN.md (how the idea began) / post/liar-mandelbrot.js → .png, .svg / …facts.json".
8. Full-size figure heading suffix [Sources and method]: "· every pixel computed by post/liar-mandelbrot.js" (keep "THE VISUAL AT FULL SIZE").

Stays: kicker/stamp "POST DRAFT 1 · post/POST-DRAFT-1.md · 2026-12-08" (+ notes marker), h1, status labels and values, the post card, both figures.

## 2. Post draft 2: `project/PostDraft2.dc.html` (same artifact, no generator)

Post text (headline, "Where this came from", theorem, Conjecture A, evidence, "The open question, exactly", "Is it known?", cost) **stays**, including the "Proved on paper by one AI agent, not yet checked" wording; the figure and its labels stay.

Move (8 blocks):
1. Status-strip sub-lines [Caveats]: "v3: proof attempt’s verdict and (S_n) added"; "for your review; draft 1 stays beside it"; "proof attempt stuck; special cases proved, unchecked". ("Vilnius time" under the timestamp is a unit label; may stay.)
2. Stamp suffix [What it says]: " · for mathematicians" from "POST DRAFT 2 · post/POST-DRAFT-2.md · for mathematicians".
3. WHY THIS LEAD REPLACES DRAFT 1 block [What it says]: "Draft 1 (the Mandelbrot liar) is known mathematics in new…" + "It is also more fragile: unproved, and the two…".
4. HOW SURE EACH PART IS, five grey descriptions [Sources and method]: "Where (log 2)/4 comes from; equality for the alternating star…"; "Exact search finished for n = 1–3, all orders…"; "n = 1; any regular 2n-gon of directions; profile-path families…"; "Conjecture A in general, equivalently the circle inequality (S_n)…"; "Whether Dubinin 2014 §4.4 or the 2018 chapter already…". Swatch + label of each row stays ("Proved", "Computed", "Proved by one agent, not yet checked", "Conjecture, unproved", "Not checked": these are the ours-vs-outside status labels).
5. WEAKEST CLAIM box [Caveats]: "“Nobody we could read states it.”" + "The two likeliest sources are unread, and Akhmedzyanova–Dubinin 1999…".
6. WHAT WOULD MAKE IT STRONGER list [Caveats]: "Someone with library access reads Dubinin 2014 §4.4…" … "Refresh the cost and the weekly-window share…" (4 items).
7. FILES block [Sources and method]: "post/POST-DRAFT-2.md / post/dimitrov-figure.js → .svg / …".
8. Full-size figure heading suffix [Sources and method]: "· computed by post/dimitrov-figure.js with the solvers in explore/".

Stays: stamp (file name), h1, status labels and values, post card, figures.

## 3. Paper: `project/Paper.dc.html` (generated by `paper/build-html.js` from `paper/main.tex`)

Only the wrapper was reviewed (first and last ~150 lines). The end of the file has no wrapper text (references, then `</article>`); nothing to move there.

Move (1 block, the banner `div.banner`, emitted by `paper/build-html.js`):
1. From "WORKING DRAFT · not submitted, not posted · generated from paper/main.tex by…" move [Caveats] "not submitted, not posted" and [How to read it] "red [TODO] marks gaps and items that need the author" and "† marks a reference the project has not read". Keep as stamp: "WORKING DRAFT · generated from paper/main.tex by paper/build-html.js on 2026-12-08" + notes marker.

Stays: the whole `<article class="paper">` body, including the TODO markers and † marks inside it.

Owner's call, not counted: the paper body opens with two author-only sections, "Note on framing (for the authors; remove before circulation)" ("Why this framing. The project started from a proposal: is…") and "How far this is from publishable (honest assessment, 8 December 2026)" ("Not submittable yet, to a journal or to arXiv…"). They are commentary, but they live in `main.tex`; if moved, do it in the source, not in the HTML.

## 4. Race chart: `board/race/out/RecordRace.dc.html` (generated by `board/race/build-race.js`)

Move (6 blocks):
1. Stamp extras (build-race.js line 85) [Sources and method]: "(every message's output tokens and file writes, timestamps converted from UTC)" and " · all times Vilnius · mockup". Keep "Updated 18:41 Vilnius time, 8 Dec · from the Claude Code session logs of this project … and FINDINGS.md (272 rows) · built by board/race/extract.js and build-race.js" + notes marker. ("mockup" could go to [Caveats].)
2. Subtitle span (line 88) [What it says]: "The same day as the Record, replayed from 15:30 to…" (keep the Record link inside it; or also list under [Links]).
3. How-to line under the controls (line 98) [How to read it]: "On the canvas this frame shows the end of the day…".
4. Section 1 description (line 102) [How to read it]: "Cumulative output tokens (text and code each agent session wrote), top 12…" through "Cache reads, most of the usage, are not raced." Keep the swatch legend that follows (Fable orange · wrote in the last 5 minutes · quiet), split into its own line.
5. Section 2 description (line 118) [How to read it / Sources and method]: "Cumulative findings in FINDINGS.md, grouped by the folder of their…" including "Dots: our own findings…", "Dashed lines: your decisions…" and "1 row left out (no source file: F240)." Optionally keep a compact legend (dot = own finding S+I ≥ 2, dashed = your decision).
6. "What else could be raced (from the same sources)" section (lines 134–139) [What it says or Caveats]: heading + 4 items "Findings weighted by value (sum of 10^(S+I))…", "Agent minutes: wall-clock time…", "Leads rising and dying…", "Models: Opus, Fable, Sonnet, Haiku…".

Stays: h1 "The day as a race", Play/speed controls, clock, slider, section h2s, bars, live readouts ({{totalText}}, {{leaderText}}, {{findText}}), line chart, decision labels, end labels.

## 5. Topics frame: `board/frames/RecordTopics.dc.html` (generated by `board/topics/build-frame.js`; not on the canvas yet)

Move (8 blocks):
1. Stamp provenance (line 69) [Sources and method]: "from the Record's 96 rows (board/gen2/build-record.js), your messages in the orchestrator log and each agent's brief". Keep "Updated 18:46 Vilnius time, 8 Dec · data board/record-topics.json · method board/RECORD-TOPICS.md" + notes marker.
2. Kicker suffix (line 70) [Links]: " · companion to the Record frame" (keep "RECORD · BY TOPIC").
3. Subtitle paragraph (line 72) [What it says / Caveats]: "Every row of the Record, placed by the words in its…" (includes the 7.1% caveat).
4. Category descriptions, five 13 px grey spans (text from `board/topics/categories.js` `line:` field, rendered in build-frame.js line 73) [How to read it]: "The original question and its tools: plan, core maths…", "Looking for something new: goal, strategy…", "The canvas itself: frames, layout…", "What is made for other people…", "How the agents are run…". Swatch, name, bar and count stay.
5. Legend hint (line 51) [How to read it]: "· hover a mark in Play for its row". Q/D/A/centre swatches stay.
6. WHAT THE AXES MEAN block (lines 76–79) [How to read it]: "PC1, left to right: from mathematics (words like…", "PC2, bottom to top: from internal notes…", "Gödel mathematics and the hunt for a result share…".
7. HOW STRONG IS THIS? bullets (lines 84–86) [Caveats]: "From its position on these two axes alone, a row's…", "Letting the computer cluster the rows into five groups…", "96 short texts and 552 words: weak structure is expected…". The PC1/PC2 bars, their number labels and the compact shuffled-average/maximum legend stay.
8. Method paragraph (line 87) [Sources and method]: "Method: TF-IDF word weights (words in at least 3 and…".

Stays: h1 (short headline sentence), category list marks, scatter SVG with axis labels, variance bars.

---

Totals: Post draft 1: 8 · Post draft 2: 8 · Paper: 1 (+2 optional in main.tex) · Race: 6 · Topics: 8.
