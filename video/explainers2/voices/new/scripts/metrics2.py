"""Metrics for <out>/<setup>/P*.wav (same method as deck/voiceover/voice-natural/shootout/metrics.py) plus name check.
Usage: python metrics2.py <outRoot> [setup ...]"""
import json, re, subprocess, sys, numpy as np, soundfile as sf, parselmouth, jiwer
from pathlib import Path
ROOT = Path(sys.argv[1]); ONLY = set(sys.argv[2:])
PARAS = json.load(open(Path(__file__).with_name("paragraphs.json"), encoding="utf8"))
WH = Path.home() / ".claude/voice-tools/whisper"; CLI = WH / "bin/Release/whisper-cli.exe"; MODEL = WH / "models/ggml-small.en.bin"
NUM = {"26": "twenty six", "15": "fifteen", "29": "twenty nine", "39": "thirty nine", "17": "seventeen", "20": "twenty", "6": "six", "23": "twenty three", "3": "three"}
NAMES = {"muller": {"muller", "mueller", "muler", "muller's"}, "lehmer": {"lehmer", "lemmer", "lehmor", "laymer", "lemer"}, "banach": {"banach", "banack", "bannack", "banak"}, "tarski": {"tarski"}}
def norm(t):
    t = t.lower().replace("’", "'").replace("-", " ").replace("ph.d.", "phd").replace("ph.d", "phd")
    t = re.sub(r"\b(\d+)\b", lambda m: NUM.get(m.group(1), m.group(1)), t)
    t = re.sub(r"[^a-z0-9' ]", " ", t); t = re.sub(r"\bmaths\b", "math", t); t = t.replace("tear down", "teardown").replace("take down", "takedown"); t = re.sub(r"\bph d\b", "phd", t)
    return re.sub(r"\s+", " ", t).strip()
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
    return float(np.std(st)), float(np.median(f))
_W = None
def whisper(path):
    global _W
    txt = path.with_suffix(".txt")
    if txt.exists(): return txt.read_text(encoding="utf8").strip()
    import os
    if os.environ.get("ASR") == "torch":
        import whisper as ow, librosa
        if _W is None: _W = ow.load_model("small.en", device="cuda", download_root=os.environ["WHISPER_DIR"])
        a, _ = librosa.load(str(path), sr=16000, mono=True)
        t = _W.transcribe(a, language="en", temperature=0.0, beam_size=None, best_of=None, fp16=True, condition_on_previous_text=False)["text"].strip()
        txt.write_text(t, encoding="utf8"); return t
    tmp = path.with_suffix(".16k.wav")
    subprocess.run(["ffmpeg", "-v", "error", "-y", "-i", str(path), "-ar", "16000", "-ac", "1", str(tmp)], check=True)
    subprocess.run([str(CLI), "-m", str(MODEL), "-f", str(tmp), "-nt", "-np", "-t", "8", "-bs", "1", "-bo", "1", "-otxt", "-of", str(path.with_suffix(""))], check=True, capture_output=True)
    tmp.unlink(); return txt.read_text(encoding="utf8").strip()
res = json.load(open(ROOT / "metrics.json", encoding="utf8")) if (ROOT / "metrics.json").exists() else {}
for d in sorted(p for p in ROOT.iterdir() if p.is_dir() and (p / "setup.json").exists()):
    if ONLY and d.name not in ONLY: continue
    setup = json.load(open(d / "setup.json", encoding="utf8")); rows = []
    for i, ref in enumerate(PARAS, 1):
        w = d / f"P{i}.wav"
        if not w.exists(): continue
        x, sr = sf.read(w, dtype="float32"); x = x if x.ndim == 1 else x.mean(1)
        act, win = activity(x, sr); s, e, g = pauses(act, win); spk = e - s
        hyp = whisper(w); wer = jiwer.wer(norm(ref), norm(hyp)); sd, med = f0sd(w); nw = words(ref)
        pinfo = next((q for q in setup.get("paragraphs", []) if q["p"] == i), {})
        rows.append(dict(p=i, dur=round(len(x) / sr, 2), speech_span=round(spk, 2), wpm=round(nw / spk * 60, 1), pauses_n=len(g),
            pause_total=round(sum(g), 2), wer=round(wer, 3), asr=hyp, f0_sd_st=round(sd, 2), f0_median_hz=round(med, 1), synth_s=pinfo.get("synth_s")))
    asr2 = norm(rows[1]["asr"]).split() if len(rows) > 1 else []
    names = {n: bool(v & set(asr2)) for n, v in NAMES.items()}
    nw = sum(words(p) for p in PARAS); span = sum(r["speech_span"] for r in rows); syn = sum(r["synth_s"] or 0 for r in rows); aud = sum(r["dur"] for r in rows)
    summ = dict(dur=round(aud, 1), wpm=round(nw / span * 60, 1), wer=round(float(np.mean([r["wer"] for r in rows])), 3),
        f0_sd_st=round(float(np.mean([r["f0_sd_st"] for r in rows])), 2), f0_median_hz=rows[0]["f0_median_hz"], pauses_n=sum(r["pauses_n"] for r in rows),
        synth_s=round(syn, 1), rtf=round(syn / aud, 2) if syn else None, names_ok=sum(names.values()), names=names)
    res[d.name] = dict(setup=setup, summary=summ, paragraphs=rows)
    print(d.name, {k: v for k, v in summ.items() if k != "names"}, "|", rows[1]["asr"] if len(rows) > 1 else "", flush=True)
json.dump(res, open(ROOT / "metrics.json", "w", encoding="utf8"), indent=1, ensure_ascii=False)
