"""Metrics for every <out>/<setup>/P*.wav: duration, wpm, pauses, whisper WER, F0 SD (semitones). Writes <out>/metrics.json.
Usage: python metrics.py <outRoot> [setupId ...]"""
import json, re, subprocess, sys, os, numpy as np, soundfile as sf, parselmouth, jiwer
from pathlib import Path
ROOT = Path(sys.argv[1]); ONLY = set(sys.argv[2:])
PARAS = json.load(open(Path(__file__).with_name("paragraphs.json"), encoding="utf8"))
WH = Path.home() / ".claude/voice-tools/whisper"; CLI = WH / "bin/Release/whisper-cli.exe"; MODEL = WH / "models/ggml-small.en.bin"
NUM = {"6th": "sixth", "8th": "eighth", "26": "twenty six", "15": "fifteen", "1": "one", "6": "six", "8": "eight"}
def norm(t):
    t = t.lower().replace("’", "'").replace("-", " ")
    t = re.sub(r"\b(\d+(?:st|nd|rd|th)?)\b", lambda m: NUM.get(m.group(1), m.group(1)), t)
    t = re.sub(r"[^a-z0-9' ]", " ", t); t = re.sub(r"\bmaths\b", "math", t); return re.sub(r"\s+", " ", t).strip()
def words(t): return len(re.findall(r"[A-Za-z0-9'’-]+", t.replace("-", " ")))
def activity(x, sr, win=0.01):
    w = int(sr * win); n = len(x) // w; fr = x[: n * w].reshape(n, w); rms = np.sqrt((fr ** 2).mean(1) + 1e-12)
    db = 20 * np.log10(rms); ref = np.percentile(db[db > -80], 95); return db > ref - 35, win
def pauses(act, win):
    idx = np.flatnonzero(act); s, e = idx[0], idx[-1]; gaps = []; run = 0
    for a in act[s:e + 1]:
        if not a: run += 1
        else:
            if run * win > 0.15: gaps.append(run * win)
            run = 0
    return (s * win, (e + 1) * win, gaps)
def f0sd(path):
    snd = parselmouth.Sound(str(path)); p = snd.to_pitch_ac(time_step=0.01, pitch_floor=65, pitch_ceiling=450)
    f = p.selected_array["frequency"]; f = f[f > 0]; st = 12 * np.log2(f / 100.0)
    return float(np.std(st)), float(np.median(f)), float(np.percentile(st, 95) - np.percentile(st, 5))
def whisper(path):
    if path.with_suffix(".txt").exists(): return path.with_suffix(".txt").read_text(encoding="utf8").strip()
    x, sr = sf.read(path, dtype="float32")
    tmp = path.with_suffix(".16k.wav")
    subprocess.run(["ffmpeg", "-v", "error", "-y", "-i", str(path), "-ar", "16000", "-ac", "1", str(tmp)], check=True)
    subprocess.run([str(CLI), "-m", str(MODEL), "-f", str(tmp), "-nt", "-np", "-t", "8", "-bs", "1", "-bo", "1", "-otxt", "-of", str(path.with_suffix(""))], check=True, capture_output=True)
    tmp.unlink(); return path.with_suffix(".txt").read_text(encoding="utf8").strip()
res = json.load(open(ROOT / "metrics.json", encoding="utf8")) if (ROOT / "metrics.json").exists() else {}
for d in sorted(p for p in ROOT.iterdir() if p.is_dir()):
    if ONLY and d.name not in ONLY: continue
    setup = json.load(open(d / "setup.json", encoding="utf8")); rows = []
    for i, ref in enumerate(PARAS, 1):
        w = d / f"P{i}.wav"
        if not w.exists(): continue
        x, sr = sf.read(w, dtype="float32"); x = x if x.ndim == 1 else x.mean(1)
        act, win = activity(x, sr); s, e, g = pauses(act, win); spk = e - s
        hyp = whisper(w); wer = jiwer.wer(norm(ref), norm(hyp))
        sd, med, rng = f0sd(w); nw = words(ref)
        pinfo = next((q for q in setup.get("paragraphs", []) if q["p"] == i), {})
        rows.append(dict(p=i, dur=round(len(x) / sr, 2), speech_span=round(spk, 2), wpm=round(nw / spk * 60, 1),
            artic_wpm=round(nw / (spk - sum(g)) * 60, 1), pauses_n=len(g), pause_mean=round(float(np.mean(g)), 3) if g else 0,
            pause_max=round(max(g), 3) if g else 0, pause_total=round(sum(g), 2), wer=round(wer, 3), asr=hyp,
            f0_sd_st=round(sd, 2), f0_range90_st=round(rng, 2), f0_median_hz=round(med, 1), synth_s=pinfo.get("synth_s"), sr=sr))
        print(d.name, i, rows[-1]["wpm"], rows[-1]["pauses_n"], rows[-1]["wer"], rows[-1]["f0_sd_st"], flush=True)
    tot = lambda k: sum(r[k] for r in rows)
    span = tot("speech_span"); nw = sum(words(p) for p in PARAS)
    allg = [r for r in rows]
    summ = dict(wpm=round(nw / span * 60, 1), artic_wpm=round(nw / (span - tot("pause_total")) * 60, 1), pauses_n=tot("pauses_n"),
        pause_mean=round(tot("pause_total") / max(tot("pauses_n"), 1), 3), pause_max=max(r["pause_max"] for r in rows),
        wer=round(float(np.mean([r["wer"] for r in rows])), 3), f0_sd_st=round(float(np.mean([r["f0_sd_st"] for r in rows])), 2),
        synth_s=round(sum(r["synth_s"] or 0 for r in rows), 1), audio_s=round(tot("dur"), 1))
    summ["rtf"] = round(summ["synth_s"] / summ["audio_s"], 3) if summ["synth_s"] else None
    res[d.name] = dict(setup=setup, summary=summ, paragraphs=rows)
json.dump(res, open(ROOT / "metrics.json", "w", encoding="utf8"), indent=1, ensure_ascii=False)
