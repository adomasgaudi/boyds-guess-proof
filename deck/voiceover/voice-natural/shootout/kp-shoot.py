"""Kokoro-82M through the OFFICIAL Python package (kokoro 0.9.4 + misaki G2P, the phonemizer Kokoro was trained with), CUDA.
One pipeline call per paragraph (KPipeline itself splits only above 510 tokens). Usage: python kp-shoot.py <outRoot> <variant>..."""
import sys, json, time, torch, numpy as np, soundfile as sf
from pathlib import Path
from kokoro import KPipeline
OUT = Path(sys.argv[1]); WANT = sys.argv[2:]
PARAS = json.load(open(Path(__file__).with_name("paragraphs.json"), encoding="utf8"))
V = {
 "P01-kokoropy-heart-1.0": dict(voice="af_heart", speed=1.0),
 "P02-kokoropy-heart-1.1": dict(voice="af_heart", speed=1.1),
 "P03-kokoropy-bella-1.0": dict(voice="af_bella", speed=1.0),
 "P04-kokoropy-michael-1.0": dict(voice="am_michael", speed=1.0),
 "P05-kokoropy-emma-1.0": dict(voice="bf_emma", speed=1.0),
 "P06-kokoropy-george-1.0": dict(voice="bm_george", speed=1.0),
}
pipes = {}
for vid in WANT:
    cfg = V[vid]; lang = cfg["voice"][0]
    if lang not in pipes: pipes[lang] = KPipeline(lang_code=lang, repo_id="hexgrad/Kokoro-82M", device="cuda")
    pl = pipes[lang]; d = OUT / vid; d.mkdir(parents=True, exist_ok=True)
    info = dict(id=vid, engine="kokoro 0.9.4 Python (Kokoro-82M v1.0 fp32, misaki G2P), CUDA", params=cfg, chunk="paragraph", paragraphs=[], sr=24000)
    list(pl("Warm up.", voice=cfg["voice"], speed=cfg["speed"]))
    for i, p in enumerate(PARAS, 1):
        torch.cuda.synchronize(); t = time.time()
        res = list(pl(p, voice=cfg["voice"], speed=cfg["speed"], split_pattern=None))
        torch.cuda.synchronize(); dt = time.time() - t
        x = np.concatenate([r.audio.cpu().numpy() for r in res]).astype(np.float32); x = x / np.abs(x).max() * 0.89
        x = np.concatenate([np.zeros(3600, np.float32), x, np.zeros(3600, np.float32)])
        sf.write(d / f"P{i}.wav", x, 24000, subtype="PCM_16")
        info["paragraphs"].append(dict(p=i, synth_s=round(dt, 2), phonemes=" | ".join(r.phonemes for r in res)))
        print(vid, i, round(len(x) / 24000, 2), "s synth", round(dt, 2), flush=True)
    json.dump(info, open(d / "setup.json", "w", encoding="utf8"), indent=1, ensure_ascii=False)
