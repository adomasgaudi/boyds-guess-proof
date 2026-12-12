"""Chatterbox / Chatterbox-Turbo with the BUILT-IN voice (conds.pt shipped with the model), one call per paragraph.
Usage: python cb-shoot.py <outRoot> <variant> [variant...]   variants defined below."""
import sys, json, time, os, torch, numpy as np, soundfile as sf
from pathlib import Path
OUT = Path(sys.argv[1]); WANT = sys.argv[2:]
PARAS = json.load(open(Path(__file__).with_name("paragraphs.json"), encoding="utf8"))
V = {
 "C01-chatterbox-default": dict(model="std", exaggeration=0.5, cfg_weight=0.5, temperature=0.8),
 "C02-chatterbox-exag0.6-cfg0.3": dict(model="std", exaggeration=0.6, cfg_weight=0.3, temperature=0.8),
 "C03-chatterbox-turbo": dict(model="turbo", temperature=0.8),
 "C04-chatterbox-exag0.3": dict(model="std", exaggeration=0.3, cfg_weight=0.5, temperature=0.8),
 "C05-chatterbox-cfg0.8": dict(model="std", exaggeration=0.5, cfg_weight=0.8, temperature=0.8),
}
models = {}
def get(kind):
    if kind not in models:
        if kind == "std":
            from chatterbox.tts import ChatterboxTTS; models[kind] = ChatterboxTTS.from_pretrained(device="cuda")
        else:
            from chatterbox.tts_turbo import ChatterboxTurboTTS; models[kind] = ChatterboxTurboTTS.from_pretrained(device="cuda")
    return models[kind]
for vid in WANT:
    cfg = dict(V[vid]); kind = cfg.pop("model"); m = get(kind); d = OUT / vid; d.mkdir(parents=True, exist_ok=True)
    info = dict(id=vid, engine=f"Chatterbox{'-Turbo' if kind=='turbo' else ''} (Resemble AI, MIT), built-in voice, CUDA fp32", params=cfg, chunk="paragraph", paragraphs=[])
    # warm-up so synth time excludes CUDA init
    torch.manual_seed(0); m.generate("Hello there.", **cfg)
    for i, p in enumerate(PARAS, 1):
        torch.manual_seed(1234 + i); torch.cuda.synchronize(); t = time.time()
        wav = m.generate(p, **cfg); torch.cuda.synchronize(); dt = time.time() - t
        x = wav.squeeze().cpu().numpy().astype(np.float32); x = x / max(1e-6, np.abs(x).max()) * 0.89
        x = np.concatenate([np.zeros(int(m.sr * 0.15), np.float32), x, np.zeros(int(m.sr * 0.15), np.float32)])
        sf.write(d / f"P{i}.wav", x, m.sr, subtype="PCM_16")
        info["paragraphs"].append(dict(p=i, synth_s=round(dt, 2))); info["sr"] = m.sr
        print(vid, i, round(len(x) / m.sr, 2), "s synth", round(dt, 2), flush=True)
    json.dump(info, open(d / "setup.json", "w"), indent=1)
