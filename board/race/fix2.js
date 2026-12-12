const fs = require("fs"); const F = __dirname + "/extract.js"; let s = fs.readFileSync(F, "utf8");
const rep = (a, b) => { if (s.split(a).length !== 2) throw new Error("not unique: " + a); s = s.replace(a, () => b); };
rep('s.ev.push({ t: Date.parse(ts), a: e.type === "assistant", tools:',
 's.ev.push({ t: Date.parse(ts), a: e.type === "assistant", human: e.type === "user" && !(m && Array.isArray(m.content) && m.content.some((c) => c.type === "tool_result")), tools:');
rep('    if (dt <= 0 || dt > GAP) continue;',
 '    if (dt <= 0 || dt > GAP) continue;\n    if (b.human) continue; // waiting for a person (or another session) to write: not the agent working');
fs.writeFileSync(F, s); console.log("ok");
