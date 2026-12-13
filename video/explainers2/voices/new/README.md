# New open-weight voices (no Kokoro): try-out, 12 Dec 2026

23 clips from 4 open-weight models plus 3 clones of the user's own voice. Every clip reads the same text: the first three `say` lines of `../../narration.json` (hook l0 with the Kokoro phoneme markup removed, hook l1, trap l0) plus *"So we looked at three cases instead: Derek Muller's experiment, the way Vsauce opens Banach–Tarski, and our own Lehmer rebuild."* (123 words). Each MP4 is a 4:5 still card with the audio muxed in. The `.wav` files sit next to them; `*.wav` is git-ignored.

Board: Design board → page "New angle + voices" → artboard **"New models (no Kokoro), ranked"** (8 cards): https://claude.ai/artifact/2ZqSzAjwDTEvSf7DJZVhUx

## Ranking (by measurement; nobody listened)

1. **Phonon 31M · Miles**: the only clip that hits every target. 194 wpm, all four names heard, WER at the floor, runs on CPU at 3.6× real time, Apache-2.0. Main weakness: Phonon synthesises sentence by sentence, so the prosody resets at each full stop (F0 SD 3.5 st, mid-pack).
2. **Your voice, Qwen3 clone** (Qwen3-TTS 1.7B Base, speaker-embedding mode, 15 s reference): 188 wpm, WER at the floor, whisper is 99 % sure it's English, so little accent by that proxy. Speaker similarity to your reference is 0.89, against 0.64–0.72 for the stock voices. Flat pitch (3.0 st). The reference is short, Lithuanian and taken from a video with music under it; 30–60 s of clean English recorded on purpose would probably clone better.
3. **Ming-3.0-tts 0.5B · designed presenter** (voice design from text): by far the liveliest pitch (7.7 st) and the highest-ranked model in the AA arena (1175). But 219 wpm is too fast for our 180–200 target, Ming's built-in voices have no speed control, and it mangles "Lehmer".
4. **Phonon · Preston**: like Miles but lower (104 Hz), 189 wpm, all names heard.
5–7. **Qwen3-TTS CustomVoice Ryan / Aiden, VoiceDesign "curious male presenter"**: clean, with lively pitch (4.5–5.0 st), but slower than asked even with a "speak briskly" instruction (157–171 wpm). The designed voice garbles "Vsauce" and "Lehmer". 3× slower than real time on the GPU.
8. **Your voice, Chatterbox clone**: highest similarity (0.945, but measured with Chatterbox's own speaker encoder, so it is biased). Strongest accent: whisper P(English) 0.69–0.91, WER 12.9 %, "Derik Mulle", "we load".

Not on the board: Magpie (all 5 voices 155–176 wpm, WER 6–16 %, names mostly wrong; AA 1059, the same as Kokoro), Ming's built-in UK_George / UK_Charlotte / US_Emma (167–183 wpm, fine but plain), the other Phonon voices, and the Qwen3 ICL clone (WER 14.8 %, worse than embedding-only mode).

## Metrics

wpm = words per minute over the speech span. WER = word error rate of openai-whisper `small` (GPU, `language=en`) against the script; ~4.8 % is the floor, because whisper writes "Banach–Tarski" and "Lehmer" its own way even when they are pronounced correctly. "names" counts how many of Muller, Lehmer, Banach, Tarski whisper wrote recognisably, which is only a rough pronunciation check. F0 SD = pitch movement in semitones (Kokoro P08 was ~3–4). RTF = synthesis time ÷ audio length (below 1 is faster than real time). whisper.cpp `small.en` (the earlier shoot-out's ASR) dropped whole sentences on three clips, so all clips were re-scored with GPU whisper.

| # | Clip (MP4) | Model | wpm | WER | names | F0 SD (st) | F0 median | pauses | RTF | heard in the names line (whisper) |
|---|---|---|---|---|---|---|---|---|---|---|
| 1 | [phonon-miles](phonon-miles.mp4) | Phonon 31M | 194 | 4.8% | 4/4 | 3.5 | 132 Hz | 11 | 0.28 | So we looked at three cases instead, Derek Muller's experiment, the way Vsauce opens Banak Tarski and our own Lemmer rebuild. |
| 2 | [clone-qwen3-xvec](clone-qwen3-xvec.mp4) | Qwen3-TTS 12Hz 1.7B Base (voice clone, speaker embedding only) | 188 | 4.8% | 3/4 | 3.0 | 100 Hz | 9 | 3.66 | So we looked at three cases instead, Derek Muller's experiment, the way Vsauce opens Banak Tarski and our own Leymann Rebuild. |
| 3 | [ming-designed-presenter](ming-designed-presenter.mp4) | Ming-3.0-tts 0.5B | 219 | 7.6% | 1/4 | 7.7 | 148 Hz | 10 | 2.82 | So we looked at three cases instead. Derek Muller's experiment, the way Vsauce opens Banashtarsky and our own lemur rebuild. |
| 4 | [phonon-preston](phonon-preston.mp4) | Phonon 31M | 189 | 4.8% | 4/4 | 3.5 | 104 Hz | 11 | 0.3 | So we looked at three cases instead. Derek Muller's experiment, the way Vsauce opens Banak Tarski, and our own Lemmer rebuild. |
| 5 | [qwen3-ryan](qwen3-ryan.mp4) | Qwen3-TTS 12Hz 1.7B CustomVoice | 170 | 5.8% | 2/4 | 4.5 | 162 Hz | 5 | 3.12 | So, we looked at three cases instead. Derek Muller's experiment, the way Vsauce opens Bannock Tarski, and our own lemur rebuild. |
| 6 | [qwen3-aiden](qwen3-aiden.mp4) | Qwen3-TTS 12Hz 1.7B CustomVoice | 157 | 6.2% | 2/4 | 5.0 | 126 Hz | 15 | 3.42 | So we looked at three cases instead. Derek Muller's experiment, the way Vsauce opens Bannock Tarski and our own lemur rebuild. |
| 7 | [qwen3-designed-presenter](qwen3-designed-presenter.mp4) | Qwen3-TTS 12Hz 1.7B VoiceDesign | 171 | 7.1% | 2/4 | 4.8 | 198 Hz | 10 | 3.1 | So, we looked at three cases instead. Derek Muller's experiment, the way Vossos opens Banek Tarski, and our own lemur rebuild. |
| 8 | [clone-chatterbox](clone-chatterbox.mp4) | Chatterbox (voice clone) | 211 | 12.9% | 3/4 | 4.0 | 113 Hz | 8 | 1.18 | So we load the three cases instead. Derik Mulle's experiment, the way Vsauce opens Banach, Tarski and our own Lemmer rebuild. |
| – | [clone-qwen3-icl](clone-qwen3-icl.mp4) | Qwen3-TTS 12Hz 1.7B Base (voice clone, ICL with Lithuanian ref transcript) | 210 | 14.8% | 1/4 | 2.8 | 98 Hz | 3 | 3.84 | So we looked at three cases instead, Derek Mulder's experiment, the way Fsautze opens Banachtersky and our own Lemmer rebuild. |
| – | [magpie-aria](magpie-aria.mp4) | NVIDIA Magpie TTS Multilingual 357M (v2607 q8_0 GGUF, NeMo-Speech.cpp 0.3.1) | 176 | 6.2% | 2/4 | 3.5 | 180 Hz | 10 | 0.47 | So we looked at three cases instead. Derek Muller's experiment, the way Vsauce opens Banik Tarski, and our own lemma rebuild. |
| – | [magpie-jason](magpie-jason.mp4) | NVIDIA Magpie TTS Multilingual 357M (v2607 q8_0 GGUF, NeMo-Speech.cpp 0.3.1) | 159 | 10.5% | 1/4 | 4.2 | 117 Hz | 15 | 0.44 | So we looked at three cases instead. Derek Mueller's experiment, the way Vsauce opens Banniktarsky, and our own Lemmer rebuild. |
| – | [magpie-john](magpie-john.mp4) | NVIDIA Magpie TTS Multilingual 357M (v2607 q8_0 GGUF, NeMo-Speech.cpp 0.3.1) | 154 | 13.4% | 0/4 | 3.4 | 120 Hz | 10 | 0.39 | So we looked at three cases instead. Derek Mueller's experiment, the way sauce opens Benektarski, and our own lemur rebuild. |
| – | [magpie-leo](magpie-leo.mp4) | NVIDIA Magpie TTS Multilingual 357M (v2607 q8_0 GGUF, NeMo-Speech.cpp 0.3.1) | 155 | 11.5% | 1/4 | 3.6 | 172 Hz | 14 | 0.41 | So we looked at three cases instead. Derek Mueller's experiment, the way Vsauce opens Benektarsky and our own Lemmer rebuild. |
| – | [magpie-sofia](magpie-sofia.mp4) | NVIDIA Magpie TTS Multilingual 357M (v2607 q8_0 GGUF, NeMo-Speech.cpp 0.3.1) | 172 | 15.8% | 1/4 | 3.3 | 186 Hz | 18 | 0.42 | so we looked at three cases instead. Derek Mueller's experiment, The Way Sauce opens Banektarski and our own lemmer rebuilds. |
| – | [ming-uk_charlotte](ming-uk_charlotte.mp4) | Ming-3.0-tts 0.5B | 172 | 7.6% | 1/4 | 4.2 | 205 Hz | 11 | 2.49 | So we looked at three cases instead. Derek Muller's experiment, the way Vsauce opens Banashtarsky and our own Leymar rebuild. |
| – | [ming-uk_george](ming-uk_george.mp4) | Ming-3.0-tts 0.5B | 167 | 7.6% | 1/4 | 4.5 | 105 Hz | 12 | 2.55 | So we looked at three cases instead. Derek Muller's experiment, the way Vsauce opens Banashtarsky and our own lame rebuild. |
| – | [ming-us_emma](ming-us_emma.mp4) | Ming-3.0-tts 0.5B | 183 | 4.8% | 2/4 | 4.4 | 199 Hz | 11 | 3.38 | So we looked at three cases instead. Derek Muller's experiment, the way Vsauce opens Banash Tarski, and our own lemur rebuild. |
| – | [phonon-bryony](phonon-bryony.mp4) | Phonon 31M | 194 | 9.5% | 3/4 | 2.7 | 181 Hz | 10 | 0.29 | So we looked at three cases instead, Derek Muller's experiment, the way V's source opens Banak Tarski and our own Lemma rebuild. |
| – | [phonon-delia](phonon-delia.mp4) | Phonon 31M | 187 | 5.8% | 2/4 | 4.2 | 171 Hz | 11 | 0.34 | So we looked at three cases instead, Derek Muller's experiment, the way Vsauce opens Bannek Tarski, and our own Lummer rebuild. |
| – | [phonon-easton](phonon-easton.mp4) | Phonon 31M | 207 | 4.8% | 2/4 | 3.1 | 133 Hz | 12 | 0.36 | So we looked at three cases instead, Derek Muller's experiment, the way Vsauce opens Baynak Tarski and our own Lemma rebuild. |
| – | [phonon-hugh](phonon-hugh.mp4) | Phonon 31M | 189 | 7.1% | 1/4 | 4.3 | 130 Hz | 11 | 0.33 | So we looked at three cases instead. Derek Muller's experiment, the way Vsauce opens Banaktarsky, and our own Lemma rebuild. |
| – | [phonon-teddy](phonon-teddy.mp4) | Phonon 31M | 188 | 5.2% | 3/4 | 5.2 | 138 Hz | 10 | 0.34 | So we looked at three cases instead, Derek Muller's experiment, the way Vsauce opens Banak Tarski and our own Lemma Rebuild. |
| – | [phonon-trevor](phonon-trevor.mp4) | Phonon 31M | 190 | 4.8% | 3/4 | 4.2 | 122 Hz | 11 | 0.33 | So we looked at three cases instead, Derek Muller's experiment, the way Vsauce opens Banak Tarski, and our own Lemma rebuild. |

Clone extras: speaker similarity to the reference (Chatterbox VoiceEncoder cosine): Qwen3 embedding mode 0.889, Qwen3 ICL 0.914, Chatterbox 0.945, stock voices 0.64–0.72. Whisper language-ID P(English) per 30 s window: Qwen3 embedding mode 0.995–0.998, ICL 0.985–0.99, Chatterbox 0.69–0.91, stock voices 0.999. Your reference: F0 median 108 Hz, SD 3.6 st.

## Licences

| Model | Licence | Notes |
|---|---|---|
| Phonon 31M (Gradium) | Apache-2.0 | CPU, 64 MB q8; no phoneme or emotion input. Names may need respelling ("LAY-mer") |
| Ming-3.0-tts 0.5B (inclusionAI) | MIT | GPU, 2.9 GB peak; built-in voices have no speed control; voice design accepts "brisk" in the style text |
| Qwen3-TTS 12Hz 1.7B CustomVoice / VoiceDesign / Base (Alibaba) | Apache-2.0 | GPU, 4.6 GB peak, RTF ~3; natural-language `instruct` |
| NVIDIA Magpie TTS Multilingual 357M | NVIDIA Open Model License | via NeMo-Speech.cpp Vulkan build (NeMo itself not installed) |
| Chatterbox (Resemble) | MIT | output carries the Perth watermark |

All of these run on Windows with the RTX 5060 8 GB.

## Voice clone: source and privacy

Source: `Downloads/instagram-videos/adomas_treneris/`. Only 1 of its 10 MP4s has speech: `2025-08-11_DNNVV1zNcOy` (Lithuanian, music underneath). The others are music or songs. demucs `htdemucs` split off the vocals, and I took 15.4 s (31.9–47.3 s) as the reference. The originals were not touched. The reference and the separated stems stay in the session scratchpad only. The `clone-*` files are git-ignored here (`.gitignore`), and only the two clone MP4 cards are on the private board.

## Not tried / options

- Newer open-weight: nothing newer than Ming-3.0 / Phonon is on the AA open-weights board. One unverified report mentions Zyphra "Zonos3-Mini" (Apache-2.0, Nov 2026); I did not check its card or try it. Fish Audio Drama 3 (35B) does not fit 8 GB, and Breeze TTS 2 / Voxtral are non-commercial.
- Paid, needing your sign-up: **ElevenLabs Eleven v4** (AA 1341, inline IPA for names) or **Fish Audio S3 Pro** (AA 1337, ≈ $0.03 a take). Both also clone voices, which could use a clean English recording of you.

## Reproduce

Scripts are copied to `scripts/` here (`phonon_gen.py`, `ming_gen.py`, `qwen_gen.py`, `qwen_clone.py`, `cb_clone.py`, `magpie_gen.py`, `metrics2.py`, `package.py`). They reuse the venvs and models from the earlier attempt (scratchpad of session 447231614840, `voice2/`).
