# Explainer threads (LinkedIn cut) — check

4:5 vertical, 1080×1350, 25 fps, burned-in word-timed captions. Source: `narration.json` (script), `scene.html` (renderer, `draw(t)`), `data/` (data builders), `cloud/` (root cloud by degree), `tts-natural.mjs` (voice), `render.mjs`. Earlier drafts kept as `archive-*`.

## Rebuild

1. `node data/build-layers.js <txtDir>` (word positions; txtDir = YouTube transcripts "[m:ss] text" from the quality-map session's yt-dlp captions; not in the repo), then `node data/pack.js` → `data/video-data.js`.
2. `node roots-by-degree.mjs` → `cloud/roots-d1..10.png` (only once).
3. `node tts-natural.mjs` → `build/narration.wav`, `build/timeline.json` (needs the Python venv named in the script; see `deck/voiceover/voice-natural/README.md`).
4. `PUPPETEER_DIR=… node render.mjs seg k 4 25` for k=0..3, then `node render.mjs mux 25` → `explainers.mp4`.

## Data rules

- Comparison set frozen to the original study's 41 items (`deck/video-quality/data.v1.json` ids), with current 20-criterion scores from `data.json`. Later remakes are excluded from the set; the published remake (`lehmer10`, fallback `lehmer8`) is shown separately as "rebuilt", scored by a different AI reviewer.
- Thread marks: word positions from captions (YouTube) or narration files (ours, uniform over the measured duration: our narration has no word timings). Mark brightness = matches ÷ words in that stretch, so long and short videos compare fairly.

## Every number

| Shown or said | Value | Source |
|---|---|---|
| 15 of 41; 26 channel videos | 15 ours, 26 YouTube | data.v1.json ids |
| AI tells 12 vs 11 per 100 sentences | 11.7 vs 11.0 (medians; 15 punctuated channel transcripts) | m.slop_rate |
| "you" ~13 vs ~1 per 1,000 words | 12.97 vs 0.94 | m.you_rate ×10 |
| ScienceClic almost no "you"; three of four score well | you 0.07, 0, 0, 0; overall 3.65, 3.40, 2.80, 3.65 | data.json |
| I/we 28 vs 5; every channel above every one of ours | 28.2 vs 5.4; lowest channel 15.2 (Veritasium, Math's Fundamental Flaw) > highest ours 11.2 (Many-valued truth) | m.i_rate ×10 |
| Veritasium line | "Pick a number, any number." (0:23) … "Okay, we're gonna apply two rules." (0:27) | captions 094y1Z2wpJg |
| Our line | "Solutions of one equation move as a team." | deck/NARRATION-BOYD.md, slide 2 |
| 560,966 roots, degree ≤ 10 | cloud/counts.json | roots-by-degree.mjs |
| pictures 4.5 = MinutePhysics' best; whole video 2.25 | spacetime visual_mean 4.5, overall 2.25; MinutePhysics max visual_mean 4.5 (ScienceClic reaches 5) | data.json |
| medians 3.65 vs 1.85, gap 1.8 ("nearly two points") | 20-criterion overall | data.json (the original 17-criterion study gave 3.82 vs 1.76) |
| rebuilt 2.35 → 3.65, level with channels' median | lehmer 2.35; lehmer10 3.65 | data.json |
| remake "you" 0.7 → 9 per 1,000 ("about thirteen times as often") | 0.69 → 9.43 (13.7×); I/we 4.7 | data.json |
| this script: "you" ~29 per 1,000 ("about thirty") | computed in the page from the script | scene.html buildSelf |

## Known limits (said in the video or the end card)

One AI rater, one pass, from transcripts and storyboard stills; YouTube videos were not played. Four of our 15 decks may never have been rendered as audio (their durations are estimated), so the script says "narrated decks and videos", not "read by a synthetic voice". The channel set is a set of hits. Reading-grade and sentence measures cover 15 of 26 channel videos.
