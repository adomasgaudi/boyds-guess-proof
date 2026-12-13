import json, sys, time, os
from pathlib import Path
import ptts
OUT = Path(sys.argv[1]); voices = sys.argv[2:]
PARAS = json.load(open(Path(__file__).with_name("paragraphs.json"), encoding="utf8"))
tts = ptts.TTS("hf://gradium/phonon-31m-en", lang="en", quant="q8")
for v in voices:
    d = OUT / f"phonon-{v.lower()}"; d.mkdir(parents=True, exist_ok=True); info = []
    for i, p in enumerate(PARAS, 1):
        t = time.time(); tts.save(str(d / f"P{i}.wav"), p, voice=v, seed=1); info.append(dict(p=i, synth_s=round(time.time() - t, 2)))
    json.dump(dict(model="Phonon 31M", voice=v, licence="Apache-2.0", device="CPU", vram="none (CPU)", paragraphs=info), open(d / "setup.json", "w"), indent=1)
    print(v, info, flush=True)
