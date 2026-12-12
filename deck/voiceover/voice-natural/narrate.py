"""Natural narration: one WAV + a timeline JSON from a JSON list of paragraphs. Writes files only; never plays audio.

Default (the shoot-out winner): Kokoro-82M through the official `kokoro` Python package (misaki G2P, the phonemizer
Kokoro was trained with), voice af_heart, speed 1.0, ONE synthesis call per paragraph so the prosody runs across
sentences, then every silence longer than --max-pause is shortened to it, and --para-gap of silence between paragraphs.
Word times come from Kokoro's own predicted durations (exact for the audio it made).

Alternative (runner-up, warmer but less predictable): --engine chatterbox (Resemble AI Chatterbox, built-in voice).
It speaks ~235 wpm, so --tempo (ffmpeg rubberband, pitch kept) slows it; word times come from whisper.cpp (small.en)
forced onto the known text; each paragraph is checked by whisper and re-generated with a new seed if the word error
rate is above --max-wer.

Input JSON: ["paragraph", ...] or [{"text": "...", "gap_after": 0.9}, ...] or {"paragraphs": [...]}.
Kokoro pronunciation overrides use misaki's inline syntax, e.g. "fifteen are [ours](/ˈWɹz/)".
Output: <out>.wav (24 kHz mono 16-bit) and <out>.timeline.json:
  {sr, total, settings, paragraphs: [{start, end, text, sentences: [{text, start, end, words: [{w, start, end}]}]}]}

Usage:
  python narrate.py script.json out/narration                      # Kokoro af_heart 1.0, pauses <= 0.40 s, 0.65 s between paragraphs
  python narrate.py script.json out/narration --voice am_michael --speed 1.05
  python narrate.py script.json out/narration --engine chatterbox --tempo 0.86
Needs (a venv, not the repo): torch (CUDA build if you have a GPU), soundfile, numpy;
  kokoro==0.9.4 + misaki[en] + en_core_web_sm for Kokoro; chatterbox-tts==0.1.7 for Chatterbox; ffmpeg on PATH;
  whisper.cpp at ~/.claude/voice-tools/whisper for the Chatterbox checks.
"""
import argparse, json, re, subprocess, sys, tempfile, difflib
from pathlib import Path
import numpy as np, soundfile as sf

SR = 24000
ap = argparse.ArgumentParser()
ap.add_argument("script"); ap.add_argument("out")
ap.add_argument("--engine", default="kokoro", choices=["kokoro", "chatterbox"])
ap.add_argument("--voice", default="af_heart"); ap.add_argument("--speed", type=float, default=1.0)
ap.add_argument("--max-pause", type=float, default=0.40, help="cap on any silence inside a paragraph, s (0 = off)")
ap.add_argument("--para-gap", type=float, default=0.65, help="silence between paragraphs, s (per-paragraph gap_after wins)")
ap.add_argument("--lead", type=float, default=0.3); ap.add_argument("--tail", type=float, default=0.5)
ap.add_argument("--tempo", type=float, default=1.0, help="Chatterbox only: rubberband time-stretch factor (<1 = slower)")
ap.add_argument("--exaggeration", type=float, default=0.5); ap.add_argument("--cfg", type=float, default=0.5)
ap.add_argument("--max-wer", type=float, default=0.05); ap.add_argument("--tries", type=int, default=3)
ap.add_argument("--seed", type=int, default=1234); ap.add_argument("--device", default=None)
a = ap.parse_args()

import torch
dev = a.device or ("cuda" if torch.cuda.is_available() else "cpu")
raw = json.load(open(a.script, encoding="utf8"))
raw = raw["paragraphs"] if isinstance(raw, dict) else raw
paras = [p if isinstance(p, dict) else {"text": p} for p in raw]
OVR = re.compile(r"\[([^\]]+)\]\(/[^)]*/\)")                     # misaki override -> its display text
plain = lambda t: OVR.sub(r"\1", t)
WORD = re.compile(r"[A-Za-z0-9][A-Za-z0-9'’\-]*")

def sentences(text):
    out = []
    for m in re.finditer(r"[^.!?]+[.!?]+[\"”’)]*|[^.!?]+$", text):
        if m.group().strip(): out.append((m.start(), m.end(), m.group().strip()))
    return out

def silent_runs(x, win=0.01, rel_db=-38):
    w = int(SR * win); n = len(x) // w
    db = 20 * np.log10(np.sqrt((x[: n * w].reshape(n, w) ** 2).mean(1)) + 1e-9)
    act = db > np.percentile(db, 95) + rel_db; runs, s = [], None
    for i, v in enumerate(act):
        if not v and s is None: s = i
        if v and s is not None:
            if s > 0: runs.append((s * w, i * w))
            s = None
    return runs                                                     # interior runs only (no leading/trailing)

def cap_pauses(x, words, cap):
    """Shorten every interior silence longer than cap to cap (cut from its middle); remap word times."""
    if cap <= 0: return x, words
    keep, cuts, last = [], [], 0
    for s, e in silent_runs(x):
        if (e - s) / SR > cap:
            c0 = s + int(cap * SR / 2); c1 = e - int(cap * SR / 2)
            keep.append(x[last:c0]); cuts.append((c0 / SR, c1 / SR)); last = c1
    keep.append(x[last:]); y = np.concatenate(keep)
    def f(t):
        sh = 0.0
        for c0, c1 in cuts:
            if t >= c1: sh += c1 - c0
            elif t > c0: return c0 - sh
        return t - sh
    return y, [dict(w=w["w"], start=round(f(w["start"]), 3), end=round(f(w["end"]), 3)) for w in words]

def norm_w(w): return re.sub(r"[^a-z0-9]", "", w.lower().replace("’", "'"))
ONES = "zero one two three four five six seven eight nine ten eleven twelve thirteen fourteen fifteen sixteen seventeen eighteen nineteen".split()
TENS = "_ _ twenty thirty forty fifty sixty seventy eighty ninety".split()
ORD = {"1st": "first", "2nd": "second", "3rd": "third", "5th": "fifth", "6th": "sixth", "8th": "eighth", "9th": "ninth", "12th": "twelfth"}
def subwords(w):
    """'Twenty-six' -> [twenty, six]; '26' -> [twenty, six]; '6th' -> [sixth]: so recogniser digits match spelled-out text."""
    out = []
    for part in re.split(r"[-–]", w):
        n = norm_w(part)
        if n in ORD: out.append(ORD[n])
        elif n.isdigit() and int(n) < 100:
            v = int(n); out += [ONES[v]] if v < 20 else [TENS[v // 10]] + ([ONES[v % 10]] if v % 10 else [])
        elif n: out.append(n)
    return out

# ---------------- engines ----------------
if a.engine == "kokoro":
    from kokoro import KPipeline
    pipe = KPipeline(lang_code=a.voice[0], repo_id="hexgrad/Kokoro-82M", device=dev)
    def synth(text, seed):
        parts, words, off = [], [], 0.0
        for r in pipe(text, voice=a.voice, speed=a.speed, split_pattern=None):   # splits by itself only above 510 tokens
            au = r.audio.cpu().numpy().astype(np.float32); parts.append(au)
            for t in r.tokens or []:
                if t.start_ts is not None and WORD.search(t.text):
                    words.append(dict(w=t.text, start=off + t.start_ts, end=off + (t.end_ts or t.start_ts)))
            off += len(au) / SR
        return np.concatenate(parts), words, None
else:
    from chatterbox.tts import ChatterboxTTS
    cb = ChatterboxTTS.from_pretrained(device=dev)
    WH = Path.home() / ".claude/voice-tools/whisper"
    def whisper_words(x):
        with tempfile.TemporaryDirectory() as td:
            w16 = Path(td) / "a.wav"; sf.write(Path(td) / "in.wav", x, SR, subtype="PCM_16")
            subprocess.run(["ffmpeg", "-v", "error", "-y", "-i", str(Path(td) / "in.wav"), "-ar", "16000", "-ac", "1", str(w16)], check=True)
            subprocess.run([str(WH / "bin/Release/whisper-cli.exe"), "-m", str(WH / "models/ggml-small.en.bin"), "-f", str(w16),
                            "-np", "-ml", "1", "-sow", "-oj", "-of", str(Path(td) / "o"), "-t", "8"], check=True, capture_output=True)
            seg = json.load(open(Path(td) / "o.json", encoding="utf8"))["transcription"]
        return [dict(w=s["text"].strip(), start=s["offsets"]["from"] / 1000, end=s["offsets"]["to"] / 1000) for s in seg if s["text"].strip()]
    def align(ref_words, hyp):
        """Put whisper's times onto the reference words (difflib on sub-words; unmatched ones are interpolated)."""
        R, Ri = [], []
        for i, w in enumerate(ref_words):
            for sw in subwords(w): R.append(sw); Ri.append(i)
        H, Ht = [], []
        for h in hyp:
            sws = subwords(h["w"]); n = max(1, len(sws))
            for k, sw in enumerate(sws):
                d = (h["end"] - h["start"]) / n; H.append(sw); Ht.append((h["start"] + k * d, h["start"] + (k + 1) * d))
        sm = difflib.SequenceMatcher(None, R, H, autojunk=False); got = [None] * len(R); hit = 0
        for blk in sm.get_matching_blocks():
            for k in range(blk.size): got[blk.a + k] = Ht[blk.b + k]; hit += 1
        known = [i for i, v in enumerate(got) if v]
        for i in range(len(R)):
            if got[i]: continue
            p = max([k for k in known if k < i], default=None); n = min([k for k in known if k > i], default=None)
            t0 = got[p][1] if p is not None else 0.0; t1 = got[n][0] if n is not None else (Ht[-1][1] if Ht else t0)
            got[i] = (t0, max(t0, t1))
        words = []
        for i, w in enumerate(ref_words):
            ts = [got[j] for j in range(len(R)) if Ri[j] == i] or [(words[-1]["end"] if words else 0.0,) * 2]
            words.append(dict(w=w, start=min(t[0] for t in ts), end=max(t[1] for t in ts)))
        return words, 1 - hit / max(1, len(R))
    def synth(text, seed):
        best = None
        for k in range(a.tries):
            torch.manual_seed(seed + 1000 * k)
            x = cb.generate(text, exaggeration=a.exaggeration, cfg_weight=a.cfg).squeeze().cpu().numpy().astype(np.float32)
            if cb.sr != SR:
                import librosa; x = librosa.resample(x, orig_sr=cb.sr, target_sr=SR)
            if a.tempo != 1.0:
                with tempfile.TemporaryDirectory() as td:
                    sf.write(Path(td) / "i.wav", x, SR, subtype="FLOAT")
                    subprocess.run(["ffmpeg", "-v", "error", "-y", "-i", str(Path(td) / "i.wav"), "-af",
                                    f"rubberband=tempo={a.tempo}:transients=smooth:window=long", "-c:a", "pcm_f32le", str(Path(td) / "o.wav")], check=True)
                    x = sf.read(Path(td) / "o.wav", dtype="float32")[0]
            words, wer = align(WORD.findall(text), whisper_words(x))
            if best is None or wer < best[2]: best = (x, words, wer)
            print(f"  try {k + 1}: word error ~{wer:.3f}", flush=True)
            if wer <= a.max_wer: break
        return best

# ---------------- build ----------------
def trim(x, thr=0.01, pad=0.03):
    idx = np.flatnonzero(np.abs(x) > thr)
    if not len(idx): return x, 0.0
    s = max(0, idx[0] - int(pad * SR)); e = min(len(x), idx[-1] + int(pad * SR)); return x[s:e], s / SR

def level(x, target_db=-18.0):                                     # speech-RMS normalise + soft limiter
    w = SR // 50; fr = x[: len(x) // w * w].reshape(-1, w); e = (fr ** 2).mean(1); sp = e[e > 10 ** -4.5]
    g = 10 ** (target_db / 20) / np.sqrt(sp.mean() if len(sp) else e.mean() + 1e-12); y = x * g; t = 0.7
    m = np.abs(y); return np.where(m <= t, y, np.sign(y) * (t + (0.94 - t) * np.tanh((m - t) / (0.94 - t)))).astype(np.float32)

pieces = [np.zeros(int(a.lead * SR), np.float32)]; t = a.lead; tl = []; wers = []
for i, p in enumerate(paras):
    text = p["text"].strip(); print(f"paragraph {i + 1}/{len(paras)}", flush=True)
    x, words, wer = synth(text, a.seed + i)
    if wer is not None: wers.append(round(wer, 3))
    x, t0 = trim(x); words = [dict(w=w["w"], start=w["start"] - t0, end=w["end"] - t0) for w in words]
    x, words = cap_pauses(x, words, a.max_pause); x = level(x); d = len(x) / SR
    words = [dict(w=w["w"], start=round(t + max(0, w["start"]), 3), end=round(t + min(d, max(w["start"], w["end"])), 3)) for w in words]
    # sentence membership by character position of each word in the display text
    disp = plain(text); pos, cursor = [], 0
    for w in words:
        k = disp.find(w["w"], cursor); pos.append(k if k >= 0 else cursor); cursor = (k + len(w["w"])) if k >= 0 else cursor
    sents = []
    for s0, s1, st in sentences(disp):
        ws = [w for w, c in zip(words, pos) if s0 <= c < s1]
        if ws: sents.append(dict(text=st, start=ws[0]["start"], end=ws[-1]["end"], words=ws))
    tl.append(dict(start=round(t, 3), end=round(t + d, 3), text=disp, sentences=sents, **({"asr_wer": round(wer, 3)} if wer is not None else {})))
    pieces.append(x); t += d
    if i < len(paras) - 1:
        g = float(p.get("gap_after", a.para_gap)); pieces.append(np.zeros(int(g * SR), np.float32)); t += g
pieces.append(np.zeros(int(a.tail * SR), np.float32)); t += a.tail
out = Path(a.out); out.parent.mkdir(parents=True, exist_ok=True)
sf.write(str(out) + ".wav", np.concatenate(pieces), SR, subtype="PCM_16")
nw = sum(len(WORD.findall(p["text"])) for p in tl); speech = sum(p["end"] - p["start"] for p in tl)
settings = {k: v for k, v in vars(a).items() if k not in ("script", "out")}
json.dump(dict(sr=SR, total=round(t, 3), words=nw, wpm_in_paragraphs=round(nw / speech * 60, 1), settings=settings, paragraphs=tl),
          open(str(out) + ".timeline.json", "w", encoding="utf8"), indent=1, ensure_ascii=False)
print(f"wrote {out}.wav ({t:.1f} s, {nw / speech * 60:.0f} wpm inside paragraphs) and {out}.timeline.json")
