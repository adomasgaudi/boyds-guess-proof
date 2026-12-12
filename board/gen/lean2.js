const fs=require("fs");
const F="C:/Users/fresh prince/AppData/Local/Temp/claude/s/424676740019/scratchpad/board/project/Lean.dc.html";
let s=fs.readFileSync(F,"utf8");
const r=(a,b)=>{if(!s.includes(a))throw new Error("miss "+a.slice(0,60));s=s.split(a).join(b);};
const sq=(c)=>`display: block; flex-shrink: 0; width: 12px; height: 12px; box-sizing: border-box; ${c}`;
const D=sq("background: #1b1c20;"),P=sq("background: #0072b2;"),U=sq("background: #c45a0c;"),O=sq("border: 2px solid #c4c2bb;");
// header
r(`3 proof files compile · 30 theorems · headline: the liar inside the Mandelbrot family`,`13 frozen statements pass the comparator · 3 proof files compile`);
r(`From lean/README.md, lean/STATEMENTS.md, explore/MANDELBROT-LIAR.md, explore/LEHMER-PARADOX.md, tooling/ADOPTION.md. Statements are shown as written; proofs omitted.`,`Headline: the liar inside the Mandelbrot family, checked in Lean. Statements are shown as written; proofs omitted.`);
// verification section before FILES
const ver=[
[D,"Statements frozen in lean/Challenge/ (4 starter + 9 ProductLiar), each with a plain-words docstring"],
[D,"lake comparator: PASS 13/13 · a negative control is rejected"],
[P,"…but only in no-sandbox mode: this PC has no WSL, so no sandboxed run yet"],
[D,"FROZEN.sha256 check: a one-line edit to a frozen statement is caught"],
[D,"Axioms of every declaration checked automatically: only the 3 standard ones"],
[D,"STATEMENTS.md generated from the compiled code: 29 declarations"],
[D,"One command runs it all: bash lean/scripts/check_all.sh"],
[O,"LehmerParadox.lean compiles on its own but is not yet imported or frozen"],
[U,"RUNLOG.md is referenced as the run log but is not in lean/ yet"]];
r(`<div style="display: flex; flex-direction: column; gap: 8px"><span style="font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: #575a63">FILES ·`,`<div style="display: flex; flex-direction: column; gap: 8px"><span style="font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: #575a63">VERIFICATION · lean/README.md, tooling/ADOPTION.md, lean/comparator.json</span>${ver.map(([m,t])=>`<div style="display: grid; grid-template-columns: 22px minmax(0, 1fr); column-gap: 10px; align-items: center; min-height: 30px"><span style="${m}"></span><span style="font-size: 15px; line-height: 21px">${t}</span></div>`).join("")}</div>
<div style="display: flex; flex-direction: column; gap: 8px"><span style="font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: #575a63">FILES ·`);
// old note
s=s.replace(/<span style="font-size: 13px; line-height: 18px; color: #575a63">LehmerParadox\.lean compiles on its own[^<]*<\/span>/,`<span style="font-size: 13px; line-height: 18px; color: #575a63">Black = compiles. Frozen challenge files (lean/Challenge/) hold the 13 statements the comparator checks; their proofs are sorry on purpose.</span>`);
// tooling list: replace whole tooling block
const tl=[[D,"1 · lake comparator: PASS 13/13 (no-sandbox) · lake check --paranoid: see RUNLOG"],[D,"2 · Challenge files + comparator.json, statements frozen"],[U,"3 · lean-lsp-mcp for Lean agents: waiting on you"],[D,"4 · Statement graph (STATEMENTS.md)"],[D,"5 · Mechanical frozen-statement check"],[U,"6 · Human audit card for statements and definitions: needs you"],[U,"7 · lean4-skills: waiting on you"],[P,"8 · Blueprint linking paper math to Lean names: partly done"],[U,"9 · External provers (Aristotle, Gauss): your decision"],[D,"A · Known vs own split with a GUIDE (as a column)"],[D,"B · Axiom print for every file"],[D,"C · One-command check"],[P,"D · Root file imports all proofs: done except LehmerParadox"],[U,"WSL or Docker for sandboxed runs: your decision"]];
const i=s.indexOf("TOOLING UPGRADE · tooling/ADOPTION.md");
const j=s.lastIndexOf("</div>\n</div>\n</x-dc>");
if(i<0||j<0)throw new Error("tooling block");
const start=s.lastIndexOf('<div style="display: flex; flex-direction: column; gap: 8px">',i);
s=s.slice(0,start)+`<div style="display: flex; flex-direction: column; gap: 8px"><span style="font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: #575a63">TOOLING UPGRADE · tooling/ADOPTION.md</span><div style="display: flex; flex-wrap: wrap; gap: 10px 20px; font-size: 13px; color: #575a63"><span style="display: flex; align-items: center; gap: 6px"><span style="${D}"></span>done</span><span style="display: flex; align-items: center; gap: 6px"><span style="${P}"></span>partly</span><span style="display: flex; align-items: center; gap: 6px"><span style="${U}"></span>waiting on you</span></div>${tl.map(([m,t])=>`<div style="display: grid; grid-template-columns: 22px minmax(0, 1fr); column-gap: 10px; align-items: center; min-height: 28px"><span style="${m}"></span><span style="font-size: 14px; line-height: 20px">${t}</span></div>`).join("")}</div>`+s.slice(j);
s=s.replace("min-height: 1900px; box-sizing","min-height: 2200px; box-sizing").replace('"height":1900}','"height":2200}');
fs.writeFileSync(F,s);console.log("ok");
