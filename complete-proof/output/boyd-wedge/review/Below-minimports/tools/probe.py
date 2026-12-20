"""Run the plain min-imports probe for one cone source. Usage: probe.py SRC_PATH [--retry]"""
import subprocess, sys, re
from pathlib import Path
HERE = Path(__file__).resolve().parents[1]
src = Path(sys.argv[1]).resolve()
probe = HERE / "probes" / src.name
probe.parent.mkdir(exist_ok=True)
text = src.read_text(encoding="utf-8-sig")
probe.write_text("import PlainMinImports\n" + text, encoding="utf-8")
log = HERE / "logs" / f"probe-{src.stem}.log"
r = subprocess.run([sys.executable, "-B", str(HERE / "stage.py"), "--probe", str(probe), *sys.argv[2:]],
                   capture_output=True, creationflags=getattr(subprocess, "CREATE_NO_WINDOW", 0), text=True, encoding="utf-8", errors="replace")
log.write_text(r.stdout + r.stderr, encoding="utf-8")
m = re.findall(r"^PLAIN-MIN-IMPORTS (.*)$", r.stdout, re.M)
print(src.stem, r.returncode, m[-1] if m else "NO RESULT")
sys.exit(r.returncode)
