try { require(require('path').join(__dirname, '../../ds/hook.js')); } catch (e) { console.warn('design-system hook not loaded: ' + e.message); } // LiMA + Marks & Channels pass on every .dc.html written (board/DESIGN-SYSTEM-MAP.md)
// node build-rules.js <out.html> <HH:MM> <height>
const fs = require('fs');
const HOW = require('./how.js');
const R = require('./rules-data.js').map(x => { const k = Object.keys(HOW).find(k => x.r.startsWith(k)); if (!k) throw new Error('no how: ' + x.r); return { ...x, who: HOW[k][0], how: HOW[k][1] }; });
const WHO = { ORCH: 'orchestrator', ALL: 'every agent', BOARD: 'board agents', DECK: 'deck, post, paper' };
const [out, now, H] = [process.argv[2], process.argv[3], +(process.argv[4] || 3000)];
const esc = s => String(s).replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;');
const C = { ink: '#1b1c20', blue: '#0072b2', grey: '#c4c2bb', ver: '#d55e00', mute: '#575a63', line: '#ebe9e3' };
const ST = {
  IGN: { label: 'IGNORED', bg: C.ver, fg: '#fff', bd: C.ver, row: '#fbe6db' },
  PART: { label: 'PARTLY', bg: '#fff', fg: C.blue, bd: C.blue, row: '#fff' },
  NEW: { label: 'NEW · untested', bg: '#a9cde6', fg: C.ink, bd: C.blue, row: '#fff' },
  OK: { label: 'FOLLOWED', bg: C.ink, fg: '#fff', bd: C.ink, row: '#fff' },
  UNK: { label: "CAN'T TELL", bg: '#fff', fg: C.mute, bd: C.grey, row: '#fff' },
  SUP: { label: 'SUPERSEDED', bg: '#f1f0ec', fg: C.mute, bd: C.grey, row: '#f7f6f3' },
};
const order = ['IGN', 'PART', 'NEW', 'OK', 'UNK', 'SUP'];
const cnt = {}; order.forEach(k => cnt[k] = R.filter(x => x.s === k).length);
const mono = "font-family: 'IBM Plex Mono', monospace";
const tag = s => `<span style="display: inline-block; box-sizing: border-box; min-width: 112px; text-align: center; padding: 3px 6px; font-size: 11px; line-height: 14px; font-weight: 700; letter-spacing: 0.06em; background: ${ST[s].bg}; color: ${ST[s].fg}; border: 2px solid ${ST[s].bd}">${ST[s].label}</span>`;
const dots = n => `<span style="display: inline-flex; gap: 3px">${Array.from({ length: n }, () => `<span style="width: 9px; height: 9px; background: ${C.ink}"></span>`).join('')}</span>`;

// summary bar: length = count
const bar = order.map(k => `<div title="${ST[k].label}" style="flex: ${cnt[k]} 0 0; height: 22px; background: ${ST[k].bg}; border: 2px solid ${ST[k].bd}; box-sizing: border-box; display: flex; align-items: center; justify-content: center; font-size: 11px; font-weight: 700; color: ${ST[k].fg}">${cnt[k]}</div>`).join('');
const legend = order.map(k => `<span style="display: inline-flex; align-items: center; gap: 6px">${tag(k)}<span style="font-size: 12px; color: ${C.mute}">${cnt[k]}</span></span>`).join('');

const ign = R.map((x, i) => ({ ...x, n: i + 1 })).filter(x => x.s === 'IGN');
const loud = `<div style="background: ${C.ver}; color: #fff; padding: 14px 16px; display: flex; flex-direction: column; gap: 8px">
<span style="font-size: 20px; line-height: 26px; font-weight: 700">BEING IGNORED NOW · ${ign.length}</span>
<div style="display: flex; flex-direction: column; gap: 4px">${ign.map(x => `<div style="display: grid; grid-template-columns: 36px minmax(0,1fr); font-size: 15px; line-height: 21px; font-weight: 600"><span style="${mono}">#${x.n}</span><span>${esc(x.r)}</span></div>`).join('')}</div></div>`;

let rows = '', lastT = '', n = 0;
for (const x of R) {
  n++;
  if (x.t !== lastT) { lastT = x.t; rows += `<div style="margin-top: 14px; padding-bottom: 4px; border-bottom: 2px solid ${C.ink}; font-size: 12px; line-height: 16px; font-weight: 700; letter-spacing: 0.08em">${esc(x.t)}</div>`; }
  const st = ST[x.s], ig = x.s === 'IGN';
  rows += `<div style="display: grid; grid-template-columns: 40px 124px minmax(0,1fr) 64px; column-gap: 10px; align-items: start; padding: 8px 8px; background: ${st.row}; border-bottom: 1px solid ${C.line}; ${ig ? `border-left: 6px solid ${C.ver};` : 'border-left: 6px solid transparent;'}">
<span style="${mono}; font-size: ${n <= 9 ? 18 : 14}px; line-height: 22px; font-weight: 600">${n}</span>
<span>${tag(x.s)}</span>
<div style="display: flex; flex-direction: column; gap: 2px; min-width: 0"><span style="font-size: ${n <= 9 ? 17 : 15}px; line-height: ${n <= 9 ? 23 : 20}px; font-weight: ${ig ? 700 : 600}${x.s === 'SUP' ? '; text-decoration: line-through; color: ' + C.mute : ''}">${esc(x.r)}</span><span style="font-size: 13px; line-height: 18px; color: ${C.ink}"><b style="font-size: 11px; letter-spacing: 0.04em; color: ${C.blue}">DO · ${WHO[x.who]}</b> &nbsp;${esc(x.how)}</span>${x.q ? `<span style="font-size: 12px; line-height: 16px; color: ${C.mute}; overflow-wrap: anywhere">“${esc(x.q)}”${x.w ? ` · ${esc(x.w)}` : ''}</span>` : ''}</div>
<span style="padding-top: 6px">${dots(x.said)}</span></div>`;
}

const html = `<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Rules and advice</title>
<script src="./support.js"></script>
</head>
<body>
<x-dc>
<helmet>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&amp;family=IBM+Plex+Mono:wght@400;500;600&amp;display=swap">
<style>
body{margin:0}
</style>
</helmet>
<div style="width: 100%; min-height: ${H}px; box-sizing: border-box; padding: 28px 32px; background: #ffffff; font-family: Inter, 'Helvetica Neue', system-ui, sans-serif; color: ${C.ink}; display: flex; flex-direction: column; gap: 14px">
<!--stamp--><div style="font-size: 12px; line-height: 16px; color: ${C.mute}; border-bottom: 1px solid ${C.line}; padding-bottom: 8px">Updated ${now} Vilnius time, 8 Dec · from <span style="${mono}">your messages to 21:47 in the orchestrator logs (bdff118c, 5a23a174, 4c57d249, incl. queued and voice), memory/*.md (17), ORCHESTRATION-RULES.md, orchestrator-handoff.md, AGENT-ONBOARDING.md, audit/ADVICE-AUDIT-1.md, archive/TRANSCRIPT.md</span> · check: <span style="${mono}">board/RULES-CHECK.md</span></div><!--/stamp-->
<div style="display: flex; flex-direction: column; gap: 6px"><span style="font-size: 12px; line-height: 16px; font-weight: 700; letter-spacing: 0.08em">RULES AND ADVICE · all ${R.length} (${R.length - cnt.SUP} in force, ${cnt.SUP} superseded), most important first · clarified for future agents</span><h1 style="margin: 0; font-size: 30px; line-height: 36px; font-weight: 700">Your rules and advice, by priority</h1></div>
${loud}
<div style="display: flex; flex-direction: column; gap: 8px"><div style="display: flex; gap: 3px">${bar}</div><div style="display: flex; flex-wrap: wrap; gap: 16px; align-items: center">${legend}<span style="display: inline-flex; align-items: center; gap: 6px; font-size: 12px; color: ${C.mute}">${dots(3)} times you said it</span></div></div>
<div style="display: flex; flex-direction: column">${rows}</div>
</div>
</x-dc>
<script type="text/x-dc" data-dc-script data-props='{"$preview":{"width":1200,"height":${H}}}'>
class Component extends DCLogic {
renderVals() { return {}; }
}
</script>
</body>
</html>
`;
fs.writeFileSync(out, html);
console.log('rules', R.length, JSON.stringify(cnt));
