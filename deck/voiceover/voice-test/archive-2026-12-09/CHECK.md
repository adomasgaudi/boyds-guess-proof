# Voice test checks

Run 09/12/2026, 23:32:07 Vilnius, by script (file sizes and WAV headers; nothing played).

| Voice | Clips present | All non-empty (>1 s audio) | Licence | Free | Result |
|---|---|---|---|---|---|
| kokoro-af_heart | 8/8 | 8/8 | Apache-2.0 | yes | PASS |
| kokoro-am_michael | 8/8 | 8/8 | Apache-2.0 | yes | PASS |
| kokoro-bf_emma | 8/8 | 8/8 | Apache-2.0 | yes | PASS |
| kokoro-bm_george | 8/8 | 8/8 | Apache-2.0 | yes | PASS |
| piper-en_GB-cori-high | 8/8 | 8/8 | MIT + public domain | yes | PASS |
| piper-en_US-norman-medium | 8/8 | 8/8 | MIT + public domain | yes | PASS |
| index.html | construction mark removed | yes | n/a | n/a | PASS |

Overall: PASS. Pronunciation notes on the page are read from each clip's phonemes.txt, not by ear.

## Playback fix, 10/12/2026

- Cause (local): index-server.js wrapped every .wav/.mp4 request in an HTML player page, so `<audio>` got HTML, not audio (DEMUXER_ERROR, 0:00). Fixed: media requests from `<audio>`/`<video>`/fetch (Sec-Fetch-Dest not "document", or a Range header) now get the raw file.
- Clips: 48 MP3s (64 kb/s, ffmpeg) beside the WAVs; each player lists MP3 first, WAV as fallback, plus a fetch-to-blob fallback if the host blocks direct media loads.
- Checked muted, no sound played: local http://localhost:8796/.../voice-test/index.html 48/48 players have a duration, 0 errors; published Links → voice test (https://claude.ai/artifact/FFpfGh2ngpkXW74pFLwQEH) all 48 players show a duration.
- Re-render note: render-kokoro.mjs writes WAV only; re-run ffmpeg to refresh the MP3s.
