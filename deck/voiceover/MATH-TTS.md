# Narration that speaks mathematics properly

> **10 Dec 2026, afternoon: superseded for formulas by the maths pipeline.** Formulas are now written once as LaTeX and spoken through Speech Rule Engine (ClearSpeak) + lecturer rules + Kokoro with misaki phonemes: see `MATH-TTS-RESEARCH.md` and `maths-pipeline/`. The hand rules below still apply to prose and names (lexicon).

Written 2026-12-08, evening (Vilnius time), for the user's request: "a better TTS than Kokoro that can talk in math terms". Nothing was installed or downloaded; no audio was played. Sources were read on 2026-12-08 in the built-in browser; prices change, so re-check before paying.

## Verdict in one paragraph

Most of what sounds wrong is **the text, not the voice**. A neural voice like Kokoro reads exactly the words it is given, and our narration scripts are written like prose: "log two over four" (is it log(2)/4 or log(2/4)?), "the ratio b over a, to the power n", letters such as *a* and *i* that are also English words, and surnames that the built-in pronouncer gets wrong (Dimitrov, Dubinin, Schinzel, Zassenhaus). No engine fixes ambiguous grouping; only rewriting the sentence does. So the recommendation is a **spoken-math rewrite step plus a pronunciation lexicon, kept on Kokoro** (free, local, already installed), and, only if the user still wants a better *voice* afterwards, **Google Gemini TTS on its free tier** or **Azure neural voices with their built-in math reading** as the cloud upgrade. Details, test files and what needs an OK follow.

## Test files to listen to

Folder: `deck/voiceover/math-test/` (WAV, 24 kHz mono, levelled like the decks). For each passage there are three renders, all Kokoro `af_heart`, speed 0.95:

- **A-orig**: the narration exactly as the current pipeline sends it (`split.js` substitutions, plain Kokoro). This is what the decks say today.
- **B-spoken**: the same content rewritten as spoken mathematics (rules below), plain Kokoro.
- **C-spoken-lex**: B plus the pronunciation lexicon (`lexicon.json`) and inline phoneme fixes, injected at the phoneme level by `render.mjs`.

| Passage | Source | A-orig | B-spoken | C-spoken-lex | What to listen for |
|---|---|---|---|---|---|
| p1 | Theorem J deck, slide 10 (Dimitrov's theorem) | 37.5 s | 40.8 s | 40.8 s | "log two over four" vs "one quarter of log two"; Dimitrov and Dubinin stressed correctly only in C |
| p2 | Theorem J deck, slide 7 (two lengths) | 31.1 s | 34.1 s | 33.8 s | **A and B say "Theorem jay-tick-ess bound"** for "Theorem J's bound" (see below); C says "Theorem Jay's" |
| p3 | Math deck, slide 10 (four points are not enough) | 58.0 s | 65.3 s | 64.9 s | "one half minus three x" said flat in A, with a pause after "one half" in B/C; "mod four" |
| p4 | Not narration: formulas pasted from `explore/KAPPA-BOUND.md`, to show what raw notation does | 33.4 s | 36.7 s | 36.6 s | A says "two one slash two n", "kappa right arrow zero", "slash kappa", "oh one" |

Speaking rate is the same in all versions (154–172 words a minute, from `results.tsv`); the rewrites are 8–13 % longer only because they use more words. A is shorter than B in p4 because symbols are skipped or squeezed, not because it is clearer.

Each `.phonemes.txt` file shows exactly what the voice model was given. `results.tsv` has the full text sent for every clip. Re-run with `node render.mjs` (about real time on this PC).

## Ranked shortlist

| # | Option | Fixes the text half? | Voice quality | Cost | Needs installing / account | Licence / terms |
|---|---|---|---|---|---|---|
| 1 | **Spoken-math rewrite + lexicon, on Kokoro** (this test) | Yes, fully, because the rewrite is ours | Kokoro af_heart, as now | Free | Nothing: done with the existing install and two files in `math-test/` | Kokoro weights Apache-2.0 [1] |
| 2 | **Gemini 3.8 Flash TTS** via the Gemini API, free tier, fed the rewritten text | Partly by itself (it is a language model; the docs list "difficult pronunciations" as a strength [5]); fully with the rewrite | Google's newest studio-grade voices [5] | Free tier: input and output "Free of charge" [4]; paid: $0.50 per 1M text tokens and $9.00 per 1M audio tokens until 31 Dec 2026, doubling from 1 Jan 2027 [4] | A Google account and an API key from AI Studio (user creates it); no install: one HTTPS call from Node | On the free tier Google may use the content "to improve our products" [4] |
| 3 | **Azure neural voices with Math domain** (`<mstts:prompt domain="Math"/>` reads plain-text formulas; MathML also accepted; en-US supported) [2] | Yes for formulas written as symbols, e.g. `x = (-b ± √(b² - 4ac)) / 2a` [2]; also `<phoneme>` and custom lexicons for names [2] | Microsoft neural voices | Free tier F0: 0.5 million characters a month [3]; all our narrations together are about 69,000 characters | Azure account: sign-up asks for a credit or debit card and a phone number [6]; no local install (REST call from Node) | Microsoft terms; some HD voices do not accept every SSML tag [7] |
| 4 | **Google Cloud TTS, Chirp 3 HD voices** | No math mode; supports `<say-as>`, `<phoneme>`, `<sub>` SSML and custom pronunciations [8] | Very natural | First 1 million characters a month free, then $30 per million [9] | Google Cloud project with billing enabled ("You must enable billing") [9] | Google Cloud terms |
| 5 | **ElevenLabs** | No math mode; pronunciation dictionaries with alias and IPA rules on some models [10] | Very natural | Free: 10k credits a month; Starter $6/month for 30k; Creator $22/month for 121k [11]. Our 69k characters need Creator | Account | Free plan has no commercial licence (Starter adds it) [11] |
| 6 | **Speech Rule Engine** (MathJax's math-to-speech, ClearSpeak and MathSpeak rules) as a pre-processor for LaTeX formulas | Yes, for formulas given as LaTeX/MathML: e.g. `x^2` → "x squared", `\frac{a}{b}` → "a over b" with ClearSpeak, but "StartFraction a Over b EndFraction" with the default MathSpeak [12]. Fine for isolated formulas, stiff for prose | n/a (it makes text for Kokoro) | Free | `npm install speech-rule-engine` 4.1.5, 6.3 MB unpacked, Apache-2.0 (npm registry, checked 2026-12-08); LaTeX input via `latex-to-speech` 0.0.4, 0.57 MB, last updated 2022 | Apache-2.0 |
| 7 | Other local voices (Chatterbox, Supertonic, Piper, Qwen3-TTS …) | No: none has a math mode; they read text the same way | A 2026 survey still calls Kokoro the best small English model [13] | Free | Chatterbox needs Python + PyTorch (`pip install chatterbox-tts`) [14] and Python is not installed; Chatterbox and Supertonic repositories are now archived, no updates [14][15] | MIT / OpenRAIL-M |

Not shortlisted: OpenAI `gpt-4o-mini-tts` ($0.60 per 1M input tokens and $12 per 1M audio tokens, and now marked "Deprecated" on its model page [16]; needs a paid API account; no advantage over Gemini's free tier). Windows system voices are ruled out by the project rules.

## Why the rewrite matters more than the engine

What the test shows (from the phoneme files; see the table above for durations):

1. **Grouping is lost.** "log two over four" is said as four flat words; a listener cannot tell log(2)/4 from log(2/4). The rewrite says "one quarter of log two". Same for "b over a, to the power n" → "the ratio of b to a, raised to the power n", and "one half minus three x" → "one half, minus three x" (comma = audible pause = bracket).
2. **Raw symbols come out wrong.** Passage 4 (formulas pasted from `explore/KAPPA-BOUND.md`) shows what happens if symbols reach the voice (`p4.A-orig.phonemes.txt`): `≥`, `¼` and `≈` come out right ("greater or equal to", "a quarter", "approximately"), but `/` is "slash", `→` is "right arrow", `o(1)` is "oh one", brackets vanish so grouping is lost, and `2^{1/(2n)}` becomes "two one slash two n". `split.js` replaces only a handful of symbols.
2a. **A bug already in the Theorem J deck.** kokoro-js rewrites a capital letter plus `'s` ("J's") before pronouncing it, and espeak then says "jay tick ess". Slide 7 of the Theorem J deck says "Theorem J's bound", so the published clip very likely says "Theorem jay-tick-ess bound" (the phonemes in `p2.A-orig.phonemes.txt` show it; not checked by listening). It is the only capital-letter possessive in the five narration files. Path C fixes it.
3. **Names are wrong.** espeak says DIM-i-trov (Bulgarian: di-MEE-trov), DOO-bi-nin (Russian: doo-BEE-nin), SKIN-zel (Polish: SHIN-tsel), ZASS-en-house (German: TSAHS-en-house). The lexicon fixes them in clip C.
4. **kokoro-js cannot take pronunciation hints.** The Python Kokoro accepts `[word](/ipa/)` inline [1]; the JavaScript port we use runs espeak directly and has no such syntax (read in `kokoro-js/dist/kokoro.js` 1.2.1). `render.mjs` adds it by building the phoneme string itself and calling the model's `generate_from_ids`. This is the piece to move into `kokoro-wav.mjs`.

### Spoken-math rules used in the rewrites (ClearSpeak-style)

- Say the structure, not the symbols: "one quarter of log two", "n, times the logarithm of the house of alpha", "two, to the power one over two n".
- Use a comma where a bracket closes, and a full stop before a new claim. Short sentences.
- Name the operation before its operands when grouping is unclear: "the ratio of b to a", "a fraction, pi minus two, over kappa".
- Read decimals digit by digit ("zero point one seven three"), as the decks already do.
- Letters that are English words (a, i) get a phoneme mark: `[a](/ˈeɪ/)`, `[i](/ˈaɪ/)`.
- "mod four" → "a condition on remainders, after dividing by four" for a non-specialist audience.
- Keep the numbers and claims identical to the slide; only the wording changes.

### Notation to speech (added 10 Dec 2026, from the hard voice test)

Tested on 16 hard lines in `voice-test/` (formulas, notation, Greek/Hebrew letters, rare words, rare names). The lexicon now lives in `voice-test/lexicon.json` (69 entries, US form plus UK form), with sources in `voice-test/pronunciations.json`; the shared front end is `voice-test/tts-lib.mjs`.

| Written | Say | Why |
|---|---|---|
| `log ⌈α⌉` (house) | "the log of the house of alpha" | |
| `≥ ≤ ≠ ≈` | "is greater than or equal to", "is less than or equal to", "is not equal to", "is approximately" | |
| `¼`, `3/2` as exponent | "one quarter of", "to the power three halves" | |
| `\|z\|²` | "the modulus of z, squared" | comma closes the bars |
| `z̄`, `x̄` | "z bar", "x bar" | |
| `e^{iπ}` | "e, to the [i](/ˈaɪ/) pi" | phoneme mark: bare "i" is otherwise the word I |
| `∫₀^ρ … ds` | "the integral from zero to rho, of …, d s" | |
| `Σₖ`, `Mₖ`, `aₙ` | "the sum over k, of", "M sub k", "a sub n" | |
| `θ₀` | "theta nought" | |
| `x³`, `x²` | "x cubed", "x squared" | |
| `2^{1/(4n)}` | "two, to the power one over four n" | comma ends the base |
| `f: ℤ → ℂ` | "f maps the integers, Z, to the complex numbers, C" | name first, letter second |
| `f ∘ g`, `n!`, `(n choose k)` | "f composed with g", "n factorial", "n choose k" | |
| `lim inf`, `lim sup`, `sup` | "lim inf", "lim sup", "soup" | lexicon: sup = sˈuːp |
| `a ≡ b (mod p)` | "[a](/ˈeɪ/) is congruent to b, mod p" | letter a always marked |
| `⊂ ∈ ∀ ∃` | "is a subset of", "is an element of", "for every", "there exists" | |
| `∂f/∂x`, `∇f`, `‖v‖` | "partial f, by partial x", "nabla f", "the norm of v" | |
| `ℵ₀` | "aleph null" | "aleph nought" was heard as "all if not" |
| Greek | lexicon for zeta, eta, theta, mu, nu, xi (zaɪ), psi (psaɪ), chi (kaɪ), rho, tau, phi, omega, epsilon | espeak alone says "Roman eleven" for xi |
| En dash between names | read as a list of names | Schur–Siegel–Smyth |

Pipeline fixes made in the same test (apply them to `kokoro-wav.mjs` when the lexicon is ported there):
1. Phonemize the whole phrase with lexicon words replaced by a placeholder, then swap the IPA in. Phonemizing the gaps alone turned the article "a" into the letter "ay".
2. UK voices (bf_, bm_) need en-gb espeak and the UK lexicon form; the 9 Dec test fed them US phonemes.
3. Write `\p{L}` with `String.raw`; inside a template string it silently became `p{L}`.
4. Check every phoneme string against Kokoro's tokenizer vocabulary (unknown symbols are dropped without warning; none were in this test).
5. A speech recogniser (whisper.cpp small.en, local) is a useful silent check of the audio: it caught xi heard as psi and "monodromy" heard as "monogamy", which the phoneme strings cannot show.

## Recommendation

1. **Now, free, no OK needed:** adopt the rewrite rules and the lexicon for all narration. Concretely: (a) port the phoneme-override code from `math-test/render.mjs` into `kokoro-wav.mjs` and load `lexicon.json`; (b) have whichever session writes a narration also write its spoken-math version following the rules above (Claude does this well; no extra cost beyond the subscription); (c) re-render the Theorem J deck first, since it is the most formula-heavy and slide 7 has the "jay-tick-ess" bug (quick fix even without the port: write "Theorem Jay's bound" in its narration).
2. **If the voice itself should sound better:** try Gemini 3.8 Flash TTS on the free tier with the *rewritten* text, on one slide, and compare. It needs the user's own Google API key.
3. **If formulas must be read straight from symbols:** Azure's Math domain is the only engine found with a documented math reader [2]; it needs an Azure account with a card.

## What needs the user's OK

| Item | Source | Size | Cost |
|---|---|---|---|
| Nothing for recommendation 1 | — | — | Free |
| Gemini API key (user signs in at aistudio.google.com and creates a key; the agent never handles the password) | Google AI Studio [4] | No download | Free tier; paid only if billing is switched on |
| Azure Speech resource, F0 tier (user signs up; card and phone required [6]) | Microsoft Azure [3] | No download | Free up to 0.5M characters/month [3] |
| Optional: `speech-rule-engine` 4.1.5 (and `latex-to-speech` 0.0.4) via npm | npmjs.com | 6.3 MB + 0.57 MB unpacked | Free, Apache-2.0 |

## Not checked

- Gemini and Azure were not tried: both need an account the user must create. Whether Azure's Math domain works with HD voices is not documented on the page read [7].
- Free-tier request limits for Gemini TTS are shown per project in AI Studio and were not seen [17].
- Speech Rule Engine output was not run (it would need the npm install); its quality is from its documentation [12].
- Durations and phoneme strings were inspected; the audio was not listened to (project rule). The user should listen to A versus C.

## Sources

1. Kokoro-82M model card (Apache-2.0; 82M parameters; Python pipeline uses misaki with `[Kokoro](/kˈOkəɹO/)` inline pronunciation): https://huggingface.co/hexgrad/Kokoro-82M
2. Azure, Pronunciation with SSML, section "Mathematical expressions reading" (Math domain, MathML, supported locales incl. en-US; phoneme and custom lexicon): https://learn.microsoft.com/en-us/azure/ai-services/speech-service/speech-synthesis-markup-pronunciation
3. Azure Speech pricing (Free F0: "Neural 0.5 million characters free per month"; standard neural $15 per 1M characters): https://azure.microsoft.com/en-us/pricing/details/speech/
4. Gemini Developer API pricing (Gemini 3.8 Flash TTS free tier; paid prices; "Used to improve our products: Yes" on free tier): https://ai.google.dev/gemini-api/docs/pricing
5. Gemini API text-to-speech docs (3.8 TTS, verbatim transcript, style metadata, pause tags; 3.8 Flash TTS recommended for "difficult pronunciations"): https://ai.google.dev/gemini-api/docs/speech-generation
6. Azure account page (FAQ: "Why do I need to provide a credit card or debit card and phone number?"): https://azure.microsoft.com/en-us/pricing/purchase-options/azure-account
7. Azure SSML document structure (`math` element "can only contain text and MathML elements"; some voices don't support all tags): https://learn.microsoft.com/en-us/azure/ai-services/speech-service/speech-synthesis-markup-structure
8. Google Cloud, Chirp 3: HD voices (supported SSML elements; custom pronunciations; pause tags): https://cloud.google.com/text-to-speech/docs/chirp3-hd
9. Google Cloud Text-to-Speech pricing (Chirp 3 HD: 0–1M characters free, then $30 per 1M; "You must enable billing"): https://cloud.google.com/text-to-speech/pricing
10. ElevenLabs, pronunciation dictionaries (alias and phoneme rules): https://elevenlabs.io/docs/eleven-api/guides/how-to/text-to-speech/pronunciation-dictionaries
11. ElevenLabs pricing (Free 10k credits; Starter $6, commercial licence, 30k; Creator $22, 121k): https://elevenlabs.io/pricing
12. Speech Rule Engine (ClearSpeak, MathSpeak) https://speechruleengine.org/ and its LaTeX wrapper https://github.com/Speech-Rule-Engine/sre-latex ; package data from the npm registry (`npm view speech-rule-engine`, `npm view latex-to-speech`).
13. Yaps, "Best Local TTS Models in 2026", 10 Oct 2026 (a vendor blog): "Kokoro-82M is the best small English model and is Apache 2.0"; Chatterbox is the highest-ranked clearly open-weight model on TTS Arena: https://www.yaps.ai/blog/best-local-tts-models
14. Chatterbox repository (archived under MIT; `pip install chatterbox-tts`; PyTorch): https://github.com/resemble-ai/chatterbox
15. Supertonic repository (archived 9 Sep 2026; code MIT, model OpenRAIL-M; Node.js example): https://github.com/supertone-inc/supertonic
16. OpenAI GPT-4o mini TTS model page ($0.60 input, $12 output per 1M tokens): https://developers.openai.com/api/docs/models/gpt-4o-mini-tts
17. Gemini API rate limits: https://ai.google.dev/gemini-api/docs/rate-limits
