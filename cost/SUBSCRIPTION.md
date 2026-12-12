# Cost on our subscription (the figure to show), snapshot 2026-12-08 about 17:10 Vilnius time

The user asked for token amounts and the cost on our own €200/month account by weekly window used, not API prices.

## Tokens used by this project (from the session logs)

| Model | Output tokens | All tokens, incl. cached re-reads |
|---|---|---|
| Opus 5.5 | 1,497,867 | about 224.6 M |
| Fable 5.2 | 228,497 | about 62.8 M |
| Haiku 5.5 | 161,350 | about 3.5 M |
| Sonnet 5.5 | 19,179 | about 1.8 M |
| **Total** | **1,906,893** | **about 293 M** |

(`node cost/count-tokens.js "C:/Users/fresh prince/.claude/projects" 2026-12-08`; work is still running, so these grow.)

## Weekly window

- Plan: Ultra, €200 a month. Read from the app at about 17:10 Vilnius time: **weekly limit, all models: 12% used**; weekly Fable limit: 7% used; 5-hour limit: 30% used. The week resets on 12 Dec, 06:59 Vilnius time. No extra usage is switched on, so nothing was charged beyond the subscription.
- This project's share of the week's usage on this PC: **about 42–45%** (45% by output tokens, 42% weighted by model price; `node cost/week-share.js "C:/Users/fresh prince/.claude/projects" 2026-12-05T05:00:00Z 2026-12-08`).
- So the project has used **about 5% of one weekly window** (12% × 0.42–0.45 = 5.0–5.4%).

## In euros

- €200 a month is about €46 a week (200 × 12 / 52).
- 5.0–5.4% of a weekly window is **about €2.30–2.50** of subscription value.

## Caveats

- The weekly percentage is the account's, and it includes everything else done this week. The split uses only this PC's Claude Code logs, so usage on claude.ai chat or other devices isn't in the split; if there was a lot of that, the project's share is smaller.
- How the app weights models inside the weekly limit isn't published, which is why the share is a range.
- For comparison only: the same tokens at API list prices would be roughly $120–140 (see `README.md`; that figure is not what we pay).
