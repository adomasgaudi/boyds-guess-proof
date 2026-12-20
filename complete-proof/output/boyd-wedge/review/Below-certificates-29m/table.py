"""Combine the lever counts into counts.json and a Markdown table."""
import json
from pathlib import Path
base = json.load(open("../Below-certificates-29/generated/counts.json"))
lean = json.load(open("../../below-nine/lean-cert/columns-lean.json"))
rf = json.load(open("radial-frozen.json")); rt = json.load(open("radial.json"))
order = json.load(open("order.json")); sharp = json.load(open("sharp.json")); greedy = json.load(open("greedy.json"))
rows, tot = [], {}
for i in range(1, 30):
    b = base[i - 1]["taylor"]
    fc = [int(k) for k in lean[i - 1].get("fourier_caps", {})]
    r = {"row": i, "caps": len(b), "cells": sum(b),
         "fourier_caps": len(fc), "fourier_cells": sum(b[k] for k in fc),
         "radial_frozen_caps": len(rf[i-1]["kept"]), "radial_frozen_cells": rf[i-1]["cells"],
         "radial_tight_caps": len(rt[i-1]["kept"]), "radial_tight_cells": rt[i-1]["cells"],
         "radial_tight_bounds": len([l for l in rt[i-1]["levels"] if l != "0"]),
         "order3": sum(order[str(i)]["3"]), "order8": sum(order[str(i)]["8"]),
         "dyadic_evals": sum(x[1] for x in sharp[str(i)]["1"]),
         "split8_cells": sum(x[0] for x in sharp[str(i)]["8"]),
         "split8_evals": sum(x[1] for x in sharp[str(i)]["8"]),
         "greedy_cells": sum(greedy[str(i)])}
    rows.append(r)
    for k, v in r.items():
        if k != "row": tot[k] = tot.get(k, 0) + v
json.dump({"rows": rows, "total": tot}, open("counts.json", "w"), indent=1)
cols = ["caps", "cells", "fourier_caps", "fourier_cells", "radial_frozen_caps", "radial_frozen_cells",
        "radial_tight_caps", "radial_tight_cells", "order3", "order8", "split8_cells", "greedy_cells", "dyadic_evals", "split8_evals"]
print("| Row | " + " | ".join(cols) + " |")
print("|" + "---|" * (len(cols) + 1))
for r in rows + [dict(row="Total", **tot)]:
    print(f"| {r['row']} | " + " | ".join(f"{r[c]:,}" for c in cols) + " |")
