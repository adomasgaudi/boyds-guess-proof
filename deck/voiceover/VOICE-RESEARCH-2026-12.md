# Narration voices for maths explainers: research, December 2026

Written 12 Dec 2026. Web research only: nothing installed, no sign-ups, nothing paid. Every claim has a link; "fetched 12 Dec" means I read the page that day. **Unverified** marks anything I could only see in secondary sources or not at all. Builds on `MATH-TTS-RESEARCH.md` (maths front end: SRE/ClearSpeak plus our lecturer rules) and `voice-natural/README.md` (the local shoot-out of 31 setups; Kokoro af_heart P08 won, Chatterbox C07 came second).

## Recommendation (read this first)

What decides the choice is **pronunciation control**, not raw naturalness. No engine reads LaTeX well on its own: the Interspeech 2025 study found every commercial TTS clearly worse than expert human readers on formulas ([arXiv 2506.11086](https://arxiv.org/abs/2506.11086v1)), and no 2026 maths-specific TTS benchmark turned up. So we keep our own step 1 (LaTeX → SRE → lecturer rules → words). After that, the voice needs one thing: a way to **force a phoneme string onto a single token**, so that "a" is said /eɪ/, xi and psi stay apart, and "Łukasiewicz" comes out right every time.

| # | Pick | Why | Pronunciation control | Licence / cost | To try it |
|---|---|---|---|---|---|
| **1 (paid)** | **ElevenLabs Eleven v4 / v4 Turbo** | #2–3 in the Artificial Analysis Speech Arena (Elo 1341/1346), 91.7 % on its pronunciation-robustness test, a large voice library that sounds nothing like Kokoro | **Inline IPA between slashes** in the text (`/ˌbaɪoʊˈkemɪstri/`), plus PLS pronunciation dictionaries with IPA or CMU phoneme rules (up to 3 per request). SSML `<phoneme>` and `<break>` do **not** work on v4 | Paid API, about $80 per 1M characters for v4 and $40 for v4 Turbo (AA list price). A 2-minute script is about 1,800 characters, so roughly $0.07–0.15 a take. A free tier exists, but I did not check its size today | Sign up, get an API key, one HTTP call per paragraph. No install |
| **2 (paid, maths-native)** | **Azure Speech** | The only engine with a **MathML `<math>` element**, though it works on the standard neural voices only. HD voices are more natural, but they lack `<math>` | Standard neural voices: full SSML, including `<math>` (MathML), `<phoneme alphabet="ipa">`, custom `<lexicon>` and `<prosody rate>`. **DragonHD**: `<phoneme>` works, `<lexicon>` handles aliases only, no `<prosody>`, no `<math>`. **Dragon HD Omni** (700+ voices): no `<phoneme>`, aliases only | Pay as you go per character. The pricing page lists 0.5M free neural characters a month, but the dollar rates did not load (**unverified**) | Azure account and Speech resource key. `pip install azure-cognitiveservices-speech` |
| **3 (local, free)** | **NVIDIA Magpie TTS Multilingual 357M** (v2607, July 2026) | A new local voice family, plainly different from Kokoro. Weights allow commercial use. One of the few open models with **documented IPA input** | Inline IPA between pipes, one space between symbols: `Hello world from \| ˈ n ɛ m o ʊ \| Text to Speech.` | NVIDIA Open Model License, "ready for commercial use". 5 English voices (Aria, Jason, Leo, Sofia, John Van Stan) | NeMo toolkit (`pip install nemo_toolkit[tts]@main`, a multi-GB PyTorch stack). The card lists only datacentre GPUs on Linux, so whether it runs on Windows with an RTX 5060 is **unverified**. 357M parameters should fit in 8 GB |

Close alternatives:
- **Local, simplest:** **Phonon 31M** (Gradium, 20 Oct 2026, Apache-2.0, 37 voices, CPU, `pip install ptts`, 64.5 MB). It sits just above Kokoro in Gradium's own blind test and in the AA open-weights arena (1104 vs 1059). It has **no phoneme input** (SentencePiece on raw text), so names and letters need respelling. Use it if Magpie won't install and the goal is simply "a voice that isn't Kokoro".
- **Paid, best measured pronunciation:** **Fish Audio S3 Pro** (2 Dec 2026). Fish reports 95.8 % on the AA pronunciation test, the highest score, at $15 per 1M UTF-8 bytes. Phoneme tags exist (`<|phoneme_start|>EH1 N JH AH0 N IH1 R<|phoneme_end|>`, CMU Arpabet for English), but the docs don't say whether S3 Pro supports them (**unverified**).
- **Paid, IPA:** **Cartesia Sonic 3.x** (Elo 1296, $49 per 1M characters). Inline IPA in double angle brackets, `<<k|ɑ|ɹ|ˈ|t|i|ʒ|ə>>`, and saved pronunciation dictionaries.
- **Avoid for this job:** **Gemini TTS** (#1 on several arenas earlier in 2026). Its docs describe no phoneme or IPA input, only "speak slower for accuracy" and pause tags. **OpenAI gpt-4o-mini-tts** documents free-text `instructions` only (SSML support **unverified**). Neither can force how a single letter is said.

## 1. Leaderboards (naturalness, briefly; a separate report covers this in depth)

- **Artificial Analysis Speech Arena, provider-voice board** (fetched 12 Dec 2026, [link](https://artificialanalysis.ai/text-to-speech/leaderboard)): 1 Qwen-Audio-3.1-TTS-Plus 1355; 2 Eleven v4 Turbo 1346; 3 Eleven v4 1341; 4 Fish Audio S3 Pro 1337; 5 StepAudio 3 TTS 1308; 6 Cartesia Sonic 3.6 1296; 7 Speechify Simba 3.5 1296; 8 Gemini 3.8 Flash TTS 1286.
- **The same arena, open weights** (fetched 12 Dec, [link](https://artificialanalysis.ai/text-to-speech/leaderboard/provider-voice/open-weights)): Fish Audio Drama 3 1280, Breeze TTS 2 1230, Ming-3.0-tts 0.5B 1175, Phonon 31M 1104, Fish S2 Pro 1102, Voxtral TTS 1095, Magpie 357M 1059, **Kokoro 82M 1059**, Higgs Audio V3 1031, **Chatterbox 1021**, VibeVoice 1.5B 955, XTTS v2 914, StyleTTS 2 884.
- Other boards (TTS Arena V2, Design Arena) disagree on who is #1 ([summary page](https://benchmarklist.com/arenas/design_arena_tts/), scraped 2 Sep 2026). Treat any single ranking as a snapshot.

### The open models that beat Kokoro, and why most don't fit

| Model | Licence | Fits 8 GB? | Phoneme input? | Verdict |
|---|---|---|---|---|
| Fish Audio Drama 3 (35B MoE, Oct 2026) | Fish Audio Community Licence: free commercial use under US$500k revenue, "Built with Fish Audio" credit required ([MarkTechPost, 14 Oct 2026](https://www.marktechpost.com/2026/10/14/fish-audio-drama-3-open-weight-tts-model/), [magica](https://magica.com/news/fish-audio-drama-3-open-weights-commercial-limits)) | **No**: about 48 GB in FP8 is reported | Arpabet tags (Fish docs) | Too big |
| Breeze TTS 2 | Code Apache-2.0, **weights research and non-commercial** ([wavespeed review](https://wavespeed.ai/blog/commercial-compliance/breeze-tts-2-review/)) | unverified | unverified | Licence rules it out |
| Ming-3.0-tts 0.5B (Ant Group, Oct 2026) | Reported MIT, but I did not open the licence file (**unverified**) ([kie.ai](https://kie.ai/blog/what-is-ming-3-0)) | likely (about 3 GB of weights) | not found | Worth a look later. Its main pitch is cloning and voice design |
| Phonon 31M | Apache-2.0 (the 40M models are CC BY-NC) ([HF card](https://huggingface.co/gradium/phonon-31m-en), [blog, 20 Oct 2026](https://gradium.ai/blog/release-phonon-open-weight)) | CPU | **No** | Good "different voice". Respell names |
| Voxtral 4B TTS (Mistral, Mar 2026) | **CC BY-NC 4.0** ([HF](https://huggingface.co/mistralai/Voxtral-4B-TTS-2603)) | No: needs a 16 GB GPU or more | not found | Ruled out |
| Magpie 357M (NVIDIA) | NVIDIA Open Model Licence, commercial use OK ([HF](https://huggingface.co/nvidia/magpie_tts_multilingual_357m)) | likely | **Yes, IPA** | **Pick 3** |
| Higgs Audio V3 4B (Boson) | **Research and non-commercial**; a separate commercial licence is needed ([README](https://raw.githubusercontent.com/boson-ai/higgs-audio/HEAD/README.md)) | INT8 only (third-party estimate) | not found | Ruled out |
| Chatterbox Multilingual V3 (Resemble) | MIT ([HF README](https://huggingface.co/ResembleAI/chatterbox/blob/main/README.md)) | yes (already run here) | **No** | Already tested (C07) |
| Kyutai Pocket TTS 100M | Code MIT; weights reported CC BY 4.0; some voices CC BY-NC ([GitHub](https://github.com/kyutai-labs/pocket-tts)) | CPU | not found | Phonon is its distilled successor |
| NeuTTS Air | Apache-2.0 per PyPI (**unverified** on the HF card) ([PyPI](https://pypi.org/project/neutts/1.1.0/)) | yes, CPU/GGUF | espeak phonemiser inside, so phonemes could in principle be passed (not documented) | Cloning only: needs a reference voice |
| Kokoro 82M | Apache-2.0. **No new version since v1.0 (Jan 2025)** found ([HF](https://huggingface.co/hexgrad/Kokoro-82M)) | yes | Yes (misaki inline `[word](/phonemes/)`) | The baseline the user is tired of |

## 2. Commercial APIs: pronunciation control in detail

| Service | Phoneme / IPA | Dictionary | Maths | Speed | Price (AA list unless noted) | Source |
|---|---|---|---|---|---|---|
| **ElevenLabs v4 / v4 Turbo** (Sep 2026) | Inline `/IPA/` in text. SSML `<phoneme>` only on Flash v2 | PLS file (`<lexeme><grapheme>…</grapheme><phoneme>/…/</phoneme>`), IPA or CMU, case-sensitive, max 3 per request. Phoneme rules work on v4, v4 Turbo, v3, Flash v2 | None built in. The docs say to write symbols out in words | voice settings (not re-checked) | $80 / $40 per 1M characters | [pronunciation guide](https://elevenlabs.io/docs/product/prompting/pronunciation), [dictionaries](https://elevenlabs.io/docs/eleven-api/guides/how-to/text-to-speech/pronunciation-dictionaries), [normalisation FAQ](https://elevenlabs.io/docs/help-center/product/core-capabilities/text-to-speech/why-are-numbers-dates-symbols-and-acronyms-not-properly-pronounced-or-spoken-in-the-correct-language) (fetched 12 Dec) |
| **Azure Speech**, standard neural | `<phoneme alphabet="ipa"/"sapi"/"ups">` | `<lexicon uri>` with phonemes | **`<math>` with MathML** | `<prosody rate>` | 0.5M chars a month free (rates not shown) | [SSML structure, updated 30 Nov 2026](https://learn.microsoft.com/en-us/azure/ai-services/speech-service/speech-synthesis-markup-structure), [pronunciation](https://learn.microsoft.com/en-us/azure/ai-services/speech-service/speech-synthesis-markup-pronunciation), [pricing](https://azure.microsoft.com/en-us/pricing/details/speech/) |
| Azure **DragonHD** (30+ voices) | `<phoneme>` yes | aliases only | **no** | no `<prosody>`; `<break>` yes | HD rate unverified | [HD voices, updated 30 Nov 2026](https://learn.microsoft.com/azure/ai-services/speech-service/high-definition-voices) |
| Azure **Dragon HD Omni** (700+ voices) | **no** | aliases only | no | via `cfg_scale` | unverified | same page. Also offers `enhancePronunciation=true` for names and technical terms |
| **Fish Audio S3 Pro** (2 Dec 2026) | `<|phoneme_start|>…<|phoneme_end|>`, CMU Arpabet for English. S3 Pro support **unverified** | not found | none | unverified | $15 per 1M bytes | [S3 Pro post](https://fish.audio/blog/fish-audio-s3-pro/), [fine-grained control](https://docs.fish.audio/developer-guide/core-features/fine-grained-control.md) |
| **Cartesia Sonic 3 / 3.5 / 3.6** | inline `<<p|h|o|n|e|s>>` (charsiu IPA set) | saved pronunciation dictionaries (IPA or "sounds like") | none | yes (not re-checked) | $49 per 1M characters | [custom pronunciations](https://docs.cartesia.ai/build-with-cartesia/capability-guides/custom-pronunciations), [phonemes](https://docs.cartesia.ai/build-with-cartesia/sonic-3/phonemes) |
| **Amazon Polly generative** (upgraded Oct 2026) | `<phoneme>` IPA / X-SAMPA exists in Polly; generative-engine support **unverified** | PLS lexicons | none | `<prosody>` subset | not checked | [generative voices](https://docs.aws.amazon.com/polly/latest/dg/generative-voices.html), [SSML tags](https://docs.aws.amazon.com/polly/latest/dg/supportedtags.html), [Oct 2026 note](https://aws.amazon.com/about-aws/whats-new/2026/10/polly-generative/) |
| **Gemini TTS** (3.1 Flash, 3.8 Flash GA) | none documented | none | none | Speed setting in Media Studio; `[short pause]` tags | $0.50 in / $9 out per 1M tokens until 31 Dec 2026, then $1 / $18 | [Gemini-TTS docs](https://docs.cloud.google.com/text-to-speech/docs/gemini-tts), [pricing](https://cloud.google.com/text-to-speech/pricing) |
| **OpenAI gpt-4o-mini-tts** | none documented (free-text `instructions` only) | none | none | unverified | about $0.015 a minute (launch estimate) | [model page](https://developers.openai.com/api/docs/models/gpt-4o-mini-tts) |
| Qwen-Audio-3.1-TTS-Plus, StepAudio 3, Speechify Simba 3.5, Inworld, Hume, PlayHT, WellSaid, Murf, Resemble | **not checked today** | | | | | |

**Pronunciation benchmark.** Artificial Analysis now runs a *Pronunciation Robustness* test: 454 sentences, 701 target spans, human raters, and four categories including "term pronunciation" (brand, place and technical names, for example "LaTeX") ([methodology](https://artificialanalysis.ai/methodology/text-to-speech/pronunciation-robustness-overview)). Reported scores: Fish S3 Pro 95.8 %, Fish Drama 3 94.6 %, Eleven v4 91.7 % (vendor and secondary reports, 2 Dec 2026, [alphasignal](https://alphasignal.ai/news/fish-audio-s-s3-pro-beats-elevenlabs-at-95-8-pronunciation-accuracy)). I could not see the official results table, and it contains **no maths category**.

## 3. Evidence on maths

- **Roychowdhury et al., Interspeech 2025** ([arXiv 2506.11086](https://arxiv.org/abs/2506.11086v1)): five TTS systems (Google, Azure, OpenAI, Polly, Seamless) read LLM-verbalised LaTeX. All were significantly less intelligible than expert readers, and raw LaTeX fed straight to the TTS failed. This is still the most direct evidence, and nothing newer was found.
- **EmergentTTS-Eval** has a "complex pronunciation" category that includes formulas ([arXiv 2505.23009](https://arxiv.org/html/2505.23009v1)).
- **Azure `<math>`** is the only native MathML path, and it is **not available on HD voices** (HD table, 30 Nov 2026). So the natural-sounding Azure voices still need our SRE front end.
- **ElevenLabs** recommends writing numbers, symbols and acronyms out in words ([FAQ](https://elevenlabs.io/docs/help-center/product/core-capabilities/text-to-speech/why-are-numbers-dates-symbols-and-acronyms-not-properly-pronounced-or-spoken-in-the-correct-language)). That is exactly what our lecturer layer produces.
- No 2026 educator or YouTuber write-up with a systematic test of AI voices on maths turned up. The general how-tos say the same thing: respell, then re-render only the failing phrase ([diyai.io](https://diyai.io/ai-tools/audio-generation/fix-ai-voice-pronunciation/)). (**Gap**)

### Letters that need forcing (use the same IPA everywhere)

| Token | Problem | Force to (IPA) | Note |
|---|---|---|---|
| variable *a* | read as the article /ə/ | `eɪ` | same for *I* (otherwise read as the pronoun; fine as /aɪ/) |
| ξ xi | /zaɪ/ is close to "psi" /saɪ/ | `ksaɪ` | British usage, maximal contrast |
| ψ psi | | `psaɪ` | pronounce the p, so it never sounds like xi or sigh |
| φ phi | /fiː/ or /faɪ/ | `faɪ` | pick one and keep it |
| χ chi | read "chee" | `kaɪ` | |
| ν nu / μ mu | "new"/"mew" | `njuː` / `mjuː` | |
| x² | | "x squared" (text) | from the SRE layer |
| x_n | | "x sub n" or "x n" (text) | lecturer choice |

With ElevenLabs: `the variable /eɪ/`. With Azure: `<phoneme alphabet="ipa" ph="eɪ">a</phoneme>`. With Magpie: `| e ɪ |`. With Cartesia: `<<e|ɪ>>`. With Kokoro (misaki): `[a](/A/)`.

## 4. Names: suggested phonemes (my transcriptions; check them by ear)

| Name | Native form | English-narration IPA (suggested) | Confidence |
|---|---|---|---|
| Lehmer (D. H.) | American | ˈleɪmər | medium (also heard as ˈliːmər) |
| Mahler (Kurt) | German | ˈmɑːlər | high |
| Kronecker | German | ˈkroʊnɛkər | high |
| Zassenhaus | German /ˈtsasn̩haʊs/ | ˈtsɑːsənhaʊs (or the anglicised ˈzæsənhaʊs) | high for the German form |
| Gödel | German /ˈɡøːdl̩/ | ˈɡɜːrdəl | high |
| Schinzel (Andrzej) | Polish | ˈʃɪnzəl | **low**: check with a Polish speaker |
| Łukasiewicz | Polish /wukaˈɕɛvʲit͡ʂ/ | wuːkəˈʃɛvɪtʃ | high |
| Dubinin | Russian Дубинин | duːˈbiːnɪn | **medium**: stress unverified |
| Dimitrov | Bulgarian Димитров | dɪˈmiːtrɒf | **medium**: stress unverified |
| Eubulides | Greek | juːˈbjuːlɪdiːz | high |

ElevenLabs and Fish need a separate entry for each case (for example "Gödel" and "Gödel's"), because their dictionaries are case- and token-exact. For Fish, convert these to CMU Arpabet.

## 5. What it would take to try each

| Option | Effort | Size / cost |
|---|---|---|
| ElevenLabs v4 | User signs up and makes an API key. A ~30-line script: SRE text → inline `/IPA/` → one request per paragraph | free tier, then cents per take |
| Azure (neural with `<math>` vs DragonHD with `<phoneme>`) | User creates an Azure Speech resource. `pip install azure-cognitiveservices-speech`. Our SSML output from SRE already fits | within the 0.5M chars a month free allowance (unverified) |
| Magpie 357M | NeMo install in the scratch venv (torch cu128 already there). Risk: NeMo on Windows | several GB of dependencies, under 1 GB of weights (estimate) |
| Phonon 31M | `uvx ptts --lang en --quant q8 "…" -o out.wav` | 64.5 MB |
| Fish S3 Pro / Cartesia | Sign-up and API key | $15 / $49 per 1M |

## Could not verify

- Free-tier sizes and current Azure per-character prices (the pricing page didn't render the numbers).
- Whether Fish S3 Pro accepts phoneme tags, and whether Polly's generative engine honours `<phoneme>`.
- Whether Magpie (NeMo) runs on Windows with an RTX 5060.
- The Ming-3.0 licence file, and the NeuTTS Air licence on its model card.
- The official AA pronunciation-robustness table (only vendor and secondary reports).
- Qwen-Audio-3.1-TTS-Plus, StepAudio 3 and Simba 3.5 pronunciation features (not researched).
- Every name transcription above is mine, not from a pronunciation authority.
