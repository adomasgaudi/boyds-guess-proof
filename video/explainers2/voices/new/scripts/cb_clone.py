import json, sys, time
from pathlib import Path
import torch, soundfile as sf
from chatterbox.tts import ChatterboxTTS
REF, OUT = sys.argv[1:3]
PARAS = json.load(open(Path(__file__).with_name("paragraphs.json"), encoding="utf8"))
m = ChatterboxTTS.from_pretrained(device="cuda")
d = Path(OUT) / "clone-chatterbox"; d.mkdir(parents=True, exist_ok=True); info = []
for i, p in enumerate(PARAS, 1):
    torch.manual_seed(1234); t = time.time()
    import re
    parts = [q for q in re.split(r"(?<=[.?!])\s+", p) if q]
    ws = []
    for q in parts:
        ws += [m.generate(q, audio_prompt_path=REF, exaggeration=0.5, cfg_weight=0.4), torch.zeros(1, int(0.22 * m.sr))]
    w = torch.cat(ws[:-1], dim=1)
    torch.cuda.synchronize(); info.append(dict(p=i, synth_s=round(time.time() - t, 2))); sf.write(str(d / f"P{i}.wav"), w.cpu().numpy()[0], m.sr)
json.dump(dict(model="Chatterbox (voice clone)", voice="your voice", licence="MIT (Perth watermark in output)", device="CUDA", paragraphs=info), open(d / "setup.json", "w", encoding="utf8"), indent=1)
print(info, flush=True)
