# What separates them — explainer-research video: check

Made 12 Dec 2026 by the session "Hook analytics + research video". Files: `narration.json` (v3; v1 kept as `narration-v1.json`), `research.html` (all graphics, `draw(t)`), `data.js` (generated from `deck/video-quality/data.json`, 12 Dec revision), `roots.png` (copied from `video/spacetime/build/roots.png`), `tts.mjs` and `render.mjs` (copied from `video/lehmer/`, render adds `--allow-file-access-from-files` so the root image can be exported). Output `research.mp4`, 1920×1080, 25 fps.

Rebuild: `node tts.mjs build af_heart 1.0`, then `PUPPETEER_DIR=<folder with node_modules/puppeteer-core> node render.mjs seg k 4 25` for k = 0..3, then `node render.mjs mux 25`. Regenerate `data.js` with the one-liner in this session's transcript if `data.json` changes (it maps each item to id, group, short, overall, you_rate, visuals, visual_mean).

## The hook, checked against the hook analytics (deck/hook-analytics)

| Test | This video |
|---|---|
| Object from the material | the 41 scored videos, on screen at 0 s, named in the first sentence |
| First question | 19.8 s: "So why are they down there?", then the viewer is asked to choose (too hard, too slow, something else) |
| Payoff | yes: "too hard" broken at 1:19–1:35, "too slow" at 2:10, the answer ("you") at 2:52, all three restated at 5:30 |
| Clickbait signals | none; "the biggest single gap" is a measured fact shown on screen |
| Source | the material itself (the research data), not the project or a metaphor |
| Answer before question | no; the diamonds are low (the object), the reason is withheld only until it is tested |
| "you" in the first minute | yes |
| Class | natural |

## Every spoken number

| Said | Value | Source |
|---|---|---|
| forty-one, twenty-six, eight channels, fifteen | 41 items: 26 YouTube in 8 groups, 15 ours | data.json items |
| seventeen questions | the original 17 subjective criteria | data.json criteria; the 12 Dec revision adds three picture scores (said in s08) |
| channels between about 2¾ and 4¼ | 2.75 to 4.25 | data.json m.overall |
| ours between 1 and about 2⅓ | 1.00 to 2.35 | data.json m.overall |
| nearly two points | medians 3.65 vs 1.85 | data.json |
| grade eight vs grade six | Flesch–Kincaid medians 8.26 vs 5.70 | data.json m.fk_grade (15 punctuated channel transcripts) |
| seventeen vs eleven words a sentence | 16.8 vs 10.7 | data.json m.sent_mean |
| about 170 vs about 150 wpm | 171 vs 149.3 | data.json m.wpm medians |
| Minute Physics at two hundred | 201 (channel mean) | data.json |
| you: thirteen vs about one per 1,000 words | 12.97 vs 0.94 | data.json m.you_rate medians × 10 |
| I and we five times as often | 2.82 vs 0.54 per 100 words (5.2×) | data.json m.i_rate |
| it's, don't: most of ours never | 11 of 15 ours have contr_rate 0 | data.json m.contr_rate |
| Science Click almost never says you, scores well | you_rate median 0.00; channel mean overall 3.38 | data.json |
| seven steps in ten vs one | picture change 71.35% vs 10.05% (our 4 rendered videos) | data.json m.scene_change |
| four and a half vs two | "picture matches the words" medians 4.5 vs 2 | data.json m.visuals |
| half the channel openings natural; two of fifteen | 13/26, 2/15 | deck/hook-analytics/hooks.json |
| object sooner, ask four times later | object median 4 s vs 17 s; first question 46 s vs 12 s | hooks.json |
| no bad hooks | 0 in both sets | hooks.json |
| about half a million points, degree ten | 560,966 roots, monic {−1,0,1}, degree ≤ 10 | video/spacetime/STORYBOARD.md, roots.mjs |
| that video about 2¼ overall | 2.25 | data.json, id spacetime |
| Muller, PhD, Sydney; clear videos barely moved scores; wrong-idea-first did clearly better | thesis excerpt 6.8 vs 9.1 of 26 | deck/VIDEO-QUALITY-ANALYSIS.md §2.1 (two sources differ; the smaller gap is shown) |
| Guo and two colleagues, 2014, 6.9 million edX sessions, up to twice as long with faster speakers | "engagement rose with speaking rate, up to twofold" | Guo, Kim & Rubin 2014 (read in the earlier analysis) |

## Scored on the quality-map rubric (one rater, Claude, same anchors)

Objective, from `deck/video-quality/measure.js` run on the narration and the rendered timeline:

| Measure | v1 script | v3 (rendered) | Channels median | Ours median |
|---|---|---|---|---|
| words per minute | 163* | 170 | 171 | 149 |
| you, per 100 words | 2.28 | 2.00 | 1.30 | 0.09 |
| I / we / let's | 2.66 | 2.79 | 2.82 | 0.54 |
| contractions | 2.66 | 2.99 | 2.13 | 0 |
| spoken-thought markers | 0.25 | 1.20 | 1.26 | 0.06 |
| turns (but, actually…) | 0.89 | 1.60 | 1.19 | 0.43 |
| because / so | 1.77 | 2.00 | 1.09 | 0.70 |
| mean sentence length | 8.8 | 13.5 | 16.8 | 10.7 |
| very short sentences | 33% | 12% | 10% | 15% |
| sentences opening And/But/So/Now | 19% | 30% | 29% | 9% |
| set-piece phrases per 100 sentences | 15.6 | 10.8 | 11.0 | 11.7 |
| reading grade | 3.1 | 5.1 | 8.3 | 5.7 |

\* v1 measured on its own 4.84-min timeline.

v1 had the very fault the video describes (short flat sentences, 33% under six words), so v2 joined sentences with because/but/so and v3 added two named studies for stakes, history and connections.

Subjective (0–5), v3:

| hook | stakes | audience | misconception | story | history | intuition | examples | visuals | craft |
|---|---|---|---|---|---|---|---|---|---|
| 4 | 3 | 4 | 4 | 3 | 3 | 3 | 3 | 4 | 3 |

| real data | depth | one idea | connections | voice | human | surprise | payoff | engage | coherence |
|---|---|---|---|---|---|---|---|---|---|
| 4 | 3 | 4 | 3 | 3 | 1 | 4 | 4 | 4 | 4 |

Overall (mean of 20): **3.50** (v1 script about 3.2: stakes 2, history 1, connections 2). For comparison: ours 1.00–2.35, channels 2.75–4.25. Self-scored by the maker, so biased upward; treat as a claim to check, not a result.

Weakest remaining: human presence 1 (synthetic voice, no person on screen; cannot be fixed in this pipeline), history 3, story 3, craft 3 (clean but plain except the root-cloud scene). First question at 19.8 s is slower than the channels' natural-hook median (12 s).
