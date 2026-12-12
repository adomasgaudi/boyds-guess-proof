const fs=require("fs");
const OUT="C:/Users/fresh prince/AppData/Local/Temp/claude/s/424676740019/scratchpad/board/project/";
const R=JSON.parse(fs.readFileSync("C:/Users/fresh prince/AppData/Local/Temp/claude/s/424676740019/scratchpad/refresh.json","utf8"));
const esc=s=>String(s).replace(/&/g,"&amp;").replace(/</g,"&lt;").replace(/>/g,"&gt;").replace(/\{\{/g,"&#123;&#123;");
const head=t=>`<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>${t}</title>
<script src="./support.js"></script>
</head>
<body>
<x-dc>
<helmet>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&amp;family=IBM+Plex+Mono:wght@400;500&amp;display=swap">
<style>
body{margin:0}
</style>
</helmet>
`;
const tail=(w,h)=>`</x-dc>
<script type="text/x-dc" data-dc-script data-props='{"$preview":{"width":${w},"height":${h}}}'>
class Component extends DCLogic {
renderVals() { return {}; }
}
</script>
</body>
</html>
`;
const root=(h,inner,bg="#fbfaf7",pad="40px 48px")=>`<div style="width: 100%; min-height: ${h}px; box-sizing: border-box; padding: ${pad}; background: ${bg}; font-family: Inter, 'Helvetica Neue', system-ui, sans-serif; color: #1b1c20; display: flex; flex-direction: column; gap: 28px">
${inner}
</div>
`;
const kick=t=>`<span style="font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: #575a63">${t}</span>`;
const H=(k,t,s)=>`<div style="display: flex; flex-direction: column; gap: 6px">${kick(k)}<h1 style="margin: 0; font-size: 26px; line-height: 32px; font-weight: 600">${t}</h1>${s?`<p style="margin: 0; font-size: 14px; line-height: 20px; color: #575a63">${s}</p>`:""}</div>`;
const mono=t=>`<span style="font-family: 'IBM Plex Mono', monospace; font-size: 11px; line-height: 15px; color: #575a63; overflow-wrap: anywhere">${esc(t)}</span>`;
const sq=(c,s=14,extra="")=>`display: block; flex-shrink: 0; width: ${s}px; height: ${s}px; box-sizing: border-box; ${c}${extra}`;
const K={positive:sq("background: #0072b2;"),negative:sq("background: #1b1c20;"),restatement:sq("border: 2px solid #1b1c20;"),open:sq("border: 2px solid #0072b2; border-radius: 50%;")};
const sw=(st,t)=>`<span style="display: flex; align-items: center; gap: 6px"><span style="${st}"></span>${t}</span>`;
// ---------------- DIRECTION (replaces the P0–P4 spine)
const route=[
["13:41","Plan written: phases P0–P4, gates G0–G3","done"],
["13:48","P0: literature, Lean set-up, core-math draft, ledger","done"],
["14:16","P1: core math final, Lawvere, review, rethink","done"],
["14:23","Provability track closed (no escape) · write-up started · one O-4 try on Fable","decision"],
["14:32","New stance: explore, don't prove; goals keep updating","decision"],
["14:38","O-4 closed negatively · Idea Explorer finds the Mandelbrot liar","done"],
["14:45","Prior-art check: the Mandelbrot liar is known in other words (Grim 1993)","done"],
["14:51","Dimitrov dropped: already solved on lean-eval","decision"],
["14:55","Theorem A (product liar) and the hidden-liar theorem checked in Lean","done"],
["14:57","Post draft v3 written (not posted)","done"],
["15:02","TARGETS-2: new shortlist with solved status checked","done"]];
const rmark={done:sq("background: #1b1c20;",12),decision:sq("background: #0072b2;",12)};
const t2=[
["Weyl bound as a corollary of the machine-checked GRH","lean-eval annals_dirichlet_weyl_bound · 1 of 9 unsolved AnnalsChallenge items",35,"30–40%"],
["Improve Dimitrov's constant toward Boyd's conjecture","open maths, not on any benchmark · cheap numerical kill test first",15,"10–20%"],
["Unconditional Ankeny/Bach: deterministic Miller test from GRH","50-year-old conditional result made unconditional",25,"20–30%"]];
const more=[["GRH ⇒ Lindelöf as a stand-alone Lean theorem","50–60%"],["Dobrowolski bound + Tao's entry 40b",""],["Contested constants on Tao's list",""],["Smyth's theorem (already claimed)","70%, low credit"],["Lehmer–paradox dictionary","85%, low credit"],["Draft lean-eval items (e.g. Guth–Katz)","≤10% each"],["FrontierMath-Erdős","5–10% / month"]];
const dirInner=H("DIRECTION · goal, route so far, targets · replaces the P0–P4 spine",esc(R.goal.current),esc("Where it stands: "+R.goal.standing))+
`<div style="padding: 12px 16px; border: 1px dashed #575a63; border-radius: 6px; font-size: 14px; line-height: 20px; color: #575a63">The P0–P4 phase plan is history: the project now runs on ranked leads and outside targets (STRATEGY.md, HANDOFF.md). The old phase view is kept below as the route so far.</div>`+
`<div style="display: flex; flex-direction: column; gap: 8px">${kick("ROUTE SO FAR · 2026-12-08 UTC")}<div style="display: flex; flex-wrap: wrap; gap: 10px 20px; font-size: 13px; color: #575a63">${sw(rmark.done,"done")}${sw(rmark.decision,"decision")}</div><div style="position: relative; display: flex; flex-direction: column"><div style="position: absolute; left: 75px; top: 10px; bottom: 10px; width: 2px; background: #d8d6cf"></div>${route.map(([t,x,k])=>`<div style="display: grid; grid-template-columns: 56px 40px minmax(0, 1fr); align-items: center; min-height: 34px"><span style="font-family: 'IBM Plex Mono', monospace; font-size: 12px; color: #575a63">${t}</span><div style="display: flex; justify-content: center; position: relative"><span style="${rmark[k]}"></span></div><span style="font-size: 15px; line-height: 21px;${k==="decision"?" font-weight: 600;":""}">${esc(x)}</span></div>`).join("")}</div></div>`+
`<div style="display: flex; flex-direction: column; gap: 10px">${kick("OUTSIDE TARGETS · explore/TARGETS-2.md · bar = estimated odds (the scout's opinion)")}${t2.map(([n,s,o,os],i)=>`<div style="display: grid; grid-template-columns: 28px minmax(0, 1fr) 220px; column-gap: 12px; align-items: center; padding: 10px 0; border-bottom: 1px solid #ebe9e3"><span style="font-family: 'IBM Plex Mono', monospace; font-size: 18px; font-weight: 500">${i+1}</span><div style="display: flex; flex-direction: column; gap: 2px; min-width: 0"><span style="font-size: 16px; line-height: 22px; font-weight: 600">${esc(n)}</span><span style="font-size: 13px; line-height: 18px; color: #575a63">${esc(s)}</span></div><div style="display: flex; align-items: center; gap: 8px"><span style="display: block; height: 14px; width: ${o*3}px; background: #0072b2"></span><span style="font-family: 'IBM Plex Mono', monospace; font-size: 12px; color: #575a63">${os}</span></div></div>`).join("")}<div style="display: grid; grid-template-columns: repeat(2, minmax(0, 1fr)); gap: 6px 24px">${more.map(([n,o],i)=>`<div style="display: grid; grid-template-columns: 28px minmax(0, 1fr) auto; column-gap: 8px; align-items: baseline"><span style="font-family: 'IBM Plex Mono', monospace; font-size: 12px; color: #575a63">${i+4}</span><span style="font-size: 14px; line-height: 20px">${esc(n)}</span><span style="font-size: 12px; color: #575a63">${esc(o)}</span></div>`).join("")}</div>
<div style="display: flex; flex-wrap: wrap; gap: 8px 16px; font-size: 13px; line-height: 18px; color: #575a63"><span style="font-weight: 600; color: #1b1c20">Dropped:</span><span>Dimitrov (solved on lean-eval 12 times)</span><span>· Mandelbrot liar as news (prior art; Lean done)</span><span>· MLC, Lehmer itself, easy Erdős/OEIS, Gödel escape</span></div></div>`+
`<div style="display: flex; flex-direction: column; gap: 8px">${kick("NEXT STEPS · HANDOFF.md §3")}<div style="display: grid; grid-template-columns: repeat(2, minmax(0, 1fr)); gap: 8px 28px">${R.nextSteps.slice(0,10).map((n,i)=>`<div style="display: grid; grid-template-columns: 24px minmax(0, 1fr); column-gap: 8px; align-items: baseline"><span style="font-family: 'IBM Plex Mono', monospace; font-size: 13px">${i+1}</span><span style="font-size: 14px; line-height: 20px">${esc(n.text)}</span></div>`).join("")}</div></div>`;
fs.writeFileSync(OUT+"Timeline.dc.html",head("Direction")+root(2000,dirInner)+tail(1200,2000));
// ---------------- RESULTS (Strategy frame)
const groups=[["positive","New in this project (checked)","#0072b2"],["open","Still open","#0072b2"],["restatement","True, but known in other words","#1b1c20"],["negative","Dead ends and no-gos","#1b1c20"]];
const resInner=H("RESULTS · what we know · 23 headline outcomes","Mostly restatements and honest no-gos · a few new, checked pieces","From math/, explore/, review/ and dimitrov/ (see sources). New pieces are new to this project; prior-art checks found most of them known in other words.")+
`<div style="display: flex; flex-wrap: wrap; gap: 10px 20px; font-size: 13px; color: #575a63">${sw(K.positive,"new to the project")}${sw(K.open,"open")}${sw(K.restatement,"restatement")}${sw(K.negative,"no-go / dead end")}</div>`+
groups.map(([k,t])=>{const it=R.results.filter(r=>r.kind===k);return `<div style="display: flex; flex-direction: column; gap: 6px">${kick(esc(t.toUpperCase())+" · "+it.length)}${it.map(r=>`<div style="display: grid; grid-template-columns: 22px 260px minmax(0, 1fr) 200px; column-gap: 12px; align-items: center; min-height: 40px; padding: 4px 0; border-bottom: 1px solid #ebe9e3"><span style="${K[k]}"></span><span style="font-size: 14px; line-height: 19px; font-weight: 600">${esc(r.title)}</span><span style="font-size: 14px; line-height: 20px">${esc(r.verdict)}</span>${mono(r.source)}</div>`).join("")}</div>`;}).join("");
fs.writeFileSync(OUT+"Strategy.dc.html",head("Results")+root(1700,resInner)+tail(1200,1700));
// ---------------- NEEDS YOU
const nyInner=`<div style="display: flex; flex-direction: column; gap: 6px"><span style="font-size: 12px; line-height: 16px; font-weight: 700; letter-spacing: 0.08em; color: #ffffff">NEEDS YOU · ${R.needsUser.length} open items</span><h1 style="margin: 0; font-size: 28px; line-height: 34px; font-weight: 700; color: #ffffff">Your call on these</h1></div>
<div style="display: flex; flex-direction: column; gap: 8px">${R.needsUser.map((n,i)=>`<div style="display: grid; grid-template-columns: 24px minmax(0, 1fr); column-gap: 8px; align-items: baseline; padding: 8px 10px; background: #ffffff; border-radius: 2px"><span style="font-family: 'IBM Plex Mono', monospace; font-size: 13px; font-weight: 600">${i+1}</span><div style="display: flex; flex-direction: column; gap: 2px"><span style="font-size: 14px; line-height: 20px; font-weight: 500">${esc(n.text)}</span>${mono(n.source)}</div></div>`).join("")}</div>`;
fs.writeFileSync(OUT+"NeedsYou.dc.html",head("Needs you")+root(1080,nyInner,"#c45a0c","28px 28px").replace("gap: 28px","gap: 16px")+tail(560,1080));
// ---------------- LEAN
const L=R.lean;
const fileRows=L.files.map(f=>{const th=f.items.filter(i=>i.kind!=="def").length,df=f.items.filter(i=>i.kind==="def").length;return `<div style="display: grid; grid-template-columns: 22px minmax(0, 1fr) 140px; column-gap: 12px; align-items: center; min-height: 36px; border-bottom: 1px solid #ebe9e3"><span style="${f.compiles?sq("background: #1b1c20;"):sq("border: 2px solid #c4c2bb;")}"></span><span style="font-family: 'IBM Plex Mono', monospace; font-size: 13px; line-height: 18px">${esc(f.file.replace("lean/",""))}</span><div style="display: flex; align-items: center; gap: 3px">${Array.from({length:Math.max(th,0)},()=>`<span style="width: 5px; height: 14px; background: #0072b2"></span>`).join("")}${Array.from({length:df},()=>`<span style="width: 5px; height: 14px; background: #c4c2bb"></span>`).join("")}</div></div>`;}).join("");
const TS={done:sq("background: #1b1c20;",12),"in progress":sq("background: #0072b2;",12),planned:sq("border: 2px solid #c4c2bb;",12)};
const code=`-- lean/GodelMonodromy/ProductLiar.lean · one revision step: f p x = 1 - p * x ^ 2
theorem conj (p x : ℝ) : -p * f p x = (-p * x) ^ 2 + (-p)

theorem below_threshold {p x₀ : ℝ} (hp0 : 0 ≤ p) (hp : p ≤ 3/4) (hx : x₀ ∈ Icc (0:ℝ) 1) :
    ∃ L ∈ Icc (0:ℝ) 1, Tendsto (ev p x₀) atTop (𝓝 L) ∧ f p L = L

theorem above_threshold {p x₀ : ℝ} (hp : 3/4 < p) (hp1 : p ≤ 1) (hx : x₀ ∈ Icc (0:ℝ) 1)
    (hx₀ : A p x₀ ≠ 0) :
    ∃ L ∈ Icc (0:ℝ) 1, Tendsto (ev p x₀) atTop (𝓝 L) ∧ B p L = 0 ∧ A p L ≠ 0 ∧ f p L ≠ L ∧
      f p (f p L) = L

theorem classical_liar_low {x₀ : ℝ} (hx : x₀ ∈ Icc (0:ℝ) 1) (hlow : x₀ ^ 2 + x₀ < 1) :
    Tendsto (ev 1 x₀) atTop (𝓝 0) ∧ Tendsto (f 1 ∘ ev 1 x₀) atTop (𝓝 1)

-- lean/GodelMonodromy/LehmerParadox.lean · the hidden liar
theorem no_odd_period (K : Matrix (Fin n) (Fin n) ℤ) (c : Fin n → G) (y : Fin n → ℤ)
    (hy : ∀ j, ∑ i, y i * K i j = y j) (hne : comb y c ≠ 0) (h2 : 2 • comb y c = 0)
    (x : Fin n → G) (p : ℕ) (hp : Odd p) : (rev K c)^[p] x ≠ x

theorem lehmer_identity :
    lehmer = (X + 1) * (X ^ 3 - 1) * (X ^ 6 - 1) - X ^ 5`;
const leanInner=H("TECHNICAL · Lean code and tooling","3 proof files compile · 30 theorems · headline: the liar inside the Mandelbrot family","From lean/README.md, lean/STATEMENTS.md, explore/MANDELBROT-LIAR.md, explore/LEHMER-PARADOX.md, tooling/ADOPTION.md. Statements are shown as written; proofs omitted.")+
`<div style="display: flex; flex-direction: column; gap: 8px">${kick("FILES · bar ticks = theorems (blue) and definitions (grey)")}${fileRows}<span style="font-size: 13px; line-height: 18px; color: #575a63">LehmerParadox.lean compiles on its own (lake env lean) but is not yet imported, so lake build skips it. RUNLOG.md, cited for comparator runs, does not exist yet. Axioms clean (3 standard) per README for the starter.</span></div>`+
`<div style="display: flex; flex-direction: column; gap: 8px">${kick("HEADLINE STATEMENTS · as in the files")}<pre style="margin: 0; padding: 18px 22px; background: #ffffff; border: 1px solid #d8d6cf; border-radius: 6px; font-family: 'IBM Plex Mono', monospace; font-size: 13px; line-height: 20px; white-space: pre-wrap; overflow-wrap: anywhere">${esc(code)}</pre><span style="font-size: 13px; line-height: 18px; color: #575a63">In words: below p = 3/4 the doubled liar settles on one value; above it, it ends on a genuine 2-cycle; at p = 1 it becomes the classical true/false oscillation. Every affine paradox hides a liar, so it has no odd revision cycle.</span></div>`+
`<div style="display: flex; flex-direction: column; gap: 8px">${kick("TOOLING UPGRADE · tooling/ADOPTION.md")}<div style="display: flex; flex-wrap: wrap; gap: 10px 20px; font-size: 13px; color: #575a63">${sw(TS.done,"done")}${sw(TS["in progress"],"in progress")}${sw(TS.planned,"planned / needs your OK")}</div>${L.tooling.map(t=>`<div style="display: grid; grid-template-columns: 22px minmax(0, 1fr); column-gap: 10px; align-items: center; min-height: 30px"><span style="${TS[t.status]}"></span><span style="font-size: 14px; line-height: 20px">${esc(t.text)}</span></div>`).join("")}</div>`;
fs.writeFileSync(OUT+"Lean.dc.html",head("Lean and tooling")+root(1900,leanInner)+tail(1200,1900));
// ---------------- DECISIONS
const decInner=H("TEAM AND PROCESS · DECISIONS",`${R.decisions.length} decisions so far`,"Oldest first · PLAN.md §5, STRATEGY.md, dimitrov/STATUS.md, post/ and the conversation")+`<div style="display: flex; flex-direction: column">${R.decisions.map(d=>`<div style="display: grid; grid-template-columns: 150px minmax(0, 1fr); column-gap: 12px; align-items: baseline; padding: 8px 0; border-bottom: 1px solid #ebe9e3"><span style="font-family: 'IBM Plex Mono', monospace; font-size: 12px; line-height: 16px; color: #575a63">${esc(d.when.replace("2026-12-08",""))||"12-08"}</span><span style="font-size: 14px; line-height: 20px">${esc(d.text)}</span></div>`).join("")}</div>`;
fs.writeFileSync(OUT+"Decisions.dc.html",head("Decisions")+root(1000,decInner)+tail(800,1000));
// ---------------- AUDIT & COST
const vmark=v=>/^Not/.test(v)?sq("background: #d55e00;",12):/^Partly/.test(v)?sq("background: linear-gradient(90deg, #1b1c20 50%, #fbfaf7 50%); border: 2px solid #1b1c20;",12):sq("border: 2px solid #c4c2bb;",12);
const costN=R.cost.numbers.filter(n=>/^(Opus|Fable|Sonnet|Haiku)/.test(n.label));
const maxC=Math.max(...costN.map(n=>parseFloat(n.value.replace(/[^0-9.\-]/g,"").split("-")[1]||n.value.replace(/[^0-9.]/g,""))));
const acInner=H("TEAM AND PROCESS · ADVICE AUDIT AND COST","41 pieces of your advice: 17 followed · 18 partly · 3 not · 3 unclear","audit/ADVICE-AUDIT-1.md (written 14:42 UTC, before the board caught up) · cost/README.md")+
`<div style="display: flex; align-items: center; gap: 2px; height: 22px">${[[17,"#1b1c20"],[18,"#575a63"],[3,"#d55e00"],[3,"#c4c2bb"]].map(([n,c])=>`<span style="height: 22px; width: ${n*24}px; background: ${c}"></span>`).join("")}</div><div style="display: flex; flex-wrap: wrap; gap: 8px 18px; font-size: 13px; color: #575a63">${sw("width: 14px; height: 14px; background: #1b1c20;","followed 17")}${sw("width: 14px; height: 14px; background: #575a63;","partly 18")}${sw("width: 14px; height: 14px; background: #d55e00;","not 3")}${sw("width: 14px; height: 14px; background: #c4c2bb;","can't tell 3")}</div>`+
`<div style="display: flex; flex-direction: column; gap: 6px">${kick("NOT OR PARTLY FOLLOWED")}${R.audit.items.map(a=>`<div style="display: grid; grid-template-columns: 22px minmax(0, 1fr) 260px; column-gap: 10px; align-items: center; min-height: 34px; border-bottom: 1px solid #ebe9e3"><span style="${vmark(a.verdict)}"></span><span style="font-size: 14px; line-height: 20px">${esc(a.text)}</span><span style="font-size: 12px; line-height: 16px; color: #575a63">${esc(a.verdict)}</span></div>`).join("")}<span style="font-size: 13px; line-height: 18px; color: #575a63">Board items #39–#41 (full findings list, condensed archive, Bertin encoding) were queued at audit time and are now on this board.</span></div>`+
`<div style="display: flex; flex-direction: column; gap: 8px">${kick("COST · API list-price equivalent, not a bill · snapshot ~14:55 UTC, 57 session logs")}${costN.map(n=>{const hi=parseFloat((n.value.match(/[\d.]+/g)||["0"]).pop());return `<div style="display: grid; grid-template-columns: 110px minmax(0, 1fr) 160px; column-gap: 12px; align-items: center; min-height: 30px"><span style="font-size: 14px; line-height: 20px${/Fable/.test(n.label)?"; font-weight: 600":""}">${esc(n.label)}</span><span style="display: block; height: 14px; width: ${Math.max(3,Math.round(hi/maxC*520))}px; background: ${/Fable/.test(n.label)?"#e69f00":"#575a63"};${/Fable/.test(n.label)?" box-shadow: 0 0 0 2px #1b1c20;":""}"></span><span style="font-family: 'IBM Plex Mono', monospace; font-size: 12px">${esc(n.value)}</span></div>`;}).join("")}<span style="font-size: 14px; line-height: 20px; font-weight: 600">${esc("Total "+(R.cost.numbers.find(n=>n.label==="Total")||{value:"?"}).value)}</span><span style="font-size: 12px; line-height: 16px; color: #575a63">Fable ran one session (O-4) and costs about a quarter of the total.</span></div>`;
fs.writeFileSync(OUT+"AuditCost.dc.html",head("Advice audit and cost")+root(1300,acInner)+tail(1200,1300));
// ---------------- KNOWLEDGE: exploration record
const tg={"Dropped":"#d55e00","Rejected":"#c4c2bb","Rejected for now":"#c4c2bb","Rejected as news":"#c4c2bb","Low credit":"#c4c2bb","Done in Lean":"#1b1c20","Partly done":"#575a63"};
const exInner=H("KNOWLEDGE ARCHIVE · EXPLORATION RECORD","From the Mandelbrot liar to outside targets","explore/EXPLORE-1.md, PRIOR-ART-1.md, MANDELBROT-LIAR.md, LEHMER-PARADOX.md, TARGETS-1.md, TARGETS-2.md, dimitrov/STATUS.md · condensed")+
`<div style="display: flex; flex-direction: column; gap: 6px">${kick("EXPLORATION RESULTS")}${R.results.filter(r=>/explore|dimitrov|O4/.test(r.source)).map(r=>`<div style="display: grid; grid-template-columns: 22px 260px minmax(0, 1fr) 200px; column-gap: 12px; align-items: center; min-height: 40px; border-bottom: 1px solid #ebe9e3"><span style="${K[r.kind]}"></span><span style="font-size: 14px; line-height: 19px; font-weight: 600">${esc(r.title)}</span><span style="font-size: 14px; line-height: 20px">${esc(r.verdict)}</span>${mono(r.source)}</div>`).join("")}</div>`+
`<div style="display: flex; flex-direction: column; gap: 6px">${kick("TARGETS-1 · 16 candidates (superseded by TARGETS-2)")}${R.targets.map(t=>`<div style="display: grid; grid-template-columns: 22px 300px 150px minmax(0, 1fr); column-gap: 12px; align-items: center; min-height: 34px; border-bottom: 1px solid #ebe9e3"><span style="${sq("background: "+(tg[t.status]||"#a9cde6")+";",12)}"></span><span style="font-size: 14px; line-height: 19px">${esc(t.name)}</span><span style="font-size: 12px; line-height: 16px; font-weight: 600">${esc(t.status)}</span><span style="font-size: 13px; line-height: 18px; color: #575a63">${esc(t.note)}</span></div>`).join("")}</div>`;
fs.writeFileSync(OUT+"KnowExplore.dc.html",head("Exploration record")+root(1700,exInner)+tail(1200,1700));
console.log("ok");
