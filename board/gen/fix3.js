const fs=require("fs");const P="C:/Users/fresh prince/AppData/Local/Temp/claude/s/424676740019/scratchpad/board/project/";
const now=new Date(Date.now()+2*3600e3).toISOString().slice(11,16);
const esc=s=>String(s).replace(/&/g,"&amp;").replace(/</g,"&lt;").replace(/>/g,"&gt;");
const stamp=src=>`<!--stamp--><div style="font-size: 12px; line-height: 16px; color: #575a63; border-bottom: 1px solid #ebe9e3; padding-bottom: 8px">Updated ${now} Vilnius time, 8 Dec · from <span style="font-family: 'IBM Plex Mono', monospace">${src}</span></div><!--/stamp-->`;
// ---- Main-wgaa: live status
let M=fs.readFileSync(P+"Main-wgaa.dc.html","utf8");
const ws=`const ws = [
['A', 'Literature map', 'done', 'Opus', 'lit/LITMAP.md', 'No prior S¹-valued truth; citations checked'],
['B', 'Lean setup', 'done', 'Opus', 'lean/README.md', 'Done: 3 files compile, comparator 13/13'],
['C', 'Circle semantics', 'idle', 'none', 'lean/GodelMonodromy/', 'Replaced by ProductLiar and LehmerParadox'],
['D', 'Lawvere fixed point', 'done', 'Opus', 'math/LAWVERE.md', 'On paper: applies on S¹; Lean not started'],
['E', 'Gödel bridge', 'idle', 'none', 'math/CORE.md §6', 'Closed: provability answered, no escape'],
['F', 'Assumption ledger', 'done', 'Sonnet', 'ledger/LEDGER.md', '40 rows'],
['G', 'Adversarial review', 'done', 'Opus', 'review/REVIEW-1-*.md', '1 fatal · 7 serious · 15 minor; all reconciled'],
['H', 'Core math', 'done', 'Opus', 'math/CORE.md', 'P1 final: intended system trivial; restatements'],
['V', 'Video insights', 'done', 'Opus', 'insights/VIDEO-vthcxnTMSe4.md', 'Statement author ≠ prover · 2nd-kernel recheck']
];`;
M=M.replace(/const ws = \[[\s\S]*?\n\];/,ws);
M=M.replace(/<h1 style="margin: 0; font-size: 22px; line-height: 28px; font-weight: 600">[^<]*<\/h1>/,`<h1 style="margin: 0; font-size: 22px; line-height: 28px; font-weight: 600">Original workstreams A–H: 7 done · 2 closed or replaced</h1>`);
M=M.replace("Position = state · Phase P0 · 2026-12-08","Position = state · the project now runs on leads and targets (see Direction)");
M=M.replace(/<!--stamp-->[\s\S]*?<!--\/stamp-->/,stamp("lean/README.md, math/*.md, review/, ledger/LEDGER.md, HANDOFF.md"));
fs.writeFileSync(P+"Main-wgaa.dc.html",M);
// ---- Decisions
const D=[
["15:47","D1–D7: all recommended options (install Lean; continue as formalization; truth and provability separate; substructural first; compare S¹, [0,1], ℤ/2; review each phase; Markdown + Lean)","you, conversation"],
["16:01","Ask before any use of Fable","you, conversation"],
["16:04","Keep the Gödel board as its own artifact","you, conversation"],
["16:06","Sonnet only for dumb, repetitive tasks; Opus otherwise","you, conversation"],
["16:12","Don't over-specify when you don't know","you, conversation"],
["16:16","Use up to 10 agents, but only on tasks that are ready","you, conversation"],
["16:23","Close the provability track: answered, no escape (CORE Thm 6.1)","you, conversation; PLAN.md §5"],
["16:23","Start the write-up now","you, conversation; PLAN.md §5"],
["16:23","O-4 gets one attempt, on Fable","you, conversation; PLAN.md §5"],
["16:23","The board stays live and updates on every change","you, conversation"],
["16:32","Explore, don't prove: goals keep updating","you, conversation; STRATEGY.md"],
["16:39","Goal: something worth mathematicians' attention, for a LinkedIn post","you, conversation"],
["16:41","…something Alpöge would conceivably do, not Riemann-level","you, conversation"],
["16:51","Drop Dimitrov as the headline target: already solved on lean-eval","dimitrov/STATUS.md (file time)"],
["16:53","Adopt the frontier Lean tooling (Challenge files, comparator, statement graph)","orchestrator brief; tooling/ADOPTION.md"],
["16:57","Post subject: the liar at the centre of the Mandelbrot period-2 bulb (not posted)","post/POST-DRAFT-1.md (file time)"],
["16:59","Lean layout: definitions, frozen Challenge statements and proofs kept apart","lean/GUIDE.md (file time)"]];
let Dc=fs.readFileSync(P+"Decisions-g1vp.dc.html","utf8");
const rows=D.map(([t,x,s])=>`<div style="display: grid; grid-template-columns: 56px minmax(0, 1fr) 190px; column-gap: 12px; align-items: baseline; padding: 8px 0; border-bottom: 1px solid #ebe9e3"><span style="font-family: 'IBM Plex Mono', monospace; font-size: 13px; line-height: 18px">${t}</span><span style="font-size: 14px; line-height: 20px">${esc(x)}</span><span style="font-size: 12px; line-height: 16px; color: #575a63">${esc(s)}</span></div>`).join("");
Dc=Dc.replace(/<div style="display: flex; flex-direction: column; gap: 6px"><span style="font-size: 12px[\s\S]*<\/div>\n<\/div>\n<\/x-dc>/,`<div style="display: flex; flex-direction: column; gap: 6px"><span style="font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: #575a63">TEAM AND PROCESS · DECISIONS · all times Vilnius (UTC+2), 8 Dec</span><h1 style="margin: 0; font-size: 26px; line-height: 32px; font-weight: 600">${D.length} decisions so far</h1><p style="margin: 0; font-size: 14px; line-height: 20px; color: #575a63">Times are when you said it in the conversation (log in UTC, converted), or when the deciding file was written.</p></div><div style="display: flex; flex-direction: column">${rows}</div>
</div>
</x-dc>`);
Dc=Dc.replace(/<!--stamp-->[\s\S]*?<!--\/stamp-->/,stamp("orchestrator conversation log, PLAN.md §5, STRATEGY.md, dimitrov/STATUS.md, post/, lean/GUIDE.md"));
Dc=Dc.replace(/min-height: \d+px; box-sizing/,"min-height: 1000px; box-sizing");
fs.writeFileSync(P+"Decisions-g1vp.dc.html",Dc);
// ---- AuditCost: replace cost section
let A=fs.readFileSync(P+"AuditCost.dc.html","utf8");
const tok=[["Opus 5.5",1497867,224.6,"#0072b2"],["Fable 5.2",228497,62.8,"#e69f00"],["Haiku 5.5",161350,3.5,"#575a63"],["Sonnet 5.5",19179,1.8,"#009e73"]];
const maxO=1497867;
const cost=`<div style="display: flex; flex-direction: column; gap: 12px">
<span style="font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: #575a63">COST ON OUR €200/MONTH PLAN · cost/SUBSCRIPTION.md · snapshot about 17:10 Vilnius</span>
<div style="display: flex; flex-direction: column; gap: 6px">
<span style="font-size: 20px; line-height: 26px; font-weight: 600">This project used about 5% of one weekly window (≈ €2.30–2.50)</span>
<div style="position: relative; height: 26px; width: 100%; max-width: 900px; background: #ebe9e3">
<span style="position: absolute; left: 0; top: 0; height: 26px; width: 12%; background: #a9cde6"></span>
<span style="position: absolute; left: 0; top: 0; height: 26px; width: 5.2%; background: #0b4a86"></span>
</div>
<div style="display: flex; flex-wrap: wrap; gap: 8px 20px; font-size: 13px; line-height: 18px; color: #575a63">
<span style="display: flex; align-items: center; gap: 6px"><span style="width: 14px; height: 14px; background: #0b4a86"></span>this project ≈ 5.0–5.4%</span>
<span style="display: flex; align-items: center; gap: 6px"><span style="width: 14px; height: 14px; background: #a9cde6"></span>whole account this week 12%</span>
<span>Fable limit 7% · 5-hour limit 30% · week resets 12 Dec 06:59 · no extra usage charged</span>
</div>
</div>
<span style="font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: #575a63; margin-top: 8px">TOKENS BY MODEL · bar = output tokens</span>
${tok.map(([m,o,all,c])=>`<div style="display: grid; grid-template-columns: 110px minmax(0, 1fr) 120px 150px; column-gap: 12px; align-items: center; min-height: 30px"><span style="font-size: 14px; line-height: 20px${m.startsWith("Fable")?"; font-weight: 600":""}">${m}</span><span style="display: block; height: 14px; width: ${Math.max(3,Math.round(o/maxO*520))}px; background: ${c};${m.startsWith("Fable")?" box-shadow: 0 0 0 2px #1b1c20;":""}"></span><span style="font-family: 'IBM Plex Mono', monospace; font-size: 12px">${o.toLocaleString("en-US")} out</span><span style="font-family: 'IBM Plex Mono', monospace; font-size: 12px; color: #575a63">≈ ${all} M incl. cache</span></div>`).join("")}
<span style="font-size: 14px; line-height: 20px; font-weight: 600">Total: 1,906,893 output tokens · about 293 M including cached re-reads (still growing)</span>
<span style="font-size: 12px; line-height: 17px; color: #575a63">Caveats: the 12% is the whole account's week; the project's 42–45% share uses only this PC's Claude Code logs. Model weights inside the limit aren't published, so the share is a range. For comparison only: the same tokens at API list price would be about $120–140, which is not what we pay.</span>
</div>`;
const ci=A.indexOf('<div style="display: flex; flex-direction: column; gap: 8px"><span style="font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: #575a63">COST');
if(ci<0)throw new Error("cost block");
const ce=A.lastIndexOf("</div>\n</x-dc>");
A=A.slice(0,ci)+cost+"\n"+A.slice(ce);
A=A.replace(/<h1 style="margin: 0; font-size: 26px; line-height: 32px; font-weight: 600">[^<]*<\/h1>/,`<h1 style="margin: 0; font-size: 26px; line-height: 32px; font-weight: 600">About 5% of one weekly window used · 17 of 41 pieces of advice fully followed</h1>`);
A=A.replace(/<!--stamp-->[\s\S]*?<!--\/stamp-->/,stamp("cost/SUBSCRIPTION.md, audit/ADVICE-AUDIT-1.md (written 16:42)"));
A=A.replace("audit/ADVICE-AUDIT-1.md (written 16:42 Vilnius, before the board caught up) · cost/README.md","Advice audit written 16:42 Vilnius, before the board caught up");
fs.writeFileSync(P+"AuditCost.dc.html",A);
console.log("ok",now);
