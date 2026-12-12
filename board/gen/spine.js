const fs=require("fs");
const P="C:/Users/fresh prince/AppData/Local/Temp/claude/s/424676740019/scratchpad/";
const met=JSON.parse(fs.readFileSync(P+"gen/agentmetrics.json","utf8"));
const AG={};for(const m of met)AG[m.name]=m;
let T=fs.readFileSync(P+"board/project/Timeline.dc.html","utf8");
const must=(a,b)=>{if(!T.includes(a))throw new Error("missing "+a.slice(0,80));T=T.split(a).join(b);};
must(`<span style="font-size: 13px; line-height: 18px; color: #575a63">{{it.sub}}</span>
</div>`,`<span style="font-size: 13px; line-height: 18px; color: #575a63">{{it.sub}}</span>
<sc-if value="{{it.hasG}}" hint-placeholder-val="{{ false }}">
<div style="display: flex; align-items: center; gap: 8px; margin-top: 4px">
<span style="{{it.gBar}}"></span><span style="{{it.gSq}}"></span><span style="font-size: 12px; line-height: 16px; color: #575a63">{{it.gTxt}}</span>
</div>
</sc-if>
</div>`);
must(`const it = (k, text, sub) => ({ mark: M[k], text, sub: sub || '' });`,`const AG = ${JSON.stringify(AG)};
const SH = ['#a9cde6', '#6aa8d3', '#2f78b5', '#0b4a86'];
const HATCH = 'repeating-linear-gradient(45deg, #ebe9e3 0 4px, #fbfaf7 4px 8px)';
const glyph = (name) => { const a = AG[name]; if (!a) return { hasG: false, gBar: '', gSq: '', gTxt: '' };
const w = Math.max(4, Math.min(240, Math.round(a.min * 6)));
const s = a.i2 > 0 ? Math.min(24, Math.round(6 + 4 * Math.sqrt(a.i2))) : 6;
return { hasG: true,
gBar: 'display: block; flex-shrink: 0; height: 12px; width: ' + w + 'px; box-sizing: border-box; background: ' + (a.maxS === null ? HATCH : SH[a.maxS]) + ';' + (a.running ? ' border: 2px dashed #0072b2;' : ''),
gSq: 'display: block; flex-shrink: 0; width: ' + s + 'px; height: ' + s + 'px; box-sizing: border-box; ' + (a.i2 > 0 ? 'background: #1b1c20;' : 'border: 1px solid #c4c2bb;'),
gTxt: (a.running ? 'running ' + Math.round(a.min) : a.min) + ' min' + (a.approx ? ' ≈' : '') + (a.n ? ' · ' + a.n + ' findings' + (a.shared ? ' (shared file)' : '') : '') };
};
const it = (k, text, sub, ag) => Object.assign({ mark: M[k], text, sub: sub || '' }, glyph(ag));`);
const map=[["'A · Literature map', 'lit/LITMAP.md')","Literature"],["'B · Lean setup', 'all green · Foundation smoke builds')","Lean Setup"],["'H · Core math draft', 'math/CORE.md')","Core Math (draft)"],["'F · Ledger seed', 'ledger/LEDGER.md')","Ledger seed"],["'H · Core math final', 'CORE.md P1 final · Conj 3.3 refuted')","Core Final"],["'D · Lawvere on paper', 'applies on S¹ · math/LAWVERE.md')","Lawvere Paper"],["'G · Review of A + H', '1 fatal · 7 serious · 15 minor')","Review One"],["'Review Fixes', 'acting on REVIEW-1')","Review Fixes"],["'Idea Explorer', 'new leads')","Idea Explorer"],["'Citation Check', 'flagged rows settled · 1 fixed')","Citation Check"],["'Rethink One', 'rethink/RETHINK-1.md')","Rethink One"],["'Cover Geometry', '√z cover real, mostly restatement')","Cover Geometry"],["'WRITEUP.md', 'draft done · placeholders wait for O-4, Lean')","Write-up Draft"]];
for(const [a,n] of map){ must(a, a.slice(0,-1)+", '"+n+"')"); }
must(`'O-4 attempt · Fable', 'one try · ill-posed as stated (Review F1)')`,`'O-4 attempt · Fable', 'verdict: closed negatively · no circle-specific quantifier', 'O-4 Attempt')`);
must(`['Re-pose O-4', 'Is the circle needed, or just ℤ/4?', 'Whatever the Idea Explorer turns up']`,`['Is the circle needed, or just ℤ/4?', 'Whatever the Idea Explorer turns up', 'Review fixes']`);
must(`>Fable (costly)</span>`,`>Fable (costly)</span>
</div>
<div style="display: flex; flex-wrap: wrap; align-items: center; gap: 10px 20px; font-size: 13px; line-height: 18px; color: #575a63">
<span style="display: flex; align-items: center; gap: 6px"><span style="width: 40px; height: 12px; background: #6aa8d3"></span>bar length = minutes taken</span>
<span style="display: flex; align-items: center; gap: 4px">shade = top surprise <span style="width: 12px; height: 12px; background: #a9cde6"></span><span style="width: 12px; height: 12px; background: #6aa8d3"></span><span style="width: 12px; height: 12px; background: #2f78b5"></span><span style="width: 12px; height: 12px; background: #0b4a86"></span> S0→S3</span>
<span style="display: flex; align-items: center; gap: 4px">square = findings that shape a verdict <span style="width: 8px; height: 8px; background: #1b1c20"></span><span style="width: 16px; height: 16px; background: #1b1c20"></span><span style="width: 24px; height: 24px; background: #1b1c20"></span></span>
<span style="display: flex; align-items: center; gap: 6px"><span style="width: 24px; height: 12px; background: repeating-linear-gradient(45deg, #ebe9e3 0 4px, #fbfaf7 4px 8px); border: 1px solid #c4c2bb"></span>no findings logged</span>
<span>difficulty: not measured</span>`);
T=T.replace("min-height: 1800px; box-sizing","min-height: 2100px; box-sizing").replace('"height":1800}','"height":2100}');
fs.writeFileSync(P+"board/project/Timeline.dc.html",T);console.log("ok");
