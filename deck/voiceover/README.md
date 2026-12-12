# Voiceover clips for a Slides deck (no ffmpeg, no Python)

How the narration scripts (`deck/NARRATION.md`, `NARRATION-MATH.md`, `NARRATION-POST.md`) became the ▶ Narration tiles in the three decks. Windows only, with Node and PowerShell 5.1. Nothing is played aloud: speech goes straight to a WAV file.

**Chain:** Kokoro neural text-to-speech (voice **af_heart**, American English, speed 0.95) → 24 kHz 16-bit WAV (sentence pauses 0.42 s; speech levelled to −18 dBFS RMS on every slide, soft-limited below −0.5 dBFS) → Windows.Media.Editing MediaComposition (still PNG + audio) → MP4 (H.264 + AAC, 640×360, 5 fps).

**Where Kokoro comes from:** nothing is downloaded. `kokoro-wav.mjs` loads the copy already installed in `%USERPROFILE%\.claude\kokoro-tts` (kokoro-js 1.2.1 with onnxruntime-node; model `onnx-community/Kokoro-82M-v1.0-ONNX`, 8-bit weights `model_quantized.onnx`, 92 MB, cached in its `node_modules/@huggingface/transformers/.cache`; voices ship inside kokoro-js as `voices/*.bin`). Remote downloads are switched off, so a missing file is an error, never a fetch. Point `KOKORO_DIR` elsewhere to use another install. Rendering ran at about real time on this PC (23 slides, 25 minutes of speech: about 30 minutes while other renders shared the CPU).

**Voice:** `af_heart` is Kokoro's top-graded English voice (grade A) and the one the user's own T3 Code “Read aloud” uses. Others worth trying: `af_bella` (A−), `bf_emma` (British, B−), `am_michael` (male, C+). Pass the name and speed to `kokoro-wav.mjs` or `make-all.ps1 -KokoroVoice … -Speed …`.

## Steps

1. **Write the narration** as Markdown, one heading per slide, then the spoken text. Headings are `## <n> · <slide id> — <title>` or `## <n>. <title>`. Write symbols out in words (“z squared plus c”, “one over phi”), since the voice reads text, not formulas.
2. **Split it** into per-slide text: `node split.js <NARRATION.md> <clipsDir> [order.txt]` writes `<id>.notes.txt` (for speaker notes), `<id>.tts.txt` (what the voice says) and `ids.txt`. For `## <n>.` headings, `order.txt` lists the deck's slide ids one per line (the `order` array of `project/deck.json`). Pronunciation fixes are the `subs` list in `split.js` (Łukasiewicz → “Wookashevitch”, Hájek → “Hi-yek”, O4 → “O four”, 2-cycle → “two-cycle”, stray symbols like ↦ ² ½ → words). Gödel needs no fix: Kokoro already says “gur-del”.
3. **Render the clips:** `powershell -NoProfile -ExecutionPolicy Bypass -File make-all.ps1 -ClipsDir <clipsDir>`. It runs `node kokoro-wav.mjs <clipsDir> af_heart 0.95` (one model load for all slides; prints each clip's length, peak and RMS level, and writes `<id>.phonemes.txt` so you can check how a word will be said), then `make-clip.ps1` per slide, giving `<id>.png` (the “Narration · m:ss” still) and `<id>.mp4`. Each line should end `None <seconds> <bytes>`. `-WavsReady` skips Kokoro and only encodes WAVs already there (re-level old ones first with `LEVEL_ONLY=1 node kokoro-wav.mjs <clipsDir>`). `-Sapi` falls back to the old Windows voice (Microsoft Zira, robotic).
4. **Upload** every `.mp4` and `.png` to the deck with `upload_asset` (10 per call). Write `assets.json` as `{"<id>": {"mp4": "<asset id>", "png": "<asset id>"}}`.
5. **Attach:** `node attach.js <deck>/project/slides <clipsDir> assets.json auto sound tile-only` swaps each slide's tile and keeps its speaker notes; leave out `tile-only` to also write the notes from `<id>.notes.txt`. The deck needs a `.vo` rule in `project/deck.css` (see `attach.js`) and an empty bottom-right corner. Then publish the slide files.

**Autoplay:** the tile is `<img class="vo" src=still data-video=clip data-video-sound="on" data-video-loop="off">` with no `data-video-start`, so in Present mode each clip starts by itself when its slide appears. On the deck page (not presenting) it shows the still with a play button and plays when clicked. Browsers allow sound only after the viewer has interacted with the page, which clicking Present does. `attach.js … click` makes clips start only on click.

**Checking without listening:** `kokoro-wav.mjs` prints the clip length and levels (speech is about −20 dBFS RMS; a silent clip would show a very low RMS). To check that an MP4 has its sound track: `MediaClip.CreateFromFileAsync(mp4)` should report `EmbeddedAudioTracks.Count` = 1.

Keep clips and WAVs outside the repo, in a scratch folder: they are large and can be rebuilt.
