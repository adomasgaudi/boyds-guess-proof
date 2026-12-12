"""Cut narrate.py output into out/<id>/P1..P3.wav for the shoot-out. Usage: cut.py <narrationBase> <id> <engineNote>"""
import sys, json, soundfile as sf, numpy as np
from pathlib import Path
base, sid, note = sys.argv[1:4]
tl = json.load(open(base + ".timeline.json", encoding="utf8")); x, sr = sf.read(base + ".wav", dtype="float32")
d = Path(__file__).parent.parent / "out" / sid; d.mkdir(parents=True, exist_ok=True)
for i, p in enumerate(tl["paragraphs"], 1):
    seg = x[int((p["start"]) * sr): int((p["end"]) * sr)]
    seg = np.concatenate([np.zeros(int(0.15 * sr), np.float32), seg / np.abs(seg).max() * 0.89, np.zeros(int(0.15 * sr), np.float32)])
    sf.write(d / f"P{i}.wav", seg, sr, subtype="PCM_16")
json.dump(dict(id=sid, engine=note, params=tl["settings"], chunk="paragraph (narrate.py)", paragraphs=[]), open(d / "setup.json", "w", encoding="utf8"), indent=1, ensure_ascii=False)
