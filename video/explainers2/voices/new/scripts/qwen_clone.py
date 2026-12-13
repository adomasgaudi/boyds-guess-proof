import json, sys, time
from pathlib import Path
import torch, soundfile as sf
from qwen_tts import Qwen3TTSModel
MODEL, REF, OUT = sys.argv[1:4]
REFTXT = "Tačiau gal būt jūs galvojate, o kamandrytėjau aš nesinesioje, kuprinėjau šiū nusblūdo pilno kraidos. Juk nekiekvienas džimas, turi rankų lenkimo fanatikų, iš kuriu būtų galima nukriepti gavalėlį. Aš jų galite noyti ir, mė o ta laipėjimo būtų, tu vėl jis sigyti vieną iš tu."
PARAS = json.load(open(Path(__file__).with_name("paragraphs.json"), encoding="utf8"))
m = Qwen3TTSModel.from_pretrained(MODEL, device_map="cuda:0", dtype=torch.bfloat16, attn_implementation="sdpa")
for name, xv in [("xvec", True), ("icl", False)]:
    d = Path(OUT) / f"clone-qwen3-{name}"; d.mkdir(parents=True, exist_ok=True); info = []
    prompt = m.create_voice_clone_prompt(ref_audio=REF, ref_text=None if xv else REFTXT, x_vector_only_mode=xv)
    for i, p in enumerate(PARAS, 1):
        torch.manual_seed(1234); t = time.time()
        wavs, sr = m.generate_voice_clone(text=p, language="English", voice_clone_prompt=prompt)
        torch.cuda.synchronize(); info.append(dict(p=i, synth_s=round(time.time() - t, 2))); sf.write(str(d / f"P{i}.wav"), wavs[0], sr)
    json.dump(dict(model="Qwen3-TTS 12Hz 1.7B Base (voice clone, " + ("speaker embedding only" if xv else "ICL with Lithuanian ref transcript") + ")", voice="your voice", licence="Apache-2.0",
                   device="CUDA bf16", paragraphs=info), open(d / "setup.json", "w", encoding="utf8"), indent=1, ensure_ascii=False)
    print(name, info, flush=True)
