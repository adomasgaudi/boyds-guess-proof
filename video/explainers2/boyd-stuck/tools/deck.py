"""Build one self-contained HTML deck per presentation (SVGs inlined, per-slide MP3 embedded, auto-advance),
plus a still-render mode (?still=N) used by tools/render.mjs for the MP4.
Usage: python tools/deck.py [id ...]  -> decks/<id>.html"""
import base64, html, json, re, sys
from pathlib import Path
HERE = Path(__file__).resolve().parent.parent
EXPL = HERE.parents[2] / "boyd-cowork/explore/f345_code/explain"
ONLY = set(sys.argv[1:])

def svg_inline(name):
    s = (EXPL / name).read_text(encoding="utf8")
    s = re.sub(r"<\?xml[^>]*>", "", s)
    s = re.sub(r"<svg\b", '<svg preserveAspectRatio="xMidYMid meet"', s, count=1)
    s = re.sub(r'(<svg[^>]*?)\s(width|height)="[^"]*"', r"\1", s, count=2)
    return s

CSS = """
*{box-sizing:border-box;margin:0}
html,body{height:100%;background:#e9ebee;overflow:hidden}
body{font-family:system-ui,-apple-system,"Segoe UI",Helvetica,Arial,sans-serif;color:#111}
#stage{position:absolute;left:50%;top:50%;width:1600px;height:900px;transform-origin:center;background:#fff;box-shadow:0 2px 24px rgba(0,0,0,.12)}
.slide{position:absolute;inset:0;padding:64px 80px 84px;display:none;flex-direction:column}
.slide.on{display:flex}
.slide h2{font-weight:600;font-size:46px;letter-spacing:-.01em;line-height:1.15;margin-bottom:10px}
.slide .rule{width:72px;height:4px;background:#2563eb;margin:8px 0 30px}
.body{flex:1;display:flex;gap:44px;min-height:0}
.fig{flex:0 0 66%;display:flex;align-items:center;justify-content:center;min-height:0}
.fig svg{width:100%;height:100%;max-height:680px}
.pts{flex:1;display:flex;flex-direction:column;justify-content:center;gap:22px;list-style:none;padding:0}
.pts li{font-size:26px;line-height:1.35;color:#222;padding-left:22px;border-left:3px solid #d1d5db}
.pts li:first-child{border-left-color:#2563eb}
.k-nofig .pts{max-width:1180px}
.k-nofig .pts li{font-size:36px}
.k-title .pts li{font-size:34px}
.k-title h2{font-size:60px;margin-top:150px}
.foot{position:absolute;left:80px;right:80px;bottom:30px;display:flex;justify-content:space-between;font-size:17px;color:#6b7280}
.foot b{color:#2563eb;font-weight:600}
#cap{position:absolute;left:80px;right:80px;bottom:64px;font-size:22px;line-height:1.35;color:#374151;background:rgba(255,255,255,.94);padding:8px 12px;display:none}
.caps #cap{display:block}
#bar{position:absolute;left:0;bottom:0;height:5px;background:#2563eb;width:0}
#ui{position:fixed;left:50%;bottom:10px;transform:translateX(-50%);display:flex;gap:8px;z-index:5}
#ui button{font:15px system-ui,sans-serif;padding:7px 14px;border:1px solid #c7ccd3;background:#fff;border-radius:6px;cursor:pointer}
#go{position:absolute;inset:0;display:flex;align-items:center;justify-content:center;background:rgba(255,255,255,.72);cursor:pointer;z-index:4}
#go span{font-size:30px;background:#2563eb;color:#fff;padding:18px 34px;border-radius:10px}
.still #ui,.still #go,.still #bar{display:none!important}
.still body,.still html{background:#fff}
"""

JS = """
const S=[...document.querySelectorAll('.slide')],A=DATA.audio,N=S.length;let i=0,au=new Audio(),playing=false,t=null;
const st=document.getElementById('stage'),bar=document.getElementById('bar'),cap=document.getElementById('cap');
function fit(){const k=Math.min(innerWidth/1600,(innerHeight-(document.documentElement.classList.contains('still')?0:56))/900);st.style.transform=`translate(-50%,-50%) scale(${k})`;if(!document.documentElement.classList.contains('still'))st.style.top=`calc(50% - 22px)`}
addEventListener('resize',fit);fit();
function show(n,play){clearTimeout(t);i=Math.max(0,Math.min(N-1,n));S.forEach((s,k)=>s.classList.toggle('on',k===i));cap.textContent=DATA.say[i];
 au.pause();au=new Audio(A[i]);au.ontimeupdate=()=>{bar.style.width=(100*(i+au.currentTime/(au.duration||1))/N)+'%'};
 au.onended=()=>{if(i<N-1)t=setTimeout(()=>show(i+1,true),650);else{playing=false;btn.textContent='▶ Replay'}};
 if(play){playing=true;au.play();btn.textContent='❚❚ Pause'}else bar.style.width=(100*i/N)+'%'}
const btn=document.getElementById('pp');
btn.onclick=()=>{document.getElementById('go').style.display='none';if(!playing&&i===N-1&&au.ended){show(0,true);return}
 if(playing){au.pause();clearTimeout(t);playing=false;btn.textContent='▶ Play'}else{playing=true;au.play();btn.textContent='❚❚ Pause'}};
document.getElementById('go').onclick=()=>{document.getElementById('go').style.display='none';show(i,true)};
document.getElementById('pv').onclick=()=>show(i-1,playing);document.getElementById('nx').onclick=()=>show(i+1,playing);
document.getElementById('cc').onclick=()=>document.body.classList.toggle('caps');
addEventListener('keydown',e=>{if(e.key==='ArrowRight')show(i+1,playing);else if(e.key==='ArrowLeft')show(i-1,playing);else if(e.key===' '){e.preventDefault();btn.click()}else if(e.key==='c')document.body.classList.toggle('caps')});
const q=new URLSearchParams(location.search);if(q.has('still')){document.documentElement.classList.add('still');fit();show(+q.get('still')-1,false);window.READY=true}else show(0,false);
"""

def build(sc):
    sid = sc["id"]; man = json.load(open(HERE / "audio" / sid / "manifest.json", encoding="utf8"))
    n = len(sc["slides"]); slides = []
    for si, sl in enumerate(sc["slides"], 1):
        pts = "".join(f"<li>{p}</li>" for p in sl.get("pts", []))  # pts are trusted authored HTML (sup/sub)
        kind = "k-title" if si == 1 else ("k-fig" if sl.get("svg") else "k-nofig")
        fig = f'<div class="fig">{svg_inline(sl["svg"])}</div>' if sl.get("svg") else ""
        slides.append(f'<section class="slide {kind}"><h2>{sl["h"]}</h2><div class="rule"></div><div class="body">{fig}<ul class="pts">{pts}</ul></div>'
                      f'<div class="foot"><span><b>{html.escape(sc["title"])}</b> · voice: {html.escape(sc["voice"]["label"])}</span><span>AI-only, unrefereed · [P] proved · [N] floating point · [C] conjecture</span><span>{si} / {n}</span></div></section>')
    audio = ["data:audio/mpeg;base64," + base64.b64encode((HERE / "audio" / sid / m["file"]).read_bytes()).decode() for m in man["slides"]]
    data = json.dumps(dict(audio=audio, say=[s["say"] for s in sc["slides"]]))
    tot = sum(m["dur"] for m in man["slides"]) + 0.65 * (n - 1)
    doc = f"""<!DOCTYPE html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>{html.escape(sc["title"])}</title><style>{CSS}</style></head><body>
<div id="stage">{''.join(slides)}<div id="cap"></div><div id="bar"></div>
<div id="go"><span>▶ Play · {html.escape(sc["voice"]["label"])} · {int(tot // 60)}:{int(tot % 60):02d}</span></div></div>
<div id="ui"><button id="pv">◀</button><button id="pp">▶ Play</button><button id="nx">▶▶</button><button id="cc" title="captions (c)">CC</button></div>
<script>const DATA={data};{JS}</script></body></html>"""
    (HERE / "decks").mkdir(exist_ok=True)
    (HERE / "decks" / f"{sid}.html").write_text(doc, encoding="utf8")
    print(sid, f"{tot:.1f}s", f"{len(doc)/1e6:.1f} MB")

for f in sorted((HERE / "scripts").glob("*.json")):
    sc = json.load(open(f, encoding="utf8"))
    if ONLY and sc["id"] not in ONLY: continue
    if not (HERE / "audio" / sc["id"] / "manifest.json").exists(): print(sc["id"], "no audio yet"); continue
    build(sc)
