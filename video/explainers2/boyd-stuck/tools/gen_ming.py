"""Ming-3.0-tts 0.5B. Usage: <ming venv python> tools/gen_ming.py <ming-src> <model dir> build/jobs-ming.json [cuda:0|cpu] [id ...]
Same calls as voices/new/scripts/ming_gen.py (seed 1234, use_zero_spk_emb, text_normalization off). Skips existing outputs."""
import os
for v in ("OMP_NUM_THREADS", "MKL_NUM_THREADS", "OPENBLAS_NUM_THREADS"): os.environ[v] = "2"
import json, sys, time
from pathlib import Path
SRC, MODEL = Path(sys.argv[1]), sys.argv[2]
jobs = json.load(open(Path(sys.argv[3]).resolve(), encoding="utf8"))
DEV = sys.argv[4] if len(sys.argv) > 4 else "cuda:0"; only = set(sys.argv[5:])
sys.path.insert(0, str(SRC)); os.chdir(SRC)
import torch, soundfile as sf
torch.set_num_threads(2)
from ming_tts import MingTTS
DESIGN = "A warm, curious male science presenter in his thirties, mid-low pitch, conversational and lively, brisk pace, like a popular YouTube science channel host."
KW = {"us_emma": dict(task="IP", controls={"ip": "US_Emma"}), "uk_george": dict(task="IP", controls={"ip": "UK_George"}),
      "uk_charlotte": dict(task="IP", controls={"ip": "UK_Charlotte"}), "designed-presenter": dict(task="VOICE_DESIGN", controls={"style": DESIGN})}
todo = [j for j in jobs if (not only or j["id"] in only) and not Path(j["out"]).exists()]
if not todo: sys.exit(0)
m = MingTTS(MODEL, device=DEV, text_normalization=False)
for j in todo:
    out = Path(j["out"]); out.parent.mkdir(parents=True, exist_ok=True)
    torch.manual_seed(1234); t = time.time()
    w = m.synthesize(text=j["text"], language_id="en", use_zero_spk_emb=True, **KW[j["voice"]])
    sf.write(str(out), w.float().cpu().numpy()[0], m.sample_rate)
    print(j["id"], j["slide"], j["chunk"], round(time.time() - t, 1), "s", flush=True)
