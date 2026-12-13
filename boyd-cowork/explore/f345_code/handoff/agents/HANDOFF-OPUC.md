Status: HANDED OFF (OPUC agent, 13 Dec 2026, stopped on the owner's order). AI-only. Nothing is committed; the coordinator commits.

# HANDOFF: OPUC (coupled Verblunsky bound + R(z^4) keys, k = 4)

Main document: `f345_code/K4-OPUC.md`.
- Sections 1-6: float exploration.
- Section 7: the rigorous version.
- Section 7.5: the referee fixes.

Referee report: `f345_code/K4-OPUC-REFEREE.md` (SOUND WITH FIXES). Explain write-up: `f345_code/explain/OPUC-PICK-KEYS.md` (+ 3 SVGs).

## 1. Done

**k = 4, d = 41: PROOF OK** (AI-proved; AI-refereed SOUND WITH FIXES; no human check). region.log line:

  2026-12-13 10:20 k4OPUC_d41 | k 4 degree 41 coupled m=4 [k4OPUC, code 94d22b368aa7bf22] std m<=3 certs k4OPUC_d41_std (Arb-proved only) : PROOF OK  2324s

What it consists of:
- m <= 3: standard certificates (certs/k4OPUC_d41_std.json, 30/30 Arb-proved).
- m = 4: Lemma C, the coupled single-degree certificate lemma (K4-OPUC.md 7.1). Certificates are in certs/k4OPUC_d41_s-1.json (84) and certs/k4OPUC_d41_s+1.json (68), all Arb-proved.
- Arb box cover: 136 (x-cell, sig, s) tasks, 128,724 g-boxes.

**Referee fixes F1-F7 applied** (K4-OPUC.md 7.5). The new code hash is 9ce57490d6b19e09. The d = 41 line keeps the old hash; the referee checked its scope.

**Key validity.** k4OPUC_keycheck.log covers 55 key entries (41 distinct) for d = 32..43: 0 not excluded.

**Prepared for d = 42 and 43** (designed, verification partial):

| file | certificates | Arb-proved |
|---|---|---|
| certs/k4OPUC_d42_std.json | 30 | 30/30 |
| certs/k4OPUC_d43_std.json | 30 | 23/30 (stopped) |
| certs/k4OPUC_d42_s-1.json | 84 | 0 (re-verification with the fixed code not yet started) |
| certs/k4OPUC_d42_s+1.json | 61 | 0 |
| certs/k4OPUC_d43_s-1.json | 78 | 30/78 (stopped; fixed code) |
| certs/k4OPUC_d43_s+1.json | 51 | 0 |

## 2. Running when stopped (all killed; PIDs logged in lean-team/HEAVY.txt)

- **k4OPUC_verA.sh:** pipe verify d42_std (done), then d43_std (23/30 when killed), then the coupled verify for d = 42 (not reached).
- **k4OPUC_verB.sh:** coupled verify d = 43 s-1 (30/78 when killed), then s+1 (not reached).
- **k4OPUC_chainC.sh:** waiting on verA; it never started. Its job was the std + coupled designs for d = 40, 39.
- All monitors and tail watchers were stopped.

## 3. Exact commands to resume (from boyd-cowork/explore/f345_code; at most 3 cores; log each in lean-team/HEAVY.txt)

The verifications are resumable: entries already carrying 'proved' are skipped.

```
python -u pipe.py verify certs/k4OPUC_d43_std.json 1 100000
python -u k4OPUC_reg.py verify 42 -1 2
python -u k4OPUC_reg.py verify 42 1 2
python -u k4OPUC_reg.py verify 43 -1 2
python -u k4OPUC_reg.py verify 43 1 2
# final checks (Arb-proved only; the cache is keyed by the new code hash, so it starts empty)
python -u k4OPUC_reg.py region 42 3 > k4OPUC_region42.log
python -u k4OPUC_reg.py region 43 3 > k4OPUC_region43.log
# lower degrees (sh k4OPUC_chainC.sh does this for 40, 39; delete its 'wait for VERA DONE' loop first)
python -u pipe.py design 4 40 40       # then copy the n <= 3 entries to certs/k4OPUC_d40_std.json (see chainC)
python -u k4OPUC_reg.py design 40 -1 k4KEYS_pool.json k4KEYS_enum_d41_s-1d.json
python -u k4OPUC_reg.py design 40 1 k4KEYS_pool.json k4KEYS_enum_d41_s-1d.json
```

Expected times:
- coupled verify: about 20-80 s per certificate;
- region: about 40 min at d = 41 with 2 cores (halved now by F7).

Optional probe first: `region D all 3` (never counts as a proof).

## 4. Files made or changed (all mine; no pre-existing file edited)

- **Code:**
  - k4OPUC_rig.py (Arb primitives: Lemma A via a mean-value Schur-Cohn chain, circle verification, joint inside + Cert bound, check_cert, code_hash);
  - k4OPUC_reg.py (design / recon / verify / region);
  - k4OPUC_keycheck.py;
  - k4OPUC_lp.py, k4OPUC_box.py, k4OPUC_bb.py, k4OPUC_stage.py, k4OPUC_loss.py, k4OPUC_dbg.py;
  - k4OPUC_run.py, k4OPUC_scan.py, k4OPUC_sep.py, k4OPUC_gam.py, k4OPUC_rem.py, k4OPUC_intg.py, k4OPUC_m3.py, k4OPUC_m3c.py (float);
  - k4OPUC_chain4243.sh, k4OPUC_verA.sh, k4OPUC_verB.sh, k4OPUC_chainC.sh.
- **Certificates:**
  - certs/k4OPUC_d41_std.json, k4OPUC_d41_s-1.json, k4OPUC_d41_s+1.json, k4OPUC_d41.cache.json, k4OPUC_d41_all.cache.json;
  - certs/k4OPUC_d42_*.json, certs/k4OPUC_d43_*.json;
  - certs/k4_d42_42.json, certs/k4_d43_43.json (new pipe designs).
- **Logs:** k4OPUC_*.log (region41, region41_all, ver41m, ver41p, ver_std41, verA, verB, design41_*, chain4243, keycheck, stddesign4243, bb*, scan*, and others).
- **Docs:** K4-OPUC.md, explain/OPUC-PICK-KEYS.md + 3 SVGs, this file.
- **Shared logs (appended only):** region.log (2 k4OPUC_d41 lines), lean-team/HEAVY.txt (OPUC lines).

## 5. Open problems

1. **d = 42, 43:** finish verification, then the final region checks. The float design values are like d = 41 (worst LP leaf about 0.989), so they are expected to pass, but this is not yet run.
2. **d <= 40:** designs not made yet.
   - For d = 40 and 36 the key factors of degree d are excluded by their certified inside counts (16 or 12 != 4, in k4OPUC_keycheck.log).
   - Below about d = 36 the m = 3 condition binds (box method about 0.993-0.997). Per K4-TESTS.md, ordinary confinement of m = 3 at inner radius e^-0.125 gives about 0.988; this needs a coupled or confined m = 3 path in the region driver. It is not implemented.
3. **Region time is dominated by the cap boundary** 4 sinh x prod(1 - g_j^2) = 1 (most of the boxes). A certificate designed for that band could cut the box count.
4. **Not human-refereed:**
   - Lemma C (balayage form; unit case only, with |P(0)| >= 2 handled separately);
   - the new code (about 400 lines).
   The AI referee asked for F1-F7 only, all done.
5. **fverify.Wup** (older, not mine) has the same 2^-200 fallback as the old k4OPUC Wup. It is harmless there because it uses exact cyclotomic roots only. It was left unedited and is noted in K4-OPUC.md 7.5.
