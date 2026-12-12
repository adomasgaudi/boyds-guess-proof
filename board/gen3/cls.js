const md = require("fs").readFileSync(process.argv[2], "utf8");
const split = l => l.replace(/\\\|/g, "\u0001").split("|").map(s => s.trim());
const R = md.split("\n").filter(l => /^\| F\d{3}/.test(l)).map(split);
const cls = k => /external/.test(k) ? "out" : /restatement/.test(k) ? "restate" : "own";
const c = {}; for (const r of R) { const k = cls(r[5]); c[k] = (c[k] || 0) + 1; }
console.log(R.length, c);
const ids = R.map(r => r[1]); console.log("dups", ids.filter((x, i) => ids.indexOf(x) !== i));
for (const r of R) if (cls(r[5]) !== "out" && +r[9] >= 1) console.log(r[1], "|", r[5], "|", r[8], r[9]);
