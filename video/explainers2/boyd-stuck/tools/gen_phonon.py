"""Phonon 31M (CPU). Usage: <phonon venv python> tools/gen_phonon.py build/jobs-phonon.json [id ...]
Same call as voices/new/scripts/phonon_gen.py (q8, seed 1). Skips existing outputs. Threads capped at 2."""
import os
for v in ("OMP_NUM_THREADS", "MKL_NUM_THREADS", "OPENBLAS_NUM_THREADS", "NUMEXPR_NUM_THREADS"): os.environ[v] = "2"
import json, sys, time
from pathlib import Path
try:
    import torch; torch.set_num_threads(2)
except Exception: pass
import ptts
jobs = json.load(open(sys.argv[1], encoding="utf8")); only = set(sys.argv[2:])
tts = ptts.TTS("hf://gradium/phonon-31m-en", lang="en", quant="q8")
for j in jobs:
    out = Path(j["out"])
    if (only and j["id"] not in only) or out.exists(): continue
    out.parent.mkdir(parents=True, exist_ok=True); t = time.time()
    tts.save(str(out), j["text"], voice=j["voice"], seed=1)
    print(j["id"], j["slide"], j["chunk"], round(time.time() - t, 1), "s", flush=True)
