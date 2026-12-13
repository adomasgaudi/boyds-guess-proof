import json, os, subprocess, sys, time
from pathlib import Path
BIN, OUT, MODEL, SHORT = sys.argv[1:5]
PARAS = json.load(open(Path(__file__).with_name("paragraphs.json"), encoding="utf8"))
for v in sys.argv[5:] or ["Aria", "Jason", "Leo", "Sofia", "John"]:
    d = Path(OUT) / f"magpie-{v.lower()}"; d.mkdir(parents=True, exist_ok=True); info = []
    for i, p in enumerate(PARAS, 1):
        t = time.time()
        r = subprocess.run([BIN, "synthesize", p, "--magpie-model", MODEL, "--codec-model", os.environ["MP_CODEC"], "--tokenizer-dir", os.environ["MP_TOK"], "--voice", v, "--device", "vulkan:1", "--seed", "1", "--no-warmup",
                            "-o", f"{SHORT}\\out\\magpie-{v.lower()}\\P{i}.wav", "--force"], capture_output=True, text=True, errors="replace")
        info.append(dict(p=i, synth_s=round(time.time() - t, 2)))
        if r.returncode: print(r.stdout[-800:], r.stderr[-800:]); sys.exit(1)
    json.dump(dict(model="NVIDIA Magpie TTS Multilingual 357M (v2607 q8_0 GGUF, NeMo-Speech.cpp 0.3.1)", voice=v, licence="NVIDIA Open Model License", device="Vulkan RTX 5060",
                   vram="n/a (Vulkan)", paragraphs=info), open(d / "setup.json", "w"), indent=1)
    print(v, info, flush=True)
