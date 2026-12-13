import json, sys, time
from pathlib import Path
import torch, soundfile as sf
from qwen_tts import Qwen3TTSModel
OUT = Path(sys.argv[1]); which = sys.argv[2]; only = set(sys.argv[3:])
PARAS = json.load(open(Path(__file__).with_name("paragraphs.json"), encoding="utf8"))
STYLE = "Speak briskly and conversationally, like a curious science presenter telling a friend something surprising."
if which == "custom":
    repo = "Qwen/Qwen3-TTS-12Hz-1.7B-CustomVoice"
    jobs = [("ryan", dict(speaker="Ryan", instruct=STYLE)), ("aiden", dict(speaker="Aiden", instruct=STYLE)), ("ryan-plain", dict(speaker="Ryan"))]
else:
    repo = "Qwen/Qwen3-TTS-12Hz-1.7B-VoiceDesign"
    jobs = [("designed-presenter", dict(instruct="A warm, curious male science presenter in his thirties, mid-low pitch, brisk conversational pace, lively intonation, sounds genuinely interested.")), ("designed-uk-female", dict(instruct="A warm, clear British English woman in her thirties, mid pitch, curious science-explainer narration, brisk conversational pace with lively intonation."))]
attn = "sdpa"
import os
import glob
repo_path = glob.glob(os.path.join(os.environ["HF_HOME"], "hub", "models--" + repo.replace("/", "--"), "snapshots", "*"))[0]
t0 = time.time(); m = Qwen3TTSModel.from_pretrained(repo_path, device_map="cuda:0", dtype=torch.bfloat16, attn_implementation=attn); load_s = time.time() - t0
for name, kw in jobs:
    if only and name not in only: continue
    d = OUT / f"qwen3-{name}"; d.mkdir(parents=True, exist_ok=True); info = []
    torch.cuda.reset_peak_memory_stats()
    for i, p in enumerate(PARAS, 1):
        torch.manual_seed(1234); t = time.time()
        if which == "custom": wavs, sr = m.generate_custom_voice(text=p, language="English", **kw)
        else: wavs, sr = m.generate_voice_design(text=p, language="English", **kw)
        torch.cuda.synchronize(); info.append(dict(p=i, synth_s=round(time.time() - t, 2)))
        sf.write(str(d / f"P{i}.wav"), wavs[0], sr)
    vram = round(torch.cuda.max_memory_allocated() / 2**30, 2)
    json.dump(dict(model="Qwen3-TTS 12Hz 1.7B " + ("CustomVoice" if which == "custom" else "VoiceDesign"), voice=name, licence="Apache-2.0", device="CUDA bf16 sdpa",
                   vram=f"{vram} GB peak (torch)", load_s=round(load_s, 1), call=kw, paragraphs=info), open(d / "setup.json", "w", encoding="utf8"), indent=1, ensure_ascii=False)
    print(name, info, vram, flush=True)
