"""F5-TTS v1 Base with the reference clip that SHIPS in the package (infer/examples/basic/basic_ref_en.wav).
Weights are CC BY-NC 4.0 (non-commercial). Usage: python f5-shoot.py <outRoot> <variant>..."""
import sys, json, time, torch, numpy as np, soundfile as sf, importlib.resources as ir
import torchaudio
def _load(path, *a, **k):  # torchaudio>=2.9 needs torchcodec for load(); use soundfile instead
    x, sr = sf.read(str(path), dtype="float32", always_2d=True); return torch.from_numpy(x.T.copy()), sr
torchaudio.load = _load
from pathlib import Path
import types
for _m in ('f5_tts.model.trainer', 'f5_tts.model.dataset'):  # training-only modules, stubbed so inference needs no wandb/datasets
    _s = types.ModuleType(_m); _s.Trainer = _s.DynamicBatchSampler = _s.collate_fn = _s.load_dataset = object; sys.modules[_m] = _s
from f5_tts.api import F5TTS
OUT = Path(sys.argv[1]); WANT = sys.argv[2:]
PARAS = json.load(open(Path(__file__).with_name("paragraphs.json"), encoding="utf8"))
REF = str(ir.files("f5_tts").joinpath("infer/examples/basic/basic_ref_en.wav")); REF_TEXT = "Some call me nature, others call me mother nature."
V = {"F01-f5-default-1.0": dict(speed=1.0), "F02-f5-1.15": dict(speed=1.15)}
tts = F5TTS(model="F5TTS_v1_Base", device="cuda")
for vid in WANT:
    cfg = V[vid]; d = OUT / vid; d.mkdir(parents=True, exist_ok=True)
    info = dict(id=vid, engine="F5-TTS v1 Base (code MIT, weights CC BY-NC 4.0), shipped example reference voice, CUDA", params=cfg, chunk="paragraph (F5 auto-chunks ~by reference rate)", paragraphs=[])
    tts.infer(REF, REF_TEXT, "Hello there, this is a warm up.", seed=1, **cfg)
    for i, p in enumerate(PARAS, 1):
        torch.cuda.synchronize(); t = time.time()
        wav, sr, _ = tts.infer(REF, REF_TEXT, p, seed=1234 + i, nfe_step=32, **cfg)
        torch.cuda.synchronize(); dt = time.time() - t
        x = np.asarray(wav, np.float32); x = x / max(1e-6, np.abs(x).max()) * 0.89
        x = np.concatenate([np.zeros(int(sr * 0.15), np.float32), x, np.zeros(int(sr * 0.15), np.float32)])
        sf.write(d / f"P{i}.wav", x, sr, subtype="PCM_16"); info["paragraphs"].append(dict(p=i, synth_s=round(dt, 2))); info["sr"] = sr
        print(vid, i, round(len(x) / sr, 2), "s synth", round(dt, 2), flush=True)
    json.dump(info, open(d / "setup.json", "w"), indent=1)
