const fs=require("fs");let s=fs.readFileSync(__dirname+"/build.js","utf8");
const a='${nsec("Verification levels",';
if(!s.includes(a))throw "x";
const add='${nsec("The five machine checks: source", `Video <i>The Riemann Proof Is "Verified". The Verifier Was Fooled in July.</i>, YouTube id vthcxnTMSe4 (companion kit github.com/AdemBenAbdallah/check-lean-claim). Notes: <span style="${mono}">insights/VIDEO-vthcxnTMSe4.md</span>, rows 2–7 and 9. Q1 the assumptions, Q2 the words, Q3 the question (with the rule that the statement author is not the prover), Q4 the run, Q5 the checker. The video\'s verdict card is PASS / FAIL / NOT CHECKED, never "the proof is correct". Marks per result come from RUNLOG, HE-LEG, THEOREM-J-LEG, ASSEMBLY, STATEMENT-REFEREE and LEDGER (P4, T7). No new checks were run.`)}\n';
s=s.replace(a,add+a);fs.writeFileSync(__dirname+"/build.js",s);console.log("ok");
