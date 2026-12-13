"""Join P1 + 0.6 s + P2 into <dest>/<name>.wav, draw a 540x676 still card, mux <name>.mp4. Usage: python package.py <outRoot> <dest> [setup ...]"""
import json, subprocess, sys, numpy as np, soundfile as sf, librosa
from pathlib import Path
ROOT = Path(sys.argv[1]); DEST = Path(sys.argv[2]); ONLY = set(sys.argv[3:]); DEST.mkdir(parents=True, exist_ok=True)
M = json.load(open(ROOT / "metrics.json", encoding="utf8")); FONT = "C\\:/Windows/Fonts/segoeui.ttf"; FONTB = "C\\:/Windows/Fonts/segoeuib.ttf"
def esc(s): return s.replace("\\", "\\\\").replace(":", "\\:").replace("'", "’").replace(",", "\\,")
for name, r in M.items():
    if ONLY and name not in ONLY: continue
    d = ROOT / name; parts = []
    for i in (1, 2):
        x, sr = sf.read(d / f"P{i}.wav", dtype="float32"); x = x if x.ndim == 1 else x.mean(1)
        if sr != 24000: x = librosa.resample(x, orig_sr=sr, target_sr=24000); sr = 24000
        parts.append(x)
    y = np.concatenate([parts[0], np.zeros(int(0.6 * sr), np.float32), parts[1]]); y = y / max(1e-6, np.abs(y).max()) * 0.89
    wav = DEST / f"{name}.wav"; sf.write(wav, y, sr, subtype="PCM_16")
    s, st = r["summary"], r["setup"]
    lab = json.load(open(Path(__file__).with_name("cards.json"), encoding="utf8")).get(name, [st["model"], st["voice"], ""])
    lines = [(FONT, 34, lab[0]), (FONTB, 64, lab[1]), (FONT, 28, lab[2]), (FONT, 22, ""),
             (FONT, 22, f"{s['wpm']:.0f} wpm   whisper WER {s['wer']*100:.1f}%   pitch SD {s['f0_sd_st']:.1f} st"),
             (FONT, 22, f"licence: {st['licence']}")]
    dt = []; yy = 70
    for f, sz, t in lines:
        dt.append(f"drawtext=fontfile='{f}':text='{esc(t)}':fontsize={sz}:expansion=none:fontcolor=0xefece6:x=30:y={yy}"); yy += sz + 26
    png = DEST / f"{name}.card.png"
    fc = f"[0:a]showwavespic=s=480x170:colors=0x7cc4ff:split_channels=0[w];[1:v]{','.join(dt)}[bg];[bg][w]overlay=30:460"
    subprocess.run(["ffmpeg", "-v", "error", "-y", "-i", str(wav), "-f", "lavfi", "-i", "color=c=0x15171d:s=540x676", "-filter_complex", fc, "-frames:v", "1", str(png)], check=True)
    subprocess.run(["ffmpeg", "-v", "error", "-y", "-loop", "1", "-framerate", "2", "-i", str(png), "-i", str(wav), "-c:v", "libx264", "-tune", "stillimage", "-pix_fmt", "yuv420p",
                    "-c:a", "aac", "-b:a", "160k", "-shortest", str(DEST / f"{name}.mp4")], check=True)
    png.unlink(); print("packaged", name, flush=True)
