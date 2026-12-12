# Verify each README rule timestamp against the reference video's subtitles (keyword within +-10 s) and the frame sheets.
import re,sys,json
vtt=open(sys.argv[1],encoding='utf8').read()
cues=[]
for b in vtt.split('\n\n'):
    m=re.search(r'(\d\d):(\d\d):(\d\d)\.\d+ -->',b)
    if m:
        s=int(m[1])*3600+int(m[2])*60+int(m[3])
        cues.append((s,' '.join(l for l in b.split('\n') if '-->' not in l).lower()))
def ts(x): mm,ss=x.split(':'); return int(mm)*60+int(ss)
# id, timestamp, keyword in subtitles near it, visual evidence (frame sheet viewed) or ''
R=[
('F1','08:05','in how many different ways',''),('F1','08:15','call that number h of n','s08 frames 08:15-08:31 (h(4), h(20), h(42) stack)'),
('F2','09:13','pair of numbers, a and b','s09 frame 09:10-09:15 (n blue, a lavender, b green)'),('F2','17:15','to the right','s17 frame 17:15 (m magenta)'),('F2','24:30','in the first column','s24 frames 24:32-25:20 (prime colours carried to table)'),
('F3','09:08','split it right down the middle','s09 frame 09:15 (0, n, 2n line)'),('F3','09:21',"let's call it c",'s09 frames 09:20-09:35 (C brackets, captions)'),
('F4','09:44','that function would be something like','s10 frame 09:50 (graph of 1/ln n)'),('F4','10:03','ignore the c','s10 frame 10:05 (Changes slowly when n is large)'),
('F5','09:05','imagined this large even number','s09 frame 09:05 (reminder line at top)'),('F5','09:25','chance that a is prime','s09 frames 09:25-09:35 (highlight box)'),
('F6','17:28','think of it as a slider','s17 frame 17:27 (salmon slider)'),('F7','17:46','all possible values','s17 frame 17:46 (sunburst)'),('F7','18:13','we get 0',''),('F7','18:26','if m equals 0',''),
('F8','15:39','counting machine','s15 frames 15:35-16:30'),('F8','18:38','very close',''),('F9','18:42','it returns 1','s18 frame 18:44 (brace 1 green, 0 orange)'),
('F10','19:04','sub in this expression','s18 frames 18:56-19:09 (underbrace m)'),('F11','22:09','say n equals 11','s22 frame 22:19'),('F11','22:55','like 99','s22 frame 22:56'),
('F12','22:37','watch what happens as we increase alpha','s22 frames 22:31-22:50 (three panels)'),('F12','23:20','tail unwinds',''),
('F13','24:32','in the first column','s24 frames 24:32-25:20'),('F13','25:14','keep track of the remainders',''),('F14','26:43','wrapping it around a circle','s26 frames 26:45-26:55'),
('F15','27:19','main term grows faster','s26 frames 27:15-27:25 (cyan vs orange, green region)'),('F16','38:13','which gives us this pattern','s38 frame 38:24'),('F16','38:31','overlay our heuristic','s38 frame 38:32'),
('F17','01:58','two diagonal lines','s01 frames'),('F17','07:27','at our pyramid again','frame 07:40 (clean coloured pyramid)'),
('F18','19:46',"we've simplified the logic",''),('F18','09:00','crude version',''),('F18','11:02','just an estimate, not a proof',''),
('F19','08:15','call that number',''),('F19','09:38','but here\'s the trick',''),('F19','17:46','all possible values',''),
('S1','00:29','chen jingrun',''),('S1','01:07','so the problem is this','s01 frame 01:10 (question card)'),('S2','00:48','child can understand',''),('S2','01:16','we can do some examples',''),
('S3','04:41','can you guess who',''),('S3','28:29','any guess',''),('S4','03:52','christian goldbach',''),('S4','04:13','leibniz',''),('S4','05:03','7th of june',''),('S4','07:01','hilbert',''),('S4','08:37','hardy and john littlewood','s08 frame 08:39 (named portraits)'),
('S5','06:48','completely certain theorem',''),('S5','11:05','only proof that counts',''),('S5','11:36','the letter reads',''),('S6','08:05','not just whether',''),
('S7','16:46','step by step',''),('S8','15:16','remind ourselves of the problem',''),('S8','40:41','frustrated mathematicians',''),('S9','20:12','two issues',''),('S9','27:31','two problems',''),
('S10','18:04','this vector cancels',''),('S10','18:13','we get 0',''),('S10','23:22','unwinds',''),('S11','08:59','crude version',''),('S11','15:00','circle method',''),
('S12','32:38','arguably got the closest',''),('S12','37:14','maybe it\'s not',''),('S12','39:45','multiverse',''),
('C1','08:17','h of 4 is 1',''),('C1','09:44','1 over l and n',''),('C2','22:20','as a clock',''),('C2','23:11',"dragon's tail",''),('C2','03:05','pearl on the crown',''),('C2','33:18','himalayas',''),
('C3','01:44','42',''),('C4','16:21','bell dinging',''),('C5','41:17','henson',''),('C8','29:14','protons',''),
]
out=[]
for rid,t,kw,vis in R:
    T=ts(t); hit=[s for s,txt in cues if abs(s-T)<=10 and kw in txt]
    ok=bool(hit)
    out.append((rid,t,kw,'PASS' if ok else 'FAIL',('%02d:%02d'%divmod(hit[0],60)) if hit else '-',vis))
json.dump(out,open(sys.argv[2],'w',encoding='utf8'),ensure_ascii=False,indent=0)
print(sum(o[3]=='PASS' for o in out),'/',len(out)); [print(o) for o in out if o[3]=='FAIL']
