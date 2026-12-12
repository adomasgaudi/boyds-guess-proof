# Prompts on a hyperbolic disk: check

Written 2026-12-08, 23:58 Vilnius time, by the "Board - Hyperbolic Topic Map" senior. Not published: the board takes no publishes before about 02:00 Vilnius. Everything below was checked in a **local preview only** (the Browser pane, with a local stand-in for the board's runtime), not on the live canvas.

## What was built

| File (local) | Served as | What |
|---|---|---|
| `board/hyper/out/HyperTopics.dc.html` | `project/HyperTopics.dc.html` | The tool: 1200 × 1180, interactive (Play). All 135 prompts as marks on a Poincaré disk, ten buttons for the ten pairs of the first five components, ◀ ▶, "Tour all ten", hover panel, click to keep + link. |
| `board/hyper/out/HyperTopics-notes.dc.html` | `project/HyperTopics-notes.dc.html` | Dark notes frame, 640 × 1840: method, the disk formula, the variance table, caveats. |
| `board/hyper/hyper-topics.json` | – | Data: every prompt with time, kind, topic, label, text (cut at 300 characters), sessions started, link, five scores. |

The user's request, verbatim: "also lets create a PCA report of the prompts by topic like this but on a hyperbolic plane and with 5 dimentions that i can click through so it rearanges itself (with slow tansitions) so i have more perpendicularity not just 2 dimentions".

## Method (short; the notes frame has the full version)

- **Prompts:** every message the user typed to the executive orchestrator (`bdff118c-….jsonl`), 15:32 to 23:38 Vilnius, 8 Dec: 136 messages, minus the log's own "summarized conversation" note = **135**. System notes, hook output, other sessions' messages are skipped; a screenshot sent alone within 3 minutes joins the prompt next to it. Script `board/hyper/extract.js`. (A first version missed 71 prompts because messages that begin with a system reminder were skipped whole; fixed by stripping reminders first.)
- **Labels and topics** by hand (`board/hyper/labels.js`), "Category - Name", topics = the five of `board/RECORD-TOPICS.md`. Counts: Progress board 50, Running the team 35, Decks/post/paper 21, Hunt for a result 19, Gödel mathematics 10.
- **Kind** by rule: A = the orchestrator started ≥ 1 session before the next prompt (52), Q = contains "?" and no session (14), D = the rest (69).
- **Vectors:** prompt text + its label words once; words of 3+ letters minus a stop list, light plural stemming; words in ≥ 2 and ≤ half of the prompts (437 words); TF-IDF with sublinear term frequency, rows scaled to length 1, centred.
- **PCA** (`pca.js`): Jacobi eigen-decomposition of the 135 × 135 Gram matrix; first five components kept.
- **Disk** (Poincaré model, curvature −1): z = tanh(s·|w|/2) · w/|w| for w = (PCi, PCj); hyperbolic distance from the centre 2·artanh|z| = s·|w|; s = 8.79 (85th percentile of |w| over all ten pairs → distance 2.6). Exponential map at the centre: directions and distance from the centre are exact, other distances are not.

## Results

| Component | Share of variation | Shuffled (mean / best of 20) | Heaviest words, + end / − end |
|---|---|---|---|
| PC1 | 2.81% | 1.83% / 1.99% | presentation, deck, math, voiceover, link / update, board, archive, handoff, agent |
| PC2 | 2.54% | 1.70% / 1.81% | design, system, board, pass, control / task, agent, finding, sub, archive |
| PC3 | 2.41% | 1.61% / 1.68% | agent, task, update, presentation, deck / finding, reply, talk, label, discovery |
| PC4 | 2.26% | 1.54% / 1.61% | update, finding, updating, label, deck / reply, session, try, task, widget |
| PC5 | 2.18% | 1.49% / 1.59% | archive, session, try, old, presentation / see, graph, reply, clearly, per |

Together 12.2%. Shuffle = all words pooled and dealt back at random into prompts of the same lengths. (A first shuffle that permuted word columns broke the row lengths and gave inflated baselines above the real shares; replaced.) Without the label words the shares are 3.1, 2.7, 2.6, 2.2, 2.0%.

Nearest topic centre, leave one out: all five components **52%**; best pair PC1×PC2 47%; worst pairs PC1×PC3 and PC3×PC5 31%; always the largest topic 37%. Computed here only. Logged as F360 in `FINDINGS.md` (S0 I0).

## Check loop (all PASS at 23:58)

| # | Test | How | Result |
|---|---|---|---|
| 1 | PCA numbers reproduce from a second script | `node board/hyper/check-pca.js`: rebuilds the TF-IDF from the written rules and finds the components by power iteration with deflation on the 437 × 437 covariance matrix | PASS: same counts (135, 437); shares equal to 6 decimals; scores correlate \|r\| = 1.00000000 for all five (`board/hyper/check-pca.out`) |
| 2 | Every prompt present, once, in order | `node board/hyper/verify.js` against the data inside the built frame | PASS: 135 = 136 − 1 log note; unique; times match the log in order (`verify.out`) |
| 3 | Labels "Category - Name", one of five topics, five scores | verify.js | PASS |
| 4 | True disk model | verify.js: every mark in all ten views has \|z\| < 1 (largest 0.9975) and 2·artanh\|z\| − s·\|w\| ≤ 1.4e−14 | PASS |
| 5 | Each of the ten pairs works | Clicked all ten buttons in the preview: state, status line ("PCi across, PCj up · together x%") and the four axis-end captions change to that pair; 135 marks each time | PASS (10/10) |
| 6 | Transitions slow and smooth | Real clock: each click moves for 2.0 s (1.8 s set; the hidden pane throttles frames). Fake clock, all 90 ordered pairs sampled every 16 ms: largest step of any mark 9.0 px per 60 Hz frame (travel up to ~650 px), ends exactly on target (error 0), every mark inside the disk midway. Sine ease in and out. | PASS. A first version moved along straight lines in the flat plane and jumped up to 34 px per frame through the centre; replaced by a straight glide on screen. |
| 7 | Labels readable | Labels placed only where they cover no other label, no mark and no axis caption, from the centre outward (20–36 per view); none overlap (checked by bounding boxes in two views); light halo; 11 px; hidden while moving; hover always names the mark | PASS |
| 8 | Hover and click | Hovering the 23:35 prompt shows label, time, kind, topic, text, sessions started, five scores; click keeps it and shows "Open the board ↗"; 107 prompts have a claude.ai link, 28 have none (stated in the panel) | PASS |
| 9 | Fits its frame, no horizontal scroll | Content bottom 1114 px of 1180 at width 1200; notes content 1804 px at width 640 (frame 1840) | PASS |
| 10 | Explanations only in the notes frame | The tool keeps only the stamp, title, controls, legend, prompt panel, topic counts and the component bars | PASS |

Not checked: the live canvas (no publish yet); the real board runtime (React) rather than the local stand-in, though the frame uses only the documented features (holes, `sc-for`, `sc-if`, `onClick`/`onMouseEnter`/`onMouseLeave`, `setState`, `requestAnimationFrame`, `setInterval`); keyboard use of the buttons (they are focusable divs with no key handler).

## Links (what "click" opens)

Decks (plan, results, Mandelbrot liar, Theorem J, How it fits, many-valued), the post's resources page, the live status app, or the board (page 2, 5 or 6 where fitting). The orchestration-rules artifact is still empty until its own publish, so rule prompts link to the board, where the Rules frame is.

## Rebuild

```
cd board/hyper
node extract.js "C:/Users/fresh prince/.claude/projects/C--/bdff118c-4a51-4ac6-b917-eae72b257af8.jsonl" > prompts-raw.json
(add labels for any new prompt indices in labels.js; extract prints them in order)
node pca.js > pca.json
node check-pca.js > check-pca.out
node build-frame.js && node build-notes.js && node verify.js
```
`build-frame.js` also writes `test/HyperTopics-test.html`, the frame with the stand-in runtime inlined, for a local preview.
