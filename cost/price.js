// List-price estimate from cost/tokens.json. Prices in USD per million tokens.
// Input, output and cache-read prices: Claude API price table as cached 2026-11-03.
// Cache-write price is NOT in that table: shown as a range, 1.25x input (5-minute cache) to 2x input (1-hour cache).
// Haiku cache-read price is not in the table either: assumed 0.1x input.
const P = {
  "claude-opus-5-5":   { in: 4,   out: 20,  read: 0.20 },
  "claude-fable-5-2":  { in: 8,   out: 40,  read: 0.20 },
  "claude-sonnet-5-5": { in: 2,   out: 10,  read: 0.10 },
  "claude-haiku-5-5":  { in: 0.1, out: 0.5, read: 0.01 },
};
const t = require("./tokens.json"); let lo = 0, hi = 0; const rows = [];
for (const [m, u] of Object.entries(t.perModel)) {
  const p = P[m]; if (!p) { rows.push({ model: m, note: "no price" }); continue; }
  const base = (u.input_tokens * p.in + u.output_tokens * p.out + u.cache_read_input_tokens * p.read) / 1e6;
  const wLo = u.cache_creation_input_tokens * p.in * 1.25 / 1e6, wHi = u.cache_creation_input_tokens * p.in * 2 / 1e6;
  lo += base + wLo; hi += base + wHi;
  rows.push({ model: m, output_tokens: u.output_tokens, usd_low: +(base + wLo).toFixed(2), usd_high: +(base + wHi).toFixed(2) });
}
console.table(rows);
console.log(`TOTAL list-price estimate: $${lo.toFixed(2)} to $${hi.toFixed(2)} (as of ${t.generated}, ${t.sessions} session logs)`);
