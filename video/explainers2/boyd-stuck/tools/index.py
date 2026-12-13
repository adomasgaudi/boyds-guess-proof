"""Write index.html: every presentation with its voice, duration, deck, MP4, and the whisper check.
Usage: python tools/index.py"""
import html, json
from pathlib import Path
HERE = Path(__file__).resolve().parent.parent
summ = json.load(open(HERE / "check/summary.json", encoding="utf8")) if (HERE / "check/summary.json").exists() else {}
rows = []
for f in sorted((HERE / "scripts").glob("*.json")):
    sc = json.load(open(f, encoding="utf8")); sid = sc["id"]; mf = HERE / "audio" / sid / "manifest.json"
    if not mf.exists(): continue
    man = json.load(open(mf, encoding="utf8")); n = len(man["slides"])
    tot = sum(s["dur"] for s in man["slides"]) + 0.65 * (n - 1) + 1.5
    ck = summ.get(sid, {}); miss = ", ".join(f'{m["term"]} (slide {m["slide"]})' for m in ck.get("missed", [])) or "none"
    vid = f'<a href="video/{sid}.mp4">MP4</a>' if (HERE / "video" / f"{sid}.mp4").exists() else "–"
    rows.append(f"""<tr><td><a href="decks/{sid}.html"><b>{html.escape(sc["title"])}</b></a><div class="src">{html.escape(sc["source"])}</div></td>
<td>{html.escape(sc["voice"]["label"])}<div class="src">tempo × {man["tempo"]}</div></td><td>{int(tot // 60)}:{int(tot % 60):02d}</td><td>{n}</td>
<td><a href="decks/{sid}.html">deck</a> · {vid} · <a href="scripts/{sid}.json">script</a></td>
<td>{ck.get("wer", "–") if not isinstance(ck.get("wer"), float) else f'{ck["wer"]*100:.1f} %'}</td><td>{html.escape(miss)}</td></tr>""")
doc = f"""<!DOCTYPE html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Boyd's guess: where we are stuck (narrated)</title><style>
body{{margin:0;font:16px/1.5 system-ui,-apple-system,"Segoe UI",Helvetica,Arial,sans-serif;color:#111;background:#fff}}
main{{max-width:1180px;margin:0 auto;padding:40px 24px 64px}} h1{{font-weight:600;font-size:34px;margin:0 0 6px}}
.rule{{width:64px;height:4px;background:#2563eb;margin:10px 0 18px}} p{{color:#444;max-width:78ch}}
table{{border-collapse:collapse;width:100%;margin-top:22px;font-size:15px}} th,td{{text-align:left;padding:10px 10px;border-bottom:1px solid #e5e7eb;vertical-align:top}}
th{{color:#6b7280;font-weight:600;font-size:13px;text-transform:uppercase;letter-spacing:.04em}} a{{color:#2563eb;text-decoration:none}} a:hover{{text-decoration:underline}}
.src{{color:#6b7280;font-size:13px}} code{{font-size:13px}} .scroll{{overflow-x:auto}}
</style></head><body><main>
<h1>Boyd's guess: where the AI-only attack is stuck</h1><div class="rule"></div>
<p>Narrated slide presentations of the seven explainers in <code>boyd-cowork/explore/f345_code/explain/</code>, plus an overview. Each deck is one self-contained HTML file (diagrams and audio inside): press Play and it advances by itself; arrow keys move between slides, <b>c</b> shows captions. Every presentation uses a different voice from the shortlist, so they can be compared. All research content is AI-only and unrefereed; [P] proved (unrefereed), [N] floating point, [C] conjecture.</p>
<div class="scroll"><table><thead><tr><th>Presentation</th><th>Voice</th><th>Length</th><th>Slides</th><th>Files</th><th>Whisper WER</th><th>Terms not heard</th></tr></thead><tbody>
{''.join(rows)}</tbody></table></div>
<p style="margin-top:28px;font-size:14px">Name check: each slide was transcribed by whisper.cpp <code>small.en</code> (no prompt) and compared with the script; WER is approximate (number formatting and hyphenation count as errors). Names were respelled for the voices where needed (<code>tools/lexicon.json</code>). Details per slide: <code>check/&lt;id&gt;.json</code>. Rebuild: <code>python tools/prep.py</code> → <code>tools/gen_phonon.py</code> / <code>tools/run_gpu.sh</code> → <code>tools/post.py</code> → <code>tools/asr_check.py</code> → <code>tools/deck.py</code> → <code>node tools/render.mjs</code> → <code>tools/index.py</code>.</p>
</main></body></html>"""
(HERE / "index.html").write_text(doc, encoding="utf8"); print("index.html", len(rows), "rows")
