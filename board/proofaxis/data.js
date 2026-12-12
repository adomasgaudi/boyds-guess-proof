// Loads FINDINGS.md rows exactly as board/gen3/single.js does (corrections applied, labels L0..L5).
const fs = require("fs"), path = require("path");
const src = fs.readFileSync(path.join(__dirname, "../gen3/single.js"), "utf8").split("\n");
const end = src.findIndex(l => /^const D = sorted\.map/.test(l));
const body = src.slice(1, end + 1).join("\n").replace(/__dirname/g, JSON.stringify(path.join(__dirname, "../gen3")));
module.exports = new Function("require", body + "\nreturn { rows, ST, D, plain };")(require);
