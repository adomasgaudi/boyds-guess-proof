# Most natural TTS voices and how they are ranked: research, December 2026

Written 12 Dec 2026. Web research only: nothing installed, no sign-ups, no paid calls, no weights downloaded (only model-card READMEs and one leaderboard JSON were read). "Fetched 12 Dec" means I read the page that day. **Unverified** marks what I saw only in secondary sources or not at all.

Builds on `voice-natural/README.md` (local 31-setup shoot-out: Kokoro af_heart P08 won, Chatterbox C07 second) and `MATH-TTS-RESEARCH.md`. Maths-letter and name pronunciation is covered by the parallel report `VOICE-RESEARCH-2026-12.md` (summary in section 6).

## Conclusion first

- **Kokoro is now mid-table.** In the largest human-preference arena (Artificial Analysis, provider voices) Kokoro 82M scores 1059 Elo; the top commercial models score 1337–1355 and the best open-weight model 1280 ([AA leaderboard](https://artificialanalysis.ai/text-to-speech/leaderboard), fetched 12 Dec 2026). A 300-point Elo gap means the top model wins roughly 85 % of blind pairings (standard Elo formula).
- **The best open models that beat Kokoro mostly don't fit us**: Fish Audio Drama 3 (1280) is a 35B MoE model; Breeze TTS 2 (1230) and Voxtral (1095) have non-commercial weights. The two that are permissive and small are **Ming-3.0-tts 0.5B** (MIT, 1175) and **Phonon 31M** (Apache-2.0, 1104).
- **For a "sounds like a person" step change, paid APIs are still clearly ahead**: Eleven v4 / v4 Turbo, Fish Audio S3 Pro and Qwen-Audio-3.1-TTS-Plus are statistically tied at the top (1337–1355, overlapping 95 % CIs). A 2-minute script (~380 words, ~2,200 characters) costs a few cents to about $0.18 per take.

### Recommendation for a 2-minute conversational explainer at 180–200 wpm

| | Pick | One line | To try it |
|---|---|---|---|
| Local 1 | **Ming-3.0-tts 0.5B** (Ant Group / inclusionAI, Oct 2026) | Highest-ranked permissive open model (AA 1175 vs Kokoro 1059); built-in voices (e.g. UK_George, US_Emma), voice design from a text description (no reference audio), emotion and speed control (slow/medium/fast) | Clone `github.com/inclusionAI/Ming-3.0-tts`, PyTorch env, download the 0.5B checkpoint. Tested by the authors only on H800/H20 Linux GPUs: **Windows + 8 GB unverified** |
| Local 2 | **Phonon 31M** (Gradium, 20 Oct 2026) | Small, Apache-2.0, a whole catalogue of non-Kokoro voices, beats Kokoro in two blind tests (AA 1104 vs 1059; Gradium's own 2098 vs 2043); rate set with `duration_delta` | `uvx ptts --lang en --quant q8 --voice Easton "…" -o out.wav` (64.5 MB, CPU, Windows binary exists). Caveat: splits text into sentences, so prosody resets per sentence (the problem P08 fixed for Kokoro); no emotion tags |
| Local 3 | **Qwen3-TTS 12Hz 1.7B CustomVoice / VoiceDesign** (Alibaba, Apache-2.0) | 9 stock voices plus natural-language `instruct` for tone, speaking rate and emotion; VoiceDesign makes a voice from a description. **No arena score for the open weights** (AA's "Qwen3 TTS", 928, is Alibaba's API model) | `pip install qwen-tts`, fresh Python 3.12 env; 1.7B should fit 8 GB (**unverified**) |
| Paid 1 | **ElevenLabs Eleven v4** (28 Sep 2026) | AA 1341 (v4 Turbo 1346), 91.7 % pronunciation robustness, biggest voice library, inline IPA (see section 6). **No speed slider on v4**: pick a brisk voice or time-stretch | Free tier 10,000 v4 characters (enough for ~4 takes); $80 / 1M chars ($40 Turbo) ≈ $0.18 a take |
| Paid 2 | **Fish Audio S3 Pro** (2 Dec 2026) | AA 1337 (tied with #1), best reported pronunciation score (95.8 %), cheapest of the top four at $15 / 1M UTF-8 bytes (≈ $0.03 a take), [bracket] delivery tags | API key at fish.audio; a free `s3-pro-free` model id exists |
| Paid 3 | **Qwen-Audio-3.1-TTS-Plus** (Alibaba) | AA #1 at 1355, but with the fewest votes of the top group (1,425) and only 4 voices listed; style instructions and emotion tags | Alibaba Cloud Model Studio or OpenRouter key; $19.31 (AA) or $30 (OpenRouter) per 1M chars |

Free-to-try alternative: **Gemini 3.8 Flash TTS** (AA 1286): the Standard tier lists input and output as free of charge, style set per turn plus inline `<laugh>` / `<short pause>` tags, 130+ languages ([model page](https://aistudio.google.com/docs/models/gemini-3.8-flash-tts), fetched 12 Dec). No phoneme input (see section 6).

Keep the current fallback: Kokoro P08 / Chatterbox C07 from the shoot-out remain the zero-effort options.

## 1. Leaderboards (fetched 12 Dec 2026)

### Artificial Analysis Speech Arena, provider voices ([link](https://artificialanalysis.ai/text-to-speech/leaderboard))

Each model speaks with its own stock voices (2 US/UK × male/female). Anchor: Zonos v0.1 = 1000. Price is the AA list price per 1M characters.

| # | Model | Elo (95 % CI) | Votes | Price / 1M | Open weights |
|---|---|---|---|---|---|
| 1 | Qwen-Audio-3.1-TTS-Plus (Alibaba) | 1355 (1337–1373) | 1,425 | $19.31 | no |
| 2 | Eleven v4 Turbo | 1346 (1332–1360) | 3,191 | $40 | no |
| 3 | Eleven v4 | 1341 (1328–1354) | 3,477 | $80 | no |
| 4 | Fish Audio S3 Pro | 1337 (1318–1356) | 1,238 | $15 | no |
| 5 | StepAudio 3 TTS (StepFun) | 1308 | 2,454 | $14 | no |
| 6 | Cartesia Sonic 3.6 | 1296 | 4,198 | $49 | no |
| 7 | Speechify Simba 3.5 | 1296 | 2,551 | $6.58 | no |
| 8 | Gemini 3.8 Flash TTS | 1286 | 4,475 | $16.49 | no |
| 9 | Smallest.ai Lightning V3.1 Pro | 1282 | 2,834 | $19.50 | no |
| 10 | **Fish Audio Drama 3** | 1280 (1266–1294) | 2,537 | $15 | **yes** |
| 11 | Inworld Realtime TTS-2 | 1275 | 3,521 | $20.83 | no |
| 16 | **Breeze TTS 2** | 1230 | 3,604 | $34 | yes (non-commercial) |
| 18 | ElevenLabs v3 Conversational | 1218 | 4,041 | $50 | no |
| 23 | Eleven v3 | 1197 | 6,042 | $100 | no |
| 29 | **Ming-3.0-tts** | 1175 | 3,176 | n/a | yes (MIT) |
| 33 | Azure HD 2.5 | 1159 | 3,819 | $22 | no |
| 49 | **Phonon 31M** | 1104 (1092–1116) | 2,322 | $0 | yes (Apache-2.0) |
| 66 | OpenAI GPT-Realtime-2 | 1069 | 2,799 | $191.56 | no |
| 70 | Hume Octave 2 | 1061 | 3,550 | $87.50 | no |
| 72 | **Kokoro 82M v1.0** | 1059 (1049–1069) | 5,780 | $0.65 | yes |
| 86 | Higgs Audio V3 | 1031 | 2,599 | $15 | yes |
| 90 | **Chatterbox** | 1021 | 4,962 | $25 | yes |
| 94 | VibeVoice 1.5B | 955 | 2,338 | n/a | yes |

The page shows no "last updated" date; ratings are refit several times a day ([methodology](https://artificialanalysis.ai/text-to-speech/methodology)). OpenAI's dedicated TTS model `gpt-4o-mini-tts` does not appear on this board in the fetched copy; OpenAI's latest TTS snapshot is `gpt-4o-mini-tts-2025-12-15` ([OpenAI blog](https://developers.openai.com/blog/updates-audio-models)); no newer standalone TTS model was found.

### Same arena, open weights only ([link](https://artificialanalysis.ai/text-to-speech/leaderboard/provider-voice/open-weights))

Fish Audio Drama 3 1280 · Fish Audio Drama 3 Preview 1240 · Breeze TTS 2 1230 · Ming-3.0-tts 1175 · Phonon 31M 1104 · Fish Audio S2 Pro 1102 · Step Audio EditX 1098 · Voxtral TTS 1095 · Magpie Multilingual 357M 1059 · Kokoro 1059 · Maya1 1047 · OpenAudio S1 Mini 1043 · Higgs Audio V3 1031 · Chatterbox 1021 · Zonos 1000 · VibeVoice 1.5B 955 · OpenVoice v2 953 · XTTS v2 914 · StyleTTS 2 884.

### Artificial Analysis, controlled voice ([link](https://artificialanalysis.ai/text-to-speech/leaderboard/controlled-voice))

All models clone the same 8 professional reference voices, so it measures the model, not the voice casting. Anchor: OpenAudio S1 = 1000. Top: QwenAudio4-TTS-Preview 1260, Qwen-Audio-3.1-TTS-Plus 1214, Seed TTS 3.0 1213, HeyGen Voice 1187, Qwen-Audio-3.1-TTS-Flash 1183, Simba 3.5 1180, Fish Audio S3 Pro 1176, Eleven v4 1157, Sonic 3.6 1157.

### TTS Arena V2 (Hugging Face, TTS-AGI) ([Space](https://huggingface.co/spaces/TTS-AGI/TTS-Arena-V2); data from its `/api/leaderboard` endpoint, fetched 12 Dec 2026)

Voters with a Hugging Face account older than 30 days pick "which sounds more human"; Bradley–Terry fit, ranked by a conservative lower bound, 100 votes to appear, "preliminary" below 300. Fewer, older commercial entries than AA (no Eleven v4, no Fish S3).

| Rank | Model | Score ± | Win rate | Votes |
|---|---|---|---|---|
| 1 | "Aurora" (anonymous, stealth) | 1694 ± 42 | 72.6 % | 380 |
| 2 | "star-june-2026" (anonymous) | 1621 ± 41 | 62.2 % | 402 |
| 3 | Gradium TTS 2026.10 (prelim.) | 1616 ± 48 | 65.1 % | 195 |
| 4 | MiniMax Speech 02 HD | 1584 ± 21 | 61.6 % | 2,049 |
| 5 | Inworld TTS 1.5 MAX | 1580 ± 29 | 59.9 % | 696 |
| 6 | Inworld TTS MAX | 1564 ± 18 | 60.0 % | 2,090 |
| 9 | Hume Octave | 1542 ± 19 | 55.4 % | 1,968 |
| 11 | Eleven v3 | 1558 ± 33 | 53.6 % | 418 |
| 13 | OpenAudio S2 (Fish) | 1554 ± 36 | 53.2 % | 421 |
| 25 | Chatterbox | 1489 ± 19 | 48.1 % | 2,561 |
| 28 | Kokoro v1.0 | 1476 ± 20 | 46.5 % | 1,850 |
| 32 | Magpie Multilingual | 1445 ± 21 | 43.0 % | 1,622 |
| 40 | CosyVoice 2.0 | 1380 ± 37 | 32.4 % | 426 |

Scores on different arenas use different anchors and voter pools: compare ranks within one board, never numbers across boards.

## 2. Benchmarks: what each one measures

| Benchmark | Type | Measures "sounds like a real person"? | Notes |
|---|---|---|---|
| **AA Speech Arena** (provider / controlled voice) | Blind pairwise human votes, Bradley–Terry Elo with 95 % CI | **Yes**: listeners pick "which sounds more natural" | Mostly a paid panel of native US/UK English speakers; clips loudness-normalised; binary choice, no tie; 4 prompt categories (Customer Service, Entertainment, **Knowledge Sharing**, Assistants) including alphanumeric strings. Short prompts, so long-form consistency is not tested ([methodology](https://artificialanalysis.ai/text-to-speech/methodology)) |
| **TTS Arena V2** | Same idea, open community votes | **Yes** ("more human") | Smaller vote counts; anonymous pre-release models appear |
| **AA Pronunciation Robustness** | Human reviewers judge 701 target spans in 454 fixed sentences | No: **correctness** | Categories: contextual disambiguation, text normalisation (units, dates), sequence fidelity (codes, emails), term pronunciation (names, "LaTeX"). Reported: Fish S3 Pro 95.8 %, Fish Drama 3 94.6 %, Eleven v4 91.7 % (2 Dec 2026, via [Digg/AA post](https://digg.com/ai/0gkbxaj7)); llm-stats lists Drama 3 at 93.2 % ([llm-stats](https://llm-stats.com/benchmarks/aa-pronunciation-robustness)). **Official table not visible to me**; the figures conflict |
| **Hume Real World VoiceEQ** (Jul 2026) | 785,000 human TTS ratings, 40+ systems, 8 capability groups | Yes, and more fine-grained (tone, emotion, identity) | Headline: no system was top-5 in all 8 groups ([HF blog, 15 Jul 2026](https://huggingface.co/blog/real-world-voiceeq); [leaderboard](https://huggingface.co/spaces/HumeAI/rw-voice-eq)). Per-model rankings **not checked** |
| **EmergentTTS-Eval** (NeurIPS 2025) | 1,645 hard prompts; Gemini 2.5 Pro as judge; win rate vs gpt-4o-mini-tts | Partly: expressiveness, emotion, questions, paralinguistics, foreign words, complex pronunciation | Leaderboard last updated 10 Aug 2025, so stale: Gemini 2.5 Flash TTS 75.6 %, gpt-4o-mini-tts 50 % (baseline), Kokoro 25.9 %, Chatterbox 24.5 % ([GitHub](https://github.com/boson-ai/EmergentTTS-Eval-public), [paper](https://arxiv.org/abs/2505.23009)) |
| **Seed-TTS-Eval** | Fixed EN/ZH test sets; WER by ASR (Whisper-large-v3 for EN) and speaker similarity (SIM, WavLM speaker-verification embedding) | No: **intelligibility** and **cloning fidelity** | Every model card quotes it (e.g. Ming-3.0, Phonon). Top models are all near 1–2 % WER, so it no longer separates them ([Seed-TTS paper](https://arxiv.org/abs/2406.02430)) |
| **InstructTTSEval** | Can the model follow complex style instructions? LLM judge | Expressive control, not naturalness | Found closed models well ahead of open ones (mid-2025) ([arXiv 2506.16381](https://arxiv.org/abs/2506.16381)) |
| **TTSDS2** | Distributional distance to real speech over several factors, validated against 11,000 human ratings | Indirectly | 14 languages ([arXiv 2506.19441](https://arxiv.org/abs/2506.19441)) |
| **SwanBench-Speech** (May 2026) | Automatic, 1,101 long-form / dialogue samples, 17 scenarios | Long-form quality (automatic) | The only long-form benchmark found; no human preference ([arXiv 2605.28618](https://arxiv.org/abs/2605.28618)) |
| **MOS predictors: UTMOS, DNSMOS** | Neural network predicts a 1–5 opinion score | Audio cleanliness more than "human-ness" | Saturated near the top; useful for catching artefacts, not ranking leaders ([UTMOS](https://arxiv.org/abs/2204.02152), [DNSMOS](https://arxiv.org/abs/2110.01763)) |
| **Latency** (AA TTFA, RTF) | Time to first audible 10 ms window above −40 dBFS; 12 daily prompts in 4 length bands | No | Irrelevant for offline narration |
| **Our own measures** (shoot-out) | wpm, pauses, whisper WER, F0 SD | WER = intelligibility; F0 SD and pause pattern = rough prosody proxies | Still the right local check; naturalness needs ears |

**In short:** for "sounds like a real person narrating", trust the human-preference arenas (ideally AA's Knowledge Sharing category, which I could not read because the filter is rendered by script: **unverified**) and Hume's VoiceEQ; WER, Seed-TTS-Eval and pronunciation robustness tell you whether it says the words right; UTMOS/DNSMOS tell you whether it is clean. None of them tests a 2-minute single-speaker narration.

## 3. Open-weight / local models

| Model | Arena evidence | Expressive control | Speed | Stock voices | Licence | 8 GB? | Needs reference? |
|---|---|---|---|---|---|---|---|
| **Fish Audio Drama 3** (13 Oct 2026; 35B MoE, 3B active, FP8 experts) | AA 1280, top open | `[sighs]`, `[laughs]` point tags, word-level editing, 16 speakers ([HF card](https://huggingface.co/fishaudio/drama-3)) | not documented | none on the card; examples clone a reference | Fish Audio Community License (free commercial below US$500k revenue, reported; [MarkTechPost](https://www.marktechpost.com/2026/10/14/fish-audio-drama-3-open-weight-tts-model/)) | **No** (served with SGLang/vLLM on H200; ~48 GB reported) | yes |
| **Breeze TTS 2** (25 Aug 2026) | AA 1230 | voice design from description, voice direction, `(laugh)` `(sigh)` events | via instruction | — (voice design) | **weights research / non-commercial** ([HF card](https://huggingface.co/BreezeBlue/Breeze-TTS-2)) | ~7.7 GiB eager, 12 GB recommended, Linux | no (voice design) |
| **Ming-3.0-tts 0.5B** (Oct 2026) | AA 1175 | emotion, voice design, freeform instruction, dialects | slow / medium / fast | built-in "premium" voices (UK_George, US_Emma, …) | **MIT** ([HF card](https://huggingface.co/inclusionAI/Ming-3.0-tts-0.5B)) | **likely, unverified** (tested on H800/H20) | no |
| **Phonon 31M** (20 Oct 2026; based on Kyutai Pocket TTS) | AA 1104; Gradium's own blind test 2098 vs Kokoro 2043 | none (no tags) | `duration_delta` | "~100" in the catalogue per the HF card; 37 per other reports | **Apache-2.0** (40M siblings are CC BY-NC) ([HF card](https://huggingface.co/gradium/phonon-31m-en), [runtime](https://github.com/gradium-ai/xn-ptts)) | CPU, 64.5 MB | no |
| Voxtral 4B TTS (Mistral, Mar 2026) | AA 1095 | — | — | 20 presets | **CC BY-NC 4.0** ([HF](https://huggingface.co/mistralai/Voxtral-4B-TTS-2603)) | no | no |
| Qwen3-TTS 12Hz 0.6B / 1.7B | none for open weights | natural-language `instruct` (tone, rate, emotion); VoiceDesign | via instruct | 9 | **Apache-2.0** ([HF](https://huggingface.co/Qwen/Qwen3-TTS-12Hz-1.7B-CustomVoice)) | likely | no |
| Magpie Multilingual 357M (NVIDIA) | AA 1059; TTS Arena 1445 | IPA input | — | 5 English | NVIDIA Open Model License (per the parallel report) | likely; NeMo on Windows unverified | no |
| Kokoro 82M v1.0 (Jan 2025) | AA 1059; TTS Arena 1476; EmergentTTS 25.9 % | none | yes | 54 voices, 8 languages ([HF](https://huggingface.co/hexgrad/Kokoro-82M)) | Apache-2.0 | yes (in use) | no |
| Chatterbox / Turbo 350M / Multilingual V3 (Resemble) | AA 1021; TTS Arena 1489 | exaggeration, cfg; Turbo has `[laugh]` `[cough]` tags | indirect (cfg) | one built-in voice | MIT; Perth watermark ([HF](https://huggingface.co/ResembleAI/chatterbox), [Turbo](https://huggingface.co/ResembleAI/chatterbox-turbo)) | yes (in use) | optional |
| Higgs Audio V3 (Boson) | AA 1031 | — | — | — | research / non-commercial (per the parallel report) | INT8 only (estimate) | — |
| VibeVoice 1.5B (Microsoft) | AA 955 | multi-speaker podcasts up to 90 min | — | — | MIT; Large variant "Disabled" on the card ([HF](https://huggingface.co/microsoft/VibeVoice-1.5B)) | yes | yes (speaker prompts) |
| Hume TADA 1B / 3B (2026) | none found | — | — | — | weights under Llama 3.2 Community License ([GitHub](https://github.com/HumeAI/tada)) | 10–12 GB (third-party estimate) | — |
| Kyutai TTS 1.6B, Dia2-2B, CosyVoice 3, IndexTTS2, Orpheus, Sesame CSM | Kyutai 21.9 %, Orpheus 29.4 %, Sesame 13.4 % on EmergentTTS (2025); CosyVoice 2.0 1380 on TTS Arena | — | IndexTTS2 has duration control ([arXiv 2506.21619](https://arxiv.org/abs/2506.21619)) | — | Kyutai CC BY 4.0, Dia2 Apache-2.0, CosyVoice 3 Apache-2.0 (HF card headers); others not checked | mostly yes | mostly cloning |

## 4. Commercial APIs

| Service | Ranking | Control | Speed | Voices | Price (AA list unless noted) | Licence / notes |
|---|---|---|---|---|---|---|
| **ElevenLabs Eleven v4 / v4 Turbo** (28 Sep 2026) | AA 1341 / 1346; controlled-voice 1157; pronunciation 91.7 % | free-text `[whispering]`, `[laughing]` tags; SSML not supported | **no speed slider on v4** ([docs](https://elevenlabs.io/docs/overview/capabilities/text-to-speech/eleven-v4)) | large library (count not checked) | $80 / $40 per 1M; free tier 10,000 v4 chars ([pricing](https://elevenlabs.io/pricing/api), fetched 12 Dec) | free-tier commercial terms **unverified** |
| **Fish Audio S3 Pro** (2 Dec 2026) | AA 1337; pronunciation 95.8 % | [bracket] tags, multi-speaker | not checked | community library (not counted) | $15 per 1M UTF-8 bytes (≈12 h of speech) ([Unite.ai](https://www.unite.ai/fish-audio-launches-s3-pro-to-improve-voice-agent-pronunciation/)) | `s3-pro-free` id exists |
| **Qwen-Audio-3.1-TTS-Plus** (Alibaba) | AA 1355 (#1), controlled 1214 | style instructions, SSML, emotion tags | not checked | 4 (OpenRouter) | $19.31 (AA) / $30 (OpenRouter) ([OpenRouter](https://openrouter.ai/qwen/qwen-audio-3.1-tts-plus)) | release date given as 21 Oct or 2 Dec 2026 depending on source |
| StepAudio 3 TTS (StepFun) | AA 1308 | not checked | — | — | $14 | not researched further |
| **Cartesia Sonic 3.6** (Aug 2026) | AA 1296 | emotion parameter, IPA | **speed and volume parameters** | — | $49 (AA); other sources $37 | low latency focus |
| **Speechify Simba 3.5** | AA 1296; controlled 1180 | 13 emotion presets, SSML | SSML rate | 20 (OpenRouter) | $6.58 (AA); $10–15 per list since 10 Nov 2026 (reported) | cheapest of the top group |
| **Gemini 3.8 Flash TTS** (Sep 2026) | AA 1286 | turn-level `style`, inline `<laugh>` etc.; voice design; consent-gated cloning | via style | 30 base + library (2,000+ reported) | $0.50 in / $9 out per 1M tokens until 31 Dec 2026, then $1 / $18; free Standard tier ([model page](https://aistudio.google.com/docs/models/gemini-3.8-flash-tts)) | 3.1-style stage directions no longer work |
| Inworld Realtime TTS-2 (GA 31 Aug 2026) | AA 1275; TTS Arena (TTS 1.5 MAX) 1580 | — | — | 95 (unverified) | $20.83 (AA); $10–25 reported | |
| Azure HD 2.5 | AA 1159 | SSML; HD voices lack `<prosody>` (parallel report) | limited on HD | 700+ (Omni) | $22 | |
| OpenAI gpt-4o-mini-tts (2025-12-15 snapshot) | not on AA in this copy; EmergentTTS baseline | free-text `instructions` | `speed` param (not re-checked) | ~11 presets (not re-checked) | — | |
| Hume Octave 2 | AA 1061; TTS Arena (Octave) 1542 | acting instructions | — | — | $87.50 | |

## 5. What it takes to try (cheapest first)

1. **Phonon 31M**: one `uvx ptts …` command, no GPU, 64.5 MB. Pass `duration_delta` to reach ~190 wpm. Render P1–P3 and run the shoot-out's `score` step.
2. **Gemini 3.8 Flash TTS**: Google AI Studio account (user), free tier; one style line such as "brisk, friendly explainer, about 190 words a minute".
3. **Fish Audio S3 Pro / Eleven v4**: user signs up and creates a key; one request per paragraph; ~2,200 characters per take. Eleven v4 has no speed control, so measure wpm and time-stretch (rubberband, as for C07) if needed.
4. **Ming-3.0-tts 0.5B / Qwen3-TTS 1.7B**: new PyTorch environment (the scratch venv with torch cu128 could be reused), download a few GB. Biggest risk: Windows and the RTX 5060 (sm_120) with their dependencies.

All of these need the user's OK before anything is installed or any account is made.

## 6. Pronunciation of maths letters and names (summary of `VOICE-RESEARCH-2026-12.md`)

The parallel report (`deck/voiceover/VOICE-RESEARCH-2026-12.md`) argues the deciding factor for maths is **forcing a phoneme on a single token** (variable "a" as /eɪ/, xi vs psi, "Łukasiewicz"). Its picks: **Eleven v4** (inline `/IPA/` and PLS dictionaries; SSML `<phoneme>` not on v4), **Azure Speech** standard neural voices (the only native MathML `<math>`, but not on the more natural HD voices), and **NVIDIA Magpie 357M** locally (documented IPA input, commercial-use licence, Windows unverified). Phonon 31M has no phoneme input, so names need respelling. Gemini TTS and OpenAI gpt-4o-mini-tts have no documented phoneme input. It also lists IPA for Greek letters and for names (Gödel ˈɡɜːrdəl, Łukasiewicz wuːkəˈʃɛvɪtʃ, Kronecker ˈkroʊnɛkər, …), flagged as its own transcriptions.

Combined with this report: **Eleven v4 is the pick that is both near the top of the naturalness arenas and controllable for maths**. Fish S3 Pro is more natural per dollar and scores best on pronunciation, but whether it accepts phoneme tags is unverified.

## Could not verify

- AA category boards (Knowledge Sharing) and the official Pronunciation Robustness table: rendered by script; Drama 3 is reported as both 93.2 % and 94.6 %.
- AA pages carry no "last updated" date; figures are as fetched on 12 Dec 2026.
- Identity of TTS Arena V2's #1 "Aurora" and #2 "star-june-2026" (anonymous entries).
- Whether Ming-3.0-tts, Qwen3-TTS or Magpie run on Windows with 8 GB on an RTX 5060.
- Phonon's voice count (card: ~100; other reports: 37).
- Qwen-Audio-3.1-TTS-Plus price ($19.31 vs $30) and release date; speed controls for Fish S3 Pro and Qwen.
- ElevenLabs free-tier commercial-use terms; Inworld, Cartesia and Simba current prices (sources conflict).
- Fish Drama 3 licence text (only secondary summaries), Step Audio EditX licence, Higgs Audio V3 licence (from the parallel report).
- Hume Real World VoiceEQ per-model rankings.
