import json, sys, time, os
from pathlib import Path
SRC = Path(sys.argv[1]); OUT = Path(sys.argv[2]); MODEL = sys.argv[3]
sys.path.insert(0, str(SRC)); os.chdir(SRC)
import torch, soundfile as sf
from ming_tts import MingTTS
PARAS = json.load(open(Path(__file__).with_name("paragraphs.json"), encoding="utf8"))
t0 = time.time(); m = MingTTS(MODEL, text_normalization=False); load_s = time.time() - t0
DESIGN = "A warm, curious male science presenter in his thirties, mid-low pitch, conversational and lively, brisk pace, like a popular YouTube science channel host."
jobs = [("us_emma", dict(task="IP", controls={"ip": "US_Emma"})), ("uk_george", dict(task="IP", controls={"ip": "UK_George"})),
        ("uk_charlotte", dict(task="IP", controls={"ip": "UK_Charlotte"})), ("designed-presenter", dict(task="VOICE_DESIGN", controls={"style": DESIGN}))]
only = set(sys.argv[4:])
for name, kw in jobs:
    if only and name not in only: continue
    d = OUT / f"ming-{name}"; d.mkdir(parents=True, exist_ok=True); info = []
    torch.cuda.reset_peak_memory_stats()
    for i, p in enumerate(PARAS, 1):
        torch.manual_seed(1234); t = time.time()
        w = m.synthesize(text=p, language_id="en", use_zero_spk_emb=True, **kw)
        torch.cuda.synchronize(); sf.write(str(d / f"P{i}.wav"), w.float().cpu().numpy()[0], m.sample_rate)
        torch.cuda.synchronize(); info.append(dict(p=i, synth_s=round(time.time() - t, 2)))
    vram = round(torch.cuda.max_memory_allocated() / 2**30, 2)
    json.dump(dict(model="Ming-3.0-tts 0.5B", voice=name, licence="MIT", device="CUDA bf16", vram=f"{vram} GB peak (torch)", load_s=round(load_s, 1),
                   call={k: v for k, v in kw.items()}, paragraphs=info), open(d / "setup.json", "w", encoding="utf8"), indent=1, ensure_ascii=False)
    print(name, info, vram, flush=True)
