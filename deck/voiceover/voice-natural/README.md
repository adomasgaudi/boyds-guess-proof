# Natural narration voice: shoot-out (12 Dec 2026)

Goal: a voice for a ~2-minute LinkedIn explainer that sounds faster and more natural than the current pipeline
(`video/research/tts.mjs`: Kokoro af_heart, one call per sentence, 0.7 s between lines), at 175–195 words/min.
31 local setups × the 3 test paragraphs. Everything ran locally, free, no accounts; nothing was played aloud.
Measurements are by script (`results.json`); **naturalness and warmth can't be measured by script, so listen before you decide** (`clips/<setup>/P1–P3.mp3`, or the listening page).

## Recommendation

**Kokoro-82M through the official Python package** (`kokoro` 0.9.4 with the misaki G2P, which is the phonemizer Kokoro was trained with), **voice `af_heart`, speed 1.0, one synthesis call per paragraph** (the package splits a paragraph only if it goes over 510 tokens), **every silence inside a paragraph capped at 0.40 s, 0.65 s between paragraphs**, and `ours` forced to one syllable (`[ours](/ˈWɹz/)`). That is setup **P08**:

- 199 wpm inside paragraphs, 229 wpm articulation rate. The whole 3-paragraph example comes to 42.4 s for 131 words, so about 185 wpm including paragraph gaps.
- 17 pauses over 150 ms, averaging 0.31 s, longest 0.41 s. The prosody runs across sentences instead of resetting at each one.
- Recogniser word error 0.0 %. F0 SD 4.88 semitones, the liveliest Kokoro setup.
- Synthesis takes about 0.3 s per paragraph on the RTX 5060, roughly 40× faster than real time.
- Deterministic, and it gives exact word timestamps from the model's own durations.

What fixes the "separately read sentences" sound is the **paragraph-level call**, not a higher speed: at speed 1.0 Kokoro already speaks 190–200 wpm inside a paragraph. The old pipeline's measured ~170 wpm came from the 0.7 s and 1.8 s gaps. Speed 1.1 pushes it to 204–215 wpm, and 1.2 to 215–250, which is above the target. Use `--speed 1.05` if you want it a touch quicker.

**Runner-up: Chatterbox (Resemble AI, MIT) with its built-in voice**, slowed to 0.84 with rubberband (setup **C07**).

- It has the most pitch movement of all the setups (F0 SD 5.7 st).
- It pauses only at sentence ends (4 pauses in 3 paragraphs), so it sounds the most like connected talk.
- Natively it runs at about 235 wpm, which is too fast, so it needs the time-stretch, and the stretch can add slight artefacts.
- It is non-deterministic, and it sometimes swaps a word ("laid" came out as "played"; Turbo turned "It's that" into "If that"). `narrate.py` therefore checks every paragraph with whisper and re-generates it if the word error rate is over 5 %.
- It runs at about real time on this GPU.
- Its output carries Resemble's inaudible Perth watermark.

**Listen to P08 and C07 side by side.** If C07 sounds warmer to you, use `--engine chatterbox --tempo 0.84`.

## Ranking (metrics + reasoning)

wpm = words / speech span of each paragraph. Pauses = interior silences > 150 ms. WER = whisper.cpp small.en (greedy) against the text. F0 SD = Praat pitch SD over voiced frames in semitones, a rough proxy for liveliness. synth/audio = synthesis time ÷ audio length. CPU (kokoro-js) times are pessimistic because the machine was busy with other jobs; the n/a rows were rendered through `narrate.py`, with the same engine speed as the row they derive from.

| # | setup | wpm | artic. wpm | pauses (n / mean / max s) | WER | F0 SD (st) | synth / audio |
|---|---|---|---|---|---|---|---|
| 1 | P08 kokoro-py heart 1.0, paragraph, cap 0.40, "ours" fix | 199 | 229 | 17 / 0.31 / 0.41 | 0.0 % | 4.88 | ≈0.025 (as P01) |
| 2 | C07 Chatterbox built-in, tempo 0.84, cap 0.40, whisper re-roll | 201 | 207 | 4 / 0.26 / 0.40 | 0.7 % | 5.69 | ≈1 + whisper check |
| 3 | P07 kokoro-py heart 1.0, cap 0.40 (no "ours" fix) | 198 | 227 | 17 / 0.31 / 0.41 | 2.7 % | 4.76 | ≈0.025 |
| 4 | P01 kokoro-py heart 1.0, paragraph | 194 | 227 | 17 / 0.36 / 0.64 | 2.7 % | 4.84 | 0.027 |
| 5 | C06 Chatterbox default, rubberband 0.84 | 197 | 208 | 6 / 0.37 / 0.52 | 1.3 % | 5.34 | 0.87 |
| 6 | K03 kokoro-js heart 1.0, paragraph | 192 | 224 | 16 / 0.38 / 0.65 | 0.0 % | 4.11 | 0.98 (CPU) |
| 7 | P03 kokoro-py bella 1.0 | 190 | 222 | 16 / 0.38 / 0.67 | 2.7 % | 4.62 | 0.020 |
| 8 | C04 Chatterbox exaggeration 0.3 | 216 | 230 | 7 / 0.33 / 0.59 | 1.4 % | 5.34 | 1.13 |
| 9 | C03 Chatterbox-Turbo | 195 | 231 | 14 / 0.46 / 0.78 | 1.7 % | 3.61 | 0.63 |
| 10 | K07 kokoro-js bella 1.1 | 199 | 232 | 17 / 0.34 / 0.65 | 0.0 % | 4.12 | 1.54 (CPU) |
| 11 | P04 kokoro-py michael 1.0 | 175 | 196 | 13 / 0.37 / 0.67 | 2.7 % | 3.62 | 0.020 |
| 12 | K04 kokoro-js heart 1.1 | 203 | 236 | 16 / 0.35 / 0.61 | 0.0 % | 4.60 | 1.18 (CPU) |
| 13 | C01 Chatterbox default | 235 | 251 | 6 / 0.34 / 0.46 | 0.7 % | 5.31 | 1.04 |
| 14 | P06 kokoro-py george 1.0 | 183 | 216 | 18 / 0.36 / 0.53 | 1.4 % | 3.24 | 0.019 |
| 15 | K13 kokoro-js george 1.1 | 190 | 224 | 19 / 0.33 / 0.49 | 0.0 % | 3.11 | 1.14 (CPU) |
| 16 | P02 kokoro-py heart 1.1 | 204 | 234 | 15 / 0.34 / 0.58 | 1.4 % | 4.41 | 0.024 |
| 17 | K06 kokoro-js heart 1.1, misaki symbols | 207 | 239 | 14 / 0.36 / 0.58 | 0.7 % | 4.54 | 1.42 (CPU) |
| 18 | K10 kokoro-js michael 1.1 | 185 | 205 | 12 / 0.35 / 0.58 | 0.0 % | 3.39 | 1.48 (CPU) |
| 19 | K02 kokoro-js heart 1.1, per sentence, 0.25 s gaps | 209 | 243 | 17 / 0.31 / 0.42 | 0.0 % | 4.25 | 1.47 (CPU) |
| 20 | K01 **current pipeline**: per sentence, 1.0, 0.70 s gaps | 189 | 234 | 18 / 0.45 / 0.75 | 0.0 % | 4.44 | 1.14 (CPU) |
| 21 | K11 kokoro-js fenrir 1.1 | 211 | 221 | 5 / 0.33 / 0.44 | 0.0 % | 4.76 | 1.44 (CPU) |
| 22 | K09 kokoro-js sarah 1.1 | 209 | 244 | 14 / 0.39 / 0.67 | 0.0 % | 3.74 | 1.32 (CPU) |
| 23 | C02 Chatterbox exaggeration 0.6, cfg 0.3 | 247 | 255 | 4 / 0.26 / 0.31 | 1.4 % | 5.58 | 1.03 |
| 24 | C05 Chatterbox cfg 0.8 | 252 | 261 | 4 / 0.28 / 0.37 | 1.3 % | 5.77 | 1.11 |
| 25 | K05 kokoro-js heart 1.2 | 215 | 250 | 16 / 0.33 / 0.55 | 0.0 % | 4.87 | 1.44 (CPU) |
| 26 | K14 kokoro-js fable 1.1 | 237 | 237 | 0 (detector found none) | 0.0 % | 4.32 | 1.17 (CPU) |
| 27 | F02 F5-TTS, shipped reference voice, speed 1.15 | 140 | 194 | 20 / 0.80 / 1.80 | 0.0 % | 4.60 | 0.47 |
| 28 | F01 F5-TTS, speed 1.0 | 124 | 182 | 22 / 0.92 / 1.73 | 0.0 % | 4.57 | 0.43 |
| 29 | P05 kokoro-py emma 1.0 | 217 | 250 | 11 / 0.44 / 0.81 | 1.4 % | 2.42 | 0.022 |
| 30 | K12 kokoro-js emma 1.1 | 223 | 255 | 11 / 0.41 / 0.76 | 1.4 % | 2.30 | 1.36 (CPU) |
| 31 | K08 kokoro-js nicole 1.1 (whisper-style voice) | 132 | 190 | 22 / 0.82 / 1.61 | 0.0 % | 5.33 | 0.95 (CPU) |

Reasoning behind the order:

- **Kokoro, Python vs JS.** The Python package (misaki G2P) has livelier pitch than kokoro-js with the same voice (heart 4.84 vs 4.11 st at 1.0). It also runs on the GPU, which kokoro-js here doesn't.
- **"ours".** Both phonemizers make it the same as "hours" (/ˈaʊɚz/), and the recogniser wrote "hours" in P01–P07. Forcing one syllable fixed it (P08: 0 %). That word matters in this script.
- **Kokoro voices.** heart and bella are the two A-grade Kokoro voices, and they are the most natural here. michael and george are acceptable male options, but their pitch is flatter (3.2–3.6 st). emma is very flat (2.3 st) and fast. nicole is a whispery ASMR voice. sarah and fenrir are fine, but none of them beats heart.
- **Chatterbox.** It has the most expressive pitch, but it needs slowing down and it is less predictable, so it is the runner-up rather than the default. Turbo is faster to run, but it is flatter (3.6 st) and it changed a word.
- **F5-TTS.** It copies the pace of its reference clip, which ships with the package and is a slow, dramatic read. The result is far too slow (124–140 wpm, pauses up to 1.8 s). The weights are also **non-commercial (CC BY-NC 4.0)**, so a LinkedIn post for work shouldn't use them.
- **Whisper as a check.** The recogniser makes ~0 errors on almost everything, so WER only tells you a setup isn't broken. It can't tell good setups apart.

## Use the winner: `narrate.py`

```
python narrate.py script.json out/narration                      # P08 settings (default)
python narrate.py script.json out/narration --speed 1.05 --max-pause 0.35 --para-gap 0.8
python narrate.py script.json out/narration --engine chatterbox --tempo 0.84   # runner-up
```

- **Input:** `["paragraph", ...]` or `[{"text": "...", "gap_after": 1.2}, ...]`. Kokoro accepts misaki overrides inline, for example `[ours](/ˈWɹz/)`.
- **Output:** `narration.wav` (24 kHz mono 16-bit) and `narration.timeline.json`, with per-paragraph and per-sentence start/end and per-word start/end. Kokoro word times come from the model's own durations. For Chatterbox they come from whisper.cpp's word timestamps, mapped onto the known text.
- **Example:** `example/` holds the three test paragraphs rendered with the defaults (`script.json`, `narration.mp3`, `narration.timeline.json`).
- **Python environment:** the script needs a Python environment with torch (CUDA 12.8 build for the RTX 5060), `kokoro==0.9.4`, `misaki[en]`, spaCy `en_core_web_sm`, `soundfile` and `numpy`. For Chatterbox it also needs `chatterbox-tts==0.1.7`, installed with `--no-deps` because it pins torch 2.6, which doesn't support this GPU, plus its listed deps. The one used for the shoot-out is in the session scratchpad (`…/scratchpad/voice/venv`), which is temporary.
- **Pronunciation lexicon:** the maths lexicon in `deck/voiceover/math-test/lexicon.json` is in espeak symbols. If you reuse entries, convert them to misaki (`toMisaki` in `maths-pipeline/render.mjs`) and pass them as inline overrides.

## Files

- `clips/<setup>/P1–P3.mp3` (80 kb/s): every setup × paragraph.
- `results.json`: all metrics per paragraph, recogniser transcripts, setup parameters, licences, ranking.
- `shootout/`: the scripts that made and measured them. `kokoro-shoot.mjs` (kokoro-js), `kp-shoot.py` (Kokoro Python), `cb-shoot.py` (Chatterbox), `f5-shoot.py` (F5-TTS), `metrics.py`, `cut.py`, `paragraphs.json`, `setups-kokoro.json`.

## Not tried, and why

- **XTTS-v2:** Coqui Public Model Licence, non-commercial.
- **Sesame CSM-1B:** needs a gated Llama download, which means an account.
- **Orpheus 3B:** about 6.5 GB of weights, needs vLLM or llama.cpp plus the SNAC decoder, and is tight on 8 GB of VRAM.
- **Dia 1.6B:** its voice is random unless you clone a reference.
- **StyleTTS2:** a fiddly install, and its LibriTTS model needs a reference clip, so it brings the same voice-cloning question.

None of these looked likely to beat Chatterbox here.
