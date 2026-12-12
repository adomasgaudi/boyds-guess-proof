// Loads the finding rows exactly as the live Findings frame holds them (D and AN arrays),
// joined with FINDINGS.md for date, kind and source.
const fs = require("fs"), path = require("path");
module.exports = function load(findingsFrame) {
  const lines = fs.readFileSync(findingsFrame, "utf8").split(/\r?\n/);
  const grab = name => { const l = lines.find(s => s.startsWith("const " + name + " = [")); if (!l) throw new Error("no " + name); return JSON.parse(l.slice(("const " + name + " = ").length).replace(/;\s*$/, "")); };
  const D = grab("D"), AN = grab("AN");
  const md = fs.readFileSync(path.join(__dirname, "../../FINDINGS.md"), "utf8");
  const F = {};
  for (const line of md.split(/\r?\n/)) {
    if (!/^\| F\d{3} \|/.test(line)) continue;
    const c = line.split(" | ").map(s => s.trim());
    let id = c[0].slice(2); while (F[id]) id += "′";
    F[id] = { date: c[1], text: c[2], src: c[3], kind: c[4] };
  }
  return { D, AN, F };
};
