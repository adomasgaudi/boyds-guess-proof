const fs=require("fs");
const OUT="C:/Users/fresh prince/AppData/Local/Temp/claude/s/424676740019/scratchpad/board/project/";
const A=JSON.parse(fs.readFileSync("C:/Users/fresh prince/AppData/Local/Temp/claude/s/424676740019/scratchpad/archive.json","utf8"));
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
const root=(h,inner)=>`<div style="width: 100%; min-height: ${h}px; box-sizing: border-box; padding: 40px 48px; background: #fbfaf7; font-family: Inter, 'Helvetica Neue', system-ui, sans-serif; color: #1b1c20; display: flex; flex-direction: column; gap: 32px">
${inner}
</div>
`;
const kick=t=>`<span style="font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: #575a63">${t}</span>`;
const H=(k,t,s)=>`<div style="display: flex; flex-direction: column; gap: 6px">${kick(k)}<h1 style="margin: 0; font-size: 26px; line-height: 32px; font-weight: 600">${t}</h1>${s?`<p style="margin: 0; font-size: 14px; line-height: 20px; color: #575a63">${s}</p>`:""}</div>`;
const sw=(st,txt)=>`<span style="display: flex; align-items: center; gap: 6px"><span style="${st}"></span>${txt}</span>`;
// status shape
const ST={proved:"display: block; width: 14px; height: 14px; background: #1b1c20;",sketch:"display: block; width: 14px; height: 14px; box-sizing: border-box; background: linear-gradient(90deg, #1b1c20 50%, #fbfaf7 50%); border: 2px solid #1b1c20;",conjecture:"display: block; width: 14px; height: 14px; box-sizing: border-box; border: 2px solid #1b1c20; border-radius: 50%;",refuted:"display: block; width: 14px; height: 14px; background: #d55e00;",cited:"display: block; width: 14px; height: 14px; box-sizing: border-box; border: 2px solid #575a63;"};
const RV={substantive:["substantive","#1b1c20","#ffffff"],restatement:["restatement","#c4c2bb","#1b1c20"],trivial:["trivial","#ebe9e3","#575a63"],"mis-specified":["mis-specified","#fbfaf7","#c45a0c"],unknown:["not reviewed","transparent","#575a63"]};
// ---------- Math record
const o4=[
{id:"O4 Thm 2",text:"Every sup-continuous symmetric circle quantifier has winding 0 and lifts to a real-valued function.",status:"proved",track:"truth",reviewVerdict:"unknown",source:"math/O4.md"},
{id:"O4 Thm 4",text:"With the two quantifier axioms it is exactly Kleene/Łukasiewicz sup on one arc.",status:"proved",track:"truth",reviewVerdict:"unknown",source:"math/O4.md"},
{id:"O4 Thm 5",text:"ω-models exist for every nonexpansive quantifier.",status:"proved",track:"truth",reviewVerdict:"unknown",source:"math/O4.md"},
{id:"O4 Thm 6",text:"Expanding quantifiers fail by the HPS/Restall mechanism.",status:"proved",track:"truth",reviewVerdict:"unknown",source:"math/O4.md"}];
const M=A.math.concat(o4);
const groups={};for(const m of M){const f=m.source.split(" ")[0];(groups[f]=groups[f]||[]).push(m);}
const row=m=>{const r=RV[m.reviewVerdict]||RV.unknown;return `<div style="display: grid; grid-template-columns: 22px 104px minmax(0, 1fr) 96px 110px; column-gap: 10px; align-items: center; min-height: 38px; padding: 4px 0; border-bottom: 1px solid #ebe9e3">
<span style="${ST[m.status]||ST.cited}"></span>
<span style="font-family: 'IBM Plex Mono', monospace; font-size: 12px; line-height: 16px; color: #575a63">${esc(m.id)}</span>
<span style="font-size: 14px; line-height: 20px${m.status==="refuted"?"; text-decoration: line-through; color: #575a63":""}">${esc(m.text)}</span>
<span style="font-size: 12px; line-height: 16px; color: #575a63">${esc(m.track)}</span>
<span style="justify-self: start; font-size: 11px; line-height: 15px; padding: 1px 6px; border-radius: 2px; background: ${r[1]}; color: ${r[2]};${m.reviewVerdict==="mis-specified"?" border: 1px solid #c45a0c;":""}">${r[0]}</span>
</div>`;};
const cnt=k=>M.filter(m=>m.status===k).length;
const mathInner=H("KNOWLEDGE ARCHIVE · MATH RECORD · condensed, every numbered result",`${M.length} results on paper · ${cnt("proved")} proved · ${cnt("refuted")} refuted · ${cnt("conjecture")} open conjectures`,"One line per result, condensed from the files (not verbatim). Review verdicts are from review/REVIEW-1-lit-core.md where it rated the result.")+
`<div style="display: flex; flex-wrap: wrap; gap: 10px 20px; font-size: 13px; line-height: 18px; color: #575a63">${sw(ST.proved,"proved")}${sw(ST.cited,"cited")}${sw(ST.conjecture,"conjecture")}${sw(ST.refuted,"refuted")}<span>· tag = review verdict:</span>${Object.values(RV).map(r=>`<span style="font-size: 11px; padding: 1px 6px; border-radius: 2px; background: ${r[1]}; color: ${r[2]};${r[0]==="mis-specified"?" border: 1px solid #c45a0c;":""}${r[0]==="not reviewed"?" border: 1px dashed #c4c2bb;":""}">${r[0]}</span>`).join("")}</div>`+
Object.entries(groups).map(([f,ms])=>`<div style="display: flex; flex-direction: column; gap: 6px">${kick(esc(f)+" · "+ms.length)}<div style="display: flex; flex-direction: column">${ms.map(row).join("\n")}</div></div>`).join("\n")+
`<div style="padding: 16px 20px; border: 2px solid #1b1c20; border-radius: 6px; display: flex; flex-direction: column; gap: 6px">${kick("O-4 · ONE ATTEMPT ON FABLE · math/O4.md")}<span style="font-size: 17px; line-height: 24px; font-weight: 600">Closed negatively: no circle-specific quantifier exists.</span><span style="font-size: 14px; line-height: 20px; color: #575a63">Conj 4.3 holds in a corrected, sharper form. One residual unknown (U-1). New to this project, not a positive theorem about truth.</span></div>`+
`<div style="display: flex; flex-direction: column; gap: 6px">${kick("STILL OPEN · "+A.openProblems.length)}${A.openProblems.map(p=>`<div style="display: grid; grid-template-columns: 22px 150px minmax(0, 1fr) 230px; column-gap: 10px; align-items: center; min-height: 36px; border-bottom: 1px solid #ebe9e3"><span style="display: block; width: 12px; height: 12px; border-radius: 50%; background: #0072b2"></span><span style="font-family: 'IBM Plex Mono', monospace; font-size: 12px; color: #575a63">${esc(p.id)}</span><span style="font-size: 14px; line-height: 20px">${esc(p.text)}</span><span style="font-family: 'IBM Plex Mono', monospace; font-size: 11px; line-height: 15px; color: #575a63">${esc(p.source)}</span></div>`).join("\n")}</div>`;
const mathH=40+110+50+Object.keys(groups).length*40+M.length*44+130+40+A.openProblems.length*40+80;
fs.writeFileSync(OUT+"KnowMath.dc.html",head("Math record")+root(mathH,mathInner)+tail(1200,mathH));
// ---------- Literature + explorations
const qv={answered:["#1b1c20",3],partly:["#575a63",2],open:["#c4c2bb",1]};
const litInner=H("KNOWLEDGE ARCHIVE · LITERATURE · lit/LITMAP.md (71+ works)","No paper does circle-valued truth · every ingredient exists separately","")+
`<div style="display: flex; flex-direction: column; gap: 8px">${kick("THE FOUR PROPOSAL QUESTIONS · bar = how far the literature already answers it")}${A.lit.verdicts.map(v=>`<div style="display: grid; grid-template-columns: 40px 150px minmax(0, 1fr); column-gap: 12px; align-items: center; min-height: 44px; border-bottom: 1px solid #ebe9e3"><span style="font-family: 'IBM Plex Mono', monospace; font-size: 14px; font-weight: 500">${v.q}</span><div style="display: flex; gap: 4px; align-items: center">${[1,2,3].map(i=>`<span style="width: 28px; height: 12px; background: ${i<=qv[v.verdict][1]?qv[v.verdict][0]:"#ebe9e3"}"></span>`).join("")}<span style="font-size: 12px; color: #575a63; margin-left: 6px">${v.verdict}</span></div><span style="font-size: 14px; line-height: 20px">${esc(v.text)}</span></div>`).join("")}</div>`+
`<div style="display: flex; flex-direction: column; gap: 8px">${kick("PRIOR-WORK CLUSTERS")}<div style="display: grid; grid-template-columns: repeat(2, minmax(0, 1fr)); gap: 12px 24px">${A.lit.clusters.map(c=>`<div style="display: flex; flex-direction: column; gap: 2px; padding: 10px 12px; border: 1px solid #d8d6cf; border-radius: 6px"><span style="font-size: 14px; line-height: 19px; font-weight: 600">${esc(c.name)} <span style="font-family: 'IBM Plex Mono', monospace; font-size: 11px; font-weight: 400; color: #575a63">${esc(c.rows)}</span></span><span style="font-size: 13px; line-height: 18px; color: #575a63">${esc(c.relation)}</span></div>`).join("")}</div></div>`+
`<div style="display: flex; flex-direction: column; gap: 8px">${kick("TOP 5 MUST-READS")}${A.lit.mustReads.map((m,i)=>`<div style="display: grid; grid-template-columns: 28px minmax(0, 360px) minmax(0, 1fr); column-gap: 12px; align-items: baseline; min-height: 32px"><span style="font-family: 'IBM Plex Mono', monospace; font-size: 14px">${i+1}</span><span style="font-size: 14px; line-height: 20px; font-weight: 600">${esc(m.work)}</span><span style="font-size: 13px; line-height: 18px; color: #575a63">${esc(m.why)}</span></div>`).join("")}</div>`+
`<div style="display: flex; flex-direction: column; gap: 8px">${kick("NUMERICAL EXPLORATIONS · explore/*.js")}${A.explore.map(e=>`<div style="display: grid; grid-template-columns: 180px minmax(0, 1fr) minmax(0, 1fr); column-gap: 12px; align-items: start; padding: 8px 0; border-bottom: 1px solid #ebe9e3"><span style="font-family: 'IBM Plex Mono', monospace; font-size: 12px; line-height: 16px">${esc(e.file)}</span><span style="font-size: 14px; line-height: 20px">${esc(e.what)}</span><span style="font-size: 13px; line-height: 18px; color: #575a63">${esc(e.result)}</span></div>`).join("")}</div>`;
const litH=40+90+40+4*46+40+5*70+40+5*36+40+5*64+80;
fs.writeFileSync(OUT+"KnowLit.dc.html",head("Literature and explorations")+root(litH,litInner)+tail(1200,litH));
// ---------- Review, rethink, ledger, methods
const sev={fatal:"display: block; width: 18px; height: 18px; background: #d55e00;",serious:"display: block; width: 12px; height: 12px; background: #1b1c20;"};
const revInner=H("KNOWLEDGE ARCHIVE · CRITIQUE AND ASSUMPTIONS","Review: 1 fatal · 7 serious · 15 minor · most theorems are restatements","review/REVIEW-1-lit-core.md · rethink/RETHINK-1.md · ledger/LEDGER.md")+
`<div style="display: flex; flex-direction: column; gap: 8px">${kick("REVIEW-1 · square size = severity")}${A.review.findings.map(f=>`<div style="display: grid; grid-template-columns: 28px 40px minmax(0, 1fr); column-gap: 10px; align-items: center; min-height: 38px; border-bottom: 1px solid #ebe9e3"><div style="display: flex; justify-content: center"><span style="${sev[f.severity]}"></span></div><span style="font-family: 'IBM Plex Mono', monospace; font-size: 12px; color: #575a63">${f.id}</span><span style="font-size: 14px; line-height: 20px${f.severity==="fatal"?"; font-weight: 600":""}">${esc(f.text)}</span></div>`).join("")}</div>`+
`<div style="display: flex; flex-direction: column; gap: 8px">${kick("RETHINK-1 · 8 proposals")}<span style="font-size: 14px; line-height: 20px; color: #575a63">${esc(A.rethink.verdict)}</span>${A.rethink.proposals.map(p=>`<div style="display: grid; grid-template-columns: 28px minmax(0, 1fr); column-gap: 10px; align-items: baseline; min-height: 30px"><span style="font-family: 'IBM Plex Mono', monospace; font-size: 14px">${p.n}</span><span style="font-size: 14px; line-height: 20px">${esc(p.text)}</span></div>`).join("")}</div>`+
`<div style="display: flex; flex-direction: column; gap: 8px">${kick("ASSUMPTION LEDGER · "+A.ledger.rows+" rows by kind · bar = count")}${A.ledger.byKind.map(k=>`<div style="display: grid; grid-template-columns: 220px minmax(0, 1fr); column-gap: 12px; align-items: center; min-height: 26px"><span style="font-size: 13px; line-height: 18px">${esc(k.kind)}</span><div style="display: flex; align-items: center; gap: 8px"><span style="display: block; height: 12px; width: ${k.count*24}px; background: #575a63"></span><span style="font-family: 'IBM Plex Mono', monospace; font-size: 12px; color: #575a63">${k.count}</span></div></div>`).join("")}</div>`+
`<div style="display: flex; flex-direction: column; gap: 8px">${kick("MOST LOAD-BEARING ASSUMPTIONS")}${A.ledger.loadBearing.map(l=>`<div style="display: grid; grid-template-columns: 48px minmax(0, 1fr); column-gap: 10px; align-items: baseline; min-height: 30px"><span style="font-family: 'IBM Plex Mono', monospace; font-size: 13px; font-weight: 500">${l.id}</span><span style="font-size: 14px; line-height: 20px">${esc(l.text)}</span></div>`).join("")}</div>`+
`<div style="display: flex; flex-direction: column; gap: 8px">${kick("METHODS LEARNED · from the video and the research report")}${A.methods.map((m,i)=>`<div style="display: grid; grid-template-columns: 28px minmax(0, 1fr) 240px; column-gap: 10px; align-items: baseline; min-height: 30px"><span style="font-family: 'IBM Plex Mono', monospace; font-size: 14px">${i+1}</span><span style="font-size: 14px; line-height: 20px">${esc(m.text)}</span><span style="font-family: 'IBM Plex Mono', monospace; font-size: 11px; line-height: 15px; color: #575a63">${esc(m.source)}</span></div>`).join("")}</div>`;
const revH=40+100+40+8*40+40+60+8*34+40+8*28+40+6*32+40+8*36+100;
fs.writeFileSync(OUT+"KnowCritique.dc.html",head("Critique and assumptions")+root(revH,revInner)+tail(1200,revH));
console.log("heights",mathH,litH,revH, "math items",M.length);
