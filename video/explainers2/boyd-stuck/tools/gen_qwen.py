"""Qwen3-TTS 12Hz 1.7B CustomVoice. Usage: <qwen venv python> tools/gen_qwen.py build/jobs-qwen.json [cuda:0|cpu] [id ...]
Same call as voices/new/scripts/qwen_gen.py (speaker + 'brisk presenter' instruct, seed 1234). Needs HF_HOME. Skips existing outputs."""
import os
for v in ("OMP_NUM_THREADS", "MKL_NUM_THREADS", "OPENBLAS_NUM_THREADS"): os.environ[v] = "2"
import json, sys, time, glob
from pathlib import Path
import torch, soundfile as sf
torch.set_num_threads(2)
from qwen_tts import Qwen3TTSModel
jobs = json.load(open(sys.argv[1], encoding="utf8")); DEV = sys.argv[2] if len(sys.argv) > 2 else "cuda:0"; only = set(sys.argv[3:])
STYLE = "Speak briskly and conversationally, like a curious science presenter telling a friend something surprising."
SPK = {"ryan": "Ryan", "aiden": "Aiden"}
todo = [j for j in jobs if (not only or j["id"] in only) and not Path(j["out"]).exists()]
if not todo: sys.exit(0)
repo = "Qwen/Qwen3-TTS-12Hz-1.7B-CustomVoice"
path = glob.glob(os.path.join(os.environ["HF_HOME"], "hub", "models--" + repo.replace("/", "--"), "snapshots", "*"))[0]
m = Qwen3TTSModel.from_pretrained(path, device_map=DEV, dtype=torch.bfloat16 if DEV.startswith("cuda") else torch.float32, attn_implementation="sdpa")
for j in todo:
    out = Path(j["out"]); out.parent.mkdir(parents=True, exist_ok=True)
    torch.manual_seed(1234); t = time.time()
    wavs, sr = m.generate_custom_voice(text=j["text"], language="English", speaker=SPK[j["voice"]], instruct=STYLE)
    sf.write(str(out), wavs[0], sr)
    print(j["id"], j["slide"], j["chunk"], round(time.time() - t, 1), "s", flush=True)
