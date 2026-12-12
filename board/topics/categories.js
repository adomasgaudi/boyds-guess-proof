// Five categories, assigned by hand from each row's full text (see ../RECORD-TOPICS.md).
// Keys are row ids from texts.js; prefix match on the id is enough.
module.exports.CATS=[
 {key:"godel",name:"Gödel mathematics",color:"#1b1c20",line:"The original question and its tools: plan, core maths, Lean, literature, reviews, ledger."},
 {key:"hunt",name:"Hunt for a result",color:"#0072b2",line:"Looking for something new: goal, strategy, explorations, targets, prior art, research on the field, the Dimitrov lead."},
 {key:"board",name:"Progress board",color:"#009e73",line:"The canvas itself: frames, layout, design rules, scrolling and height, links, merges, the Record."},
 {key:"show",name:"Decks, post, paper",color:"#cc79a7",line:"What is made for other people: slide decks and their voiceover, LinkedIn post drafts, the write-up and paper."},
 {key:"team",name:"Running the team",color:"#6a51a3",line:"How the agents are run: language, which model, how many agents, handoffs, audits, cost."}];
const A={
godel:["Q-1541","A-1542","D-1547","A-1548-ws-c","A-1548-ws-e","A-1548-literature","A-1548-lean","A-1549-core","A-1549-ledger","D-1557-run-the-lean","A-1617-core-final","A-1617-lawvere","A-1617-review-one","A-1617-citation","A-1622-cover","Q-1623-show-lean","A-1624-o-4","Q-1628-what-do-the-lean","A-1633-review-fixes","A-1633-ledger","D-1653-adopt-frontier-lean","D-1659-lean"],
hunt:["Q-1556-20-000","A-1557-strategy","A-1617-rethink","Q-1621-any-wins","D-1623-stop-beat","Q-1627-research","A-1628-research","D-1632-explore","A-1633-idea","A-1634-findings","Q-1639","A-1640-prior","A-1640-mandelbrot","A-1640-lehmer","D-1641","A-1641-target","D-1651","D-1707","D-1735","A-1820-dubinin","A-1820-dimitrov"],
board:["Q-1556-progress-board","A-1557-board","Q-1604-board","D-1604-keep","Q-1605","Q-1606-no-cut","Q-1610","Q-1612-show-how","Q-1613","Q-1619","Q-1750","A-1754","Q-1815","A-1820-board","Q-1825","Q-1835"],
show:["A-1624-write-up","D-1645","A-1646-post","A-1646-docs","Q-1653-post","D-1657","A-1704","A-1705","A-1708","Q-1753","D-1754","Q-1801","A-1809","A-1820-paper"],
team:["Q-1532","Q-1600","A-1601","D-1606","Q-1611","A-1612","D-1612","D-1616","D-1622","A-1639-advice","Q-1654"]};
module.exports.catOf=id=>{let best=null,len=0;for(const k in A)for(const p of A[k])if(id.startsWith(p)&&p.length>len){best=k;len=p.length;}return best;};
