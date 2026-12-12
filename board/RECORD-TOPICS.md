# Record by topic: five categories and a PCA of the rows

Written 2026-12-08, 18:48 Vilnius time, by the "Board - Record Topics PCA" session, after the user said of the Record: "also this is hard to follow - add PCA analysis of topics and add 5 categories".

- Data: `board/record-topics.json` (one entry per Record row: `id`, `kind`, `time`, `text`, `category`, `pc1`, `pc2`, `textSources`; plus the categories with colours and counts, and the PCA numbers).
- Frame: `board/frames/RecordTopics.dc.html` ("Record by topic", 1200 × 1580), meant to sit beside `Record`. Requested in `LAYOUT-REQUESTS.md`.
- Scripts: `board/topics/` (see "Rebuild" below).

## The five categories (assigned by hand, from each row's full text)

| Key | Name | Colour | What belongs in it | Rows |
|---|---|---|---|---|
| `godel` | Gödel mathematics | ink `#1b1c20` | The original question and its tools: the plan, core maths, Lean, literature, reviews, the assumption ledger. | 22 |
| `hunt` | Hunt for a result | blue `#0072b2` | Looking for something new: the goal, strategy, explorations, targets, prior-art checks, research on the field, the Dimitrov lead. | 24 |
| `board` | Progress board | green `#009e73` | The canvas itself: frames, layout, design rules, scrolling and height, links, merges, the Record. | 25 |
| `show` | Decks, post, paper | pink `#cc79a7` | What is made for other people: slide decks and their voiceover, LinkedIn post drafts, the write-up and the paper. | 14 |
| `team` | Running the team | purple `#6a51a3` | How the agents are run: language, which model, how many agents, handoffs, audits, cost. | 11 |

Colours are Okabe–Ito hues that avoid the board's reserved meanings (orange = Fable and outside anchors, vermillion = blockers, grey = closed). Ink and blue also mean "done" and "working" elsewhere on the board; in a category column, use them only as category swatches, not as status marks.

Borderline calls (opinion): "Show Lean code" → Gödel mathematics (not board); "Findings log" and "Rethink one" → Hunt for a result; "Docs refresh" → Decks, post, paper (it ended in the paper draft); "Handoff; archive agents; sort insights" → Running the team. The orchestrator's own decisions (16:51, 16:53 Lean tooling, 16:57, 16:59, 17:07, 17:35) have no message of the user's behind them and were classified by their one-line text.

## For the Record's owner: applying the categories

- **Matching rows.** Each row's `id` is `K-HHMM-slug`: `K` = Q, D or A; `HHMM` = the Vilnius time the Record shows, without the colon; `slug` = the row text before " — ", lower-cased, every run of non-letters/digits replaced by "-", trimmed, first 40 characters. Agents read from `board/STATUS.md` all carry `1820`. In `build-record.js` this is one line on each `rows` entry: `const id=K+'-'+hm+'-'+text.split(' — ')[0].toLowerCase().replace(/[^a-z0-9]+/g,'-').replace(/^-|-$/g,'').slice(0,40)`, then `category = topics.rows.find(r=>r.id===id)?.category`.
- **New rows** added after 18:47 have no category yet: show them as "not sorted" (grey outline) or rerun the scripts and add their ids to `topics/categories.js`.
- **Suggested use:** a 4 px coloured bar at the left of each row; "Topic" as a sixth sort button (order: godel, hunt, board, show, team, then time); a row of five filter chips with counts. Sort and filter work only in Play.

## The PCA, and how much to trust it

- **Text per row:** the row's own line (counted twice) plus its full source: for Q and D rows, the user's own message(s) in the orchestrator log (`bdff118c-….jsonl`), matched by time and wording, with the match set by hand for 32 rows (`texts.js`, `OVR`; an empty list means no message of the user's); for A rows, the brief the orchestrator gave that agent (`start_session` prompt). Two closed workstream rows (WS C, WS E) and six orchestrator decisions have no source text beyond their line.
- **Vectors:** TF-IDF, words of 3+ letters minus a stop list, light plural stemming, words in at least 3 and at most half of the 96 rows (552 words), sublinear term frequency, each row scaled to length 1, centred.
- **PCA:** eigen-decomposition of the 96 × 96 Gram matrix by Jacobi rotations, in Node (`pca.js`). Computed, not checked against a second implementation.
- **Variance:** PC1 carries **3.9%**, PC2 **3.3%**, together **7.2%**. With every word column shuffled across rows (30 runs), PC1 carries 3.1% on average and 3.7% at most, PC2 2.8% and 3.1%. So both axes are only slightly above what shuffled text gives. This is expected for 96 short texts with 552 words: the variance is spread across many directions.
- **What the axes seem to mean (opinion, from the top-weighted words):** PC1 runs from mathematics (math, lawvere, core, lean, verdict) to board work (frame, scroll, board, canvas, layout, height). PC2 runs from internal notes and frames (frame, math, core, finding, paper) to what is shown to others (voice, natural, kokoro, voiceover, post, Alpöge). PC1 is the only clear split: almost all board rows sit to the right.
- **Do the categories show up in the data?** Partly. From the two coordinates alone, nearest-category-centre (leave-one-out) recovers 48% of the hand categories, against 26% for always guessing the largest. A k-means clustering into five groups on the full vectors agrees with the hand categories on 53% of rows (best matching). Gödel mathematics and Hunt for a result overlap heavily; Running the team has no vocabulary of its own and sits in the middle.
- Robustness: PC1 (board vs maths) came out the same with words in ≥2, ≥3 or ≥5 rows and with the briefs cut to their first 60 or 150 words. PC2 (voice, decks, post on top) held in four of those five variants; with words in ≥5 rows it mixes in Lean and targets. PC1's margin over shuffled data stayed small in every variant.
- One oddity worth knowing: "16:53 Post tells where it started" sits beside "15:41 Plan the research proposal" because both messages paste the same origin text.

## Rebuild

```
cd board/topics
node ../gen2/build-record.js <scratch>/rec.html HH:MM HH:MM
node texts.js <scratch>/rec.html "C:/Users/fresh prince/.claude/projects/C--/bdff118c-4a51-4ac6-b917-eae72b257af8.jsonl" texts.json
set MINDF=3 & node pca.js texts.json pca-raw.json      (Git Bash: MINDF=3 node pca.js …)
node build-topics.js "<time>"                          (fails loudly on any row without a category)
node build-frame.js ../frames/RecordTopics.dc.html HH:MM 1580
```
