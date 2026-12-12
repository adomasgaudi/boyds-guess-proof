const fs=require("fs");
const OUT="C:/Users/fresh prince/AppData/Local/Temp/claude/s/424676740019/scratchpad/board/project/";
const md=fs.readFileSync("C:/Users/fresh prince/Desktop/coding/godel-monodromy/FINDINGS.md","utf8");
const rows=md.split("\n").filter(l=>/^\| F\d{3}/.test(l)).map(l=>{const c=l.split("|").map(s=>s.trim());return [c[1],c[3],c[4],+c[6],+c[7]];});
const mtime=fs.statSync("C:/Users/fresh prince/Desktop/coding/godel-monodromy/FINDINGS.md").mtime.toISOString().slice(0,16).replace("T"," ");
const html=`<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Findings</title>
<script src="./support.js"></script>
</head>
<body>
<x-dc>
<helmet>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&amp;family=IBM+Plex+Mono:wght@400;500&amp;display=swap">
<style>
body{margin:0}
button{font:inherit;cursor:pointer}
button:focus-visible{outline:2px solid #1b1c20;outline-offset:2px}
</style>
</helmet>
<div style="width: 100%; height: 1800px; box-sizing: border-box; padding: 40px 48px 24px; background: #fbfaf7; font-family: Inter, 'Helvetica Neue', system-ui, sans-serif; color: #1b1c20; display: flex; flex-direction: column; gap: 20px">
<div style="display: flex; flex-direction: column; gap: 6px">
<span style="font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: #575a63">FINDINGS · every row of FINDINGS.md · ${rows.length} rows as of ${mtime} UTC · growing</span>
<h1 style="margin: 0; font-size: 26px; line-height: 32px; font-weight: 600">{{headline}}</h1>
<p style="margin: 0; font-size: 14px; line-height: 20px; color: #575a63">Press Play, then click a cell, a row (S) or a column (I) to filter the list. Click "All" to reset.</p>
</div>
<div style="display: flex; flex-wrap: wrap; gap: 24px 40px; align-items: flex-start">
<div style="display: flex; flex-direction: column; gap: 6px">
<div style="display: grid; grid-template-columns: 72px repeat(4, 64px); gap: 4px; align-items: center">
<button type="button" onClick="{{clearAll}}" style="{{allStyle}}">All</button>
<sc-for list="{{cols}}" as="c" hint-placeholder-count="4">
<button type="button" onClick="{{c.pick}}" style="{{c.style}}" aria-label="{{c.aria}}">{{c.label}}</button>
</sc-for>
</div>
<sc-for list="{{mrows}}" as="r" hint-placeholder-count="4">
<div style="display: grid; grid-template-columns: 72px repeat(4, 64px); gap: 4px; align-items: center">
<button type="button" onClick="{{r.pick}}" style="{{r.style}}" aria-label="{{r.aria}}">{{r.label}}</button>
<sc-for list="{{r.cells}}" as="k" hint-placeholder-count="4">
<button type="button" onClick="{{k.pick}}" style="{{k.style}}" aria-label="{{k.aria}}"><span style="{{k.box}}">{{k.n}}</span></button>
</sc-for>
</div>
</sc-for>
<span style="font-size: 12px; line-height: 16px; color: #575a63">square size = how many findings · shade = surprise</span>
</div>
<div style="display: flex; flex-direction: column; gap: 8px; max-width: 560px; min-width: 0">
<span style="font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: #575a63">WHAT THE LEVELS MEAN · current scale (relative to this project)</span>
<div style="display: grid; grid-template-columns: 32px minmax(0, 1fr); gap: 4px 10px; font-size: 13px; line-height: 18px">
<span style="font-family: 'IBM Plex Mono', monospace; font-weight: 500">S0</span><span>expected: the plan, a textbook, or any expert would predict it</span>
<span style="font-family: 'IBM Plex Mono', monospace; font-weight: 500">S1</span><span>a detail nobody predicted; no belief changed</span>
<span style="font-family: 'IBM Plex Mono', monospace; font-weight: 500">S2</span><span>changed a project belief or plan</span>
<span style="font-family: 'IBM Plex Mono', monospace; font-weight: 500">S3</span><span>would surprise an expert in the field</span>
<span style="font-family: 'IBM Plex Mono', monospace; font-weight: 500">I0–I3</span><span>bookkeeping → one claim → shapes a verdict → decides a headline answer of this project</span>
</div>
<div style="padding: 12px 14px; border: 2px solid #d55e00; border-radius: 6px; display: flex; flex-direction: column; gap: 4px">
<span style="font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: #c45a0c">WHERE REAL NEWS WOULD SIT</span>
<span style="font-size: 13px; line-height: 18px">Off this chart. S3 and I3 only mean "surprising to an expert" and "decides this project's question". World news such as the Lean-checked RH proof (Nov 2026) is far beyond both, so this grid cannot compare them.</span>
<span style="font-size: 12px; line-height: 16px; color: #575a63">An absolute, roughly logarithmic scale with outside anchors is being written into FINDINGS.md; the grid switches to it once every row is re-rated.</span>
</div>
</div>
</div>
<div style="display: flex; align-items: baseline; justify-content: space-between; gap: 12px; border-bottom: 1px solid #d8d6cf; padding-bottom: 6px">
<span style="font-size: 14px; line-height: 20px; font-weight: 600">{{filterLabel}}</span>
<span style="font-size: 12px; line-height: 16px; color: #575a63">square = surprise · bar = importance · bold = S ≥ 2</span>
</div>
<div style="flex: 1 1 0; min-height: 0; overflow-y: auto; overflow-x: hidden; display: flex; flex-direction: column; padding-right: 8px">
<sc-for list="{{list}}" as="f" hint-placeholder-count="12">
<div style="display: grid; grid-template-columns: 52px 32px 80px minmax(0, 1fr) 220px; column-gap: 10px; align-items: center; min-height: 40px; padding: 6px 0; border-bottom: 1px solid #ebe9e3">
<span style="font-family: 'IBM Plex Mono', monospace; font-size: 12px; color: #575a63">{{f.id}}</span>
<div style="display: flex; justify-content: center"><span style="{{f.sq}}"></span></div>
<div><span style="{{f.bar}}"></span></div>
<span style="{{f.tStyle}}">{{f.text}}</span>
<span style="font-family: 'IBM Plex Mono', monospace; font-size: 11px; line-height: 15px; color: #575a63; overflow-wrap: anywhere">{{f.src}}</span>
</div>
</sc-for>
</div>
</div>
</x-dc>
<script type="text/x-dc" data-dc-script data-props='{"$preview":{"width":1200,"height":1800}}'>
class Component extends DCLogic {
constructor(props) { super(props); this.state = { s: null, i: null }; }
renderVals() {
const D = ${JSON.stringify(rows)};
const SH = ['#a9cde6', '#6aa8d3', '#2f78b5', '#0b4a86'];
const st = this.state;
const pick = (s, i) => () => this.setState({ s, i });
const on = (s, i) => (st.s === s && st.i === i);
const btn = 'border: 1px solid #ebe9e3; background: #fbfaf7; padding: 0; border-radius: 0;';
const sel = ' box-shadow: 0 0 0 2px #1b1c20; position: relative;';
const lab = 'height: 32px; border: 1px solid #d8d6cf; background: #fbfaf7; border-radius: 2px; font-family: \\'IBM Plex Mono\\', monospace; font-size: 12px; color: #1b1c20;';
const count = (s, i) => D.filter(r => (s === null || r[3] === s) && (i === null || r[4] === i)).length;
const cols = [0, 1, 2, 3].map(i => ({ label: 'I' + i, aria: 'Show importance ' + i, pick: pick(null, i), style: lab + (on(null, i) ? sel : '') }));
const mrows = [3, 2, 1, 0].map(s => ({ label: 'S' + s, aria: 'Show surprise ' + s, pick: pick(s, null), style: lab + (on(s, null) ? sel : ''),
cells: [0, 1, 2, 3].map(i => { const n = count(s, i); const side = n ? Math.round(10 + 40 * Math.sqrt(n / 60)) : 0;
return { n: n ? String(n) : '0', pick: pick(s, i), aria: 'Show S' + s + ' I' + i + ', ' + n + ' findings', style: 'height: 64px; display: flex; align-items: center; justify-content: center;' + btn + (on(s, i) ? sel : ''),
box: n ? 'width: ' + side + 'px; height: ' + side + 'px; display: flex; align-items: center; justify-content: center; background: ' + SH[s] + '; font-family: \\'IBM Plex Mono\\', monospace; font-size: 11px; color: ' + (s >= 2 ? '#ffffff' : '#1b1c20') + ';' : 'font-size: 11px; color: #c4c2bb;' }; }) }));
const flt = D.filter(r => (st.s === null || r[3] === st.s) && (st.i === null || r[4] === st.i));
const list = flt.map(r => ({ id: r[0], text: r[1], src: r[2],
sq: 'display: block; width: ' + [6, 10, 16, 24][r[3]] + 'px; height: ' + [6, 10, 16, 24][r[3]] + 'px; background: ' + SH[r[3]] + ';' + (r[4] >= 2 ? ' box-shadow: 0 0 0 2px #1b1c20;' : ''),
bar: 'display: block; height: 10px; width: ' + (r[4] === 0 ? 4 : r[4] * 24) + 'px; background: ' + (r[4] === 0 ? '#c4c2bb' : '#1b1c20') + ';',
tStyle: 'font-size: 14px; line-height: 20px;' + (r[3] >= 2 ? ' font-weight: 600;' : '') }));
const s2 = D.filter(r => r[3] >= 2).length, s3 = D.filter(r => r[3] === 3).length;
const filterLabel = (st.s === null && st.i === null) ? 'All ' + D.length + ' findings' : 'Showing ' + flt.length + ' of ' + D.length + ' · ' + (st.s !== null ? 'S' + st.s : 'any S') + ' · ' + (st.i !== null ? 'I' + st.i : 'any I');
return { headline: D.length + ' findings · ' + s2 + ' changed a project belief · ' + s3 + ' rated expert-level surprise', cols, mrows, list, filterLabel, clearAll: pick(null, null), allStyle: lab + ((st.s === null && st.i === null) ? sel : '') };
}
}
</script>
</body>
</html>
`;
fs.writeFileSync(OUT+"Findings.dc.html",html);
console.log(rows.length, "S3:",rows.filter(r=>r[3]===3).length, html.length);
