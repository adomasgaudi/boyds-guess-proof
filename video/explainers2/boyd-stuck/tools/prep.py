"""Build TTS job lists from scripts/*.json + tools/lexicon.json.
Usage: python tools/prep.py [id ...]   -> build/jobs-<engine>.json (one entry per chunk)
Phonon gets one chunk per slide (it splits sentences itself); Ming/Qwen get sentence groups of <= MAXW words."""
import json, re, sys
from pathlib import Path
HERE = Path(__file__).resolve().parent.parent
LEX = json.load(open(HERE / "tools/lexicon.json", encoding="utf8"))
MAXW = {"phonon": 10**6, "ming": 42, "qwen": 42}
ONLY = set(sys.argv[1:])

def respell(text, engine):
    lex = {k: v for k, v in LEX["all"].items()}
    lex.update(LEX.get(engine, {}))
    for k in sorted(lex, key=len, reverse=True):
        text = re.sub(r"(?<![\w-])" + re.escape(k) + r"(?![\w-])", lex[k], text)
    return text

def chunks(text, maxw):
    sents = re.split(r"(?<=[.?!])\s+", text.strip())
    out, cur = [], []
    for s in sents:
        if cur and len(" ".join(cur + [s]).split()) > maxw:
            out.append(" ".join(cur)); cur = []
        cur.append(s)
    if cur: out.append(" ".join(cur))
    return out

jobs = {}
for f in sorted((HERE / "scripts").glob("*.json")):
    sc = json.load(open(f, encoding="utf8"))
    if ONLY and sc["id"] not in ONLY: continue
    eng, voice = sc["voice"]["engine"], sc["voice"]["voice"]
    for si, sl in enumerate(sc["slides"], 1):
        for ci, c in enumerate(chunks(respell(sl["say"], eng), MAXW[eng]), 1):
            jobs.setdefault(eng, []).append(dict(id=sc["id"], slide=si, chunk=ci, voice=voice, text=c,
                out=str(HERE / "build/raw" / sc["id"] / f"s{si:02d}c{ci}.wav")))
(HERE / "build").mkdir(exist_ok=True)
for eng, js in jobs.items():
    json.dump(js, open(HERE / f"build/jobs-{eng}.json", "w", encoding="utf8"), indent=1, ensure_ascii=False)
    print(eng, len(js), "chunks", sum(len(j["text"].split()) for j in js), "words")
