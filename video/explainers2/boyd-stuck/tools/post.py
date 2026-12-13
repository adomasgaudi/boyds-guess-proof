"""Assemble per-slide narration: trim each chunk, join chunks with a short gap, adjust tempo per voice, level, encode.
Usage: python tools/post.py [id ...]  -> audio/<id>/sNN.mp3 and audio/<id>/manifest.json (durations)."""
import json, subprocess, sys
from pathlib import Path
HERE = Path(__file__).resolve().parent.parent
# tempo factors bring every voice to roughly 180-195 words a minute (from the measured wpm in voices/new/README.md)
TEMPO = {"Teddy": 1.05, "Delia": 1.0, "us_emma": 1.07, "uk_george": 1.08, "uk_charlotte": 1.06,
         "designed-presenter": 0.92, "ryan": 1.07, "aiden": 1.12}
GAP = 0.28
ONLY = set(sys.argv[1:])

def ff(*a): subprocess.run(["ffmpeg", "-v", "error", "-y", "-threads", "2", *a], check=True)
def dur(p):
    r = subprocess.run(["ffprobe", "-v", "error", "-show_entries", "format=duration", "-of", "csv=p=0", str(p)], capture_output=True, text=True)
    return float(r.stdout.strip())

TRIM = "silenceremove=start_periods=1:start_threshold=-50dB:start_silence=0.05,areverse,silenceremove=start_periods=1:start_threshold=-50dB:start_silence=0.12,areverse"
for f in sorted((HERE / "scripts").glob("*.json")):
    sc = json.load(open(f, encoding="utf8")); sid = sc["id"]
    if ONLY and sid not in ONLY: continue
    raw = HERE / "build/raw" / sid; outd = HERE / "audio" / sid; outd.mkdir(parents=True, exist_ok=True)
    tempo = TEMPO[sc["voice"]["voice"]]; man = []
    ok = True
    for si, sl in enumerate(sc["slides"], 1):
        parts = sorted(raw.glob(f"s{si:02d}c*.wav"), key=lambda p: int(p.stem.split("c")[1]))
        if not parts: ok = False; break
        ins, flt = [], []
        for i, p in enumerate(parts):
            ins += ["-i", str(p)]
            flt.append(f"[{i}:a]aresample=24000,aformat=channel_layouts=mono,{TRIM}" + (f",apad=pad_dur={GAP}" if i < len(parts) - 1 else "") + f"[a{i}]")
        chain = "".join(f"[a{i}]" for i in range(len(parts))) + f"concat=n={len(parts)}:v=0:a=1"
        if abs(tempo - 1) > 1e-3: chain += f",atempo={tempo}"
        chain += ",loudnorm=I=-18:TP=-1.5:LRA=11,aresample=24000[out]"
        wav = HERE / "build/slides" / sid / f"s{si:02d}.wav"; wav.parent.mkdir(parents=True, exist_ok=True)
        ff(*ins, "-filter_complex", ";".join(flt + [chain]), "-map", "[out]", "-ac", "1", str(wav))
        mp3 = outd / f"s{si:02d}.mp3"
        ff("-i", str(wav), "-c:a", "libmp3lame", "-b:a", "80k", str(mp3))
        man.append(dict(slide=si, file=mp3.name, dur=round(dur(wav), 2), words=len(sl["say"].split())))
    if not ok: print(sid, "missing audio, skipped"); continue
    tot = sum(m["dur"] for m in man); words = sum(m["words"] for m in man)
    json.dump(dict(id=sid, voice=sc["voice"], tempo=tempo, slides=man, speech_total=round(tot, 1),
                   wpm=round(words / tot * 60)), open(outd / "manifest.json", "w", encoding="utf8"), indent=1, ensure_ascii=False)
    print(sid, sc["voice"]["voice"], f"{tot:.1f}s", round(words / tot * 60), "wpm")
