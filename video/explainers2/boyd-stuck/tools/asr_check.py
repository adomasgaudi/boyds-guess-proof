"""Silent name/term check: transcribe every slide with whisper.cpp small.en (CPU, 2 threads, no prompt) and compare with the script.
Usage: python tools/asr_check.py [id ...] -> check/<id>.json and check/summary.json
A term counts as heard if the transcript has a token (or two-token join) close to the written term or to an accepted alias."""
import json, re, subprocess, sys, difflib
from pathlib import Path
HERE = Path(__file__).resolve().parent.parent
WH = Path.home() / ".claude/voice-tools/whisper"; CLI = WH / "bin/Release/whisper-cli.exe"; MODEL = WH / "models/ggml-small.en.bin"
TERMS = {  # term in script -> accepted spellings in a transcript
 "Boyd": ["boyd", "boyd's", "boyds"], "Verblunsky": ["verblunsky", "verblunski", "verblonsky", "verbalunsky"],
 "Schur": ["schur", "shur", "shoor", "schurr", "sure", "shure"], "Smyth": ["smyth", "smith", "smyth's", "smith's"],
 "Erdős": ["erdos", "erdős", "erdosh", "erdish", "airdish", "airdosh", "air dosh", "air dish"], "Turán": ["turan", "turán", "touran", "toran", "too rahn", "tooran", "two ron", "turon", "ron"],
 "Blaschke": ["blaschke", "blaschka", "blashke", "blashka"], "Cohn": ["cohn", "cone", "kohn", "kone", "cohen"],
 "Toeplitz": ["toeplitz", "teplitz", "toplitz", "toplet", "toplets"], "Rhin": ["rhin", "ran", "rahn"], "Wu": ["wu", "woo"],
 "Bilu": ["bilu", "beelu", "bilou"], "Favre": ["favre", "fav", "favr", "fabre", "fahv", "farv", "favrou"], "Rivera": ["rivera"],
 "Letelier": ["letelier", "letelie", "letellier", "letelia", "letelyay", "lettelier", "leteliay"], "Mahler": ["mahler", "maler"],
 "Hankel": ["hankel"], "Weyl": ["weyl", "vile", "while", "vail", "vial"], "LLL": ["lll", "l l l"],
 "theta": ["theta"], "lambda": ["lambda"], "cyclotomic": ["cyclotomic"], "sinh": ["sinh", "sinch", "cinch", "shine"],
 "Lemma": ["lemma"], "plastic": ["plastic"], "non-reciprocal": ["nonreciprocal", "non-reciprocal", "reciprocal"],
 "Arb": ["arb"], "adic": ["adic", "addict", "attic"], "pull-back": ["pullback", "pull-back", "pull back"],
}
ONES = "zero one two three four five six seven eight nine ten eleven twelve thirteen fourteen fifteen sixteen seventeen eighteen nineteen".split()
TENS = "_ _ twenty thirty forty fifty sixty seventy eighty ninety".split()
def iw(n):
    n = int(n)
    if n < 20: return ONES[n]
    if n < 100: return TENS[n // 10] + ("" if n % 10 == 0 else " " + ONES[n % 10])
    if n < 1000: return ONES[n // 100] + " hundred" + ("" if n % 100 == 0 else " " + iw(n % 100))
    if n < 10**6: return iw(n // 1000) + " thousand" + ("" if n % 1000 == 0 else " " + iw(n % 1000))
    return str(n)
def norm(t):
    t = t.lower().replace("’", "'").replace("%", " percent").replace("–", " ").replace("-", " ")
    t = re.sub(r"(\d+)\.(\d+)", lambda m: iw(m.group(1)) + " point " + " ".join(ONES[int(c)] for c in m.group(2)), t)
    t = re.sub(r"\.(\d+)", lambda m: " point " + " ".join(ONES[int(c)] for c in m.group(1)), t)
    t = re.sub(r"\d+", lambda m: " " + iw(m.group(0).replace(",", "")) + " ", t.replace(",", " "))
    t = re.sub(r"[^a-z0-9' ]", " ", t)
    return re.sub(r"\s+", " ", t).strip()
def wer(ref, hyp):
    r, h = ref.split(), hyp.split(); d = list(range(len(h) + 1))
    for i in range(1, len(r) + 1):
        p, d[0] = d[:], i
        for j in range(1, len(h) + 1): d[j] = min(p[j] + 1, d[j - 1] + 1, p[j - 1] + (r[i - 1] != h[j - 1]))
    return d[len(h)] / max(1, len(r))
def heard(term, hyp):
    toks = re.findall(r"[a-zőá']+", hyp.lower()); cands = toks + [a + b for a, b in zip(toks, toks[1:])] + [a + " " + b for a, b in zip(toks, toks[1:])]
    al = TERMS[term]
    best = max((difflib.SequenceMatcher(None, a, c).ratio() for a in al for c in cands), default=0)
    return best >= 0.84, round(best, 2)
def transcribe(mp3):
    txt = mp3.with_suffix(".txt")
    if txt.exists() and txt.stat().st_mtime > mp3.stat().st_mtime: return txt.read_text(encoding="utf8").strip()
    tmp = HERE / "build/asr_tmp.wav"
    subprocess.run(["ffmpeg", "-v", "error", "-y", "-i", str(mp3), "-ar", "16000", "-ac", "1", str(tmp)], check=True)
    subprocess.run([str(CLI), "-m", str(MODEL), "-f", str(tmp), "-nt", "-np", "-t", "2", "-otxt", "-of", str(mp3.with_suffix(""))], check=True, capture_output=True)
    return txt.read_text(encoding="utf8").strip()

ONLY = set(sys.argv[1:]); summ = {}
(HERE / "check").mkdir(exist_ok=True)
if (HERE / "check/summary.json").exists(): summ = json.load(open(HERE / "check/summary.json", encoding="utf8"))
for f in sorted((HERE / "scripts").glob("*.json")):
    sc = json.load(open(f, encoding="utf8")); sid = sc["id"]
    if ONLY and sid not in ONLY: continue
    if not (HERE / "audio" / sid / "manifest.json").exists(): continue
    rows, R, H, miss = [], "", "", []
    for si, sl in enumerate(sc["slides"], 1):
        hyp = transcribe(HERE / "audio" / sid / f"s{si:02d}.mp3")
        terms = {}
        for t in TERMS:
            if re.search(r"(?<![\w])" + re.escape(t), sl["say"], re.I if t.islower() else 0):
                ok, sc_ = heard(t, hyp); terms[t] = dict(ok=ok, score=sc_)
                if not ok: miss.append(dict(slide=si, term=t, score=sc_))
        r, h = norm(sl["say"]), norm(hyp); R += " " + r; H += " " + h
        rows.append(dict(slide=si, wer=round(wer(r, h), 3), terms=terms, asr=hyp))
    out = dict(id=sid, voice=sc["voice"]["label"], wer=round(wer(R.strip(), H.strip()), 3), missed=miss, slides=rows)
    json.dump(out, open(HERE / "check" / f"{sid}.json", "w", encoding="utf8"), indent=1, ensure_ascii=False)
    summ[sid] = dict(voice=sc["voice"]["label"], wer=out["wer"], missed=miss)
    print(sid, "WER", out["wer"], "missed", [(m["slide"], m["term"]) for m in miss])
json.dump(summ, open(HERE / "check/summary.json", "w", encoding="utf8"), indent=1, ensure_ascii=False)
