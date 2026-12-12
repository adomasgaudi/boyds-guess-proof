# Index - Fix Video Links: check (9 Dec 2026, 19:3x Vilnius)

**Cause:** the index server (`index-server.js`, port 8796) was not running. It had been started by a worker session, and it stopped when that session was archived. Every local link on the page goes through that server, so "can't open this" was the server being down, not the video files. The previews (thumbnails) were also not clickable; only the title link was.

**Fix:**
1. The server now runs as its own hidden Windows process (`node index-server.js 8796`). It no longer depends on any Claude session, and keeps running until the PC restarts.
2. Clicking anywhere on a row (thumbnail included) opens its link.
3. Opened as a file with the server down, the page shows a red note with the command to start it.

Checked in the Browser pane at http://localhost:8796/godel-monodromy/INDEX.html, audio muted. "Plays" means `currentTime` > 0 after `play()`.

| Video | Opened by | readyState | Duration | Plays | Result |
|---|---|---|---|---|---|
| post/post-draft-5-video.mp4 | thumbnail click | 4 | 75.9 s | yes | PASS |
| video/chalk/chalk-dimitrov.mp4 | thumbnail click (row) | 4 | 351.2 s | yes | PASS (screenshot) |
| video/spacetime/spacetime-hedgehog.mp4 | thumbnail click | 4 | 428.5 s | yes | PASS |
| post/orchestration/orchestration-post.mp4 | title link click | 4 | 118.1 s | yes | PASS (screenshot) |

Not checked: the page opened as file:// with the server down (the red note path). After a PC restart, the server must be started again.
