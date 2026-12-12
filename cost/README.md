# Token and cost tracking

Run both from the project folder, any time:

```
node cost/count-tokens.js "C:/Users/fresh prince/.claude/projects" 2026-12-08
node cost/price.js
```

- `count-tokens.js` reads the Claude Code session logs written since the given date, keeps the ones that mention this project, and sums tokens per model and per session into `cost/tokens.json`. It counts each response once (the last log line per message id). It includes the orchestrator chat, every agent session and their subagents.
- `price.js` turns that into a list-price estimate.

## Snapshot: 2026-12-08, about 16:55 local (work still running)

| Model | Output tokens | Cache-read tokens | Estimate (USD) |
|---|---|---|---|
| Opus 5.5 | 1,159,643 | 137,044,699 | 70.91 to 83.09 |
| Fable 5.2 | 200,273 | 41,895,133 | 22.69 to 26.46 |
| Sonnet 5.5 | 19,179 | 1,647,663 | 0.67 to 0.86 |
| Haiku 5.5 | 136,742 | 1,648,912 | 0.25 to 0.34 |
| **Total** | **1,515,837** | **182,236,407** | **94.52 to 110.76** |

57 session logs. Fable's share is the one O-4 attempt plus the orchestrator chat after it was switched to Fable.

## What the number means

- It is an **API list-price equivalent**, not a bill. On a Claude subscription plan nothing is charged per token.
- Input, output and cache-read prices come from the Claude API price table as cached on 2026-11-03 (Opus 5.5 $4/$20, Fable 5.2 $8/$40, Sonnet 5.5 $2/$10, Haiku 5.5 $0.10/$0.50 per million; cache reads $0.20, $0.20, $0.10).
- **Not confirmed:** the cache-write price (the range is 1.25x to 2x the input price) and Haiku's cache-read price (assumed 0.1x input). Check the current price page before posting a figure.
- The filter keeps any session log from that day that mentions the project, so an unrelated session that merely mentions it would be counted too.
