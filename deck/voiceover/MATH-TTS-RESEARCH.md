# Maths text-to-speech: what exists, and what we built

Written 10 Dec 2026 (Vilnius), after the user's verdict on the hard voice test: variable "a" not said as the letter, notation read as written, too fast. Searches run the same day; items marked *(not re-checked today)* are from prior knowledge. Nothing was played aloud; nothing paid or signed up for.

## Verdict

**No free TTS model is trained on spoken mathematics.** Every working system (screen readers, Azure, the 2025 research) does the same two steps: (1) turn the notation into the words a mathematician says, with pauses at the structure, then (2) hand those words to an ordinary voice. Step 1 is where our scripts failed, so step 1 is what we built properly: **LaTeX → MathJax → Speech Rule Engine (ClearSpeak) → a "lecturer" rule layer → Kokoro**, with every variable forced to its letter name by phonemes, formulas slowed to 0.82 and cut into phrases with real pauses. A side finding: kokoro-js feeds Kokoro espeak's two-symbol diphthongs, while Kokoro was trained on misaki's one-symbol ones; mapping them back lowered the recogniser's word error on the maths lines from 8.9 % to 5.9 %. Best pipeline: **M5** (see `maths-pipeline/`, page section "Maths pipeline").

## Step 1: notation → spoken words

| Tool | What it is | Licence / cost | Used? |
|---|---|---|---|
| **Speech Rule Engine (SRE)** 4.1.5 | The maths speech engine inside MathJax and ChromeVox. MathML in, speech out. Rule sets **ClearSpeak** (plain English, designed for school/college maths) and **MathSpeak** (exact, verbose: "StartFraction … EndFraction"), with ClearSpeak preferences (`Fraction_Over`, `Exponent_AfterPower`, `ImpliedTimes_MoreImpliedTimes` …) and SSML output: letters as `<say-as interpret-as="character">`, pauses as `<break time="250ms"/>`, capitals as a pitch rise. [npm](https://www.npmjs.com/package/speech-rule-engine), [releases](https://github.com/Speech-Rule-Engine/speech-rule-engine/releases), [LaTeX wrapper](https://npmjs.com/package/latex-to-speech) | Apache-2.0, free, local | **Yes** (installed from npm, logged) |
| MathJax 3 (`mathjax-full` 3.2.2) | LaTeX → MathML for SRE | Apache-2.0 | **Yes** |
| **MathCAT** (Neil Soiffer) | Rust library: MathML → speech (ClearSpeak, SimpleSpeak, several languages) and braille; used by the NVDA MathCAT add-on. LaTeX input not confirmed. [docs.rs](https://docs.rs/mathcat), [GitHub](https://github.com/NSoiffer/MathCAT) | MIT, free | Not yet: needs a Rust build; good second opinion later, and it has Lithuanian-friendly multi-language rules *(not re-checked today)* |
| MathPlayer (Design Science / Wiris) | Windows screen-reader plug-in (NVDA, JAWS) | Free plug-in, closed source *(not re-checked today)* | No: no batch/file interface |
| Microsoft Azure Speech | SSML has a `<math>` element taking MathML ([SSML structure](https://learn.microsoft.com/azure/ai-services/speech-service/speech-synthesis-markup-structure)); also phonemes and lexicons ([pronunciation](https://learn.microsoft.com/en-us/azure/ai-services/speech-service/speech-synthesis-markup-pronunciation)) | Cloud, needs an Azure account and key | No (needs your sign-up). Worth one A/B test later |
| Apple VoiceOver | Reads MathML in Safari/Pages *(not re-checked today)* | macOS only | No (you are on Windows) |
| Lawrence A. Chang, *Handbook for Spoken Mathematics* (LLNL, 1983) | The classic guide to how mathematicians say notation aloud; basis of MathSpeak *(not re-checked today)* | free PDF | As a reference for the lecturer rules |

### What SRE gets wrong for lectures (so the rule layer exists)

SRE is built for blind readers who must reconstruct the formula exactly, not for a listener following a talk. On our 16 lines it said: "the 2 by 1 column matrix n k" (binomial), "the metric of v" (norm), "normal first transfinite cardinal sub 0" (ℵ₀), "normal triangle" (Δ), "lamda", "a is identical to b of mod p", "f colon the integers right arrow the complex numbers", "partial differential f of slash partial differential x", "m times open paren … close paren" for m(…), "raised to the power 3 divided by 2". The lecturer layer (`maths-pipeline/pipeline.mjs`, `LECTURER_RULES`, 38 rules, each with its reason) rewrites these to "n choose k", "the norm of v", "aleph null", "capital delta", "a is congruent to b, mod p", "f maps the integers to the complex numbers", "partial f, by partial x", "m of …", "to the power three halves", and adds: "soup" for sup, "theta nought", "the modulus of z" for complex letters, "e to the i pi", "x squared/cubed", "capital M" only when a lower-case m is also in the formula, no "times" before a closing "d s", no stressed "of"/"to" at a phrase end.

## Research on maths TTS

- **Roychowdhury et al., "Intelligibility of Text-to-Speech Systems for Mathematical Expressions"** (Interspeech 2025, [arXiv 2506.11086](https://arxiv.org/abs/2506.11086v1)): Google, Azure, OpenAI, Polly and Seamless reading LLM-written spoken forms of LaTeX are significantly less intelligible than expert human readers, and listeners overrate how well they understood. Supports doing the spoken form carefully and slowly, and checking by transcription (as we do).
- **MathReader** ([arXiv 2501.07088](https://arxiv.org/pdf/2501.07088)): LaTeX → spoken English with a fine-tuned small T5, then ordinary TTS. Same two-step design.
- **MathBridge** ([arXiv 2408.07081](https://arxiv.org/pdf/2408.07081)): 23 M LaTeX ↔ spoken-English pairs, spoken side generated by GPT-3.5. Text only, no audio.
- **Speech-to-LaTeX** (ICLR 2026, [arXiv 2508.03542](https://arxiv.org/html/2508.03542v1)): first large open dataset of *spoken* equations and sentences (English and Russian), for recognition, not synthesis. Could serve later as a real-human reference for how formulas are phrased.
- **Spoken-MQA** ([arXiv 2505.15000](https://arxiv.org/pdf/2505.15000)) and **MathSpeech** ([arXiv 2412.15655](https://arxiv.org/pdf/2412.15655)): benchmarks/recognition; confirm that turning heavy LaTeX into unambiguous speech is the hard part.
- No model trained to *speak* mathematics was found, and no corpus of maths-lecture audio with aligned LaTeX built for TTS.

## Step 2: the voice

| Engine | Control we need (phonemes, rate, pauses) | Licence | Status |
|---|---|---|---|
| **Kokoro-82M** (kokoro-js) | Phoneme input (yes), speed per call (yes), pauses (by splitting calls) | Apache-2.0 | **Used.** Finding: Kokoro v1.0 was trained on **misaki** phonemes (one symbol per diphthong: A = eɪ, I = aɪ, O = oʊ, W = aʊ, Y = ɔɪ; ʤ, ʧ), but kokoro-js sends espeak's two-symbol forms. Mapping back (pipeline M5) gave the lowest recogniser error. |
| Piper | Phonemes only through its .onnx model | MIT | Lost the hard test (recogniser 38–42/58) |
| StyleTTS2 | Phonemes (espeak) | MIT *(not re-checked today)* | Not tried: PyTorch, same front end |
| Parler-TTS | Text style prompts ("speaks slowly and clearly") | Apache-2.0 *(not re-checked today)* | Not tried: no phoneme control, so letters can't be forced |
| F5-TTS, XTTS-v2 (voice cloning) | Cloning from a 10–30 s sample | Weights non-commercial (CC BY-NC / CPML) | Not used |
| Chatterbox (Resemble AI), Zonos (Zyphra) | Zero-shot cloning | Open weights; licences claimed permissive by third parties, not verified ([Zonos](https://github.com/Zyphra/Zonos)) | Not used (below) |

### Why no "maths-lecturer voice clone"

Tried to find one; did not build it. (1) Lecture recordings that can be reused (MIT OCW is CC BY-NC-SA) license the *content*, not the lecturer's voice; cloning a real, identifiable person's voice without their consent is not acceptable. (2) A cloned voice still needs the same step 1: cloning changes timbre, not the words. (3) Every permissive cloning engine needs PyTorch (several GB). If you want a natural voice later, the clean route is **your own voice**: a 30-second recording of you, cloned locally with Chatterbox or Zonos once their licences are checked; that needs your OK.

## Re-run

`deck/voiceover/maths-pipeline/`: `lines-tex.json` (the 16 lines as $LaTeX$), `pipeline.mjs` (MathJax → SRE → lecturer rules → script), `render.mjs <M1…M5>` (Kokoro), whisper-cli over `clips/<pipeline>/*.wav`, `score.mjs`, then `node build-page.mjs` in `voice-test/`.
