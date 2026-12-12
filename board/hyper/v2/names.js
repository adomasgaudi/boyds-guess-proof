// Plain-words names for the groups and sub-groups of model.json, written after reading every member prompt
// (board/HYPERBOLIC-V2-CHECK.md, check f). Keyed by group number (largest first). `expect` is the size the name
// was written for: the build stops if the clustering changes, so a stale name can never be shown.
module.exports = {
  groups: [
    { expect: 41, name: "Board look and layout", color: "#15803d" },
    { expect: 28, name: "Short nudges and replies", color: "#b91c1c", subs: { 0: { expect: 17, name: "How you reply to me" }, 1: { expect: 8, name: "Small corrections" }, 2: { expect: 3, name: "Lean setup checks" } } },
    { expect: 18, name: "Go-aheads: voice, video, posts", color: "#db2777" },
    { expect: 15, name: "Agent rules", color: "#6d28d9", subs: { 0: { expect: 7, name: "More agents, one task each" }, 1: { expect: 4, name: "Archive, no sub-agents" }, 2: { expect: 4, name: "Who reports to whom" } } },
    { expect: 15, name: "Findings: is it ours?", color: "#2563eb" },
    { expect: 12, name: "Agent views, update-all", color: "#0e7490", subs: { 0: { expect: 9, name: "Agent timelines, mockups" }, 1: { expect: 3, name: "Update all boards" } } },
    { expect: 9, name: "Plans and big asks", color: "#64748b" },
    { expect: 7, name: "Gödel and Theorem J", color: "#0b0b0c" },
    { expect: 7, name: "Slide decks", color: "#a16207" },
  ],
  // axis ends: from the group means on each axis (table in the notes frame)
  axes: [
    { short: "Maths ↔ boards", plus: "Gödel, findings", minus: "board views, board look" },
    { short: "Agents ↔ board look", plus: "agent rules", minus: "board look" },
    { short: "Decks ↔ replies", plus: "decks, plans", minus: "nudges, replies" },
    { short: "Decks ↔ findings", plus: "decks, go-aheads", minus: "findings" },
    { short: "Gödel ↔ plans", plus: "Gödel, Theorem J", minus: "plans, findings" },
  ],
};
