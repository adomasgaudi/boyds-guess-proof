import re,os
OUT=r"C:\Users\fresh prince\Desktop\coding\godel-monodromy\archive\01-origins-dec08-09"
REPO="C:\\Users\\fresh prince\\Desktop\\coding\\godel-monodromy\\"
man=[l.rstrip('\n').split('\t') for l in open('dig/MANIFEST.tsv',encoding='utf-8')]
skip=re.compile(r'GoodNotes|Empty default|anime|btw:|Claude account|^TRANSFER$|pencil notes|orchestration DS|Design systems and orchestration|^Orchestrator$')
pres=re.compile(r'^(Board|Deck|Decks|Video|Voice|Live|Index|Rules|Post|Design|Viz|Onboard|Godel - (Progress Board|Board Refresh|Plan Explainer Deck|Math Record Deck|Mandelbrot Liar Deck|Post Draft|Video Insights|Strategy Overview|Docs Refresh))')
def arte(fn):
  s=set()
  for line in open(fn,encoding='utf-8'):
    m=re.match(r'\[[^\]]+\] (WRITE|EDIT|MULTIEDIT): (.*)',line)
    if m:
      p=m.group(2).strip()
      if p.startswith(REPO): s.add(p[len(REPO):].replace('\\','/'))
  return sorted(s)
rows=[]
for fn,title,mn,mx,sid,size in man:
  if '_agent-' in fn or not title: continue
  if skip.search(title): continue
  hdr=open(fn,encoding='utf-8').readline()
  src=open(fn,encoding='utf-8').read(600).split('file=')[1].split('\n')[0]
  rows.append((mn,mx,title,sid,src,arte(fn),bool(pres.search(title))))
def tline(r,full=True):
  mn,mx,title,sid,src,a,p=r
  w=f"{mn[8:10]} Dec {mn[11:16]}–{mx[11:16]}" if mn[:10]==mx[:10] else f"{mn[8:10]} Dec {mn[11:16]} – {mx[8:10]} Dec {mx[11:16]}"
  al=', '.join(f'[{x}](../../{x.replace(" ","%20")})' for x in a[:8])+(f' (+{len(a)-8} more)' if len(a)>8 else '')
  return f"| {w} | {title} | `{sid[:8]}` | {al or '—'} |"
with open(os.path.join(OUT,'SOURCES.md'),'w',encoding='utf-8') as o:
  o.write("# Sources — session transcripts, 8–9 Dec 2026\n> AI-only, unrefereed research record. Claims below were produced and checked only by AI agents unless marked as the human owner's.\n\n")
  o.write("All times UTC (owner's local time = UTC+2). Window used: 7 Dec 22:00 – 9 Dec 22:00 UTC (= 8–9 Dec local). Raw transcripts are Claude Code JSONL logs under `C:\\Users\\fresh prince\\.claude\\projects\\`; the model's private reasoning is redacted in them, so \"thinking\" in this archive means the agents' visible messages, briefs and reports. Forked copies of the orchestrator session share history; content is counted once (deduplicated by message uuid). Unrelated sessions of the same days (GoodNotes, image generators, account review, empty design canvases) are excluded.\n\n")
  o.write("Most of the project's sessions ran with working directory `C:\\` (project folder `C--`), not in the repo's project folder; the repo's own project folder only holds sessions from 9 Dec 17:43 UTC on.\n\n")
  o.write("## Research sessions\n\n| Window (UTC) | Session title | uuid | Repo artefacts written/edited |\n|---|---|---|---|\n")
  for r in rows:
    if not r[6]: o.write(tline(r)+'\n')
  o.write("\n## Presentation, board, tooling and process sessions\n\nThese built the visual board, voiced decks, videos, LinkedIn drafts, the local index and orchestration rules. They contain little new mathematics but record how results were described at the time.\n\n| Window (UTC) | Session title | uuid | Repo artefacts written/edited |\n|---|---|---|---|\n")
  for r in rows:
    if r[6]: o.write(tline(r)+'\n')
  o.write("\n## Full JSONL paths\n\n")
  for r in rows: o.write(f"- `{r[3]}` {r[2]} — `{r[4]}`\n")
  o.write("\nSubagent (sidechain) transcripts live in `<session>\\subagents\\agent-*.jsonl` next to each parent; they were read together with their parent.\n")
print(len(rows), sum(1 for r in rows if not r[6]))
