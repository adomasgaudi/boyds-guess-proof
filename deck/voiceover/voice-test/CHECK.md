# Voice test checks (hard set)

Run 10/12/2026 Vilnius. Nothing was played aloud; all checks are by script.

- 16 lines × 10 voice setups = 160 clips, each WAV + MP3 (64 kb/s). Kokoro tokenizer: 0 dropped symbols. Speaking-rate sanity: only G1 Piper flagged (slow Greek list), no cut-offs.
- Phoneme checks (scores.json): Kokoro ×5 and Piper+lexicon ×2: 95/95; Piper text 61/95; raw notation 37/95; espeak alone 58 (US) / 61 (UK).
- Recogniser round trip (whisper.cpp small.en, no prompt; *.wav.txt): Kokoro 53–55/58, Piper 38–42/58, Piper+lexicon 38–40/58, raw 25/58.
- Published Links → voice-test (https://claude.ai/artifact/FFpfGh2ngpkXW74pFLwQEH): all 320 referenced clip files present with sha256 equal to local; index.html equal; old L1–L8 clips removed; "being rebuilt" note gone. Players checked in Chrome (muted page, nothing played): F1 and P3 sections show durations.
- Ear-only items are listed on the page under "Needs your ear" (xi vs psi, monodromy, dissymmetrization, letter a, Greek-list pauses, all names).
