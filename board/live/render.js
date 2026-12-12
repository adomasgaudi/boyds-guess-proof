// Renders the Record frame's "Live status" block from derive.js output.
// Usage: node render.js <status.json> <detectedMs> [prevNote] > block.html
// The block sits between <!--live--> and <!--/live--> in project/Record.dc.html.
const fs = require("fs");
const [file, detected, prevNote] = process.argv.slice(2);
const j = JSON.parse(fs.readFileSync(file, "utf8"));
const now = Date.now();
const esc = (t) => String(t ?? "").replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;").replace(/"/g, "&quot;").replace(/'/g, "&#39;").replace(/\{\{/g, "{ {");
const hm = (t) => new Date(t).toLocaleTimeString("en-GB", { timeZone: "Europe/Vilnius", hour12: false });
const hms = (t) => { const d = new Date(t); return hm(t) + "." + String(d.getMilliseconds()).padStart(3, "0"); };
const ago = (t) => { const m = Math.round((now - t) / 60e3); return m < 1 ? "<1 min" : m < 90 ? m + " min" : (m / 60).toFixed(1) + " h"; };
const live = j.sessions.filter((x) => x.state !== "idle");
const recent = j.sessions.filter((x) => x.state === "idle" && now - x.last < 60 * 60e3).slice(0, 8);
const mark = { working: "background: #0072b2", asking: "background: #c45a0c", silent: "box-sizing: border-box; border: 2px dashed #0072b2", idle: "background: #1b1c20" };
const word = { working: "working", asking: "asking you", silent: "no log line for", idle: "turn ended" };
const row = (x) => `<div style="display: grid; grid-template-columns: 12px minmax(0, 1fr) auto; column-gap: 8px; align-items: baseline; padding: 3px 0; border-bottom: 1px solid #ebe9e3"><span style="display: block; width: 10px; height: 10px; ${mark[x.state]}"></span><span style="font-size: 13px; line-height: 18px"><b>${esc(x.title)}</b> · ${esc(x.state === "idle" ? (x.recap || "no wrap-up text") : (x.step ? "step " + x.step + ": " : "") + (x.doing || ""))}</span><span style="font-family: 'IBM Plex Mono', monospace; font-size: 12px; color: #575a63; white-space: nowrap">${x.state === "silent" ? word.silent + " " + ago(x.last) : word[x.state] + " " + (x.state === "idle" ? hm(x.since).slice(0, 5) : "for " + ago(x.since))}</span></div>`;
const head = (t, c, n) => `<div style="font-size: 12px; font-weight: 600; letter-spacing: 0.06em; color: ${c}; padding: 6px 0 4px">${t} · ${n}</div>`;
const out = `<!--live--><div style="display: flex; flex-direction: column; gap: 6px; border: 3px solid #0072b2; padding: 14px 18px; background: #ffffff">
<div style="display: flex; align-items: baseline; gap: 14px; flex-wrap: wrap"><span style="font-size: 22px; line-height: 28px; font-weight: 600">Live status</span><span style="font-family: 'IBM Plex Mono', monospace; font-size: 20px; font-weight: 600; color: #0072b2">snapshot ${hms(+detected)} Vilnius</span></div>
<div style="font-size: 15px; line-height: 22px; font-weight: 600"><a href="https://claude.ai/artifact/HJY3aasrzpCQrhEUN7kipC" target="_blank" rel="noopener">Open the live version ▶</a> <span style="font-weight: 400; font-size: 13px; color: #575a63">updates within seconds; within milliseconds once installed as a desktop app</span></div>
<div style="font-size: 12px; line-height: 16px; color: #575a63">This block is a snapshot, not live: a board frame cannot read live data and changes only when a session republishes it (about 40 publishes a day for all sessions together). Read automatically from the agents' session logs (board/live/derive.js), not typed by hand. ${esc(prevNote || "")}</div>
<div style="display: grid; grid-template-columns: repeat(2, minmax(0, 1fr)); gap: 0 28px">
<div>${head("WORKING NOW", "#0072b2", live.length)}${live.map(row).join("") || '<div style="font-size: 13px; color: #575a63">nobody</div>'}</div>
<div>${head("TURN ENDED IN THE LAST HOUR", "#1b1c20", recent.length)}${recent.map(row).join("")}</div>
</div></div><!--/live-->`;
process.stdout.write(out);
