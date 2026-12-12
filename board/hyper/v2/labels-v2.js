// V2 labels: V1's hand labels (labels.js, indices 0-135, unchanged) plus labels for the prompts typed after V1 was built.
// Same format: index in prompts-raw-v2.json -> [topic, "Category - Name", link key]. Topic = one of the five V1 topics.
const { L: L1, LINKS, SKIP } = require("../labels.js");
const L = Object.assign({}, L1, {
136: ["board", "Board - Why not updated?", "board"],
137: ["board", "Board - Where are the mockups?", "board"],
138: ["team", "Agents - Upgrade the rules", "rules"],
139: ["godel", "Gödel - Misread slide deck", "deckMisread"],
140: ["board", "Board - Show local preview", ""],
141: ["board", "Board - Hyperbolic map V2", ""],
142: ["board", "Board - Text only on hover", ""],
143: ["board", "Board - Add tutorials", ""],
144: ["board", "Board - Clean up the index", ""],
145: ["board", "Board - Why no groups in PCA?", ""],
146: ["team", "Session - What is this again?", ""],
147: ["show", "Post - Agent tracking how-to", ""],
148: ["show", "Post - Update ours too", ""],
149: ["team", "Agents - Use more agents", "rules"],
150: ["team", "Agents - One agent per task", "rules"],
151: ["show", "Post - Orchestration prompts", ""],
152: ["team", "Agents - Two orchestrators", "rules"],
});
module.exports = { L, LINKS, SKIP };
