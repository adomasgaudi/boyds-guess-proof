# Kernel 29-row track: row split

Updated 20 Dec 2026, 00:42.

| Rows | Owner | Batch |
| --- | --- | --- |
| 1–14 | Boyd wedge · Ripley · Kernel 29-row track | `kbatch.py 1 … 14 --jobs-file kernel-jobs-e --jobs 3 --floor 2 --stagger 5` (since 00:40; uses inner-caps, rechunk and wide inward) |
| 15–29 | Boyd wedge · Kernel rows 15–29 | `kbatch.py <rows> --jobs-file kernel-jobs-c` |
| 21 circles | Ripley until `BelowCert29R21Circles` stages | `kbatch.py --target BelowCert29R21Circles --jobs-file kernel-jobs-b` |

The second runner assembles row 21 (`BelowCert29R21`) once its circles bundle has staged. Row 24 is closed. Whichever runner finishes last stages the final theorem with `python -B kbatch.py --target BelowCertificates29Kernel --jobs-file <its file>`.

## Published objects in rows 15–29

All of these are in `Below-certificates-29/objects`, and the stager skips them automatically:

`BelowCert29KR21Base`, `KR21P000`, `KR21Tail`, `R21Inward`, `TKR21Harmonic`, `TKR21C11`, `TKR21C11Arithmetic`; `KR23Base`, `KR23P001`, `KR23P008`, `KR23P010`, `KR23Tail`, `TKR23Pack01Arithmetic`; all of row 24 (`BelowCert29R24`); `TKR17Pack01Arithmetic`; `TKR25Pack01Arithmetic`; `TKR29Pack05Arithmetic`.

In flight: `BelowCert29TKR21Pack01Arithmetic`, then the rest of `BelowCert29R21Circles` in batch b.

## Running a row range

Run these from `Below-certificates-29`:

```powershell
echo 3 > logs/kernel-jobs-c          # live slot limit, read every 5 s
python -B kbatch.py 15 16 17 --jobs-file kernel-jobs-c --jobs 3
```

- `kbatch.py` adopts Lean checks that another batch left running, and it orders rows by least remaining work. Each module runs through `stage.py --one`, under its lock and the compiler guard. A module starts only with 6 GiB of commit headroom and is killed above 6 GiB private commit.
- Exit 75 (guard deferral) and exit 0xC000013A (console control) are requeued up to three times. Any other non-zero exit blocks the row's dependents and is reported in `logs/kernel-progress.log`.
- Never stop a running `kbatch.py` while it has checks in flight. Its children's output pipes break and the pending objects are lost. Set its jobs file to 0, wait for the checks to finish, then stop it.
- Never re-emit a row while one of its modules compiles. `stage.py` decides staleness by modification time alone.
- Split long Taylor packs with `python -B emit_tk29.py <rows> --pack-cells 128`. Harmonic, outer-cap and last-cap modules stay byte-identical. Inward sources come from `python -B emit_inward_kernel.py <rows> --group 16 --module-cells 4096`. Do not re-emit rows 08 or 23, whose staged parts use a different group size.

## Unit cap (cap 1) dominates the Taylor time

The cap at depth 0 costs about 46 s per cell in the kernel, compared with 1–1.7 s for the other caps. Row 65's log shows the same 20× ratio. Every 400–490-cell "Pack01" contained cap 1, and that is why those packs looked slow. Row 08's 63-cell cap 1 ran 50+ minutes.

`emit_tk29.py` now isolates cap 1 and splits its cells across `--unit-parts` modules (default 3). Each part is about 24 cells, roughly 18 minutes. The parts are `…C01ArithmeticData`, then `…C01ArithmeticPart0..2`, then the original `…C01Arithmetic`, which combines them with the shared chunk theorems. Total compute is unchanged; the parts run in parallel. Rows 1–7, 10–12 and 14 are re-emitted this way. Rows 08, 09 and 13 keep their running layout. For rows 15–29 whose cap 1 has not started, `python -B emit_tk29.py <rows> --pack-cells 128 --unit-parts 3` does the same. Do not re-emit a row while any of its Taylor modules compiles.

## Measured rates

- Inward: 0.26 s per cell, peak 4.8–4.9 GiB.
- TK outer caps: 1.25–1.32 s per cell.
- TK inner caps: 3.7–7.4 s per cell, peak ≤ 3.1 GiB.
- TK cap proofs: 19–21 s, peak 4.99 GiB.
- Per-module records: `Below-certificates-29/logs/kernel-measure.jsonl`.

## Rows 15–29 closed (20 Dec 2026, 02:34)

All rows 15–29 are staged kernel-only. Each `row29_NN_certificate` audit shows `propext`, `Classical.choice`, and `Quot.sound` only. The second runner's driver and supervisor have exited. At 02:34, row 12 (inward) was the only open row, and batch e was running it. The second runner takes no rows 1–14 modules. The final theorem stays with the rows 1–14 runner, which finishes last: `python -B kbatch.py --target BelowCertificates29Kernel --jobs-file <its file>`.
