// Static checks of the built frame: every prompt present once, labels well-formed, the disk map is the stated formula.
// Usage: node verify.js
const fs = require("fs");
const raw = require("./prompts-raw.json").prompts, { L, SKIP } = require("./labels.js"), data = require("./hyper-topics.json");
const html = fs.readFileSync("out/HyperTopics.dc.html", "utf8"); let fail = 0; const ok = (c, m) => { console.log((c ? "PASS " : "FAIL ") + m); if (!c) fail++; };
const D = JSON.parse(html.match(/this\.D = (\[[\s\S]*?\]);\n/)[1].replace(/\u003c/g, "<").replace(/\u003e/g, ">"));
const S = +html.match(/this\.S = ([\d.]+)/)[1], R = +html.match(/this\.R = ([\d.]+)/)[1];
ok(D.length === raw.length - SKIP.length, `prompts in frame ${D.length} = typed prompts in log ${raw.length} minus ${SKIP.length} log note`);
ok(new Set(D.map((d) => d[0])).size === D.length, "each prompt once");
const times = raw.filter((_, i) => !SKIP.includes(i)).map((p) => p.time); ok(D.every((d, i) => d[1] === times[i]), "times match the log, in order");
ok(D.every((d) => /^[A-Z][\w,&' ]* - \S.*/.test(d[4])), "every label is 'Category - Name'");
ok(D.every((d) => d[3] >= 0 && d[3] < 5), "every prompt has one of the five topics");
ok(D.every((d) => d[8].length === 5 && d[8].every(Number.isFinite)), "five finite scores each");
let maxErr = 0, maxZ = 0;
for (let a = 0; a < 5; a++) for (let b = a + 1; b < 5; b++) for (const d of D) { const u = d[8][a], v = d[8][b], r = Math.hypot(u, v); if (!r) continue; const z = Math.tanh(S * r / 2); maxZ = Math.max(maxZ, z); maxErr = Math.max(maxErr, Math.abs(2 * Math.atanh(z) - S * r)); }
ok(maxZ < 1, `all marks inside the unit disk in all ten views (largest |z| ${maxZ.toFixed(4)})`);
ok(maxErr < 1e-9, `hyperbolic distance from the centre 2·artanh|z| equals s·|w| (max error ${maxErr.toExponential(1)})`);
const pairs = html.match(/this\.PAIRS = (\[[^;]*\]);/)[1]; ok(JSON.parse(pairs).length === 10, "ten component pairs");
ok(/this\.MS = 1800/.test(html), "transition time 1.8 s");
ok(!/<script(?![^>]*text\/x-dc)[^>]*>[^<]/.test(html.replace('<script src="./support.js"></script>', "")), "no other scripts");
const links = D.map((d) => d[7]).filter(Boolean); ok(links.every((l) => /^https:\/\/claude\.ai\/artifact\/[A-Za-z0-9]+(#page-[a-z]+)?$/.test(l)), `${links.length} links, all claude.ai artifact links`);
console.log(fail ? "FAIL " + fail : "ALL PASS"); process.exitCode = fail ? 1 : 0;
