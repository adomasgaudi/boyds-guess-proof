import sys, numpy as np, librosa
from chatterbox.models.voice_encoder import VoiceEncoder
ve = VoiceEncoder(); import torch
from safetensors.torch import load_file; ve.load_state_dict(load_file(sys.argv[1])); ve.eval()
def emb(p):
    w, _ = librosa.load(p, sr=16000); e = ve.embeds_from_wavs([w], sample_rate=16000); e = e.mean(0); return e / np.linalg.norm(e)
ref = emb(sys.argv[2])
for p in sys.argv[3:]: print(f"{np.dot(ref, emb(p)):.3f}", p.split("/out/")[-1])
