# Final checks behind the proved rows (k = 3, 4, 5)

Lines from `f345_code/region.log` written after the face-pruning fix (12 Dec 2026, 11:13), restricted to runs that used only Arb-proved certificates and ended in PROOF OK. One line per stage (the latest run where a stage was re-run). AI-only, unrefereed.

```
2026-12-12 17:13 k3_d31_31_U_f7u.json | k 3 degrees 31..31 certs used 28 of 28 (Arb-proved only) [f7 adaptive x-cells nx=160 maxdepth=8, splits 126, B&B calls 476, boxes 9788] : PROOF OK  3s
2026-12-12 16:02 k3_d32_32_M_S2.json | k 3 degrees 32..32 certs used 12 of 12 (Arb-proved only) [f7 adaptive x-cells nx=160 maxdepth=3, splits 38, B&B calls 212, boxes 4684] : PROOF OK  2s
2026-12-12 15:56 k3_d33_33_M_S2.json | k 3 degrees 33..33 certs used 12 of 12 (Arb-proved only) [f7 adaptive x-cells nx=160 maxdepth=3, splits 22, B&B calls 162, boxes 3554] : PROOF OK  2s
2026-12-12 15:51 k3_d34_34_M_S2.json | k 3 degrees 34..34 certs used 12 of 12 (Arb-proved only) [f7 adaptive x-cells nx=160 maxdepth=3, splits 6, B&B calls 114, boxes 2582] : PROOF OK  1s
2026-12-12 12:25 k3_d35_35_M_S2.json | k 3 degrees 35..35 certs used 12 of 12 (Arb-proved only) : PROOF OK  1s
2026-12-12 12:13 k3_d36_36_M_S2.json | k 3 degrees 36..36 certs used 12 of 12 (Arb-proved only) : PROOF OK  1s
2026-12-12 12:04 k3_d37_37_M_S2.json | k 3 degrees 37..37 certs used 12 of 12 (Arb-proved only) : PROOF OK  0s
2026-12-12 11:55 k3_d38_38_M_S2.json | k 3 degrees 38..38 certs used 12 of 12 (Arb-proved only) : PROOF OK  0s
2026-12-12 12:35 k3_d39_39_M_S2.json | k 3 degrees 39..39 certs used 12 of 12 (Arb-proved only) : PROOF OK  0s
2026-12-12 11:46 k3_d40_40_M_S2.json | k 3 degrees 40..40 certs used 12 of 12 (Arb-proved only) : PROOF OK  0s
2026-12-12 11:14 k3_d41_44.json | k 3 degrees 41..44 certs used 60 of 60 (Arb-proved only) : PROOF OK  3s
2026-12-12 11:14 k3_d44_50_p.json | k 3 degrees 44..50 certs used 8 of 8 (Arb-proved only) : PROOF OK  1s
2026-12-12 11:14 k3_d50_60_L.json | k 3 degrees 50..60 certs used 18 of 18 (Arb-proved only) : PROOF OK  1s
2026-12-12 11:14 k3_d60_80_p.json | k 3 degrees 60..80 certs used 10 of 10 (Arb-proved only) : PROOF OK  1s
2026-12-12 11:14 k3_d80_120_p.json | k 3 degrees 80..120 certs used 10 of 10 (Arb-proved only) : PROOF OK  1s
2026-12-12 11:14 k3_d120_inf_p.json | k 3 degrees 120..inf certs used 10 of 10 (Arb-proved only) : PROOF OK  1s
2026-12-12 18:59 k4_d44_44_M_L.json + fc_k4_d44_t.json | k 4 degrees 44..44 std certs 24 of 24, annulus certs 10 of 10 (Arb-proved only) [fc confinement, code bc57af29fd49, adaptive nx=160 maxdepth=8, splits 6, B&B calls 204, boxes 72826, boxes with annulus 532, cells from cache 11] : PROOF OK  463s
2026-12-12 18:41 k4_d44_44_M_L.json + fc_k4_d44_t.json | k 4 degrees 45..45 std certs 24 of 24, annulus certs 10 of 10 (Arb-proved only) [fc confinement, code bc57af29fd49, adaptive nx=160 maxdepth=8, splits 5, B&B calls 184, boxes 65428, boxes with annulus 12, cells from cache 14] : PROOF OK  454s
2026-12-12 18:10 k4_d44_44_M_L.json + fc_k4_d44_t.json | k 4 degrees 46..46 std certs 24 of 24, annulus certs 10 of 10 (Arb-proved only) [fc confinement, code bc57af29fd49, adaptive nx=160 maxdepth=8, splits 5, B&B calls 182, boxes 52593, boxes with annulus 0, cells from cache 15] : PROOF OK  64s
2026-12-12 17:37 k4_d44_44_M_L.json + fc_k4_d44_t.json | k 4 degrees 47..47 std certs 24 of 24, annulus certs 10 of 10 (Arb-proved only) [fc confinement, code bc57af29fd49, adaptive nx=160 maxdepth=8, splits 6, B&B calls 192, boxes 56811, boxes with annulus 0, cells from cache 15] : PROOF OK  64s
2026-12-12 17:04 k4_d44_44_M_L.json + fc_k4_d44_t.json | k 4 degrees 48..48 std certs 24 of 24, annulus certs 10 of 10 (Arb-proved only) [fc confinement, code bc57af29fd49, adaptive nx=160 maxdepth=8, splits 8, B&B calls 208, boxes 65545, boxes with annulus 0, cells from cache 15] : PROOF OK  104s
2026-12-12 12:16 k4_d49_53_f7.json | k 4 degrees 49..53 certs used 24 of 24 (Arb-proved only) [f7 adaptive x-cells nx=160 maxdepth=8, splits 189, B&B calls 2112, boxes 298055] : PROOF OK  398s
2026-12-12 11:15 k4_d54_55_L.json | k 4 degrees 54..55 certs used 24 of 24 (Arb-proved only) : PROOF OK  72s
2026-12-12 11:16 k4_d56_60_L.json | k 4 degrees 56..60 certs used 24 of 24 (Arb-proved only) : PROOF OK  71s
2026-12-12 11:17 k4_d60_66_L.json | k 4 degrees 60..66 certs used 24 of 24 (Arb-proved only) : PROOF OK  40s
2026-12-12 11:18 k4_d66_76_L.json | k 4 degrees 66..76 certs used 24 of 24 (Arb-proved only) : PROOF OK  24s
2026-12-12 11:18 k4_d76_95_L.json | k 4 degrees 76..95 certs used 24 of 24 (Arb-proved only) : PROOF OK  19s
2026-12-12 11:24 k4_d95_130_L.json | k 4 degrees 95..130 certs used 24 of 24 (Arb-proved only) : PROOF OK  1s
2026-12-12 11:47 k4_d130_inf_L.json | k 4 degrees 130..inf certs used 24 of 24 (Arb-proved only) : PROOF OK  1s
2026-12-12 18:57 k5_d75_75_M.json | k 5 degrees 75..75 certs used 50 of 50 (Arb-proved only) [f3 nx=480 ns=1, schur_rig3 fixed] : PROOF OK  436s
2026-12-12 18:28 k5_d76_77_M.json | k 5 degrees 76..77 certs used 50 of 50 (Arb-proved only) [f3 nx=480 ns=1, schur_rig3 fixed] : PROOF OK  407s
2026-12-12 14:54 k5_d78_80_M.json | k 5 degrees 78..80 certs used 50 of 50 (Arb-proved only) [f3 nx=480 ns=2, schur_rig3 fixed] : PROOF OK  239s
2026-12-12 13:31 k5_d81_84_L3.json | k 5 degrees 81..84 certs used 30 of 30 (Arb-proved only) : PROOF OK  1s
2026-12-12 15:31 k5_d85_90_L3.json | k 5 degrees 85..90 certs used 30 of 30 (Arb-proved only) : PROOF OK  1s
2026-12-12 14:36 k5_d91_100_M.json | k 5 degrees 91..100 certs used 50 of 50 (Arb-proved only) : PROOF OK  1s
2026-12-12 17:20 k5_d101_120_M.json | k 5 degrees 101..120 certs used 50 of 50 (Arb-proved only) : PROOF OK  1s
2026-12-12 13:23 k5_d121_160_L2.json | k 5 degrees 121..160 certs used 20 of 20 (Arb-proved only) : PROOF OK  199s
2026-12-12 15:50 k5_d161_inf_L2.json | k 5 degrees 161..inf certs used 20 of 20 (Arb-proved only) : PROOF OK  1s
```
