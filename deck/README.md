# deck/

- `VIDEO-QUALITY-ANALYSIS.md`: why the eight reference channels work and our decks do not (10 Dec 2026): rubric with sources, measurements, ranked changes, and the remake recipe for the Boyd deck. **Read before writing any narration.** Scatterplot: https://claude.ai/artifact/9q5M3XkuYJ8jmQbj1wSfVY; data and scripts in `video-quality/` (`node video-quality/measure.js` checks a narration against the targets).
- `NARRATION-RESULTS.md`: current voiceover for “Truth on a Circle: the Results” (https://claude.ai/artifact/KhLuZir7p8e9FVxVk8Kj6j), updated 9 Dec 2026; slide files and clips in `results-deck/`; check in `UPDATE-RESULTS-CHECK.md`.
- `NARRATION-DUBININ.md`: voiceover for "Dubinin's hedgehog bound and the doubled Dimitrov constant" (https://claude.ai/artifact/W5MUpUHNy3so2G4GiMPWLx), remade 10 Dec 2026 (33 slides, slow and visual; cue marks {n} time the pictures to the voice); slides built by `dubinin/build.js <clipsDir>` after `dubinin/prep.js`; why remade: `DUBININ-REMAKE.md`; check in `DUBININ-CHECK.md`.
- `NARRATION-BOYD.md`: voiceover for "Boyd’s guess: the progress" (https://claude.ai/artifact/YDbPTWD1assoJs1PF3JVaJ), 10 Dec 2026, 26 slides, 14.5 min; built by `boyd/build.js <clipsDir>` after `boyd/prep.js`; check in `BOYD-CHECK.md`.
- `NARRATION.md`: the voiceover script for “Gödel × Monodromy: the plan” (https://claude.ai/artifact/MFEsuC9LidXtp5AJcVe9pH).
- `voiceover/`: how to turn a narration script into voiceover that plays by itself when each slide is shown in Present mode (English voice: Kokoro af_heart by default, Microsoft Zira with -Sapi; no ffmpeg). It holds the steps (`voiceover/README.md`, including the **Autoplay** section) and the scripts: `split.js`, `make-clip.ps1`, `make-all.ps1`, `attach.js`.

Short version for another deck:
1. Write the narration file as `## <n> · <slide id> — <title>` sections.
2. Run `node voiceover/split.js <narration.md> <clipsDir>`.
3. Run `powershell -NoProfile -ExecutionPolicy Bypass -File voiceover/make-all.ps1 -ClipsDir <clipsDir>`. It is silent.
4. Upload each `.mp4` and `.png` with `upload_asset`, then write `assets.json`.
5. Run `node voiceover/attach.js <deck>/project/slides <clipsDir> assets.json auto sound`.
6. Add the `.vo` CSS rule and publish the slides.
