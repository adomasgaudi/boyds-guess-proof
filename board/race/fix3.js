const fs = require("fs");
const ed = (F, pairs) => { let s = fs.readFileSync(F, "utf8"); for (const [a, b] of pairs) { if (s.split(a).length !== 2) throw new Error(F + " not unique: " + a.slice(0, 70)); s = s.replace(a, () => b); } fs.writeFileSync(F, s); };
ed(__dirname + "/extract.js", [
 ["const fileFirst = new Map(); // project-relative path -> first Write/Edit time in the logs", "const fileFirst = new Map(); // project-relative path -> first Write/Edit time in the logs\nconst fileWho = new Map(); // project-relative path -> session (parent id) that first wrote it"],
 ["(!fileFirst.has(pm[1]) || ts < fileFirst.get(pm[1]))) fileFirst.set(pm[1], ts);", "(!fileFirst.has(pm[1]) || ts < fileFirst.get(pm[1]))) { fileFirst.set(pm[1], ts); fileWho.set(pm[1], parent); }"],
 ["rows.push({ n: m[1], file: sf, born, bornHow,", "const wid = sf ? fileWho.get(sf) : null; const ws = wid ? sessions.get(wid) : null;\n  rows.push({ n: m[1], file: sf, born, bornHow, who: ws ? ws.title || \"(untitled)\" : null,"],
]);
ed(__dirname + "/requests.js", [
 ["    cur = { t, text: text.slice(0, 90) + (text.length > 90 ? \"…\" : \"\"), agents: new Set() };\n    reqs.push(cur);",
  "    // a follow-up within 3 minutes with no agent started or messaged since (often a screenshot) belongs to the same request\n    if (cur && t - cur.last < 3 * 60e3 && cur.nd === disp.length) { if (text !== \"[screenshot]\") cur.text = (cur.text === \"[screenshot]\" ? \"\" : cur.text + \" / \") + text; cur.last = t; continue; }\n    cur = { t, last: t, nd: disp.length, text, agents: new Set() };\n    reqs.push(cur);"],
 ["text: r.text, agents:", "text: r.text.length > 110 ? r.text.slice(0, 110) + \"…\" : r.text, agents:"],
]);
console.log("ok");
