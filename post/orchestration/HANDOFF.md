# Handoff: orchestration post (2026-12-08, 23:58 Vilnius)

Done: video `orchestration-post.mp4` (118 s, square), `captions.srt`, `POST.md` (text + before-posting list), `resources.html` (local), `CHECK.md` (all rows PASS).
Rebuild: `node gen-narration.mjs` → `node tts.mjs build af_heart 0.95` → `PUPPETEER_DIR=<folder with puppeteer-core> node capture.mjs build video orchestration-post.mp4 24` → `node check.mjs`.
Left for the user: publish `resources.html` (needs a yes for a new artifact) and replace RESOURCES-LINK; share the private links; listen once.
